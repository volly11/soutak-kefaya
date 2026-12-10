package com.ousha.voiceaccess

import android.content.Intent
import android.os.Bundle
import androidx.appcompat.app.AppCompatActivity
import com.ousha.voiceaccess.data.SoutakPrefs
import com.ousha.voiceaccess.ui.SettingsActivity
import com.ousha.voiceaccess.ui.SetupWizardActivity

/**
 * اللانشر: أول تشغيل يفتح معالج الإعداد (PLAN §5.1)، وبعد اكتماله يفتح
 * شاشة الإعدادات. لا واجهة هنا — توجيه بس.
 */
class MainActivity : AppCompatActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val setupDone = SoutakPrefs.shared(this)
            .getBoolean(SoutakPrefs.KEY_SETUP_COMPLETED, false)
        val target = if (setupDone) {
            Intent(this, SettingsActivity::class.java)
        } else {
            Intent(this, SetupWizardActivity::class.java)
        }
        startActivity(target)
        finish()
    }
}
