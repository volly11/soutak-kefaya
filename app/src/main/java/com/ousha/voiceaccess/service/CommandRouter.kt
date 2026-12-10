package com.ousha.voiceaccess.service

import android.accessibilityservice.AccessibilityService
import android.content.Context
import android.media.MediaPlayer
import android.os.Handler
import android.os.Looper
import com.ousha.voiceaccess.data.TaughtStore
import com.ousha.voiceaccess.engine.LearnedEntry
import com.ousha.voiceaccess.engine.PhonemeNormalizer
import com.ousha.voiceaccess.engine.RegistryMatcher

/**
 * CommandRouter — PLAN §6 steps 6, 9, 10 and §10–§11.
 *
 * Maps a [RegistryMatcher.MatchResult] to a [ServiceAction]:
 * 1. Registry `command` IDs from build/registry.json (NUM_*, NAV_*, OPEN_*,
 *    HOME, CAMERA, …).
 * 2. The Voice Access fixed commands (registry `voice_access_fixed` list —
 *    «اضغط»، «مرّر فوق»، «ارجع»، …). Worker B's matcher may return these
 *    as Arabic text or as an ID, so the router ALSO scans the normalized
 *    heard text against a fixed-phrase table (longest phrase first) as a
 *    fallback — whichever form the matcher returns, the command lands.
 * 3. Bare app names («كاميرا»، «واتساب») with verbs NOT required
 *    (PLAN §5.2: require-verbs defaults OFF): learned entries first, then
 *    built-in resolution, then PackageManager label lookup.
 *
 * App-open resolution order (documented, stage 3; wired in stage 5):
 *   a. Learned entries FIRST — via the [learnedLookup] hook, wired by
 *      integration to TaughtStore (SQLite `alias` table). The matcher
 *      itself already consults learned entries first (see ARCHITECTURE.md);
 *      the hook resolves a matched form back to its full entry so the
 *      router knows WHAT it is: a real app (open it), the wake word
 *      (WAKE_BATAL — ListeningService's job, never executed here), or an
 *      enrolled number (NUMBER:<n> — click that number).
 *   b. Built-ins: camera → MediaStore.ACTION_IMAGE_CAPTURE intent,
 *      Play Store → market:// intent, system settings → Settings intent,
 *      our notes → NotesActivity component.
 *   c. PackageManager label lookup (exact → prefix → contains).
 *   d. Multiple candidates → «أي واحد؟» clip + wait for a number.
 *   e. None → «ما فهمتش» clip + hint bubble.
 *
 * Ambiguity (PLAN §6 step 9): when several nodes/apps match, the router
 * plays ayy_wahed.mp3, shows «أي واحد؟», and the NEXT number the user
 * says picks one of the listed options. Any other command clears the
 * pending question.
 * Failure (PLAN §6 step 10): ma_fahemtesh.mp3 + a hint bubble — never a
 * false claim of success.
 * Success: tam.mp3 — or hader.mp3 when opening an app (the «حاضر» reply).
 *
 * Radar-only registry commands (BUMP / REPORT_* / BLAG_* / NEAREST_* /
 * TRAFFIC / PHARMACY / …) have no meaning in a Voice Access app: they are
 * answered honestly with «ما فهمتش» + a hint that the command belongs to
 * the Radar app, not here. NAV_HERE / NAV_CLOSER are the same.
 *
 * «اظهر كلمة السر»: DELIBERATELY refused — password windows are never
 * read (SoutakService/ScreenReader rule). The user is told so in the
 * feedback bar with Google's own warning (someone nearby could hear it).
 */
internal class ClipPlayer(private val context: Context) {
    private val mainHandler = Handler(Looper.getMainLooper())

    /** Fire-and-forget clip from assets/clips/<name>.mp3 (never blocks). */
    fun play(name: String) {
        mainHandler.post {
            try {
                val afd = context.assets.openFd("clips/$name.mp3")
                val mp = MediaPlayer()
                mp.setDataSource(afd.fileDescriptor, afd.startOffset, afd.length)
                afd.close()
                mp.setOnCompletionListener { it.release() }
                mp.setOnErrorListener { player, _, _ -> player.release(); true }
                mp.prepare()
                mp.start()
            } catch (e: Exception) {
                // Missing/corrupt clip: stay silent rather than crash.
            }
        }
    }
}

