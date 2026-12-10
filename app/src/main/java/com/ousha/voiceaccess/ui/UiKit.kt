package com.ousha.voiceaccess.ui

import android.content.Context
import android.util.TypedValue
import android.view.Gravity
import android.view.View
import android.view.ViewGroup
import android.widget.ArrayAdapter
import android.widget.Button
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.Spinner
import android.widget.TextView
import androidx.appcompat.widget.SwitchCompat
import androidx.core.content.ContextCompat
import com.ousha.voiceaccess.R

/**
 * أدوات بناء واجهة صغيرة مشتركة بين شاشات ui/ — كل الواجهات مبنية
 * برمجيًا (لا ملفات layout إضافية)، بخط كبير واضح يناسب ضعف النظر.
 * لا مكتبات خارجية: AndroidX (appcompat) + إطار أندرويد فقط.
 *
 * الشكل v1.0.1 — بروح تطبيق الذكر (خلفيات كريمي دافية، ذهبي، أخضر
 * غامق): خلفية كل شاشة تدرّج كريمي، العناوين خضرا غامقة بخط ذهبي
 * تحتها، الصفوف بطاقات بيضا بحدود ذهبية، والأزرار الأساسية ذهبية
 * متدرّجة بنص أخضر غامق. التنفيذ والألوان أصليين هنا — الذكر مجرد
 * مرجع للروح (الدفا والبهجة)، مش نسخة من ملفاته.
 */
object UiKit {

    fun Context.dp(value: Int): Int =
        TypedValue.applyDimension(
            TypedValue.COMPLEX_UNIT_DIP,
            value.toFloat(),
            resources.displayMetrics,
        ).toInt()

    private fun Context.color(res: Int): Int = ContextCompat.getColor(this, res)

