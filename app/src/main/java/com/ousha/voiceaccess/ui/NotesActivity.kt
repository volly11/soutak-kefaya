package com.ousha.voiceaccess.ui

import android.os.Bundle
import android.view.ViewGroup
import android.widget.EditText
import android.widget.LinearLayout
import android.widget.TextView
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity
import com.ousha.voiceaccess.ui.UiKit.dp
import java.io.File

/**
 * «ملاحظاتك» (PLAN §8.2 — بديل «ابعت ملاحظات» لجوجل): ملاحظات محلية
 * بتتكتب وتتحفظ على التليفون فقط — لا تُرسل أبدًا لأي حد.
 */
class NotesActivity : AppCompatActivity() {

    private lateinit var notesFile: File
    private lateinit var field: EditText

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        notesFile = File(filesDir, FILE_NAME)

        val root = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(20), dp(16), dp(20), dp(24))
        }
        root.addView(TextView(this).apply {
            text = "ملاحظاتك"
            textSize = 24f
            setTypeface(typeface, android.graphics.Typeface.BOLD)
        })
        root.addView(TextView(this).apply {
            text = "اكتب أي ملاحظة عن البرنامج — بتتحفظ على تليفونك بس، ومش بتتبعت لأي حد."
            textSize = 17f
        })
        field = EditText(this).apply {
            setText(if (notesFile.exists()) notesFile.readText() else "")
            textSize = 17f
            minLines = 10
            gravity = android.view.Gravity.TOP
            layoutParams = LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                0,
                1f,
            )
        }
        root.addView(field)
        root.addView(android.widget.Button(this).apply {
            text = "حفظ"
            textSize = 18f
            setOnClickListener { saveNotes(showToast = true) }
        })
        root.addView(TextView(this).apply {
            text = "ملاحظاتك محلية 100% — مفيش إنترنت في البرنامج أصلًا."
            textSize = 15f
        })
        setContentView(root)
    }

    override fun onPause() {
        super.onPause()
        saveNotes(showToast = false)
    }

    private fun saveNotes(showToast: Boolean) {
        try {
            notesFile.writeText(field.text.toString())
            if (showToast) Toast.makeText(this, "اتحفظت على تليفونك", Toast.LENGTH_SHORT).show()
        } catch (_: Exception) {
            if (showToast) Toast.makeText(this, "مقدرتش أحفظ — جرّب تاني", Toast.LENGTH_LONG).show()
        }
    }

    companion object {
        private const val FILE_NAME = "notes.txt"
    }
}
