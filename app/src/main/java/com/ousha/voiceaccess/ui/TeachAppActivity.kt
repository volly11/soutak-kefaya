package com.ousha.voiceaccess.ui

import android.content.Intent
import android.content.pm.ResolveInfo
import android.os.Bundle
import android.text.Editable
import android.text.TextWatcher
import android.view.ViewGroup
import android.widget.BaseAdapter
import android.widget.Button
import android.widget.EditText
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.ListView
import android.widget.TextView
import android.widget.Toast
import androidx.activity.OnBackPressedCallback
import androidx.appcompat.app.AppCompatActivity
import com.ousha.voiceaccess.R
import com.ousha.voiceaccess.data.TaughtStore
import com.ousha.voiceaccess.ui.UiKit.addBody
import com.ousha.voiceaccess.ui.UiKit.addButton
import com.ousha.voiceaccess.ui.UiKit.addNote
import com.ousha.voiceaccess.ui.UiKit.addTitle
import com.ousha.voiceaccess.ui.UiKit.dp
import com.ousha.voiceaccess.ui.UiKit.screenRoot

/**
 * «علّم برنامج جديد» (PLAN §9): اختار البرنامج ← سجّل اسمه بصوتك ← اكتب الاسم ← احفظ.
 *
 * التسجيل بيتحوّل لصيغ أصوات على الجهاز (transcribeOnce + تطبيع) — ممكن تسجّل
 * أكتر من مرة (صوت عالي/واطي) فتتحفظ صيغ أكتر. الاسم المكتوب هو اللي بيظهر
 * في قائمة الأوامر. الحفظ في TaughtStore — التعلمات ليها أولوية على الأسماء
 * الافتراضية عند المطابق.
 */
class TeachAppActivity : AppCompatActivity() {

