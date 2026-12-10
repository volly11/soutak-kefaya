package com.ousha.voiceaccess.service

import android.app.Activity
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageManager
import android.content.pm.ServiceInfo
import android.media.AudioFormat
import android.media.AudioManager
import android.media.AudioRecord
import android.media.MediaRecorder
import android.os.BatteryManager
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.PowerManager
import android.os.SystemClock
import android.telephony.PhoneStateListener
import android.telephony.TelephonyManager
import androidx.core.app.NotificationCompat
import androidx.core.content.ContextCompat
import com.ousha.voiceaccess.MainActivity
import com.ousha.voiceaccess.data.SessionLog
import com.ousha.voiceaccess.data.SoutakPrefs
import com.ousha.voiceaccess.data.TaughtStore
import com.ousha.voiceaccess.engine.EnergyGate
import com.ousha.voiceaccess.engine.EngineStats
import com.ousha.voiceaccess.engine.GateDecision
import com.ousha.voiceaccess.engine.MisbarEngine
import com.ousha.voiceaccess.engine.MoonshineDictation
import com.ousha.voiceaccess.engine.PhonemeNormalizer
import com.ousha.voiceaccess.engine.RegistryMatcher
import java.io.ByteArrayInputStream

/**
 * ListeningService — foreground service that owns the mic + Misbar engine
 * (ARCHITECTURE.md: wake word + background, lightness/coolness).
 *
 * Loop (100 ms chunks, 16 kHz mono): read mic → ~300 Hz high-pass →
 * [EnergyGate] → FEED: feed the stream (+ drain the 0.6 s pre-roll on a
 * silence→speech transition) and pollText(); IDLE: do NOT feed — the
 * stream stays OPEN (no reset, no compute, no lost onset). This is the
 * main battery/heat saver: model inference sleeps in silence.
 *
 * Wake-word state machine (PLAN §15.2):
 * - WAKE mode: listen only for WAKE_BATAL («يا بطل» — enrolled forms come
 *   from the learned provider via RegistryMatcher; the literal phrase is
 *   also accepted) → play jahez.mp3 → COMMAND mode.
 * - COMMAND mode: the next match executes via CommandRouter, then back to
 *   WAKE mode. No match → ma_fahemtesh + hint, back to WAKE. No speech
 *   for 6 s → eid_tani.mp3 once («عيد تاني»); 10 s → back to WAKE.
 * - If the 30-second stop setting is on, 30 s of silence in WAKE mode
 *   pauses listening entirely.
 *
 * The model loads ON DEMAND only (when listening starts) and is released
 * when listening stops (reload ~2.8 s). Recognizer threads: 2
 * (ARCHITECTURE.md lightness). A partial wake lock is held only while
 * listening is on.
 *
 * Dictation mode («ابدأ الكتابة»): the focused editable node gets a blue
 * frame, Zipformer is unloaded, Moonshine loads, utterances are
 * transcribed into the field, until «وقف الكتابة» is heard in the
 * transcribed text (Moonshine is a word model — the stop phrase is
 * detected from its Arabic output, not from the registry). Then Moonshine
 * unloads and Zipformer reloads. Never both models resident.
 *
 * Lock screen («افتح الشاشة»): [unlockScreen] wakes the screen. Full
 * bypass works ONLY with no secure lock; with a PIN/pattern Android shows
 * the unlock UI and the user authenticates once — [dismissKeyguard] is
 * provided for Worker D activities to call from an Activity (the API
 * requires one). Never claim otherwise.
 */
class ListeningService : Service() {