/** Arabic number words 1–99 (Egyptian colloquial + a few formal forms). */
internal object ArabicNumbers {
    private val singles = mapOf(
        "صفر" to 0, "واحد" to 1, "اتنين" to 2, "اثنين" to 2,
        "تلاته" to 3, "ثلاثه" to 3, "اربعه" to 4, "خمسه" to 5,
        "سته" to 6, "سبعه" to 7, "تمانيه" to 8, "تسعه" to 9,
        "عشره" to 10, "حداشر" to 11, "احد عشر" to 11, "اتناشر" to 12,
        "اثنا عشر" to 12, "تلتاشر" to 13, "اربعتاشر" to 14,
        "خمستاشر" to 15, "ستاشر" to 16, "سبعتاشر" to 17,
        "تمنتاشر" to 18, "تسعتاشر" to 19
    )
    private val tens = mapOf(
        "عشرين" to 20, "تلاتين" to 30, "اربعين" to 40, "خمسين" to 50,
        "ستين" to 60, "سبعين" to 70, "تمانين" to 80, "تسعين" to 90
    )

    private fun digitsOf(text: String): Int? {
        val western = text.filter { it in '0'..'9' }
        if (western.isNotEmpty() && western.length == text.trim().length) {
            return western.toIntOrNull()
        }
        val eastern = text.map {
            when (it) {
                in '٠'..'٩' -> ('0' + (it - '٠'))
                else -> it
            }
        }.joinToString("")
        val d = eastern.filter { it in '0'..'9' }
        return if (d.isNotEmpty() && d.length == text.trim().length) d.toIntOrNull() else null
    }

    /** Parse «سبعة»، «سبعة وعشرين»، «واحد وستين»، «اتنين سبعة» (= 27)، «27». */
    fun parse(text: String): Int? {
        val t = PhonemeNormalizer.normalize(text).trim()
        if (t.isEmpty()) return null
        digitsOf(t)?.let { return it }
        singles[t]?.let { return it }
        tens[t]?.let { return it }
        // Compound «X و Y» (either order: سبعة وعشرين / واحد وستين).
        val parts = t.split("و").map { it.trim() }.filter { it.isNotEmpty() }
        if (parts.size == 2) {
            val a = singles[parts[0]] ?: tens[parts[0]]
            val b = singles[parts[1]] ?: tens[parts[1]]
            if (a != null && b != null) {
                val sum = a + b
                if (sum in 1..99) return sum
            }
        }
        // Digit-by-digit «اتنين سبعة» = 27 (PLAN §9.4).
        val words = t.split(" ").map { it.trim() }.filter { it.isNotEmpty() }
        if (words.size == 2) {
            val a = singles[words[0]]
            val b = singles[words[1]]
            if (a != null && b != null && a in 1..9 && b in 0..9) return a * 10 + b
        }
        return null
    }

    /** Parse a spoken phone number digit-by-digit («خمسة تلاتة صفر …»). */
    fun parseDigitSequence(text: String): String? {
        val t = PhonemeNormalizer.normalize(text).trim()
        if (t.isEmpty()) return null
        val digits = t.filter { it in '0'..'9' }
        if (digits.isNotEmpty()) return digits
        val eastern = t.map {
            when (it) {
                in '٠'..'٩' -> ('0' + (it - '٠'))
                else -> it
            }
        }.joinToString("").filter { it in '0'..'9' }
        if (eastern.isNotEmpty()) return eastern
        val words = t.split(" ").map { it.trim() }.filter { it.isNotEmpty() }
        if (words.isEmpty()) return null
        val sb = StringBuilder()
        for (w in words) {
            val d = singles[w] ?: return null
            if (d !in 0..9) return null
            sb.append(d)
        }
        return sb.toString().takeIf { it.length >= 3 }
    }
}

