package com.ousha.voiceaccess.data

import android.content.Context
import android.content.SharedPreferences

/**
 * مفاتيح الإعدادات (SharedPreferences) — ملف واحد «soutak_prefs».
 *
 * Worker C (الخدمة) لسه معرّفش مفاتيح — المفاتيح دي معرّفة هنا، والخدمة
 * تقرأ منها بنفس الأسماء والقيم. الافتراضيات مطابقة لـ PLAN §5.2
 * (وملحق PLAN التقني) حرفيًا.
 *
 * ملحوظة: لا يوجد مفتاح «ساعد في تحسين أوامر البرنامج» عمدًا — الإعداد ده
 * بيبعت الصوت لجوجل، وبرنامجنا أوفلاين بالكامل (PLAN §5.2).
 */
object SoutakPrefs {

    const val PREFS_NAME = "soutak_prefs"

    fun shared(context: Context): SharedPreferences =
        context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)

    /** اكتمل معالج الإعداد الأول (اللانشر يفتح الإعدادات بدل المعالج). */
    const val KEY_SETUP_COMPLETED = "setup_completed" // Boolean, default false

    // ---- تفضيلات الأوامر الصوتية ----
    /** اشتراط الأفعال («اضغط»/«افتح») — default false: الكلمة لوحدها بتشتغل. */
    const val KEY_REQUIRE_VERBS = "require_verbs"
    /** إيقاف بعد 30 ثانية من غير كلام — default false. */
    const val KEY_TIMEOUT_NO_SPEECH = "timeout_after_no_speech"
    /** وضع التركيز (مصدر الميكروفون ومعالجة الضوضاء) — default true. */
    const val KEY_FOCUS_MODE = "focus_mode"

    // ---- التفعيل ----
    /** زر التفعيل — default false (سلوك نسخة 17.0: زر اختصار النظام). */
    const val KEY_ACTIVATION_BUTTON = "activation_button"
    /** سلوك الاستماع عند تشغيل الشاشة — default "last_state". */
    const val KEY_LISTENING_ON_WAKE = "listening_on_screen_wake"
    const val LISTEN_ALWAYS = "always" // ابدأ الاستماع دايمًا
    const val LISTEN_LAST_STATE = "last_state" // ابدأ إلا لو طلبت الإيقاف
    const val LISTEN_NEVER = "never" // لا تبدأ الاستماع أبدًا
    /** التفعيل للمكالمات الواردة — default true. */
    const val KEY_ACTIVATE_INCOMING_CALLS = "activate_for_incoming_calls"
    /** نشط أثناء المكالمات — default false. */
    const val KEY_ACTIVE_DURING_CALLS = "active_during_calls"

    // ---- مفاتيح خدمة الاستماع (Worker C — كانت معرّفة عنده، اتوحّدت هنا) ----
    /** المفتاح الرئيسي للاستماع — default true. */
    const val KEY_LISTENING_ENABLED = "listening_enabled"
    /** الاستمرار في الاستماع والشاشة مطفية — default true (خلفية زي الأذكار). */
    const val KEY_SCREEN_OFF_LISTENING = "screen_off_listening"
    /** الاستمرار في الاستماع والتليفون مقفول — default true.
     *  محفوظ كمفتاح قانوني؛ لسه مفيش سلوك بيقرأه ولا صف إعدادات بيعرضه. */
    const val KEY_LISTEN_ON_LOCK = "listen_on_lock"
    /** فلتر ترددات عالية ~300 هرتز قبل المحرك — default true. */
    const val KEY_HIGH_PASS = "high_pass_300hz"

    // ---- الإعداد ----
    /** تعرّف على الأيقونات الشائعة — default true (التنفيذ الذكي مرحلة تانية). */
    const val KEY_RECOGNIZE_ICONS = "recognize_common_icons"
    /** سلوك مفتاح التفعيل الفيزيائي — default "tap". */
    const val KEY_ACTIVATION_KEY_BEHAVIOR = "activation_key_behavior"
    const val ACTIVATION_KEY_TAP = "tap" // دوسة تشغّل ودوسة توقّف
    const val ACTIVATION_KEY_HOLD = "hold" // اضغط مطولًا تشغّل وسيب توقّف
    /** كود زر مفتاح التفعيل الملتقط (KeyEvent keyCode)، أو -1 لو مفيش. */
    const val KEY_ACTIVATION_KEYCODE = "activation_keycode"

    // ---- خيارات أكتر ----
    /** تباين التسميات — default "medium". */
    const val KEY_LABEL_CONTRAST = "label_contrast"
    const val CONTRAST_LIGHTEST = "lightest" // الأفتح
    const val CONTRAST_LIGHT = "light" // فاتح
    const val CONTRAST_MEDIUM = "medium" // متوسط
    const val CONTRAST_DARK = "dark" // غامق
    /** إظهار الحدود حوالين المسمّيات — default false. */
    const val KEY_SHOW_BORDERS = "show_borders"
    /** اختيار الشبكة — default false. */
    const val KEY_GRID_SELECTION = "grid_selection"
    /** حجم الشبكة — default "medium". */
    const val KEY_GRID_SIZE = "grid_size"
    const val GRID_SMALLEST = "smallest" // الأصغر
    const val GRID_SMALL = "small" // صغير
    const val GRID_MEDIUM = "medium" // متوسط
    const val GRID_LARGE = "large" // كبير
    const val GRID_LARGEST = "largest" // الأكبر

    // ---- التسجيل (قرارات أستاذ السيد §15.2) ----
    /** اتسجلت كلمة التنبيه «يا بطل» ×3 — default false. */
    const val KEY_WAKE_WORD_ENROLLED = "wake_word_enrolled"
    /** اتسجلت كلمات الأرقام — default false. */
    const val KEY_NUMBERS_ENROLLED = "numbers_enrolled"
}