    companion object {
        const val ACTION_START = "com.ousha.voiceaccess.action.START"
        const val ACTION_PAUSE = "com.ousha.voiceaccess.action.PAUSE"
        const val ACTION_RESUME = "com.ousha.voiceaccess.action.RESUME"
        const val ACTION_STOP = "com.ousha.voiceaccess.action.STOP"
        const val ACTION_TOGGLE = "com.ousha.voiceaccess.action.TOGGLE"
        const val ACTION_START_DICTATION = "com.ousha.voiceaccess.action.START_DICTATION"
        const val ACTION_STOP_DICTATION = "com.ousha.voiceaccess.action.STOP_DICTATION"

        private const val NOTIFICATION_ID = 1001
        private const val CHANNEL_ID = "soutak_listening"

        @Volatile
        var instance: ListeningService? = null
            private set

        private fun intent(context: Context, action: String): Intent =
            Intent(context, ListeningService::class.java).setAction(action)

        fun start(context: Context) {
            try {
                ContextCompat.startForegroundService(context, intent(context, ACTION_START))
            } catch (e: Exception) {
                // Foreground-service start can fail if the app is in the
                // background on some OEM builds — the user can still start
                // from the app / notification.
            }
        }

        fun pause(context: Context) {
            context.startService(intent(context, ACTION_PAUSE))
        }

        fun resume(context: Context) {
            try {
                ContextCompat.startForegroundService(context, intent(context, ACTION_RESUME))
            } catch (e: Exception) {
                context.startService(intent(context, ACTION_RESUME))
            }
        }

        fun stop(context: Context) {
            context.startService(intent(context, ACTION_STOP))
        }

        fun toggle(context: Context) {
            context.startService(intent(context, ACTION_TOGGLE))
        }

        fun startDictation(context: Context) {
            context.startService(intent(context, ACTION_START_DICTATION))
        }

        fun stopDictation(context: Context) {
            context.startService(intent(context, ACTION_STOP_DICTATION))
        }

        /**
         * Wake the screen (part of «افتح الشاشة»). LIMIT: this only turns
         * the screen on. With NO secure lock the keyguard dismisses with
         * the screen; with a PIN/pattern/password Android requires the
         * user to authenticate once — no app can bypass that. See
         * [dismissKeyguard] for the Activity-side half.
         */
        fun unlockScreen(context: Context) {
            try {
                val pm = context.getSystemService(Context.POWER_SERVICE) as PowerManager
                @Suppress("DEPRECATION")
                val wl = pm.newWakeLock(
                    PowerManager.SCREEN_BRIGHT_WAKE_LOCK or
                        PowerManager.ACQUIRE_CAUSES_WAKEUP,
                    "soutak:unlock"
                )
                wl.acquire(10_000)
                // Deliberately not released early: the 10 s timeout lets
                // the screen stay on for the next command.
            } catch (e: Exception) {
                // No wake lock — ignore.
            }
        }

        /**
         * Dismiss the keyguard from an Activity (Worker D: call from a
         * visible activity after unlockScreen woke the screen). With a
         * secure lock Android shows the unlock UI and the user
         * authenticates once; onDismissed runs only after a successful
         * dismiss. Never claim a full bypass with a secure lock.
         */
        fun dismissKeyguard(activity: Activity, onDismissed: () -> Unit) {
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
            try {
                val km = activity.getSystemService(Context.KEYGUARD_SERVICE) as android.app.KeyguardManager
                km.requestDismissKeyguard(
                    activity,
                    object : android.app.KeyguardManager.KeyguardDismissCallback() {
                        override fun onDismissSucceeded() = onDismissed()
                        override fun onDismissCancelled() {}
                        override fun onDismissError() {}
                    }
                )
            } catch (e: Exception) {
                // Keyguard dismiss unavailable — ignore.
            }
        }
    }

    // ---- Engine (Worker B API — exact signatures from the stage-3 spec) ----
    private val engine = MisbarEngine()
    private val gate = EnergyGate()
    /** Taught entries (SQLite `alias` table) — the matcher consults them FIRST. */
    private lateinit var taughtStore: TaughtStore

    /** Registry matcher over assets/registry.json + learned entries. */
    private lateinit var matcher: RegistryMatcher
    private var moonshine: MoonshineDictation? = null
    private val clipPlayer by lazy { ClipPlayer(this) }

    private val mainHandler = Handler(Looper.getMainLooper())

    private enum class Mode { WAKE, COMMAND }

    @Volatile
    private var mode = Mode.WAKE

    @Volatile
    private var listening = false

    @Volatile
    private var pausedByUser = false

    @Volatile
    private var stoppedByTimeout = false

    @Volatile
    private var dictationActive = false

    private var loopThread: Thread? = null
    private var wakeLock: PowerManager.WakeLock? = null

    // High-pass filter state (~300 Hz one-pole; reset per session).
    private var hpPrevX: Short = 0
    private var hpPrevY: Float = 0f

    // ---- Session accounting (ARCHITECTURE.md MEASURE) ----
    private var sessionStartMs: Long = 0
    private var sessionBatteryStartPct: Int = -1
    private var sessionTempStartC: Float = -1f
    private var sessionTempPeakC: Float = -1f
    private var sessionLoadTimeMs: Long = 0
    private var listenedMs: Long = 0
    private var idleMs: Long = 0

