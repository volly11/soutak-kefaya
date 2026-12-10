package com.ousha.voiceaccess.ui

import android.content.pm.PackageManager
import android.os.Bundle
import android.view.ViewGroup
import android.widget.BaseAdapter
import android.widget.EditText
import android.widget.LinearLayout
import android.widget.ListView
import android.widget.TextView
import android.widget.Toast
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity
import com.ousha.voiceaccess.data.TaughtStore
import com.ousha.voiceaccess.ui.UiKit.dp

/**
 * «برامجي اللي علّمتها» (PLAN §9.2): قائمة/تعديل/حذف التعلمات.
 * لو برنامج اتمسح من التليفون، تعليمه بيتعلّم عليه «مش موجود».
 */
class MyTaughtAppsActivity : AppCompatActivity() {

    private lateinit var store: TaughtStore
    private lateinit var listView: ListView
    private var rows: List<TaughtStore.TaughtRow> = emptyList()

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        store = TaughtStore(this)
        val root = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(20), dp(16), dp(20), dp(24))
        }
        root.addView(TextView(this).apply {
            text = "برامجي اللي علّمتها"
            textSize = 24f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
        })
        root.addView(TextView(this).apply {
            text = "دوس على أي برنامج عشان تعدّل اسمه أو تمسحه."
            textSize = 17f
        })
        listView = ListView(this).apply {
            layoutParams = LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT,
            )
        }
        root.addView(listView)
        setContentView(root)

        listView.setOnItemClickListener { _, _, position, _ ->
            showEditDialog(rows[position])
        }
    }

    override fun onResume() {
        super.onResume()
        refresh()
    }

    private fun refresh() {
        rows = store.allRows()
        listView.adapter = object : BaseAdapter() {
            override fun getCount(): Int = rows.size
            override fun getItem(position: Int): Any = rows[position]
            override fun getItemId(position: Int): Long = rows[position].id

            override fun getView(position: Int, convertView: android.view.View?, parent: ViewGroup): android.view.View {
                val rowView = (convertView as? LinearLayout) ?: LinearLayout(this@MyTaughtAppsActivity).apply {
                    orientation = LinearLayout.VERTICAL
                    setPadding(dp(4), dp(10), dp(4), dp(10))
                }
                rowView.removeAllViews()
                val row = rows[position]
                val installed = isInstalled(row.packageName)
                rowView.addView(TextView(this@MyTaughtAppsActivity).apply {
                    text = row.label + if (installed) "" else " — مش موجود"
                    textSize = 18f
                    setTypeface(typeface, android.graphics.Typeface.BOLD)
                })
                rowView.addView(TextView(this@MyTaughtAppsActivity).apply {
                    text = "${row.packageName} • استُخدم ${row.useCount} مرة"
                    textSize = 15f
                })
                return rowView
            }
        }
        if (rows.isEmpty()) {
            Toast.makeText(this, "لسه مفيش برامج متعلَّمة", Toast.LENGTH_SHORT).show()
        }
    }

    private fun isInstalled(packageName: String): Boolean {
        if (packageName == TaughtStore.WAKE_COMMAND ||
            packageName.startsWith(TaughtStore.NUMBER_COMMAND_PREFIX)
        ) return true // تسجيلات نظام (كلمة تنبيه/أرقام) مش برامج.
        return try {
            @Suppress("DEPRECATION")
            packageManager.getApplicationInfo(packageName, 0)
            true
        } catch (_: PackageManager.NameNotFoundException) {
            false
        }
    }

    private fun showEditDialog(row: TaughtStore.TaughtRow) {
        val input = EditText(this).apply {
            setText(row.label)
            textSize = 18f
        }
        AlertDialog.Builder(this)
            .setTitle("عدّل أو امسح")
            .setMessage("الحزمة: ${row.packageName}")
            .setView(input)
            .setPositiveButton("حفظ") { _, _ ->
                val newLabel = input.text.toString().trim()
                if (newLabel.isEmpty()) {
                    Toast.makeText(this, "الاسم مينفعش يبقى فاضي", Toast.LENGTH_SHORT).show()
                } else {
                    store.update(row.id, newLabel, row.forms)
                    Toast.makeText(this, "اتحفظ", Toast.LENGTH_SHORT).show()
                    refresh()
                }
            }
            .setNegativeButton("مسح") { _, _ ->
                store.delete(row.id)
                Toast.makeText(this, "اتمسح «${row.label}»", Toast.LENGTH_SHORT).show()
                refresh()
            }
            .setNeutralButton("إلغاء", null)
            .show()
    }
}