class CommandRouter(
    private val service: SoutakService,
    /** Learned entry lookup by normalized phoneme form, wired by
     *  integration to TaughtStore.findLearned. Null = no taught entries
     *  (the matcher still works on the static registry alone). */
    private val learnedLookup: ((String) -> LearnedEntry?)? = null,
) {
    private val clipPlayer = ClipPlayer(service)
    private val dispatcher get() = service.dispatcher
    private val screenReader get() = service.screenReader
    private val overlays get() = service.overlays

    data class PendingOption(val label: String, val action: ServiceAction)

    private var pendingOptions: List<PendingOption>? = null

    fun clearPending() {
        pendingOptions = null
        pendingPhoneCandidates = null
    }

    // ---------- small helpers ----------

    private fun exec(action: ServiceAction, clip: String = "tam"): Boolean {
        val ok = service.dispatch(action)
        if (ok) {
            clipPlayer.play(clip)
            clearPending()
        } else {
            notUnderstood("الأمر ده متنفذش — الشاشة اتغيرت أو العنصر اختفى")
        }
        return ok
    }

    private fun execSilent(action: ServiceAction): Boolean {
        val ok = service.dispatch(action)
        if (ok) clearPending()
        return ok
    }

    private fun notUnderstood(hint: String): Boolean {
        clipPlayer.play("ma_fahemtesh")
        service.showFeedback("ما فهمتش")
        service.showHint(hint)
        return false
    }

    private fun askWhich(options: List<PendingOption>): Boolean {
        pendingOptions = options
        clipPlayer.play("ayy_wahed")
        val list = options.mapIndexed { i, o -> "${i + 1}: ${o.label}" }.joinToString("، ")
        service.showFeedback("أي واحد؟")
        service.showHint(list)
        return true
    }

    private fun remainderAfter(text: String, matchedForm: String): String {
        val norm = PhonemeNormalizer.normalize(text)
        val form = PhonemeNormalizer.normalize(matchedForm)
        if (form.isEmpty()) return norm
        val idx = norm.indexOf(form)
        if (idx < 0) return norm
        return norm.substring(idx + form.length).trim()
    }

    private fun numberFromMatch(match: RegistryMatcher.MatchResult, text: String): Int? {
        val numId = Regex("^NUM_(\\d+)$").find(match.command)?.groupValues?.get(1)?.toIntOrNull()
        if (numId != null) return numId
        // Number may be the remainder («اضغط سبعة») or the whole text.
        return ArabicNumbers.parse(remainderAfter(text, match.matchedForm))
            ?: ArabicNumbers.parse(text)
    }

    private fun directionIn(text: String): Direction? {
        val t = PhonemeNormalizer.normalize(text)
        return when {
            t.contains("فوق") -> Direction.UP
            t.contains("تحت") -> Direction.DOWN
            t.contains("يمين") -> Direction.RIGHT
            t.contains("شمال") -> Direction.LEFT
            t.contains("لقدام") -> Direction.FORWARD
            t.contains("لورا") -> Direction.BACK
            else -> null
        }
    }

    /** Click/long-click by number, or by label if the remainder is a name. */
    private fun clickByRemainder(text: String, matchedForm: String, longClick: Boolean): Boolean {
        val rest = remainderAfter(text, matchedForm)
        val n = ArabicNumbers.parse(rest)
        if (n != null) {
            return exec(if (longClick) ServiceAction.LongClickNumber(n) else ServiceAction.ClickNumber(n))
        }
        if (rest.isNotEmpty()) {
            val hits = screenReader.findByLabelAll(rest)
            return when {
                hits.isEmpty() -> notUnderstood("مش لاقي حاجة بالاسم ده على الشاشة")
                hits.size == 1 -> exec(
                    if (longClick) ServiceAction.LongClickLabel(rest) else ServiceAction.ClickLabel(rest)
                )
                else -> askWhich(hits.map {
                    PendingOption(
                        it.label(),
                        if (longClick) ServiceAction.LongClickNumber(it.number)
                        else ServiceAction.ClickNumber(it.number)
                    )
                })
            }
        }
        return notUnderstood("قول الرقم أو الاسم — مثال: اضغط 7")
    }

    // ---------- app opening ----------

    /**
     * A learned entry's package name — but ONLY for real apps. TaughtStore
     * also stores the wake word ("WAKE_BATAL") and enrolled numbers
     * ("NUMBER:<n>") in the same table; those are never apps to open.
     */
    private fun appPackageOf(entry: LearnedEntry?): String? {
        if (entry == null) return null
        if (entry.packageName == TaughtStore.WAKE_COMMAND) return null
        if (entry.packageName.startsWith(TaughtStore.NUMBER_COMMAND_PREFIX)) return null
        return entry.packageName
    }

    private fun openAppFlow(name: String): Boolean {
        val q = PhonemeNormalizer.normalize(name).trim()
        if (q.isEmpty()) return notUnderstood("قول اسم البرنامج — مثال: افتح الكاميرا")
        // (a) Learned entries FIRST — but only REAL apps: a learned wake
        // word or enrolled number is never an app to open.
        val taughtPkg = appPackageOf(learnedLookup?.invoke(q))
        if (taughtPkg != null) {
            service.showFeedback("فتحت $name")
            return exec(ServiceAction.OpenApp(taughtPkg), clip = "hader")
        }
        // (b) Built-ins.
        when (q) {
            "كاميرا", "الكاميرا" -> {
                service.showFeedback("فتحت الكاميرا")
                return exec(ServiceAction.OpenCamera, clip = "hader")
            }
            "متجر", "المتجر", "متجر جوجل بلاي", "جوجل بلاي" -> {
                service.showFeedback("فتحت المتجر")
                return exec(ServiceAction.OpenStore, clip = "hader")
            }
            "اعدادات", "الإعدادات" -> {
                service.showFeedback("فتحت الإعدادات")
                return exec(ServiceAction.OpenSystemSettings, clip = "hader")
            }
            "ملاحظات", "النوت", "نوت" -> {
                service.showFeedback("فتحت الملاحظات")
                return exec(ServiceAction.OpenNotes, clip = "hader")
            }
        }
        // (c) PackageManager label lookup.
        return when (val r = dispatcher.launchAppByLabel(q)) {
            is ActionDispatcher.LaunchResult.Single -> {
                service.showFeedback("فتحت ${r.label}")
                exec(ServiceAction.OpenApp(r.packageName), clip = "hader")
            }
            is ActionDispatcher.LaunchResult.Multiple -> askWhich(
                r.options.map { PendingOption(it.label, ServiceAction.OpenApp(it.packageName)) }
            )
            is ActionDispatcher.LaunchResult.None ->
                notUnderstood("مش لاقي برنامج بالاسم ده — علّمه من «علّم برنامج جديد»")
        }
    }

    // ---------- main entry ----------

    /**
     * Route one registry match. [rawNormalized] is the full normalized
     * heard text (needed for arguments: numbers, names, directions).
     * Returns true if something was executed or a question was asked.
     */
    fun route(match: RegistryMatcher.MatchResult, rawNormalized: String): Boolean {
        val text = PhonemeNormalizer.normalize(rawNormalized.ifBlank { match.matchedForm })

        // 1a. A pending phone-number question: a number picks the candidate.
        pendingPhoneCandidates?.let { cands ->
            val n = numberFromMatch(match, text) ?: ArabicNumbers.parse(text)
            pendingPhoneCandidates = null
            pendingOptions = null
            if (n != null && n in 1..cands.size) {
                val ok = dispatcher.copyPhoneCandidate(cands[n - 1])
                if (ok) {
                    clipPlayer.play("tam")
                    service.showFeedback("نسخت رقم التليفون")
                    return true
                }
                return notUnderstood("مقدرتش أنسخ الرقم ده")
            }
            // Not a number: fall through and route the new command.
        }

        // 1b. A pending «أي واحد؟» question: a number picks an option.
        pendingOptions?.let { opts ->
            val n = numberFromMatch(match, text) ?: ArabicNumbers.parse(text)
            if (n != null && n in 1..opts.size) {
                val chosen = opts[n - 1]
                pendingOptions = null
                return exec(chosen.action)
            }
            // Not a number: fall through and route the new command.
            pendingOptions = null
        }

        // 2. Wake words are the ListeningService's job, not the router's.
        if (match.command.startsWith("WAKE_")) return false

        // 2b. Learned entries: the matcher returns the learned LABEL as the
        // command, so resolve the matched form back to its entry to know
        // what it really is — a taught app, the wake word, or an enrolled
        // number. (In practice this fires only for learned matches: the
        // matcher consults learned entries first, so a static match never
        // carries a learned form.)
        learnedLookup?.invoke(match.matchedForm)?.let { entry ->
            return when {
                entry.packageName == TaughtStore.WAKE_COMMAND -> false
                entry.packageName.startsWith(TaughtStore.NUMBER_COMMAND_PREFIX) -> {
                    val n = entry.packageName
                        .removePrefix(TaughtStore.NUMBER_COMMAND_PREFIX).toIntOrNull()
                        ?: return notUnderstood("مش سامع الرقم كويس")
                    if (text.contains("مطول")) exec(ServiceAction.LongClickNumber(n))
                    else exec(ServiceAction.ClickNumber(n))
                }
                else -> {
                    service.showFeedback("فتحت ${entry.label}")
                    exec(ServiceAction.OpenApp(entry.packageName), clip = "hader")
                }
            }
        }

        // 3. Numbers: bare number → click; with a verb → click/long-click.
        if (match.command.startsWith("NUM_")) {
            val n = numberFromMatch(match, text) ?: return notUnderstood("مش سامع الرقم كويس")
            val t = text
            return if (t.contains("مطول")) {
                exec(ServiceAction.LongClickNumber(n))
            } else {
                exec(ServiceAction.ClickNumber(n))
            }
        }

        // 4. Registry command IDs (build/registry.json `command` field).
        when (match.command) {
            "NAV_UP" -> return exec(ServiceAction.Scroll(Direction.UP))
            "NAV_DOWN" -> return exec(ServiceAction.Scroll(Direction.DOWN))
            "NAV_FORWARD" -> return exec(ServiceAction.Swipe(Direction.FORWARD))
            "NAV_BACK" -> return exec(ServiceAction.Global(AccessibilityService.GLOBAL_ACTION_BACK))
            "OPEN_CAMERA", "CAMERA" -> {
                service.showFeedback("فتحت الكاميرا")
                return exec(ServiceAction.OpenCamera, clip = "hader")
            }
            "OPEN_STORE" -> {
                service.showFeedback("فتحت المتجر")
                return exec(ServiceAction.OpenStore, clip = "hader")
            }
            "OPEN_NOTES" -> {
                service.showFeedback("فتحت الملاحظات")
                return exec(ServiceAction.OpenNotes, clip = "hader")
            }
            "OPEN_HOME_MENU" -> return exec(ServiceAction.OpenAppDrawer)
            "HOME" -> return exec(ServiceAction.Global(AccessibilityService.GLOBAL_ACTION_HOME))
            // Radar-only commands: honest refusal, not a fake execution.
            "BUMP", "BUMP_INDUSTRIAL", "REPORT_BUMP", "REPORT_CAMERA",
            "REPORT_TRAFFIC", "REPORT_BROKEN", "REPORT_BAD_ROAD", "REPORT_BAD_ROAD2",
            "BLAG", "BLAG_BUMP", "BLAG_CAMERA", "BLAG_TRAFFIC", "BLAG_BAD_ROAD",
            "TRAFFIC", "PHARMACY", "CAFE", "MOSQUE", "GAS", "NEAREST", "NEAREST_ATM",
            "NEAREST_HOSPITAL", "NEAREST_PHARMACY", "NEAREST_MOSQUE", "NEAREST_GAS",
            "WHERE", "WHERE_IS_MY_CAR", "NAV_HERE", "NAV_CLOSER" ->
                return notUnderstood("الأمر ده من أوامر الرادار — مش موجود في الوصول الصوتي")
        }

        // 5. Fixed Voice Access phrases (Arabic scan, longest first).
        if (routeByArabicPhrase(text)) return true

        // 6. Bare app name fallback (verbs not required): try opening it.
        val form = PhonemeNormalizer.normalize(match.matchedForm)
        if (form.isNotEmpty()) {
            val asApp = dispatcher.launchAppByLabel(form)
            if (asApp is ActionDispatcher.LaunchResult.Single) {
                service.showFeedback("فتحت ${asApp.label}")
                return exec(ServiceAction.OpenApp(asApp.packageName), clip = "hader")
            }
            if (asApp is ActionDispatcher.LaunchResult.Multiple) {
                return askWhich(
                    asApp.options.map { PendingOption(it.label, ServiceAction.OpenApp(it.packageName)) }
                )
            }
        }
        return notUnderstood("جرّب تقول «اضغط 7» أو «افتح الكاميرا» أو «ارجع»")
    }

    // ---------- fixed-phrase table ----------

    private val phraseTable: List<Pair<String, (String) -> Boolean>> by lazy {
        val raw: List<Pair<String, (String) -> Boolean>> = listOf(
            // Numbers / labels / grid (longest first).
            "اظهر الارقام" to { exec(ServiceAction.ShowNumbers) },
            "اخفي الارقام" to { exec(ServiceAction.HideNumbers) },
            "اظهر التسميات" to { exec(ServiceAction.ShowLabels) },
            "اخفي التسميات" to { exec(ServiceAction.HideLabels) },
            "اظهر الشبكه" to { exec(ServiceAction.ShowGrid) },
            "اخفي الشبكه" to { exec(ServiceAction.HideGrid) },
            "مربعات اكتر" to { exec(ServiceAction.GridMore) },
            "مربعات اقل" to { exec(ServiceAction.GridFewer) },
            "ايه رقم" to { t ->
                val n = ArabicNumbers.parse(t.substringAfter("ايه رقم").trim())
                    ?: ArabicNumbers.parse(t)
                if (n != null) execSilent(ServiceAction.DescribeNumber(n)) else notUnderstood("قول الرقم — مثال: إيه رقم 7؟")
            },
            "اوامر" to { t ->
                val n = ArabicNumbers.parse(t.substringAfter("اوامر").trim())
                    ?: ArabicNumbers.parse(t)
                if (n != null) execSilent(ServiceAction.CommandsFor(n)) else execSilent(ServiceAction.OpenCommands)
            },
            // Click / long-click.
            "اضغط مطولا" to { t -> clickByRemainder(t, "اضغط مطولا", longClick = true) },
            "اضغط" to { t -> clickByRemainder(t, "اضغط", longClick = false) },
            // Scroll / swipe.
            "مرر للاخر فوق" to { exec(ServiceAction.Scroll(Direction.UP, toEnd = true)) },
            "مرر للاخر تحت" to { exec(ServiceAction.Scroll(Direction.DOWN, toEnd = true)) },
            "مرر فوق" to { t -> scrollWithNode(t, Direction.UP) },
            "مرر تحت" to { t -> scrollWithNode(t, Direction.DOWN) },
            "مرر يمين" to { t -> scrollWithNode(t, Direction.RIGHT) },
            "مرر شمال" to { t -> scrollWithNode(t, Direction.LEFT) },
            "اسحب لقدام" to { exec(ServiceAction.Swipe(Direction.FORWARD)) },
            "اسحب لورا" to { exec(ServiceAction.Swipe(Direction.BACK)) },
            "اسحب من الحافه" to { t ->
                val d = directionIn(t) ?: Direction.UP
                exec(ServiceAction.Swipe(d, fromEdge = true))
            },
            // Pinch.
            "قرب" to { exec(ServiceAction.Pinch(zoomIn = true)) },
            "بعد" to { exec(ServiceAction.Pinch(zoomIn = false)) },
            // Navigation / system.
            "ارجع" to { exec(ServiceAction.Global(AccessibilityService.GLOBAL_ACTION_BACK)) },
            "الرئيسيه" to { exec(ServiceAction.Global(AccessibilityService.GLOBAL_ACTION_HOME)) },
            "الاشعارات" to { exec(ServiceAction.Global(AccessibilityService.GLOBAL_ACTION_NOTIFICATIONS)) },
            "الاعدادات السريعه" to { exec(ServiceAction.Global(AccessibilityService.GLOBAL_ACTION_QUICK_SETTINGS)) },
            "التطبيقات الاخيره" to { exec(ServiceAction.Global(AccessibilityService.GLOBAL_ACTION_RECENTS)) },
            "التطبيق اللي قبله" to { exec(ServiceAction.Global(AccessibilityService.GLOBAL_ACTION_RECENTS)) },
            "اقفل الشاشه" to { exec(ServiceAction.Global(AccessibilityService.GLOBAL_ACTION_LOCK_SCREEN)) },
            "اطفي الجهاز" to { exec(ServiceAction.Global(AccessibilityService.GLOBAL_ACTION_POWER_DIALOG)) },
            "خد لقطه شاشه" to { exec(ServiceAction.Global(AccessibilityService.GLOBAL_ACTION_TAKE_SCREENSHOT)) },
            "افتح الشاشه" to { exec(ServiceAction.UnlockScreen) },
            "وقف الاستماع" to { execSilent(ServiceAction.StopListening) },
            "تاني" to { execSilent(ServiceAction.RepeatLast) },
            "الغاء" to { execSilent(ServiceAction.Cancel) },
            // Check / switch / slider / notification.
            "شيل العلامه" to { t -> checkByRemainder(t, "شيل العلامه", checked = false) },
            "علم" to { t -> checkByRemainder(t, "علم", checked = true) },
            "شغل البلوتوث" to { exec(ServiceAction.ToggleBluetooth(true)) },
            "اطفي البلوتوث" to { exec(ServiceAction.ToggleBluetooth(false)) },
            "شغل الواي فاي" to {
                val ok = service.dispatch(ServiceAction.ToggleWifi(true))
                if (!ok) {
                    service.showFeedback("الواي فاي بيتشغّل من لوحة النظام بس")
                    service.showHint("الأندرويد بيمنع البرامج تشغّل الواي فاي — اللوحة اتفتحت")
                }
                ok
            },
            "اطفي الواي فاي" to {
                val ok = service.dispatch(ServiceAction.ToggleWifi(false))
                if (!ok) {
                    service.showFeedback("الواي فاي بيتطفي من لوحة النظام بس")
                    service.showHint("الأندرويد بيمنع البرامج تطفي الواي فاي — اللوحة اتفتحت")
                }
                ok
            },
            "شغل" to { t -> switchByRemainder(t) },
            "اطفي" to { t -> switchByRemainder(t) },
            "زود" to { t -> sliderByRemainder(t, up = true) },
            "قلل" to { t -> sliderByRemainder(t, up = false) },
            "وسع الاشعار" to {
                val ok = dispatcher.expandFirstNotification()
                if (ok) {
                    clipPlayer.play("tam")
                    true
                } else notUnderstood("مفيش إشعار يتوسّع على الشاشة دي")
            },
            "صغر الاشعار" to {
                val ok = dispatcher.collapseFirstNotification()
                if (ok) {
                    clipPlayer.play("tam")
                    true
                } else notUnderstood("مفيش إشعار مفتوح يتصغّر")
            },
            "امسح" to { t -> dismissOrDelete(t) },
            // Volume / media.
            "علي الصوت" to { exec(ServiceAction.VolumeUp) },
            "وطي الصوت" to { exec(ServiceAction.VolumeDown) },
            "اكتم الصوت" to { exec(ServiceAction.Mute) },
            "شغل الصوت" to { exec(ServiceAction.Unmute) },
            "وقف" to { exec(ServiceAction.MediaPlayPause) },
            // Calls.
            "رد علي المكالمه" to { exec(ServiceAction.AnswerCall) },
            "اتصل" to { t ->
                val rest = remainderAfter(t, "اتصل")
                    .removePrefix("ب").trim()
                val digits = ArabicNumbers.parseDigitSequence(rest)
                if (digits != null) exec(ServiceAction.Dial(digits))
                else notUnderstood("قول الرقم رقم رقم — مثال: اتصل بخمسة تلاتة صفر")
            },
            "انسخ رقم التليفون" to { copyPhoneNumber() },
            // Text editing (fixed commands, PLAN §10.4).
            "ابدأ الكتابه" to { exec(ServiceAction.StartDictation) },
            "وقف الكتابه" to { exec(ServiceAction.StopDictation) },
            "تراجع" to { exec(ServiceAction.Undo) },
            "اعاده" to { exec(ServiceAction.Redo) },
            "امسح الكل" to { exec(ServiceAction.DeleteAll) },
            "امسح المحدد" to { exec(ServiceAction.DeleteSelection) },
            "امسح لحد الاول" to { exec(ServiceAction.SelectToStart) },
            "امسح لحد الاخر" to { exec(ServiceAction.SelectToEnd) },
            "حدد الكل" to { exec(ServiceAction.SelectAll) },
            "الغاء التحديد" to { exec(ServiceAction.ClearSelection) },
            "حدد للاول" to { exec(ServiceAction.SelectToStart) },
            "حدد للاخر" to { exec(ServiceAction.SelectToEnd) },
            "روح للاول" to { exec(ServiceAction.MoveCursorStart) },
            "روح للاخر" to { exec(ServiceAction.MoveCursorEnd) },
            "قص" to { exec(ServiceAction.Cut) },
            "انسخ" to { exec(ServiceAction.Copy) },
            "الصق" to { exec(ServiceAction.Paste) },
            "اظهر الكيبورد" to { exec(ServiceAction.ShowKeyboard) },
            "اخفي الكيبورد" to { exec(ServiceAction.HideKeyboard) },
            // Punctuation (inserts into the focused field).
            "فاصله منقوطه" to { t -> insertPunctuation(t, "؛") },
            "فاصله" to { t -> insertPunctuation(t, "،") },
            "نقطتين" to { t -> insertPunctuation(t, ":") },
            "نقطه" to { t -> insertPunctuation(t, ".") },
            "علامه تعجب" to { t -> insertPunctuation(t, "!") },
            "علامه استفهام" to { t -> insertPunctuation(t, "?") },
            "علامه تنصيص" to { t -> insertPunctuation(t, "\"") },
            "سطر جديد" to { t -> insertPunctuation(t, "\n") },
            // Magnification.
            "ابدا التكبير" to { exec(ServiceAction.MagnifyStart) },
            "وقف التكبير" to { exec(ServiceAction.MagnifyStop) },
            "كبر" to { exec(ServiceAction.MagnifyIn) },
            "صغر" to { exec(ServiceAction.MagnifyOut) },
            // Help / settings.
            "اظهر كل الاوامر" to { execSilent(ServiceAction.OpenCommands) },
            "اقول ايه" to { execSilent(ServiceAction.OpenCommands) },
            "افتح الشرح" to { execSilent(ServiceAction.OpenTutorial) },
            "اعدادات البرنامج" to { execSilent(ServiceAction.OpenSettings) },
            // Password: deliberate refusal (see class doc).
            "اظهر كلمه السر" to {
                service.showFeedback("كلمة السر مش بتتقرأ بصوتك")
                service.showHint("لو حد حواليك ممكن يسمع كلمة السر — اكتبها بنفسك")
                true
            },
            // App opening (must come after the more specific «افتح …» IDs).
            "افتح التطبيقات" to { exec(ServiceAction.OpenAppDrawer) },
            "افتح" to { t -> openAppFlow(remainderAfter(t, "افتح")) },
        )
        // Longest phrase first, then normalize both sides once.
        raw.sortedByDescending { it.first.length }
            .map { (phrase, fn) -> PhonemeNormalizer.normalize(phrase) to fn }
    }

    private fun routeByArabicPhrase(text: String): Boolean {
        for ((phrase, fn) in phraseTable) {
            if (text.contains(phrase)) return fn(text)
        }
        return false
    }

    private fun scrollWithNode(text: String, direction: Direction): Boolean {
        val n = ArabicNumbers.parse(text)
        return exec(ServiceAction.Scroll(direction, nodeNumber = n))
    }

    private fun checkByRemainder(text: String, verb: String, checked: Boolean): Boolean {
        val rest = remainderAfter(text, verb)
        if (rest.isEmpty()) return notUnderstood("قول اسم الحاجة — مثال: علّم المربع ده")
        val ok = dispatcher.setCheckedByLabel(rest, checked)
        return if (ok) {
            clipPlayer.play("tam")
            true
        } else notUnderstood("مش لاقي صندوق بالاسم ده على الشاشة")
    }

    /** «شغّل [اسم]» / «اطفي [اسم]» — a switch on screen, else media. */
    private fun switchByRemainder(text: String): Boolean {
        val on = text.contains("شغل")
        val rest = remainderAfter(text, if (on) "شغل" else "اطفي")
        if (rest.isEmpty()) return exec(ServiceAction.MediaPlayPause)
        val ok = dispatcher.setCheckedByLabel(rest, on)
        return if (ok) {
            clipPlayer.play("tam")
            true
        } else notUnderstood("مش لاقي مفتاح بالاسم ده على الشاشة")
    }

    private fun sliderByRemainder(text: String, up: Boolean): Boolean {
        val n = ArabicNumbers.parse(text)
        if (n == null) return notUnderstood("قول رقم الشريط — مثال: زوّد 5")
        val ok = dispatcher.adjustSlider(n, up)
        return if (ok) {
            clipPlayer.play("tam")
            true
        } else notUnderstood("الرقم ده مش شريط تمرير")
    }

    /** «امسح [رقم]» (dismiss a notification) vs bare «امسح» (delete text). */
    private fun dismissOrDelete(text: String): Boolean {
        val n = ArabicNumbers.parse(text)
        if (n != null) {
            val ok = dispatcher.dismissNode(n)
            return if (ok) {
                clipPlayer.play("tam")
                true
            } else notUnderstood("مش لاقي إشعار بالرقم ده")
        }
        val ok = dispatcher.deleteOrBackspace()
        return if (ok) {
            clipPlayer.play("tam")
            true
        } else notUnderstood("مفيش نص ممسوح — افتح خانة كتابة الأول")
    }

    private fun copyPhoneNumber(): Boolean {
        val ok = dispatcher.copyPhoneNumber()
        if (ok) {
            clipPlayer.play("tam")
            service.showFeedback("نسخت رقم التليفون")
            return true
        }
        val cands = dispatcher.lastPhoneCandidates
        if (cands.size > 1) {
            // The number-pick is intercepted in route() step 1a via
            // pendingPhoneCandidates; the PendingOption actions here are
            // placeholders and are never executed directly.
            pendingPhoneCandidates = cands
            return askWhich(
                cands.map { PendingOption(it, ServiceAction.CopyPhoneNumber) }
            )
        }
        return notUnderstood("مفيش رقم تليفون ظاهر على الشاشة دي")
    }

    private var pendingPhoneCandidates: List<String>? = null

    private fun insertPunctuation(text: String, mark: String): Boolean {
        val ok = service.dispatch(ServiceAction.InsertText(mark))
        return if (ok) {
            clipPlayer.play("tam")
            true
        } else notUnderstood("مفيش خانة كتابة مفتوحة")
    }
}
