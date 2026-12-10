package com.ousha.voiceaccess.ui

import android.Manifest
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import android.view.ViewGroup
import android.widget.Button
import android.widget.LinearLayout
import android.widget.RadioButton
import android.widget.RadioGroup
import android.widget.TextView
import android.widget.Toast
import androidx.activity.OnBackPressedCallback
import androidx.appcompat.app.AppCompatActivity
import androidx.core.content.ContextCompat
import com.ousha.voiceaccess.R
import com.ousha.voiceaccess.data.SoutakPrefs
import com.ousha.voiceaccess.data.TaughtStore
import com.ousha.voiceaccess.ui.UiKit.addBody
import com.ousha.voiceaccess.ui.UiKit.addButton
import com.ousha.voiceaccess.ui.UiKit.addNote
import com.ousha.voiceaccess.ui.UiKit.addPill
import com.ousha.voiceaccess.ui.UiKit.addSection
import com.ousha.voiceaccess.ui.UiKit.addSwitchRow
import com.ousha.voiceaccess.ui.UiKit.addTitle
import com.ousha.voiceaccess.ui.UiKit.dp
import com.ousha.voiceaccess.ui.UiKit.screenRoot

/**
 * معالج الإعداد — PLAN §5.1 (9 خطوات) + خطوتي تسجيل (قرارات §15.2).
 *
 * الترتيب: 1 تثبيت ← 2 اختصار الوصول ← 3 ميكروفون ← 4 إشعارات ←
 * 5 وضع الاستماع ← 6 مكالمات ← 7 النموذج موجود ← 8 كلمة التنبيه «يا بطل» ×3 ←
 * 9 الأرقام ← 10 الشرح (8 دروس) ← 11 جاهز.
 *
 * التسجيل على الجهاز فقط: الصوت بيتحوّل لأصوات (phonemes) عبر
 * MisbarEngine.transcribeOnce ويتطبّع، وبيتحفظ الصيغ بس — لا ملف صوتي
 * بيتكتب ولا صوت بيطلع من التليفون.
 * ممكن تتخطّى خطوتي التسجيل وتكمّلهم بعدين من الإعدادات
 * («إعادة تسجيل كلمة التنبيه والأرقام» بتفتح المعالج على الخطوة دي).
 */
class SetupWizardActivity : AppCompatActivity() {

    private var step = STEP_INSTALL
    private var timeoutAfterNoSpeech = false

    // حالة تسجيل كلمة التنبيه: 3 صيغ (واحدة لكل تسجيل بطيء).
    private val wakeForms = arrayOfNulls<String>(3)

    // حالة تسجيل الأرقام: رقم ← صيغته.
    private val numberForms = mutableMapOf<Int, String>()