    /** جذر شاشة: ScrollView بخلفية كريمي دافية، فيه عمود رأسي بحواف مريحة. */
    fun screenRoot(context: Context): Pair<ScrollView, LinearLayout> {
        val column = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(context.dp(20), context.dp(16), context.dp(20), context.dp(24))
        }
        val scroll = ScrollView(context).apply {
            setBackgroundResource(R.drawable.bg_screen)
            addView(column)
        }
        return scroll to column
    }

    /** خط ذهبي قصير تحت العناوين — لمسة الذكر. */
    private fun LinearLayout.addGoldRule(context: Context, widthDp: Int = 64) {
        addView(View(context).apply {
            setBackgroundColor(context.color(R.color.gold))
            layoutParams = LinearLayout.LayoutParams(context.dp(widthDp), context.dp(4)).apply {
                setMargins(0, context.dp(2), 0, context.dp(14))
            }
        })
    }

    fun LinearLayout.addTitle(context: Context, text: String): TextView {
        val title = TextView(context).apply {
            this.text = text
            textSize = 28f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            setTextColor(context.color(R.color.soutak_green))
            setPadding(0, context.dp(4), 0, context.dp(6))
            addView(this)
        }
        addGoldRule(context)
        return title
    }

    /** حبّة ذهبية بارزة — «خطوة X من 11» وعدّادات التقدّم. */
    fun LinearLayout.addPill(context: Context, text: String): TextView =
        TextView(context).apply {
            this.text = text
            textSize = 18f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            setTextColor(context.color(R.color.soutak_green_dark))
            gravity = Gravity.CENTER
            setBackgroundResource(R.drawable.bg_pill)
            setPadding(context.dp(16), context.dp(10), context.dp(16), context.dp(10))
            layoutParams = LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT,
            ).apply { setMargins(0, 0, 0, context.dp(14)) }
            addView(this)
        }

    fun LinearLayout.addSection(context: Context, text: String): TextView {
        val section = TextView(context).apply {
            this.text = text
            textSize = 21f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            setTextColor(context.color(R.color.soutak_green))
            setPadding(0, context.dp(22), 0, context.dp(4))
            addView(this)
        }
        addGoldRule(context, 40)
        return section
    }

    fun LinearLayout.addBody(context: Context, text: String): TextView =
        TextView(context).apply {
            this.text = text
            textSize = 19f
            setTextColor(context.color(R.color.ink))
            setPadding(0, 0, 0, context.dp(10))
            addView(this)
        }

    /** ملاحظة في بطاقة ذهبية باهتة — بارزة بس مش صارخة. */
    fun LinearLayout.addNote(context: Context, text: String): TextView =
        TextView(context).apply {
            this.text = text
            textSize = 17f
            setTextColor(context.color(R.color.note_ink))
            setBackgroundResource(R.drawable.bg_note)
            setPadding(context.dp(14), context.dp(12), context.dp(14), context.dp(12))
            layoutParams = LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT,
            ).apply { setMargins(0, context.dp(4), 0, context.dp(10)) }
            addView(this)
        }

    /** بطاقة بيضاء بحدود ذهبية — غلاف صفوف القوائم والتسجيل. */
    fun cardRow(context: Context): LinearLayout =
        LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setBackgroundResource(R.drawable.bg_card)
            setPadding(context.dp(14), context.dp(12), context.dp(14), context.dp(12))
            layoutParams = LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT,
            ).apply { setMargins(0, 0, 0, context.dp(10)) }
        }

    /** تنسيق زر ذهبي أساسي — يُستخدم للأزرار المنشأة يدويًا (تذييل المعالج). */
    fun stylePrimaryButton(context: Context, button: Button) {
        button.apply {
            setBackgroundResource(R.drawable.bg_button_gold)
            setTextColor(ContextCompat.getColorStateList(context, R.color.btn_gold_text))
            textSize = 19f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            minHeight = context.dp(56)
        }
    }

    /** تنسيق زر ثانوي — أبيض بحدود خضراء. */
    fun styleSecondaryButton(context: Context, button: Button) {
        button.apply {
            setBackgroundResource(R.drawable.bg_button_secondary)
            setTextColor(context.color(R.color.soutak_green))
            textSize = 18f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            minHeight = context.dp(56)
        }
    }

    /** صف تنقّل: عنوان + وصف، بيدوس يفتح شاشة — بطاقة بيضا بسهم ذهبي. */
    fun LinearLayout.addNavRow(
        context: Context,
        title: String,
        subtitle: String,
        onClick: () -> Unit,
    ): LinearLayout {
        val row = cardRow(context).apply {
            isClickable = true
            setOnClickListener { onClick() }
        }
        val texts = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        }
        texts.addView(TextView(context).apply {
            text = title
            textSize = 20f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            setTextColor(context.color(R.color.soutak_green))
        })
        if (subtitle.isNotEmpty()) {
            texts.addView(TextView(context).apply {
                text = subtitle
                textSize = 17f
                setTextColor(context.color(R.color.ink_muted))
            })
        }
        row.addView(texts)
        row.addView(TextView(context).apply {
            text = "‹"
            textSize = 30f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            setTextColor(context.color(R.color.gold_dark))
            setPadding(context.dp(8), 0, 0, 0)
        })
        addView(row)
        return row
    }

    /** صف مفتاح on/off مربوط بمفتاح SharedPreferences — بطاقة بيضا. */
    fun LinearLayout.addSwitchRow(
        context: Context,
        title: String,
        subtitle: String,
        checked: Boolean,
        onChanged: (Boolean) -> Unit,
    ): SwitchCompat {
        val row = cardRow(context)
        val texts = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        }
        texts.addView(TextView(context).apply {
            text = title
            textSize = 19f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            setTextColor(context.color(R.color.ink))
        })
        if (subtitle.isNotEmpty()) {
            texts.addView(TextView(context).apply {
                text = subtitle
                textSize = 16f
                setTextColor(context.color(R.color.ink_muted))
            })
        }
        val switch = SwitchCompat(context).apply {
            isChecked = checked
            setOnCheckedChangeListener { _, isChecked -> onChanged(isChecked) }
        }
        row.addView(texts)
        row.addView(switch)
        addView(row)
        return switch
    }

    /** صف قائمة منسدلة (خيارات ثابتة) مربوط بقيمة نصية. */
    fun LinearLayout.addListRow(
        context: Context,
        title: String,
        subtitle: String,
        options: Array<String>,
        selectedIndex: Int,
        onSelected: (Int) -> Unit,
    ): Spinner {
        addView(TextView(context).apply {
            text = title
            textSize = 19f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            setTextColor(context.color(R.color.ink))
            setPadding(0, context.dp(12), 0, context.dp(2))
        })
        if (subtitle.isNotEmpty()) {
            addView(TextView(context).apply {
                text = subtitle
                textSize = 16f
                setTextColor(context.color(R.color.ink_muted))
            })
        }
        val spinner = Spinner(context).apply {
            adapter = ArrayAdapter(context, android.R.layout.simple_spinner_item, options).apply {
                setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item)
            }
            setSelection(selectedIndex.coerceIn(options.indices))
            setBackgroundResource(R.drawable.bg_input)
            setPadding(context.dp(10), context.dp(10), context.dp(10), context.dp(10))
            onItemSelectedListener = object : android.widget.AdapterView.OnItemSelectedListener {
                override fun onItemSelected(
                    parent: android.widget.AdapterView<*>?,
                    view: android.view.View?,
                    position: Int,
                    id: Long,
                ) = onSelected(position)

                override fun onNothingSelected(parent: android.widget.AdapterView<*>?) = Unit
            }
        }
        addView(spinner)
        return spinner
    }

    /** زر ذهبي أساسي بعرض الشاشة. */
    fun LinearLayout.addButton(
        context: Context,
        text: String,
        onClick: () -> Unit,
    ): Button = Button(context).apply {
        this.text = text
        stylePrimaryButton(context, this)
        layoutParams = LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT,
        ).apply { setMargins(0, context.dp(8), 0, context.dp(8)) }
        setOnClickListener { onClick() }
        addView(this)
    }

    /** زر ثانوي بعرض الشاشة — أبيض بحدود خضراء. */
    fun LinearLayout.addSecondaryButton(
        context: Context,
        text: String,
        onClick: () -> Unit,
    ): Button = Button(context).apply {
        this.text = text
        styleSecondaryButton(context, this)
        layoutParams = LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT,
            ViewGroup.LayoutParams.WRAP_CONTENT,
        ).apply { setMargins(0, context.dp(8), 0, context.dp(8)) }
        setOnClickListener { onClick() }
        addView(this)
    }
}
