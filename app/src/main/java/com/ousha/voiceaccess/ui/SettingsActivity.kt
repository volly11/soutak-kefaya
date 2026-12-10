package com.ousha.voiceaccess.ui

import android.content.Intent
import android.os.Bundle
import android.view.KeyEvent
import android.widget.LinearLayout
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity
import com.ousha.voiceaccess.data.SessionLog
import com.ousha.voiceaccess.data.SoutakPrefs
import com.ousha.voiceaccess.ui.UiKit.addBody
import com.ousha.voiceaccess.ui.UiKit.addListRow
import com.ousha.voiceaccess.ui.UiKit.addNavRow
import com.ousha.voiceaccess.ui.UiKit.addNote
import com.ousha.voiceaccess.ui.UiKit.addSection
import com.ousha.voiceaccess.ui.UiKit.addSwitchRow
import com.ousha.voiceaccess.ui.UiKit.addTitle
import com.ousha.voiceaccess.ui.UiKit.screenRoot

/**
 * شاشة الإعدادات — PLAN §5.2 بنفس الأقسام ونفس الترتيب ونفس الافتراضيات.
 *
 * مساعدة ← تفضيلات الأوامر الصوتية ← التفعيل ← الإعداد ← خيارات أكتر ← الخصوصية.
 * لا يوجد بند «ساعد في تحسين أوامر البرنامج» عمدًا — ده بيبعت الصوت لجوجل،
 * وبرنامجنا أوفلاين بالكامل. الخصوصية شاشة محلية بنص ثابت.
 * المفاتيح والقيم في data/SoutakPrefs.kt — الخدمة (Worker C) تقرأ منها.
 */
class SettingsActivity : AppCompatActivity() {