    private var selectedApp: ResolveInfo? = null
    private val forms = mutableListOf<String>()
    // v1.0.1: نفس آلة حالة SetupWizardActivity — في v1.0 كان `onRecordTap`
    // بيرجع بدري (`recorder ?: return`) ويسيب isRecording=true عالقة،
    // وكانت نتيجة stopAndTranscribe بتصفّر `recorder` من غير فحص هوية
    // فبتمسح تسجيل أجدد بدأ أثناء التحويل. هنا الـ session هي اللي
    // بتدير الحالة، والنتيجة المتأخرة بتتجاهل.
    private val enrollment = EnrollmentSession<VoiceSampleRecorder>(
        transcribe = { rec, cb -> VoiceTranscriber.stopAndTranscribe(rec, cb) },
        discard = { it.release() },
        onResult = { _, form ->
            if (form != null) {
                forms += form
                // v1.0.1: عدد الصيغ بس — الصيغة الخام مفتاح داخلي مش عنوان.
                statusText?.text = "اتسجّل ${forms.size} صيغة"
            } else {
                Toast.makeText(this, "ما سمعتش حاجة واضحة — جرّب تاني", Toast.LENGTH_LONG).show()
            }
            updateRecordButton()
        },
    )
    private var nameField: EditText? = null
    private var statusText: TextView? = null
    private var recordButton: Button? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        onBackPressedDispatcher.addCallback(this, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                // v1.0.1: الرجوع بيوقف أي تسجيل/تحويل معلّق قبل ما يغيّر الشاشة.
                enrollment.cancelAll()
                if (selectedApp != null) {
                    selectedApp = null
                    forms.clear()
                    renderList()
                } else {
                    finish()
                }
            }
        })
        renderList()
    }

    override fun onDestroy() {
        enrollment.cancelAll()
        super.onDestroy()
    }

    // ---------- قائمة البرامج المثبتة ----------

    private fun loadApps(): List<ResolveInfo> {
        val intent = Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER)
        @Suppress("DEPRECATION")
        val infos = packageManager.queryIntentActivities(intent, 0)
        return infos.sortedBy {
            it.loadLabel(packageManager).toString().lowercase()
        }
    }

    private fun renderList() {
        val root = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundResource(R.drawable.bg_screen)
            setPadding(dp(20), dp(16), dp(20), dp(24))
        }
        root.addView(TextView(this).apply {
            text = "علّم برنامج جديد"
            textSize = 28f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            setTextColor(androidx.core.content.ContextCompat.getColor(this@TeachAppActivity, R.color.soutak_green))
        })
        root.addView(android.view.View(this).apply {
            setBackgroundColor(androidx.core.content.ContextCompat.getColor(this@TeachAppActivity, R.color.gold))
            layoutParams = LinearLayout.LayoutParams(dp(64), dp(4)).apply {
                setMargins(0, dp(6), 0, dp(14))
            }
        })
        root.addView(TextView(this).apply {
            text = "اختار البرنامج اللي عايز تعلّمه — وبعدين سجّل اسمه بصوتك واكتبه."
            textSize = 19f
            setTextColor(androidx.core.content.ContextCompat.getColor(this@TeachAppActivity, R.color.ink))
            setPadding(0, 0, 0, dp(10))
        })
        val search = EditText(this).apply {
            hint = "دوّر على برنامج…"
            textSize = 18f
            setBackgroundResource(R.drawable.bg_input)
            setPadding(dp(14), dp(12), dp(14), dp(12))
        }
        root.addView(search)
        val listView = ListView(this).apply {
            layoutParams = LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT,
            )
        }
        root.addView(listView)
        setContentView(root)

        val allApps = loadApps()
        val adapter = AppAdapter(allApps)
        listView.adapter = adapter
        search.addTextChangedListener(object : TextWatcher {
            override fun beforeTextChanged(s: CharSequence?, start: Int, count: Int, after: Int) = Unit
            override fun onTextChanged(s: CharSequence?, start: Int, before: Int, count: Int) = Unit
            override fun afterTextChanged(s: Editable?) {
                val query = s?.toString()?.trim()?.lowercase().orEmpty()
                adapter.update(
                    if (query.isEmpty()) allApps
                    else allApps.filter {
                        it.loadLabel(packageManager).toString().lowercase().contains(query)
                    },
                )
            }
        })
        listView.setOnItemClickListener { _, _, position, _ ->
            selectedApp = adapter.getItem(position) as ResolveInfo
            forms.clear()
            renderTeach()
        }
    }

    private inner class AppAdapter(private var apps: List<ResolveInfo>) : BaseAdapter() {
        fun update(newApps: List<ResolveInfo>) {
            apps = newApps
            notifyDataSetChanged()
        }

        override fun getCount(): Int = apps.size
        override fun getItem(position: Int): Any = apps[position]
        override fun getItemId(position: Int): Long = position.toLong()

        override fun getView(position: Int, convertView: android.view.View?, parent: ViewGroup): android.view.View {
            val row = (convertView as? LinearLayout) ?: LinearLayout(this@TeachAppActivity).apply {
                orientation = LinearLayout.HORIZONTAL
                gravity = android.view.Gravity.CENTER_VERTICAL
                setBackgroundResource(R.drawable.bg_card)
                setPadding(dp(12), dp(10), dp(12), dp(10))
                layoutParams = LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT,
                ).apply { setMargins(0, 0, 0, dp(8)) }
            }
            row.removeAllViews()
            val info = apps[position]
            row.addView(ImageView(this@TeachAppActivity).apply {
                setImageDrawable(info.loadIcon(packageManager))
                layoutParams = LinearLayout.LayoutParams(dp(48), dp(48))
            })
            row.addView(TextView(this@TeachAppActivity).apply {
                text = info.loadLabel(packageManager).toString()
                textSize = 19f
                setTypeface(typeface, android.graphics.Typeface.BOLD)
                setTextColor(androidx.core.content.ContextCompat.getColor(this@TeachAppActivity, R.color.ink))
                setPadding(dp(12), 0, 0, 0)
            })
            return row
        }
    }

    // ---------- التعليم: تسجيل + كتابة + حفظ ----------

    private fun renderTeach() {
        val app = selectedApp ?: return
        val label = app.loadLabel(packageManager).toString()
        val packageName = app.activityInfo.packageName
        val (scroll, column) = screenRoot(this)
        setContentView(scroll)
        column.addTitle(this, "علّم: $label")
        column.addBody(this, "الحزمة: $packageName")
        column.addBody(this, "1. دوس «سجّل» وقول اسم البرنامج زي ما بتقوله عادي («$label»). ممكن تسجّل أكتر من مرة عشان البرنامج يفهمك في كل الظروف.")
        recordButton = column.addButton(this, "سجّل") { onRecordTap() }
        updateRecordButton()
        statusText = TextView(this).apply {
            text = if (forms.isEmpty()) "لسه مفيش تسجيل" else "اتسجّل ${forms.size} صيغة"
            textSize = 18f
            setTextColor(androidx.core.content.ContextCompat.getColor(this@TeachAppActivity, R.color.ink))
            setPadding(0, dp(4), 0, dp(8))
        }
        column.addView(statusText)
        column.addBody(this, "2. اكتب الاسم اللي سجّلته — ده اللي هيظهر في قائمة الأوامر:")
        nameField = EditText(this).apply {
            setText(label)
            textSize = 19f
            setBackgroundResource(R.drawable.bg_input)
            setPadding(dp(14), dp(12), dp(14), dp(12))
        }
        column.addView(nameField)
        column.addButton(this, "حفظ") {
            val name = nameField?.text?.toString()?.trim().orEmpty()
            when {
                name.isEmpty() -> Toast.makeText(this, "اكتب الاسم الأول", Toast.LENGTH_SHORT).show()
                forms.isEmpty() -> Toast.makeText(this, "سجّل الاسم بصوتك الأول", Toast.LENGTH_SHORT).show()
                else -> {
                    TaughtStore(this).save(name, packageName, forms.toList())
                    Toast.makeText(this, "اتحفظ «$name» — قول الاسم دلوقتي وهيتفتح", Toast.LENGTH_LONG).show()
                    selectedApp = null
                    forms.clear()
                    renderList()
                }
            }
        }
        column.addNote(this, "جرّب: قول الاسم دلوقتي وهيتفتح. لو مفتحش، البرنامج هيعرضلك الأسماء القريبة وتختار.")
    }

    /** حالة زر التسجيل لحظيًا: «وقف» أثناء التسجيل، معطّل «بحوّل…»
     *  أثناء التحويل (مفيش تسجيل تاني يبدأ فوقه)، «سجّل» غير كده. */
    private fun updateRecordButton() {
        recordButton?.apply {
            text = when {
                enrollment.recordingSlot == TEACH_SLOT -> "وقف التسجيل"
                enrollment.isTranscribing -> "بحوّل…"
                else -> "سجّل"
            }
            isEnabled = !enrollment.isTranscribing
        }
    }

    private fun onRecordTap() {
        if (enrollment.recordingSlot == TEACH_SLOT) {
            if (enrollment.finish(TEACH_SLOT)) {
                Toast.makeText(this, "بحوّل صوتك…", Toast.LENGTH_SHORT).show()
                updateRecordButton()
            }
            return
        }
        if (enrollment.isBusy) {
            Toast.makeText(this, "خلّص التسجيل الحالي الأول", Toast.LENGTH_SHORT).show()
            return
        }
        val started = enrollment.begin(TEACH_SLOT) {
            val rec = VoiceSampleRecorder(this)
            if (rec.start()) rec else null
        }
        if (started != EnrollmentSession.BeginResult.STARTED) {
            Toast.makeText(this, "الميكروفون مش متاح", Toast.LENGTH_LONG).show()
            return
        }
        updateRecordButton()
        statusText?.text = "بسجّل… قول الاسم دلوقتي"
    }

    companion object {
        private const val TEACH_SLOT = 0
    }
}
