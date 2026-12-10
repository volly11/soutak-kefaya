package com.ousha.voiceaccess.ui

import android.os.Bundle
import androidx.appcompat.app.AppCompatActivity
import com.ousha.voiceaccess.data.SessionLog
import com.ousha.voiceaccess.ui.UiKit.addBody
import com.ousha.voiceaccess.ui.UiKit.addNote
import com.ousha.voiceaccess.ui.UiKit.addSection
import com.ousha.voiceaccess.ui.UiKit.addTitle
import com.ousha.voiceaccess.ui.UiKit.screenRoot

/**
 * عن البرنامج: الاسم والنسخة + «Powered by Moonshine AI» (شرط رخصة Moonshine
 * غير التجارية — لازم يظهر بوضوح) + نص رخصة Moonshine الكامل من
 * assets/moonshine-LICENSE.txt + معلومات المحرك + إحصائيات البطارية/الحرارة.
 */
class AboutActivity : AppCompatActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val (scroll, column) = screenRoot(this)
        setContentView(scroll)

        column.addTitle(this, "صوتك كفايه")
        column.addBody(this, "النسخة: ${appVersion()}")

        // شرط رخصة Moonshine — بارز، مش في الهامش.
        column.addSection(this, "Powered by Moonshine AI")
        column.addBody(
            this,
            "الإملاء الحر في البرنامج بيستخدم نموذج Moonshine Base Arabic v2 " +
                "(رخصة مجتمع Moonshine — غير تجارية).",
        )

        column.addSection(this, "المحرك")
        column.addBody(this, "محرك السمع: مسبار — Zipformer v3.1 int8 (sherpa-onnx 2.0.4)، أوفلاين بالكامل.")
        column.addBody(this, "النموذج بيتحمّل عند الطلب بس، وبيتفرّغ لما الاستماع يوقف — عشان البطارية والحرارة.")

        column.addSection(this, "البطارية والحرارة")
        column.addBody(this, SessionLog.describeLastSession(this))
        column.addNote(this, "الأرقام دي من سجل جلسات فعلي على تليفونك — مفيش رقم متدَّعى قبل اختبار التليفون.")

        column.addSection(this, "رخصة Moonshine")
        column.addBody(this, readLicense())
    }

    @Suppress("DEPRECATION")
    private fun appVersion(): String {
        return try {
            val info = packageManager.getPackageInfo(packageName, 0)
            "${info.versionName} (كود ${info.versionCode})"
        } catch (_: Exception) {
            "1.0"
        }
    }

    private fun readLicense(): String {
        return try {
            assets.open("moonshine-LICENSE.txt").bufferedReader().use { it.readText() }
        } catch (_: Exception) {
            "ملف رخصة Moonshine مش موجود في النسخة دي — لازم يتواجد في assets/moonshine-LICENSE.txt قبل النشر."
        }
    }
}