    /**
     * آلة حالة التسجيل الواحدة (v1.0.1): خانة واحدة شغّالة في كل مرة،
     * للتنبيه والأرقام معًا — خانات التنبيه 0..2، وخانات الأرقام
     * NUMBER_SLOT_BASE + الرقم. شوف EnrollmentSession: الـ finish
     * بتصفّر الخانة أولًا دايمًا، ونتيجة التحويل المتأخرة بتتجاهل
     * لو مبقتش نفس الـ recorder — فمستحيل الخانة تعلق تاني.
     */
    private val enrollment = EnrollmentSession<VoiceSampleRecorder>(
        transcribe = { rec, cb -> VoiceTranscriber.stopAndTranscribe(rec, cb) },
        discard = { it.release() },
        onResult = { slot, form ->
            if (slot < NUMBER_SLOT_BASE) {
                if (form != null) {
                    wakeForms[slot] = form
                } else {
                    Toast.makeText(this, "ما سمعتش حاجة واضحة — جرّب تاني ببطء", Toast.LENGTH_LONG).show()
                }
            } else {
                val number = slot - NUMBER_SLOT_BASE
                if (form != null) {
                    numberForms[number] = form
                } else {
                    Toast.makeText(this, "ما سمعتش حاجة واضحة — جرّب تاني", Toast.LENGTH_LONG).show()
                }
            }
            render()
        },
    )
    private val handler = Handler(Looper.getMainLooper())

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        step = savedInstanceState?.getInt(KEY_STEP)
            ?: intent.getIntExtra(EXTRA_START_STEP, STEP_INSTALL)
        onBackPressedDispatcher.addCallback(this, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                // v1.0.1: الرجوع بيوقف أي تسجيل شغّال ويصفّر الحالة —
                // تسجيل معلّق مينفعش يفضل عالق ويسدّ الخطوة اللي بعدها.
                enrollment.cancelAll()
                if (step > STEP_INSTALL) {
                    step--
                    render()
                } else {
                    finish()
                }
            }
        })
        render()
    }

    override fun onSaveInstanceState(outState: Bundle) {
        super.onSaveInstanceState(outState)
        outState.putInt(KEY_STEP, step)
    }

    override fun onDestroy() {
        enrollment.cancelAll()
        super.onDestroy()
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        render()
    }

    // ---------- الرسم ----------

    private fun render() {
        val (scroll, column) = screenRoot(this)
        setContentView(scroll)
        column.addTitle(this, STEP_TITLES[step])
        // v1.0.1: حبّة تقدّم بارزة فوق كل خطوة — مكانك واضح على طول.
        column.addPill(this, "خطوة ${step + 1} من $TOTAL_STEPS")
        when (step) {
            STEP_INSTALL -> stepInstall(column)
            STEP_ACCESSIBILITY -> stepAccessibility(column)
            STEP_MIC -> stepMic(column)
            STEP_NOTIFICATIONS -> stepNotifications(column)
            STEP_LISTENING_MODE -> stepListeningMode(column)
            STEP_CALLS -> stepCalls(column)
            STEP_MODEL -> stepModel(column)
            STEP_WAKE -> stepWake(column)
            STEP_NUMBERS -> stepNumbers(column)
            STEP_TUTORIAL -> stepTutorial(column)
            STEP_READY -> stepReady(column)
        }
        addFooter(column)
    }

    private fun addFooter(column: LinearLayout) {
        val row = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            setPadding(0, dp(20), 0, 0)
        }
        if (step > STEP_INSTALL) {
            row.addView(Button(this).apply {
                text = "رجوع"
                UiKit.styleSecondaryButton(this@SetupWizardActivity, this)
                layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f).apply {
                    marginEnd = dp(8)
                }
                // v1.0.1: الرجوع بيوقف أي تسجيل شغّال ويصفّر الحالة.
                setOnClickListener { enrollment.cancelAll(); step--; render() }
            })
        }
        // v1.0.1: «تخطَّ ومتابعة» كانت ملزوقة في زر واحد تقرا غلط —
        // بقت زرين واضحين بمسافة بينهم: «تخطَّ» ثانوي و«متابعة» ذهبي،
        // والاتنين بيعملوا نفس الفعل (تخطّي ومتابعة).
        val skipStep = (step == STEP_WAKE || step == STEP_NUMBERS) &&
            !(step == STEP_WAKE && wakeForms.all { it != null })
        if (skipStep) {
            row.addView(Button(this).apply {
                text = "تخطَّ"
                UiKit.styleSecondaryButton(this@SetupWizardActivity, this)
                layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f).apply {
                    marginEnd = dp(8)
                }
                setOnClickListener { onNext() }
            })
            row.addView(Button(this).apply {
                text = "متابعة"
                UiKit.stylePrimaryButton(this@SetupWizardActivity, this)
                layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
                setOnClickListener { onNext() }
            })
        } else {
            val nextLabel = when (step) {
                STEP_WAKE -> "حفظ ومتابعة"
                STEP_READY -> "ابدأ"
                else -> "التالي"
            }
            row.addView(Button(this).apply {
                text = nextLabel
                UiKit.stylePrimaryButton(this@SetupWizardActivity, this)
                layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
                setOnClickListener { onNext() }
            })
        }
        column.addView(row)
    }

    private fun onNext() {
        // v1.0.1: التخطّي/المتابعة بيوقف أي تسجيل شغّال ويصفّر الحالة —
        // تسجيل معلّق مينفعش يفضل عالق ويسدّ الخطوة اللي بعدها.
        enrollment.cancelAll()
        when (step) {
            STEP_LISTENING_MODE -> SoutakPrefs.shared(this).edit()
                .putBoolean(SoutakPrefs.KEY_TIMEOUT_NO_SPEECH, timeoutAfterNoSpeech).apply()
            STEP_WAKE -> saveWakeWord()
            STEP_NUMBERS -> saveNumbers()
            STEP_READY -> {
                SoutakPrefs.shared(this).edit()
                    .putBoolean(SoutakPrefs.KEY_SETUP_COMPLETED, true).apply()
                startActivity(Intent(this, SettingsActivity::class.java))
                finish()
                return
            }
        }
        if (step < STEP_READY) {
            step++
            render()
        }
    }

    // ---------- الخطوات ----------

    private fun stepInstall(column: LinearLayout) {
        column.addBody(this, "أهلًا بيك في «صوتك كفايه» — تحكم صوتي عربي كامل في التليفون، أوفلاين بالكامل.")
        column.addBody(this, "البرنامج اتثبّت من ملف APK — مش من المتجر. باقي الخطوات زي Voice Access بالظبط، بس بالعربي وبمحرك مسبار.")
        column.addNote(this, "مفيش نت مطلوب في أي خطوة — النموذج موجود على تليفونك أصلًا.")
    }

    private fun stepAccessibility(column: LinearLayout) {
        column.addBody(this, "افتح: الإعدادات ← إمكانية الوصول ← «صوتك كفايه» ← شغّل «اختصار صوتك كفايه».")
        column.addBody(this, "الزر العائم هو الافتراضي؛ وممكن يتغير لزر شريط التنقل أو أزرار الصوت أو إيماءة من إعدادات النظام.")
        column.addNote(this, "إزالة الاختصار بتقفل البرنامج خالص.")
        column.addButton(this, "افتح إعدادات الوصول") {
            startActivity(Intent(Settings.ACTION_ACCESSIBILITY_SETTINGS))
        }
    }

    private fun stepMic(column: LinearLayout) {
        val granted = ContextCompat.checkSelfPermission(this, Manifest.permission.RECORD_AUDIO) ==
            PackageManager.PERMISSION_GRANTED
        column.addBody(this, "عشان يسمع أوامرك، البرنامج محتاج الميكروفون. على الشاشة الجاية اختار «أثناء استخدام التطبيق».")
        column.addBody(this, if (granted) "إذن الميكروفون: متاح ✓" else "إذن الميكروفون: لسه مش متاح.")
        column.addButton(this, "اسمح بالميكروفون") {
            requestPermissions(arrayOf(Manifest.permission.RECORD_AUDIO), REQ_MIC)
        }
    }

    private fun stepNotifications(column: LinearLayout) {
        column.addBody(this, "عشان تبدأ وتوقف الاستماع، اسمح للبرنامج يظهر إشعار صامت.")
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            val granted = ContextCompat.checkSelfPermission(
                this, Manifest.permission.POST_NOTIFICATIONS,
            ) == PackageManager.PERMISSION_GRANTED
            column.addBody(this, if (granted) "إذن الإشعارات: متاح ✓" else "إذن الإشعارات: لسه مش متاح.")
            column.addButton(this, "اسمح بالإشعارات") {
                requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), REQ_NOTIF)
            }
        } else {
            column.addBody(this, "إصدار أندرويد ده مش بيطلب إذن إشعارات منفصل — الإشعار هيظهر على طول.")
        }
    }

    private fun stepListeningMode(column: LinearLayout) {
        column.addBody(this, "اختار وضع الاستماع:")
        val group = RadioGroup(this).apply { orientation = RadioGroup.VERTICAL }
        val always = RadioButton(this).apply {
            text = "استمع للأوامر كل ما الشاشة شغالة (مُستحسن)"
            textSize = 17f
            isChecked = !timeoutAfterNoSpeech
        }
        val timeout = RadioButton(this).apply {
            text = "وقف الاستماع بعد 30 ثانية من غير كلام"
            textSize = 17f
            isChecked = timeoutAfterNoSpeech
        }
        group.addView(always)
        group.addView(timeout)
        group.setOnCheckedChangeListener { _, _ ->
            // لا تعتمد على الـ id: الأزرار المنشأة برمجيًا بلا id مميز.
            timeoutAfterNoSpeech = timeout.isChecked
        }
        column.addView(group)
    }

    private fun stepCalls(column: LinearLayout) {
        column.addBody(this, "إعدادات المكالمات:")
        val prefs = SoutakPrefs.shared(this)
        column.addSwitchRow(
            this,
            "التفعيل للمكالمات الواردة",
            "شغّل البرنامج لما تيجي مكالمة",
            prefs.getBoolean(SoutakPrefs.KEY_ACTIVATE_INCOMING_CALLS, true),
        ) { checked ->
            prefs.edit().putBoolean(SoutakPrefs.KEY_ACTIVATE_INCOMING_CALLS, checked).apply()
        }
        column.addSwitchRow(
            this,
            "نشط أثناء المكالمات",
            "خلّي البرنامج شغال أثناء المكالمات",
            prefs.getBoolean(SoutakPrefs.KEY_ACTIVE_DURING_CALLS, false),
        ) { checked ->
            prefs.edit().putBoolean(SoutakPrefs.KEY_ACTIVE_DURING_CALLS, checked).apply()
        }
    }

    private fun stepModel(column: LinearLayout) {
        column.addBody(this, "نموذج السمع موجود على تليفونك — مش محتاج نت.")
        column.addBody(this, "نموذج مسبار العربي (Zipformer v3.1) جوه البرنامج أصلًا — مفيش تحميل ولا تحديث لغوي من النت.")
        column.addNote(this, "لو الشاشة دي ظهرت وانت أوفلاين، ده طبيعي — البرنامج أوفلاين بالكامل.")
    }

    // ---------- كلمة التنبيه «يا بطل» ×3 ----------

    private fun stepWake(column: LinearLayout) {
        column.addBody(this, "سجّل كلمة التنبيه «يا بطل» 3 مرات، ببطء — قولها زي ما هتقولها وانت سايق.")
        column.addNote(this, "البرنامج هيرد عليك بـ «جاهز» لما يسمعها. التسجيل على الجهاز بس — الصوت مش بيتخزن، الصيغ بس اللي بتتحفظ.")
        // v1.0.1: عدّاد التقدّم بطاقة ذهبية بارزة — مش سطر صغير ضايع.
        val done = wakeForms.count { it != null }
        val progressCard = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundResource(R.drawable.bg_card_gold)
            setPadding(dp(16), dp(14), dp(16), dp(14))
            layoutParams = LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT,
            ).apply { setMargins(0, dp(4), 0, dp(16)) }
        }
        progressCard.addView(TextView(this).apply {
            text = "اتسجّل: $done من 3"
            textSize = 24f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            setTextColor(ContextCompat.getColor(this@SetupWizardActivity, R.color.soutak_green_dark))
        })
        progressCard.addView(TextView(this).apply {
            text = when (done) {
                0 -> "لسه مفيش تسجيل — دوس «سجّل» وقول «يا بطل» ببطء"
                3 -> "تمام — التلات تسجيلات جاهزين"
                else -> "كمّل — باقي ${3 - done} ${if (3 - done == 1) "تسجيل" else "تسجيلات"}"
            }
            textSize = 17f
            setTextColor(ContextCompat.getColor(this@SetupWizardActivity, R.color.ink))
        })
        column.addView(progressCard)
        for (slot in 0..2) {
            val row = UiKit.cardRow(this)
            val status = TextView(this).apply {
                // v1.0.1: عنوان محايد — الصيغة الصوتية الخام («يابطلا»)
                // مفتاح داخلي للسجل، مش عنوان يظهر للمستخدم.
                text = if (wakeForms[slot] != null) "✓ تم التسجيل" else "تسجيل ${slot + 1}"
                textSize = 19f
                setTypeface(typeface, android.graphics.Typeface.BOLD)
                setTextColor(ContextCompat.getColor(this@SetupWizardActivity, R.color.ink))
                layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
            }
            val button = Button(this).apply {
                // v1.0.1: أثناء التحويل كل الأزرار معطّلة («بحوّل…») —
                // مفيش ضغطة تفتح تسجيل تاني فوق التحويل الجاري.
                text = when {
                    enrollment.recordingSlot == slot -> "وقف التسجيل"
                    enrollment.isTranscribing -> "بحوّل…"
                    else -> "سجّل"
                }
                isEnabled = !enrollment.isBusy || enrollment.recordingSlot == slot
                UiKit.stylePrimaryButton(this@SetupWizardActivity, this)
                textSize = 17f
                minHeight = dp(48)
                layoutParams = LinearLayout.LayoutParams(dp(128), ViewGroup.LayoutParams.WRAP_CONTENT)
                setOnClickListener { onWakeRecordTap(slot) }
            }
            row.addView(status)
            row.addView(button)
            column.addView(row)
        }
        if (done == 3) {
            column.addNote(this, "تمام — التلات تسجيلات جاهزين. دوس «حفظ ومتابعة».")
        }
    }

    private fun onWakeRecordTap(slot: Int) {
        if (enrollment.recordingSlot == slot) {
            finishWakeRecording(slot)
            return
        }
        if (enrollment.isBusy) {
            Toast.makeText(this, "خلّص التسجيل الحالي الأول", Toast.LENGTH_SHORT).show()
            return
        }
        val started = enrollment.begin(slot) {
            val rec = VoiceSampleRecorder(this)
            if (rec.start()) rec else null
        }
        if (started != EnrollmentSession.BeginResult.STARTED) {
            Toast.makeText(this, "الميكروفون مش متاح — ارجع لخطوة الميكروفون", Toast.LENGTH_LONG).show()
            return
        }
        // render() فورًا: الزر بيقلب «وقف التسجيل» في نفس اللحظة.
        render()
        val generation = enrollment.generation
        handler.postDelayed({
            if (generation == enrollment.generation && enrollment.recordingSlot == slot) {
                finishWakeRecording(slot)
            }
        }, AUTO_STOP_MS)
    }

    private fun finishWakeRecording(slot: Int) {
        if (!enrollment.finish(slot)) return
        Toast.makeText(this, "بحوّل صوتك…", Toast.LENGTH_SHORT).show()
        // render() فورًا: كل الأزرار بتتعطّل («بحوّل…») لحد ما التحويل يخلص.
        render()
    }

    private fun saveWakeWord() {
        val forms = wakeForms.filterNotNull()
        if (forms.isEmpty()) return
        TaughtStore(this).save(WAKE_WORD, TaughtStore.WAKE_COMMAND, forms)
        SoutakPrefs.shared(this).edit()
            .putBoolean(SoutakPrefs.KEY_WAKE_WORD_ENROLLED, true).apply()
        Toast.makeText(this, "اتحفظت كلمة «يا بطل» (${forms.size} صيغ)", Toast.LENGTH_SHORT).show()
    }

    // ---------- الأرقام (~27 كلمة) ----------

    private fun stepNumbers(column: LinearLayout) {
        column.addBody(this, "سجّل الأرقام بصوتك مرة واحدة — عشان المحرك يفهم نطقك انت:")
        column.addBody(this, "واحد لحد عشرين، وبعدين تلاتين، أربعين… لحد تسعين.")
        column.addNote(this, "الأرقام المركبة (زي 27 = «سبعة وعشرين») بتتكون من أجزائها تلقائيًا — مش محتاج تسجّلها كلها.")
        val done = numberForms.size
        // v1.0.1: عدّاد بارز زي خطوة التنبيه — مش سطر صغير ضايع.
        column.addPill(this, "اتسجّل: $done من ${NUMBERS.size}")
        for ((number, word) in NUMBERS) {
            val row = UiKit.cardRow(this)
            val status = TextView(this).apply {
                text = numberForms[number]?.let { "$word ✓" } ?: word
                textSize = 19f
                setTypeface(typeface, android.graphics.Typeface.BOLD)
                setTextColor(ContextCompat.getColor(this@SetupWizardActivity, R.color.ink))
                layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
            }
            val button = Button(this).apply {
                // v1.0.1: نفس حماية خطوة التنبيه — أثناء التحويل كل
                // الأزرار معطّلة («بحوّل…»)، مفيش تسجيل فوق تحويل جاري.
                text = when {
                    enrollment.recordingSlot == NUMBER_SLOT_BASE + number -> "وقف"
                    enrollment.isTranscribing -> "بحوّل…"
                    else -> "سجّل"
                }
                isEnabled = !enrollment.isBusy || enrollment.recordingSlot == NUMBER_SLOT_BASE + number
                UiKit.stylePrimaryButton(this@SetupWizardActivity, this)
                textSize = 17f
                minHeight = dp(48)
                layoutParams = LinearLayout.LayoutParams(dp(96), ViewGroup.LayoutParams.WRAP_CONTENT)
                setOnClickListener { onNumberRecordTap(number) }
            }
            row.addView(status)
            row.addView(button)
            column.addView(row)
        }
    }

    private fun onNumberRecordTap(number: Int) {
        val slot = NUMBER_SLOT_BASE + number
        if (enrollment.recordingSlot == slot) {
            finishNumberRecording(number)
            return
        }
        if (enrollment.isBusy) {
            Toast.makeText(this, "خلّص التسجيل الحالي الأول", Toast.LENGTH_SHORT).show()
            return
        }
        val started = enrollment.begin(slot) {
            val rec = VoiceSampleRecorder(this)
            if (rec.start()) rec else null
        }
        if (started != EnrollmentSession.BeginResult.STARTED) {
            Toast.makeText(this, "الميكروفون مش متاح — ارجع لخطوة الميكروفون", Toast.LENGTH_LONG).show()
            return
        }
        render()
        val generation = enrollment.generation
        handler.postDelayed({
            if (generation == enrollment.generation && enrollment.recordingSlot == slot) {
                finishNumberRecording(number)
            }
        }, AUTO_STOP_MS)
    }

    private fun finishNumberRecording(number: Int) {
        if (!enrollment.finish(NUMBER_SLOT_BASE + number)) return
        Toast.makeText(this, "بحوّل صوتك…", Toast.LENGTH_SHORT).show()
        render()
    }

    private fun saveNumbers() {
        if (numberForms.isEmpty()) return
        val store = TaughtStore(this)
        for ((number, form) in numberForms) {
            val word = NUMBERS.first { it.first == number }.second
            store.save(word, TaughtStore.NUMBER_COMMAND_PREFIX + number, listOf(form))
        }
        if (numberForms.size == NUMBERS.size) {
            SoutakPrefs.shared(this).edit()
                .putBoolean(SoutakPrefs.KEY_NUMBERS_ENROLLED, true).apply()
        }
        Toast.makeText(
            this,
            "اتحفظ ${numberForms.size} رقم من ${NUMBERS.size}",
            Toast.LENGTH_SHORT,
        ).show()
    }

    // ---------- الشرح والجاهزية ----------

    private fun stepTutorial(column: LinearLayout) {
        column.addBody(this, "الشرح التفاعلي — 8 دروس بنفس ترتيب Voice Access:")
        for ((title, desc) in TUTORIAL_LESSONS) {
            column.addSection(this, title)
            column.addBody(this, desc)
        }
    }

    private fun stepReady(column: LinearLayout) {
        column.addBody(this, "«صوتك كفايه» جاهز.")
        column.addBody(this, "قول «يا بطل» وهيرد «جاهز»، أو دوس زر الاختصار وابدأ الأوامر.")
        column.addNote(this, "لو خطّيت تسجيل كلمة التنبيه أو الأرقام، كمّلهم من الإعدادات ← «إعادة تسجيل كلمة التنبيه والأرقام».")
    }

    companion object {
        const val EXTRA_START_STEP = "start_step"

        const val STEP_INSTALL = 0
        const val STEP_ACCESSIBILITY = 1
        const val STEP_MIC = 2
        const val STEP_NOTIFICATIONS = 3
        const val STEP_LISTENING_MODE = 4
        const val STEP_CALLS = 5
        const val STEP_MODEL = 6
        const val STEP_WAKE = 7
        const val STEP_NUMBERS = 8
        const val STEP_TUTORIAL = 9
        const val STEP_READY = 10
        const val TOTAL_STEPS = 11

        const val WAKE_WORD = "يا بطل"

        private const val KEY_STEP = "step"
        private const val REQ_MIC = 1001
        private const val REQ_NOTIF = 1002
        private const val AUTO_STOP_MS = 4500L

        /** خانات الأرقام في EnrollmentSession: 1000 + الرقم (التنبيه 0..2). */
        private const val NUMBER_SLOT_BASE = 1000

        private val STEP_TITLES = arrayOf(
            "أهلًا بيك في «صوتك كفايه»",
            "اختصار الوصول",
            "إذن الميكروفون",
            "إذن الإشعارات",
            "وضع الاستماع",
            "إعدادات المكالمات",
            "نموذج السمع",
            "كلمة التنبيه: «يا بطل»",
            "سجّل الأرقام",
            "الشرح التفاعلي",
            "جاهز",
        )

        /** الأرقام المطلوب تسجيلها مرة واحدة (PLAN §9.4): 1–20 + عشرات 30–90 = 27 كلمة. */
        val NUMBERS: List<Pair<Int, String>> = listOf(
            1 to "واحد", 2 to "اتنين", 3 to "تلاتة", 4 to "أربعة", 5 to "خمسة",
            6 to "ستة", 7 to "سبعة", 8 to "تمانية", 9 to "تسعة", 10 to "عشرة",
            11 to "حداشر", 12 to "اتناشر", 13 to "تلتاشر", 14 to "أربعتاشر",
            15 to "خمستاشر", 16 to "ستاشر", 17 to "سبعتاشر", 18 to "تمنتاشر",
            19 to "تسعتاشر", 20 to "عشرين",
            30 to "تلاتين", 40 to "أربعين", 50 to "خمسين", 60 to "ستين",
            70 to "سبعين", 80 to "تمانين", 90 to "تسعين",
        )

        /** دروس الشرح الـ 8 (PLAN §5.1 خطوة 8) بنفس الترتيب والعناوين. */
        val TUTORIAL_LESSONS: List<Pair<String, String>> = listOf(
            "تعلّم الأساسيات" to "قول «اظهر الأرقام» وبعدين قول الرقم أو اسم الحاجة عشان تدوس عليها.",
            "التمرير" to "قول «مرّر فوق» أو «مرّر تحت» — و«مرّر للآخر تحت» عشان توصل لآخر الصفحة.",
            "الكتابة وتعديل النص" to "دوس على خانة كتابة وبعدين قول «ابدأ الكتابة» واتكلم — الكلام بيتكتب.",
            "اختيار الشبكة" to "قول «اظهر الشبكة» — الشاشة بتتقسم مربعات مرقّمة، قول رقم المربع عشان تصغّره.",
            "تعلّم أسماء الأيقونات" to "الأيقونات المشهورة ليها أسماء — قول الاسم بدل الرقم لما تعرفه.",
            "المساعدة" to "قول «أقول إيه؟» عشان تشوف الأوامر المتاحة للشاشة دي، و«اظهر كل الأوامر» للقايمة الكاملة.",
            "تفضيل الاستماع" to "اختار البرنامج يسمع على طول ولا يوقف بعد 30 ثانية من غير كلام — من الإعدادات.",
            "إعدادات المكالمات" to "البرنامج يشتغل لوحده لما تيجي مكالمة (لو الإعداد متفعل) ويطفي بعد الرد.",
        )
    }
}