    private var capturingKey = false

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        render()
    }

    override fun onResume() {
        super.onResume()
        render() // تحديث صف البطارية/الحرارة بعد أي جلسة جديدة.
    }

    /** التقاط مفتاح التفعيل الفيزيائي: أول زر يتداس بعد «دوس المفتاح» بيتسجل. */
    override fun onKeyDown(keyCode: Int, event: KeyEvent?): Boolean {
        if (capturingKey) {
            capturingKey = false
            SoutakPrefs.shared(this).edit()
                .putInt(SoutakPrefs.KEY_ACTIVATION_KEYCODE, keyCode).apply()
            android.widget.Toast.makeText(
                this,
                "اتسجّل مفتاح التفعيل (كود $keyCode)",
                android.widget.Toast.LENGTH_SHORT,
            ).show()
            render()
            return true
        }
        return super.onKeyDown(keyCode, event)
    }

    private fun render() {
        val prefs = SoutakPrefs.shared(this)
        val (scroll, column) = screenRoot(this)
        setContentView(scroll)
        column.addTitle(this, "إعدادات الوصول الصوتي")

        // ---- مساعدة ----
        column.addSection(this, "مساعدة")
        column.addNavRow(this, "أوامر الوصول الصوتي", "قائمة الأوامر مرتبة حسب الفئة") {
            startActivity(Intent(this, CommandsActivity::class.java))
        }
        column.addNavRow(this, "المساعدة والملاحظات", "ملاحظاتك — محلية على التليفون، مش بتتبعت") {
            startActivity(Intent(this, NotesActivity::class.java))
        }
        column.addNavRow(this, "افتح الشرح", "الشرح التفاعلي — 8 دروس") {
            startActivity(
                Intent(this, SetupWizardActivity::class.java)
                    .putExtra(SetupWizardActivity.EXTRA_START_STEP, SetupWizardActivity.STEP_TUTORIAL),
            )
        }
        column.addNavRow(this, "علّم برنامج جديد", "سجّل اسم برنامج بصوتك واكتبه — البرنامج يفتحه") {
            startActivity(Intent(this, TeachAppActivity::class.java))
        }
        column.addNavRow(this, "برامجي اللي علّمتها", "عدّل أو امسح أي برنامج علّمته") {
            startActivity(Intent(this, MyTaughtAppsActivity::class.java))
        }
        column.addNavRow(
            this,
            "إعادة تسجيل كلمة التنبيه والأرقام",
            "سجّل «يا بطل» والأرقام بصوتك من جديد",
        ) {
            startActivity(
                Intent(this, SetupWizardActivity::class.java)
                    .putExtra(SetupWizardActivity.EXTRA_START_STEP, SetupWizardActivity.STEP_WAKE),
            )
        }

        // ---- تفضيلات الأوامر الصوتية ----
        column.addSection(this, "تفضيلات الأوامر الصوتية")
        column.addSwitchRow(
            this,
            "اشتراط الأفعال",
            "اشتراط أفعال (مثل «اضغط» أو «افتح») لأوامر البرنامج",
            prefs.getBoolean(SoutakPrefs.KEY_REQUIRE_VERBS, false),
        ) { checked ->
            prefs.edit().putBoolean(SoutakPrefs.KEY_REQUIRE_VERBS, checked).apply()
        }
        column.addSwitchRow(
            this,
            "إيقاف بعد غياب الكلام",
            "يوقف البرنامج بعد 30 ثانية لو مفيش كلام",
            prefs.getBoolean(SoutakPrefs.KEY_TIMEOUT_NO_SPEECH, false),
        ) { checked ->
            prefs.edit().putBoolean(SoutakPrefs.KEY_TIMEOUT_NO_SPEECH, checked).apply()
        }
        column.addSwitchRow(
            this,
            "وضع التركيز",
            "لما يتفعل، البرنامج بيركّز على الصوت اللي جاي من قدام الجهاز. بيساعد في فلترة الضوضاء والأصوات التانية",
            prefs.getBoolean(SoutakPrefs.KEY_FOCUS_MODE, true),
        ) { checked ->
            prefs.edit().putBoolean(SoutakPrefs.KEY_FOCUS_MODE, checked).apply()
        }

        // ---- التفعيل ----
        column.addSection(this, "التفعيل")
        column.addSwitchRow(
            this,
            "زر التفعيل",
            "اعرض زر لتشغيل البرنامج من أي شاشة",
            prefs.getBoolean(SoutakPrefs.KEY_ACTIVATION_BUTTON, false),
        ) { checked ->
            prefs.edit().putBoolean(SoutakPrefs.KEY_ACTIVATION_BUTTON, checked).apply()
        }
        column.addNote(
            this,
            "ملحوظة: زر التفعيل هو زر اختصار الوصول بتاع النظام — مش زر عائم منفصل (سلوك نسخة 17.0).",
        )
        val wakeOptions = arrayOf(
            "ابدأ الاستماع دايمًا",
            "ابدأ الاستماع إلا لو طلبت الإيقاف قبل كده",
            "لا تبدأ الاستماع أبدًا",
        )
        val wakeValues = arrayOf(
            SoutakPrefs.LISTEN_ALWAYS,
            SoutakPrefs.LISTEN_LAST_STATE,
            SoutakPrefs.LISTEN_NEVER,
        )
        val wakeCurrent = wakeValues.indexOf(
            prefs.getString(SoutakPrefs.KEY_LISTENING_ON_WAKE, SoutakPrefs.LISTEN_LAST_STATE),
        ).coerceAtLeast(0)
        column.addListRow(
            this,
            "سلوك الاستماع عند تشغيل الشاشة",
            "",
            wakeOptions,
            wakeCurrent,
        ) { index ->
            prefs.edit().putString(SoutakPrefs.KEY_LISTENING_ON_WAKE, wakeValues[index]).apply()
        }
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

        // ---- الإعداد ----
        column.addSection(this, "الإعداد")
        column.addNavRow(this, "إعداد البرنامج", "يفتح معالج الإعداد") {
            startActivity(Intent(this, SetupWizardActivity::class.java))
        }
        val savedKeyCode = prefs.getInt(SoutakPrefs.KEY_ACTIVATION_KEYCODE, -1)
        column.addNavRow(
            this,
            "ضبط مفتاح التفعيل",
            if (savedKeyCode >= 0) "المفتاح الحالي: كود $savedKeyCode — دوس عشان تغيّره" else "دوس المفتاح اللي عايزه",
        ) {
            capturingKey = true
            android.widget.Toast.makeText(
                this,
                "دوس المفتاح الفيزيائي اللي عايزه دلوقتي",
                android.widget.Toast.LENGTH_LONG,
            ).show()
        }
        val keyBehaviorOptions = arrayOf(
            "دوسة تشغّل ودوسة توقّف",
            "اضغط مطولًا تشغّل وسيب توقّف",
        )
        val keyBehaviorValues = arrayOf(
            SoutakPrefs.ACTIVATION_KEY_TAP,
            SoutakPrefs.ACTIVATION_KEY_HOLD,
        )
        val keyBehaviorCurrent = keyBehaviorValues.indexOf(
            prefs.getString(
                SoutakPrefs.KEY_ACTIVATION_KEY_BEHAVIOR,
                SoutakPrefs.ACTIVATION_KEY_TAP,
            ),
        ).coerceAtLeast(0)
        column.addListRow(
            this,
            "سلوك مفتاح التفعيل",
            "",
            keyBehaviorOptions,
            keyBehaviorCurrent,
        ) { index ->
            prefs.edit()
                .putString(SoutakPrefs.KEY_ACTIVATION_KEY_BEHAVIOR, keyBehaviorValues[index])
                .apply()
        }
        column.addSwitchRow(
            this,
            "تعرّف على الأيقونات الشائعة",
            "اكتشف أسماء الأيقونات الشائعة",
            prefs.getBoolean(SoutakPrefs.KEY_RECOGNIZE_ICONS, true),
        ) { checked ->
            prefs.edit().putBoolean(SoutakPrefs.KEY_RECOGNIZE_ICONS, checked).apply()
        }
        column.addNote(
            this,
            "في المرحلة الأولى الأيقونات بتاخد أرقام زيها زي أي حاجة، والاسم بييجي من وصف الأيقونة لو موجود — التسمية بالذكاء الاصطناعي مرحلة تانية.",
        )

        // ---- خيارات أكتر ----
        column.addSection(this, "خيارات أكتر")
        val contrastOptions = arrayOf("الأفتح", "فاتح", "متوسط", "غامق")
        val contrastValues = arrayOf(
            SoutakPrefs.CONTRAST_LIGHTEST,
            SoutakPrefs.CONTRAST_LIGHT,
            SoutakPrefs.CONTRAST_MEDIUM,
            SoutakPrefs.CONTRAST_DARK,
        )
        val contrastCurrent = contrastValues.indexOf(
            prefs.getString(SoutakPrefs.KEY_LABEL_CONTRAST, SoutakPrefs.CONTRAST_MEDIUM),
        ).coerceAtLeast(0)
        column.addListRow(this, "تباين التسميات", "", contrastOptions, contrastCurrent) { index ->
            prefs.edit().putString(SoutakPrefs.KEY_LABEL_CONTRAST, contrastValues[index]).apply()
        }
        column.addSwitchRow(
            this,
            "إظهار الحدود",
            "حط حدود حوالين أي حاجة عليها تسميات",
            prefs.getBoolean(SoutakPrefs.KEY_SHOW_BORDERS, false),
        ) { checked ->
            prefs.edit().putBoolean(SoutakPrefs.KEY_SHOW_BORDERS, checked).apply()
        }
        column.addSwitchRow(
            this,
            "اختيار الشبكة",
            "شغّل اختيار الشبكة",
            prefs.getBoolean(SoutakPrefs.KEY_GRID_SELECTION, false),
        ) { checked ->
            prefs.edit().putBoolean(SoutakPrefs.KEY_GRID_SELECTION, checked).apply()
        }
        val gridOptions = arrayOf("الأصغر", "صغير", "متوسط", "كبير", "الأكبر")
        val gridValues = arrayOf(
            SoutakPrefs.GRID_SMALLEST,
            SoutakPrefs.GRID_SMALL,
            SoutakPrefs.GRID_MEDIUM,
            SoutakPrefs.GRID_LARGE,
            SoutakPrefs.GRID_LARGEST,
        )
        val gridCurrent = gridValues.indexOf(
            prefs.getString(SoutakPrefs.KEY_GRID_SIZE, SoutakPrefs.GRID_MEDIUM),
        ).coerceAtLeast(0)
        column.addListRow(this, "حجم الشبكة", "", gridOptions, gridCurrent) { index ->
            prefs.edit().putString(SoutakPrefs.KEY_GRID_SIZE, gridValues[index]).apply()
        }

        // ---- الخصوصية ----
        column.addSection(this, "الخصوصية")
        column.addNavRow(this, "الخصوصية", "البرنامج أوفلاين بالكامل — اقرأ التفاصيل") {
            AlertDialog.Builder(this)
                .setTitle("الخصوصية")
                .setMessage(
                    "البرنامج أوفلاين بالكامل. صوتك مش بيطلع من تليفونك. مفيش أي بيانات بتتبعت لأي حد.",
                )
                .setPositiveButton("تمام", null)
                .show()
        }
        column.addNavRow(
            this,
            "البطارية والحرارة",
            SessionLog.describeLastSession(this),
        ) {
            startActivity(Intent(this, AboutActivity::class.java))
        }
        column.addNavRow(this, "عن البرنامج", "النسخة والمحرك والرخصة") {
            startActivity(Intent(this, AboutActivity::class.java))
        }

        // تذييل صغير: لا بند «ساعد في تحسين الأوامر» — مذكور عشان مفيش حاجة تتسلّت في صمت.
        column.addBody(this, "")
        column.addNote(
            this,
            "ملحوظة: مفيش بند «ساعد في تحسين أوامر البرنامج» — الإعداد ده بيبعت صوتك لجوجل، وبرنامجنا مش بيبعت أي حاجة لأي حد.",
        )
    }
}