    private var lastSpeechMs: Long = 0
    private var lastHeardMs: Long = 0
    private var repeatPromptPlayed: Boolean = false
    private var lastPolledText: String = ""
    private var lastPolledAt: Long = 0

    // Dictation utterance buffer (bounded: ~30 s max).
    private val utterance = ArrayList<Short>()
    private var utteranceSpeechMs: Long = 0

    private var wasInCall = false

    private val screenReceiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context?, intent: Intent?) {
            when (intent?.action) {
                Intent.ACTION_SCREEN_OFF -> {
                    val keep = SoutakPrefs.shared(this@ListeningService)
                        .getBoolean(SoutakPrefs.KEY_SCREEN_OFF_LISTENING, true)
                    if (!keep) pauseListening()
                }
                Intent.ACTION_SCREEN_ON -> {
                    val behaviour = SoutakPrefs.shared(this@ListeningService).getString(
                        SoutakPrefs.KEY_LISTENING_ON_WAKE,
                        SoutakPrefs.LISTEN_LAST_STATE
                    )
                    when (behaviour) {
                        SoutakPrefs.LISTEN_ALWAYS -> resumeListening()
                        SoutakPrefs.LISTEN_LAST_STATE -> if (!pausedByUser) resumeListening()
                        SoutakPrefs.LISTEN_NEVER -> Unit
                    }
                }
            }
        }
    }

    @Suppress("DEPRECATION")
    private val phoneListener = object : PhoneStateListener() {
        override fun onCallStateChanged(state: Int, phoneNumber: String?) {
            val prefs = SoutakPrefs.shared(this@ListeningService)
            when (state) {
                TelephonyManager.CALL_STATE_RINGING -> {
                    if (prefs.getBoolean(SoutakPrefs.KEY_ACTIVATE_INCOMING_CALLS, true)) {
                        resumeListening()
                    }
                }
                TelephonyManager.CALL_STATE_OFFHOOK -> wasInCall = true
                TelephonyManager.CALL_STATE_IDLE -> {
                    if (wasInCall) {
                        wasInCall = false
                        if (!prefs.getBoolean(SoutakPrefs.KEY_ACTIVE_DURING_CALLS, false)) {
                            pauseListening()
                        }
                    }
                }
            }
        }
    }

    // ---- Lifecycle ----

    override fun onCreate() {
        super.onCreate()
        instance = this
        taughtStore = TaughtStore(this)
        // Registry + learned entries (TaughtStore): learned forms match
        // first. The fallback is an EMPTY registry — commands simply do
        // not match — so a missing/corrupt registry.json asset can never
        // crash the service.
        matcher = RegistryMatcher.fromAssets(this, taughtStore)
            ?: RegistryMatcher(
                ByteArrayInputStream("{\"proven\":[]}".toByteArray(Charsets.UTF_8)),
                taughtStore,
            )
        createNotificationChannel()
        registerReceiver(screenReceiver, IntentFilter().apply {
            addAction(Intent.ACTION_SCREEN_ON)
            addAction(Intent.ACTION_SCREEN_OFF)
        })
        if (ContextCompat.checkSelfPermission(this, android.Manifest.permission.READ_PHONE_STATE) ==
            PackageManager.PERMISSION_GRANTED
        ) {
            try {
                val tm = getSystemService(Context.TELEPHONY_SERVICE) as TelephonyManager
                @Suppress("DEPRECATION")
                tm.listen(phoneListener, PhoneStateListener.LISTEN_CALL_STATE)
            } catch (e: Exception) {
                // Telephony listening unavailable — ignore.
            }
        }
    }

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        when (intent?.action) {
            ACTION_START, ACTION_RESUME -> resumeListening()
            ACTION_PAUSE -> {
                pausedByUser = true
                pauseListening()
            }
            ACTION_STOP -> {
                pausedByUser = true
                stopListening()
                return START_NOT_STICKY
            }
            ACTION_TOGGLE -> if (listening) {
                pausedByUser = true
                pauseListening()
            } else {
                pausedByUser = false
                resumeListening()
            }
            ACTION_START_DICTATION -> startDictation()
            ACTION_STOP_DICTATION -> stopDictation()
            else -> resumeListening()
        }
        return START_STICKY
    }

    override fun onDestroy() {
        super.onDestroy()
        try {
            unregisterReceiver(screenReceiver)
        } catch (e: Exception) {
            // Not registered — ignore.
        }
        try {
            val tm = getSystemService(Context.TELEPHONY_SERVICE) as TelephonyManager
            @Suppress("DEPRECATION")
            tm.listen(phoneListener, PhoneStateListener.LISTEN_NONE)
        } catch (e: Exception) {
            // Ignore.
        }
        listening = false
        loopThread?.join(500)
        if (sessionStartMs > 0) endSession()
        if (instance === this) instance = null
    }

    // ---- Listening control ----

    /** Start (or resume) listening. Engine load happens on the loop thread. */
    fun resumeListening() {
        if (listening) return
        if (ContextCompat.checkSelfPermission(this, android.Manifest.permission.RECORD_AUDIO) !=
            PackageManager.PERMISSION_GRANTED
        ) {
            return // Mic permission missing — setup wizard must grant it.
        }
        if (sessionStartMs == 0L) {
            sessionStartMs = System.currentTimeMillis()
            sessionBatteryStartPct = batteryPct()
            sessionTempStartC = batteryTempC()
            sessionTempPeakC = sessionTempStartC
            listenedMs = 0
            idleMs = 0
        }
        listening = true
        mode = Mode.WAKE
        lastSpeechMs = SystemClock.elapsedRealtime()
        lastHeardMs = lastSpeechMs
        repeatPromptPlayed = false
        hpPrevX = 0
        hpPrevY = 0f
        startForegroundNotification(running = true)
        SoutakService.instance?.setListening(true)
        loopThread = Thread({ listenLoop() }, "soutak-listen").apply { start() }
    }

    /** Pause: stop the loop; the loop thread releases engine + mic. */
    fun pauseListening() {
        listening = false
        loopThread?.join(500)
        loopThread = null
        updateNotification(running = false)
        SoutakService.instance?.setListening(false)
    }

    /** Full stop: pause + end the session (stats → SessionLog) + stop self. */
    fun stopListening() {
        pauseListening()
        endSession()
        try {
            stopForeground(STOP_FOREGROUND_REMOVE)
        } catch (e: Exception) {
            // Ignore.
        }
        stopSelf()
    }

    // ---- The loop ----

    private fun listenLoop() {
        var audioRecord: AudioRecord? = null
        try {
            val prefs = SoutakPrefs.shared(this)
            val focusMode = prefs.getBoolean(SoutakPrefs.KEY_FOCUS_MODE, true)
            val highPass = prefs.getBoolean(SoutakPrefs.KEY_HIGH_PASS, true)
            val source = if (focusMode) MediaRecorder.AudioSource.VOICE_RECOGNITION
            else MediaRecorder.AudioSource.VOICE_COMMUNICATION

            if (!engine.isLoaded()) {
                val ok = engine.load(applicationContext)
                sessionLoadTimeMs = engine.loadTimeMs
                if (!ok) {
                    SoutakService.instance?.showFeedback("نموذج السمع مش راضي يتحمّل")
                    return
                }
            }
            engine.startStream()

            val minBuf = AudioRecord.getMinBufferSize(
                16_000, AudioFormat.CHANNEL_IN_MONO, AudioFormat.ENCODING_PCM_16BIT
            )
            audioRecord = AudioRecord(
                source, 16_000, AudioFormat.CHANNEL_IN_MONO,
                AudioFormat.ENCODING_PCM_16BIT, maxOf(minBuf, 16_000)
            )
            audioRecord.startRecording()
            acquireWakeLock()

            val chunk = ShortArray(1600) // 100 ms @ 16 kHz.
            var wasIdle = true
            var lastTempSampleMs = SystemClock.elapsedRealtime()
            while (listening) {
                val read = audioRecord.read(chunk, 0, chunk.size)
                if (read <= 0) continue
                if (highPass) highPassFilter(chunk, read)

                // Peak-temperature sampling (every ~30 s, cheap).
                val now = SystemClock.elapsedRealtime()
                if (now - lastTempSampleMs > 30_000) {
                    lastTempSampleMs = now
                    val t = batteryTempC()
                    if (t > 0 && (sessionTempPeakC < 0 || t > sessionTempPeakC)) {
                        sessionTempPeakC = t
                    }
                }

                val decision = gate.process(chunk, read)
                if (decision == GateDecision.FEED) {
                    listenedMs += 100
                    lastSpeechMs = now
                    if (wasIdle) {
                        // Silence → speech: drain the 0.6 s pre-roll so
                        // the wake-word onset is not lost.
                        val preRoll = gate.drainPreRoll()
                        if (preRoll.isNotEmpty()) engine.feed(preRoll, preRoll.size)
                        wasIdle = false
                    }
                    if (dictationActive) {
                        handleDictationChunk(chunk, read, now)
                    } else if (engine.isLoaded()) {
                        // Per-chunk guard: one transient engine error must
                        // never kill the whole loop (e.g. feed racing a
                        // dictation model swap).
                        try {
                            engine.feed(chunk, read)
                            val text = engine.pollText()
                            if (text.isNotBlank()) handleRecognized(text, now)
                        } catch (e: Exception) {
                            // Skip this chunk, keep listening.
                        }
                    }
                } else {
                    idleMs += 100
                    wasIdle = true
                    if (dictationActive) handleDictationSilence(now)
                }

                // Command-mode timeouts (checked every chunk).
                if (!dictationActive && mode == Mode.COMMAND) {
                    if (now - lastHeardMs > 10_000) {
                        mode = Mode.WAKE
                    } else if (now - lastHeardMs > 6_000 && !repeatPromptPlayed) {
                        repeatPromptPlayed = true
                        clipPlayer.play("eid_tani")
                        SoutakService.instance?.showFeedback("عيد تاني؟")
                    }
                }
                // 30-second stop setting (PLAN §5.2, default off).
                if (!dictationActive && mode == Mode.WAKE &&
                    prefs.getBoolean(SoutakPrefs.KEY_TIMEOUT_NO_SPEECH, false) &&
                    now - lastSpeechMs > 30_000
                ) {
                    pausedByUser = true
                    listening = false
                    stoppedByTimeout = true
                    break
                }
            }
        } catch (e: Exception) {
            // Mic / engine failure: stop cleanly; the user restarts from
            // the notification. Never spin a dead loop.
        } finally {
            try {
                audioRecord?.stop()
            } catch (e: Exception) {
                // Ignore.
            }
            try {
                audioRecord?.release()
            } catch (e: Exception) {
                // Ignore.
            }
            try {
                engine.stopStream()
            } catch (e: Exception) {
                // Ignore.
            }
            try {
                engine.release()
            } catch (e: Exception) {
                // Ignore.
            }
            releaseWakeLock()
            if (listening || stoppedByTimeout) {
                // Loop ended unexpectedly, or the 30 s timeout stopped it:
                // reflect the real state in the notification.
                stoppedByTimeout = false
                mainHandler.post {
                    listening = false
                    updateNotification(running = false)
                    SoutakService.instance?.setListening(false)
                }
            }
        }
    }

    /** One-pole ~300 Hz high-pass (car rumble is mostly < 500 Hz). */
    private fun highPassFilter(samples: ShortArray, count: Int) {
        // y[n] = x[n] - x[n-1] + 0.98 * y[n-1].
        for (i in 0 until count) {
            val x = samples[i]
            val y = (x - hpPrevX + 0.98f * hpPrevY).toInt()
                .coerceIn(Short.MIN_VALUE.toInt(), Short.MAX_VALUE.toInt()).toShort()
            hpPrevX = x
            hpPrevY = y.toFloat()
            samples[i] = y
        }
    }

    private fun handleRecognized(text: String, now: Long) {
        // Safety net: pollText should return each segment once; ignore an
        // identical repeat within 2 s so a command never fires twice.
        if (text == lastPolledText && now - lastPolledAt < 2_000) return
        lastPolledText = text
        lastPolledAt = now
        lastHeardMs = now

        val normalized = PhonemeNormalizer.normalize(text)
        SoutakService.instance?.setHeard(text)
        val match = matcher.match(normalized)
        if (match == null) {
            if (mode == Mode.COMMAND) {
                clipPlayer.play("ma_fahemtesh")
                SoutakService.instance?.showFeedback("ما فهمتش")
                SoutakService.instance?.showHint("جرّب تقول «اضغط 7» أو «افتح الكاميرا»")
                mode = Mode.WAKE
            }
            return
        }
        // Wake word: a registry WAKE_* command, OR a learned entry whose
        // packageName is WAKE_BATAL (the wizard saves «يا بطل» that way —
        // the matcher returns the learned LABEL as the command, so the
        // WAKE_ prefix check alone would miss it).
        val isWake = match.command.startsWith("WAKE_") ||
            taughtStore.findLearned(match.matchedForm)?.packageName == TaughtStore.WAKE_COMMAND
        if (isWake) {
            clipPlayer.play("jahez")
            mode = Mode.COMMAND
            repeatPromptPlayed = false
            SoutakService.instance?.showFeedback("جاهز")
            return
        }
        if (mode != Mode.COMMAND) {
            // A command without the wake word first: ignored by design
            // (wake word + button, PLAN §15.2).
            return
        }
        val service = SoutakService.instance
        if (service == null) {
            clipPlayer.play("ma_fahemtesh")
            mode = Mode.WAKE
            return
        }
        service.router.route(match, normalized)
        mode = Mode.WAKE
    }

    // ---- Dictation ----

    /**
     * «ابدأ الكتابة»: focus the editable node (blue frame), unload
     * Zipformer, load Moonshine. The model swap runs on a worker thread
     * — never on the main thread (load takes seconds).
     */
    fun startDictation() {
        if (dictationActive) return
        val service = SoutakService.instance
        val target = service?.screenReader?.focusedEditable()
        if (target == null) {
            service?.showFeedback("مفيش خانة كتابة مفتوحة")
            service?.showHint("دوس على خانة الكتابة الأول وبعدين قول «ابدأ الكتابة»")
            return
        }
        service.overlays.showFocusFrame(target)
        dictationActive = true
        utterance.clear()
        utteranceSpeechMs = 0
        Thread({
            try {
                engine.stopStream()
            } catch (e: Exception) {
                // Ignore.
            }
            try {
                engine.release()
            } catch (e: Exception) {
                // Ignore.
            }
            try {
                val m = MoonshineDictation()
                m.load(applicationContext)
                moonshine = m
            } catch (e: Exception) {
                moonshine = null
                dictationActive = false
                mainHandler.post {
                    SoutakService.instance?.showFeedback("الإملاء مش راضي يتحمّل")
                }
            }
        }, "soutak-dictation-load").start()
    }

    /** «وقف الكتابة»: unload Moonshine, reload Zipformer, hide the frame. */
    fun stopDictation() {
        if (!dictationActive && moonshine == null) return
        dictationActive = false
        flushUtterance()
        SoutakService.instance?.overlays?.hideFocusFrame()
        Thread({
            try {
                moonshine?.release()
            } catch (e: Exception) {
                // Ignore.
            }
            moonshine = null
            try {
                if (listening && !engine.isLoaded()) {
                    engine.load(applicationContext)
                    sessionLoadTimeMs = engine.loadTimeMs
                    engine.startStream()
                }
            } catch (e: Exception) {
                // Reload failure: the loop will report it on next start.
            }
        }, "soutak-dictation-unload").start()
    }

    private fun handleDictationChunk(chunk: ShortArray, count: Int, now: Long) {
        // Bound the utterance (~30 s) so memory stays flat.
        if (utterance.size < 16_000 * 30) {
            for (i in 0 until count) utterance.add(chunk[i])
        }
        utteranceSpeechMs = now
    }

    private fun handleDictationSilence(now: Long) {
        if (utterance.isNotEmpty() && now - utteranceSpeechMs > 1_000) {
            flushUtterance()
        }
    }

    private fun flushUtterance() {
        if (utterance.isEmpty()) return
        val samples = utterance.toShortArray()
        utterance.clear()
        val m = moonshine ?: return
        val text = try {
            m.transcribe(samples)
        } catch (e: Exception) {
            ""
        }
        if (text.isBlank()) return
        val normalized = PhonemeNormalizer.normalize(text)
        // «وقف الكتابة» is detected from Moonshine's Arabic words (the
        // registry matcher is offline while Zipformer is unloaded).
        if (normalized.contains("وقف الكتاب")) {
            stopDictation()
            return
        }
        SoutakService.instance?.dispatch(ServiceAction.InsertText("$text "))
    }

    // ---- Session stats ----

    private fun batteryPct(): Int {
        return try {
            val bm = getSystemService(Context.BATTERY_SERVICE) as BatteryManager
            bm.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY)
        } catch (e: Exception) {
            -1
        }
    }

    /** Battery temperature in °C (BatteryManager.EXTRA_TEMPERATURE, tenths). */
    private fun batteryTempC(): Float {
        return try {
            val i = registerReceiver(null, IntentFilter(Intent.ACTION_BATTERY_CHANGED))
            val t = i?.getIntExtra(BatteryManager.EXTRA_TEMPERATURE, -1) ?: -1
            if (t < 0) -1f else t / 10f
        } catch (e: Exception) {
            -1f
        }
    }

    /**
     * End-of-session accounting (ARCHITECTURE.md MEASURE).
     * EXACT call site (Worker D implements SessionLog with this signature):
     *   data.SessionLog.appendSession(context, stats)
     */
    private fun endSession() {
        if (sessionStartMs == 0L) return
        val stats = EngineStats.SessionStats(
            startMs = sessionStartMs,
            endMs = System.currentTimeMillis(),
            batteryStartPct = sessionBatteryStartPct,
            batteryEndPct = batteryPct(),
            tempStartC = sessionTempStartC,
            tempPeakC = sessionTempPeakC,
            tempEndC = batteryTempC(),
            loadTimeMs = sessionLoadTimeMs,
            threads = 2,
            listenedMinutes = listenedMs / 60_000f,
            idleMinutes = idleMs / 60_000f,
        )
        try {
            SessionLog.appendSession(applicationContext, stats)
        } catch (e: Exception) {
            // SessionLog is Worker D's (stage 4) — if it is absent or the
            // write fails, the session is simply not logged. Never crash
            // the service over stats.
        }
        sessionStartMs = 0
    }

    // ---- Wake lock ----

    private fun acquireWakeLock() {
        try {
            val pm = getSystemService(Context.POWER_SERVICE) as PowerManager
            val wl = pm.newWakeLock(
                PowerManager.PARTIAL_WAKE_LOCK, "soutak:listening"
            )
            wl.setReferenceCounted(false)
            wl.acquire()
            wakeLock = wl
        } catch (e: Exception) {
            wakeLock = null
        }
    }

    private fun releaseWakeLock() {
        try {
            wakeLock?.release()
        } catch (e: Exception) {
            // Ignore.
        }
        wakeLock = null
    }

    // ---- Foreground notification ----

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val channel = NotificationChannel(
            CHANNEL_ID, "الاستماع الصوتي", NotificationManager.IMPORTANCE_LOW
        ).apply { description = "إشعار دائم للتحكم في الاستماع" }
        val nm = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        nm.createNotificationChannel(channel)
    }

    private fun servicePendingIntent(action: String): PendingIntent {
        val intent = Intent(this, ListeningService::class.java).setAction(action)
        val flags = PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        return PendingIntent.getService(this, action.hashCode(), intent, flags)
    }

    private fun buildNotification(running: Boolean): android.app.Notification {
        val contentIntent = PendingIntent.getActivity(
            this, 0,
            Intent(this, MainActivity::class.java),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
        val builder = NotificationCompat.Builder(this, CHANNEL_ID)
            .setSmallIcon(android.R.drawable.ic_btn_speak_now)
            .setContentTitle("صوتك كفايه")
            .setContentText(if (running) "بسمع… قول «يا بطل»" else "الاستماع واقف")
            .setContentIntent(contentIntent)
            .setOngoing(true)
            .setSilent(true)
        if (running) {
            builder.addAction(
                android.R.drawable.ic_media_pause, "إيقاف مؤقت",
                servicePendingIntent(ACTION_PAUSE)
            )
        } else {
            builder.addAction(
                android.R.drawable.ic_media_play, "تشغيل",
                servicePendingIntent(ACTION_RESUME)
            )
        }
        builder.addAction(
            android.R.drawable.ic_menu_close_clear_cancel, "إيقاف",
            servicePendingIntent(ACTION_STOP)
        )
        return builder.build()
    }

    private fun startForegroundNotification(running: Boolean) {
        val notification = buildNotification(running)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            startForeground(
                NOTIFICATION_ID, notification,
                ServiceInfo.FOREGROUND_SERVICE_TYPE_MICROPHONE
            )
        } else {
            @Suppress("DEPRECATION")
            startForeground(NOTIFICATION_ID, notification)
        }
    }

    private fun updateNotification(running: Boolean) {
        try {
            val nm = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            nm.notify(NOTIFICATION_ID, buildNotification(running))
        } catch (e: Exception) {
            // Notifications need POST_NOTIFICATIONS on API 33+; if it was
            // denied, listening still works — only the toggle is missing.
        }
    }
}
