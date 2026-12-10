package com.ousha.voiceaccess.ui

import android.os.Bundle
import android.widget.LinearLayout
import android.widget.TextView
import androidx.appcompat.app.AppCompatActivity
import com.ousha.voiceaccess.R
import com.ousha.voiceaccess.ui.UiKit.addBody
import com.ousha.voiceaccess.ui.UiKit.addSection
import com.ousha.voiceaccess.ui.UiKit.addTitle
import com.ousha.voiceaccess.ui.UiKit.screenRoot

/**
 * قائمة الأوامر — PLAN §10: الـ 108 وصف أمر من الفك، مترجمة للعربي المصري،
 * مرتبة حسب الفئة، وكل أمر مكتوب جنبه حكمه (مرحلة أولى / مرحلة تانية / مش هيتعمل).
 *
 * البنود هنا 97 بندًا مجمّعًا (بعض البنود بتجمع أوامر قريبة زي «علّي/وطّي الصوت»
 * وعلامات الترقيم الثمانية) بتغطي أوصاف الأوامر الـ 108 كاملة.
 * «المرحلة التانية» = نص حر (إملاء/بحث/استبدال بالاسم) — محتاج طبقة «أصوات ← كلمات».
 */
class CommandsActivity : AppCompatActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val (scroll, column) = screenRoot(this)
        setContentView(scroll)
        column.addTitle(this, "أوامر الوصول الصوتي")
        column.addBody(this, "قائمة الأوامر مرتبة حسب الفئة — كل أمر: اسمه ووصفه وحكمه.")

        var currentCategory = ""
        for (item in COMMANDS) {
            if (item.category != currentCategory) {
                currentCategory = item.category
                column.addSection(this, currentCategory)
            }
            addCommandRow(column, item)
        }
    }

    private fun addCommandRow(column: LinearLayout, item: CommandItem) {
        val phaseText = when (item.phase) {
            Phase.FIRST -> "المرحلة الأولى"
            Phase.SECOND -> "المرحلة التانية"
            Phase.NEVER -> "مش هيتعمل"
        }
        val card = UiKit.cardRow(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = android.view.Gravity.CENTER_VERTICAL
        }
        card.addView(TextView(this).apply {
            text = item.name
            textSize = 19f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            setTextColor(androidx.core.content.ContextCompat.getColor(this@CommandsActivity, R.color.soutak_green))
        })
        card.addView(TextView(this).apply {
            text = "${item.description} — $phaseText"
            textSize = 16f
            setTextColor(androidx.core.content.ContextCompat.getColor(this@CommandsActivity, R.color.ink_muted))
        })
        column.addView(card)
    }

    enum class Phase { FIRST, SECOND, NEVER }

    data class CommandItem(
        val category: String,
        val name: String,
        val description: String,
        val phase: Phase,
    )

    companion object {
        // الأقسام: أساسيات وتنقّل / إيماءات / اختيار الشبكة / تحرير النص / تكبير (PLAN §8.2).
        val COMMANDS: List<CommandItem> = listOf(
            // ---- 10.1 أساسيات وتنقّل ----
            CommandItem("أساسيات وتنقّل", "افتح [اسم البرنامج]", "يفتح أي برنامج باسمه العربي أو اللي علّمته", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "افتح التطبيقات", "يفتح درج التطبيقات", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "افتح نسخة الشغل من [برنامج]", "يفتح نسخة الشغل — بس لو فيه ملف شغل على التليفون", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "ارجع", "يرجع للشاشة اللي قبلها", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "الرئيسية", "يروح للشاشة الرئيسية", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "الإشعارات", "يفتح ستارة الإشعارات", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "الإعدادات السريعة", "يفتح لوحة الإعدادات السريعة", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "التطبيقات الأخيرة", "يفتح قايمة التطبيقات الأخيرة", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "التطبيق اللي قبله", "يفتح آخر تطبيق كنت فيه", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "اقفل الشاشة", "يقفل شاشة الجهاز", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "اطفي الجهاز", "يفتح قايمة الطاقة (إطفاء)", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "خد لقطة شاشة", "ياخد صورة من الشاشة", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "تاني / كرر", "يكرر آخر أمر", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "إلغاء", "يلغي الأمر الحالي", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "دايرة البحث", "بحث بالدايرة — ميزة نظام مش موجودة على HONOR X7b", Phase.NEVER),
            CommandItem("أساسيات وتنقّل", "شغّل / وقّف", "تشغيل وإيقاف الوسائط", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "أقول إيه؟", "يوريك الأوامر المتاحة للشاشة دي", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "اظهر كل الأوامر", "يوريك كل الأوامر", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "افتح الشرح", "يفتح الشرح التفاعلي", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "اظهر الأرقام", "يحط أرقام على كل حاجة ممكن تدوس عليها", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "اخفي الأرقام", "يشيل الأرقام", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "اظهر التسميات", "يحط اسم مقترح جنب كل حاجة", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "اخفي التسميات", "يشيل التسميات", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "إيه رقم [رقم]؟", "يوصفلك الحاجة اللي عليها الرقم ده", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "اوامر [اسم/رقم]", "يوريك الأوامر المتاحة للحاجة دي", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "وقف الاستماع", "يوقف الاستماع مؤقتًا", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "وقف البرنامج", "يوقف البرنامج (وللإيقاف الكامل: من الإعدادات)", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "ابعت ملاحظات", "مفيش قناة لجوجل؛ البديل: شاشة «ملاحظاتك» محلية على التليفون", Phase.NEVER),
            CommandItem("أساسيات وتنقّل", "إعدادات البرنامج", "يفتح شاشة الإعدادات", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "شغّل/اطفي البلوتوث", "يشغّل أو يطفي البلوتوث", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "شغّل/اطفي الواي فاي", "يشغّل أو يطفي الواي فاي", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "علّي/وطّي الصوت", "يعلّي أو يوطّي صوت التليفون", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "اكتم الصوت / شغّل الصوت", "يكتم أو يرجّع الصوت", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "يا جوجل…", "أوامر Gemini/مساعد جوجل — دي ميزة جوجل نفسها، مش Voice Access؛ مفيش Gemini عندنا", Phase.NEVER),
            CommandItem("أساسيات وتنقّل", "اضغط [اسم/رقم]", "يدوس على الحاجة دي", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "اضغط مطولًا على [اسم/رقم]", "ضغطة مطولة", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "علّم [اسم]", "يعلّم صندوق اختيار", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "شيل العلامة من [اسم]", "يشيل العلامة من صندوق اختيار", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "شغّل [اسم]", "يشغّل مفتاح (سويتش)", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "اطفي [اسم]", "يطفي مفتاح", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "وسّع الإشعار / صغّر الإشعار", "يوسّع أو يصغّر إشعار", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "امسح [رقم]", "يمسح إشعار", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "زوّد [رقم] / قلّل [رقم]", "يزوّد أو يقلّل قيمة شريط تمرير (سلايدر)", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "دوّر على [حاجة]", "يبحث جوه التطبيق اللي انت فيه — الكلمة اللي بتدوّر عليها نص حر", Phase.SECOND),
            CommandItem("أساسيات وتنقّل", "رد على المكالمة", "يرد على مكالمة واردة", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "اتصل بـ [رقم]", "يتصل برقم تقوله", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "اتصل بـ [اسم]", "يتصل بجهة اتصال بالاسم — الاسم نص حر", Phase.SECOND),
            CommandItem("أساسيات وتنقّل", "انسخ رقم التليفون", "ينسخ رقم ظاهر على الشاشة", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "اظهر كلمة السر", "يظهر كلمة السر المخفية عشان تقولها — حد حواليك ممكن يسمعها", Phase.FIRST),
            CommandItem("أساسيات وتنقّل", "إجراء مخصص", "يعمل إجراء مخصص للنظام (حسب الجهاز)", Phase.FIRST),
            // ---- 10.2 الإيماءات ----
            CommandItem("الإيماءات", "مرّر فوق/تحت/يمين/شمال", "يمرّر الشاشة في الاتجاه", Phase.FIRST),
            CommandItem("الإيماءات", "مرّر على [رقم]", "يمرّر منطقة معينة (لو فيه أكتر من منطقة)", Phase.FIRST),
            CommandItem("الإيماءات", "مرّر للآخر فوق/تحت", "يمرّر لآخر الصفحة", Phase.FIRST),
            CommandItem("الإيماءات", "اسحب لقدام/لورا", "مسح (Swipe)", Phase.FIRST),
            CommandItem("الإيماءات", "اسحب من الحافة [اتجاه]", "سحب من حافة الشاشة", Phase.FIRST),
            // ---- 10.3 اختيار الشبكة ----
            CommandItem("اختيار الشبكة", "اظهر الشبكة", "يقسّم الشاشة مربعات مرقّمة", Phase.FIRST),
            CommandItem("اختيار الشبكة", "اخفي الشبكة", "يشيل الشبكة", Phase.FIRST),
            CommandItem("اختيار الشبكة", "مربعات أكتر / مربعات أقل", "يكبّر أو يصغّر عدد المربعات", Phase.FIRST),
            CommandItem("اختيار الشبكة", "اضغط [رقم] (جوه الشبكة)", "يصغّر الشبكة أو يدوس على النقطة", Phase.FIRST),
            CommandItem("اختيار الشبكة", "اسحب [رقم] [اتجاه]", "يسحب من مربع في اتجاه", Phase.FIRST),
            CommandItem("اختيار الشبكة", "اسحب من نص الشبكة", "يسحب من مركز الشبكة", Phase.FIRST),
            CommandItem("اختيار الشبكة", "قرّب / بعّد (جوه الشبكة)", "قرّب/بعّد بإصبعين حوالين مربع", Phase.FIRST),
            CommandItem("اختيار الشبكة", "قرّب / بعّد من نص الشبكة", "قرّب/بعّد من مركز الشبكة", Phase.FIRST),
            CommandItem("اختيار الشبكة", "اضغط مطولًا [رقم] (جوه الشبكة)", "ضغطة مطولة على نقطة في الشبكة", Phase.FIRST),
            CommandItem("اختيار الشبكة", "اسحب [رقم]", "يبدأ سحب من مربع", Phase.FIRST),
            // ---- 10.4 تحرير النص ----
            CommandItem("تحرير النص", "ابدأ الكتابة", "يختار خانة كتابة ويبدأ الإملاء — الاختيار مرحلة أولى، الإملاء نفسه مرحلة تانية", Phase.FIRST),
            CommandItem("تحرير النص", "وقف الكتابة", "يوقف وضع الكتابة", Phase.FIRST),
            CommandItem("تحرير النص", "اكتب [جملة]", "يكتب الجملة اللي تقولها — الجملة نص حر", Phase.SECOND),
            CommandItem("تحرير النص", "اتكلم عشان تكتب", "إملاء حر عند المؤشر — نص حر", Phase.SECOND),
            CommandItem("تحرير النص", "تراجع / إعادة", "يلغي آخر تعديل / يرجّعه", Phase.FIRST),
            CommandItem("تحرير النص", "ضيف [كلمة] قبل/بعد [كلمة]", "يضيف كلمة قبل أو بعد كلمة — نص حر", Phase.SECOND),
            CommandItem("تحرير النص", "ضيف بين [كلمة] و[كلمة]", "يضيف كلمة بين كلمتين — نص حر", Phase.SECOND),
            CommandItem("تحرير النص", "نسّق إيميل", "يحوّل نص لإيميل — نص حر", Phase.SECOND),
            CommandItem("تحرير النص", "فاصلة / نقطتين / فاصلة منقوطة / نقطة / علامة تعجب / علامة استفهام / علامة تنصيص / سطر جديد", "علامات ترقيم ثابتة — في وضع الإملاء (مرحلة تانية)", Phase.FIRST),
            CommandItem("تحرير النص", "بدّل [كلمة] بـ [كلمة]", "يستبدل كلمة بكلمة — نص حر", Phase.SECOND),
            CommandItem("تحرير النص", "بدّل كل اللي بين [كلمة] و[كلمة] بـ [كلمة]", "يستبدل جملة كاملة — نص حر", Phase.SECOND),
            CommandItem("تحرير النص", "كبّر أول حرف / كبّر الكلمة / صغّر الكلمة", "تغيير حالة الحروف — مرحلة أولى لو الكلمة متحددة برقم، مرحلة تانية لو بالاسم الحر", Phase.FIRST),
            CommandItem("تحرير النص", "امسح / امسح الكل", "يمسح / يمسح كل النص", Phase.FIRST),
            CommandItem("تحرير النص", "امسح [كلمة]", "يمسح كلمة معينة — نص حر", Phase.SECOND),
            CommandItem("تحرير النص", "امسح لحد الأول / لحد الآخر", "يمسح من المؤشر لأول/آخر النص", Phase.FIRST),
            CommandItem("تحرير النص", "امسح المحدد", "يمسح النص المحدد", Phase.FIRST),
            CommandItem("تحرير النص", "امسح من [كلمة] لـ [كلمة]", "يمسح من كلمة لكلمة — نص حر", Phase.SECOND),
            CommandItem("تحرير النص", "امسح [عدد] كلمات", "يمسح عدد كلمات قبل المؤشر", Phase.FIRST),
            CommandItem("تحرير النص", "روح للأول / للآخر", "يحط المؤشر في أول/آخر النص", Phase.FIRST),
            CommandItem("تحرير النص", "حرّك بعد/قبل/بين [كلمة]", "يحرك المؤشر بعد/قبل/بين كلمة — نص حر", Phase.SECOND),
            CommandItem("تحرير النص", "يمين/شمال [عدد] حروف/كلمات", "يحرك المؤشر عدد حروف أو كلمات", Phase.FIRST),
            CommandItem("تحرير النص", "حدد الكل / إلغاء التحديد", "يحدد كل النص / يلغي التحديد", Phase.FIRST),
            CommandItem("تحرير النص", "حدد للأول / للآخر", "يحدد من المؤشر لأول/آخر النص", Phase.FIRST),
            CommandItem("تحرير النص", "حدد [كلمة]", "يحدد كلمة معينة — نص حر", Phase.SECOND),
            CommandItem("تحرير النص", "حدد من [كلمة] لـ [كلمة]", "يحدد من كلمة لكلمة — نص حر", Phase.SECOND),
            CommandItem("تحرير النص", "حدد [عدد] جمل/سطور", "يحدد عدد جمل أو سطور", Phase.FIRST),
            CommandItem("تحرير النص", "قص / انسخ / الصق", "قص ونسخ ولصق", Phase.FIRST),
            CommandItem("تحرير النص", "اظهر الكيبورد / اخفي الكيبورد", "يظهر أو يخفي الكيبورد", Phase.FIRST),
            // ---- 10.5 التكبير ----
            CommandItem("التكبير", "ابدأ التكبير", "يبدأ تكبير الشاشة", Phase.FIRST),
            CommandItem("التكبير", "كبّر / صغّر", "تكبير وتصغير بمستوى واحد", Phase.FIRST),
            CommandItem("التكبير", "حرّك فوق/تحت/يمين/شمال (وانت مكبّر)", "يحرّك الشاشة المكبّرة", Phase.FIRST),
            CommandItem("التكبير", "وقف التكبير", "يرجع للوضع الطبيعي", Phase.FIRST),
        )
    }
}
