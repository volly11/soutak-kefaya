package com.ousha.voiceaccess.ui

import android.content.Context
import android.util.TypedValue
import android.view.ViewGroup
import android.widget.ArrayAdapter
import android.widget.Button
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.Spinner
import android.widget.TextView
import androidx.appcompat.widget.SwitchCompat

/**
 * أدوات بناء واجهة صغيرة مشتركة بين شاشات ui/ — كل الواجهات مبنية
 * برمجيًا (لا ملفات layout إضافية)، بخط كبير واضح يناسب ضعف النظر.
 * لا مكتبات خارجية: AndroidX (appcompat) + إطار أندرويد فقط.
 */
object UiKit {

    fun Context.dp(value: Int): Int =
        TypedValue.applyDimension(
            TypedValue.COMPLEX_UNIT_DIP,
            value.toFloat(),
            resources.displayMetrics,
        ).toInt()

    /** جذر شاشة: ScrollView فيه عمود رأسي بحواف مريحة. */
    fun screenRoot(context: Context): Pair<ScrollView, LinearLayout> {
        val column = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(context.dp(20), context.dp(16), context.dp(20), context.dp(24))
        }
        val scroll = ScrollView(context).apply { addView(column) }
        return scroll to column
    }

    fun LinearLayout.addTitle(context: Context, text: String): TextView =
        TextView(context).apply {
            this.text = text
            textSize = 24f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            setPadding(0, context.dp(4), 0, context.dp(8))
            addView(this)
        }

    fun LinearLayout.addSection(context: Context, text: String): TextView =
        TextView(context).apply {
            this.text = text
            textSize = 18f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
            setPadding(0, context.dp(20), 0, context.dp(6))
            addView(this)
        }

    fun LinearLayout.addBody(context: Context, text: String): TextView =
        TextView(context).apply {
            this.text = text
            textSize = 17f
            setPadding(0, 0, 0, context.dp(8))
            addView(this)
        }

    fun LinearLayout.addNote(context: Context, text: String): TextView =
        TextView(context).apply {
            this.text = text
            textSize = 15f
            setPadding(0, context.dp(4), 0, context.dp(8))
            addView(this)
        }

    /** صف تنقّل: عنوان + وصف، بيدوس يفتح شاشة. */
    fun LinearLayout.addNavRow(
        context: Context,
        title: String,
        subtitle: String,
        onClick: () -> Unit,
    ): LinearLayout {
        val row = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            isClickable = true
            setPadding(0, context.dp(10), 0, context.dp(10))
            setOnClickListener { onClick() }
        }
        row.addView(TextView(context).apply { text = title; textSize = 18f })
        if (subtitle.isNotEmpty()) {
            row.addView(TextView(context).apply { text = subtitle; textSize = 15f })
        }
        addView(row)
        addView(android.view.View(context).apply {
            layoutParams = ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                1,
            )
            setBackgroundColor(0x33000000)
        })
        return row
    }

    /** صف مفتاح on/off مربوط بمفتاح SharedPreferences. */
    fun LinearLayout.addSwitchRow(
        context: Context,
        title: String,
        subtitle: String,
        checked: Boolean,
        onChanged: (Boolean) -> Unit,
    ): SwitchCompat {
        val row = LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            setPadding(0, context.dp(8), 0, context.dp(8))
        }
        val texts = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f)
        }
        texts.addView(TextView(context).apply { text = title; textSize = 18f })
        if (subtitle.isNotEmpty()) {
            texts.addView(TextView(context).apply { text = subtitle; textSize = 15f })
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
            textSize = 18f
            setPadding(0, context.dp(10), 0, context.dp(2))
        })
        if (subtitle.isNotEmpty()) {
            addView(TextView(context).apply { text = subtitle; textSize = 15f })
        }
        val spinner = Spinner(context).apply {
            adapter = ArrayAdapter(context, android.R.layout.simple_spinner_item, options).apply {
                setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item)
            }
            setSelection(selectedIndex.coerceIn(options.indices))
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

    fun LinearLayout.addButton(
        context: Context,
        text: String,
        onClick: () -> Unit,
    ): Button = Button(context).apply {
        this.text = text
        textSize = 18f
        setOnClickListener { onClick() }
        addView(this)
    }
}
