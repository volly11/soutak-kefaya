package com.ousha.voiceaccess.data

import android.content.Context
import com.ousha.voiceaccess.engine.EngineStats
import org.json.JSONObject
import java.io.File

/**
 * سجل البطارية والحرارة لكل جلسة استماع (ARCHITECTURE.md §MEASURE).
 *
 * سطر JSON واحد لكل جلسة في ملف داخل مجلد ملفات التطبيق الخاص
 * (context.filesDir) — الملف لا يغادر التليفون أبدًا، ولا يُرسل لأي حد.
 * Worker C (الخدمة) بينده [appendSession] في نهاية كل جلسة، وشاشتا
 * الإعدادات وعن البرنامج بيعرضوا آخر جلسة بـ [describeLastSession].
 *
 * افتراض عقد (CONTRACT ASSUMPTION — لازم Worker B يطابقه أو يعدّل هنا):
 * حقول EngineStats.SessionStats المفترضة:
 * startMs/endMs: Long (مللي ثانية)، batteryStartPct/batteryEndPct: Int،
 * tempStartC/tempPeakC/tempEndC: Float (درجة مئوية، من
 * BatteryManager.EXTRA_TEMPERATURE ÷ 10)، loadTimeMs: Long، threads: Int،
 * listenedMinutes/idleMinutes: Float.
 */
object SessionLog {

    private const val FILE_NAME = "session_log.jsonl"

    /** يضيف جلسة كسطر JSON في نهاية الملف. */
    fun appendSession(context: Context, stats: EngineStats.SessionStats) {
        val json = JSONObject().apply {
            put("startMs", stats.startMs)
            put("endMs", stats.endMs)
            put("batteryStartPct", stats.batteryStartPct)
            put("batteryEndPct", stats.batteryEndPct)
            put("tempStartC", stats.tempStartC.toDouble())
            put("tempPeakC", stats.tempPeakC.toDouble())
            put("tempEndC", stats.tempEndC.toDouble())
            put("loadTimeMs", stats.loadTimeMs)
            put("threads", stats.threads)
            put("listenedMinutes", stats.listenedMinutes.toDouble())
            put("idleMinutes", stats.idleMinutes.toDouble())
        }
        try {
            File(context.filesDir, FILE_NAME).appendText(json.toString() + "\n")
        } catch (_: Exception) {
            // السجل تشخيصي فقط — فشله لا يوقف البرنامج ولا يظهر للمستخدم.
        }
    }

    /** يقرأ آخر جلسة مسجلة، أو null لو لسه مفيش جلسة. */
    fun lastSession(context: Context): EngineStats.SessionStats? {
        val file = File(context.filesDir, FILE_NAME)
        if (!file.exists()) return null
        return try {
            val lastLine = file.readLines().lastOrNull { it.isNotBlank() } ?: return null
            val json = JSONObject(lastLine)
            EngineStats.SessionStats(
                startMs = json.optLong("startMs"),
                endMs = json.optLong("endMs"),
                batteryStartPct = json.optInt("batteryStartPct"),
                batteryEndPct = json.optInt("batteryEndPct"),
                tempStartC = json.optDouble("tempStartC").toFloat(),
                tempPeakC = json.optDouble("tempPeakC").toFloat(),
                tempEndC = json.optDouble("tempEndC").toFloat(),
                loadTimeMs = json.optLong("loadTimeMs"),
                threads = json.optInt("threads"),
                listenedMinutes = json.optDouble("listenedMinutes").toFloat(),
                idleMinutes = json.optDouble("idleMinutes").toFloat(),
            )
        } catch (_: Exception) {
            null
        }
    }

    /**
     * وصف عربي قصير لآخر جلسة لعرضه في الإعدادات وعن البرنامج:
     * استهلاك البطارية (%/ساعة) + أعلى حرارة، أو «لسه مفيش جلسة».
     * لا أرقام تُدَّعى قبل اختبار التليفون — دي قراءة من سجل فعلي فقط.
     */
    fun describeLastSession(context: Context): String {
        val session = lastSession(context) ?: return "لسه مفيش جلسة"
        val durationHours = (session.endMs - session.startMs) / 3_600_000.0
        val drained = session.batteryStartPct - session.batteryEndPct
        val drainText = if (durationHours > 0.01) {
            val perHour = drained / durationHours
            "استهلاك البطارية %.1f%% في الساعة".format(perHour)
        } else {
            "استهلاك البطارية %d%% في الجلسة".format(drained)
        }
        return "%s • أعلى حرارة %.1f°م • استماع %.0f دقيقة".format(
            drainText,
            session.tempPeakC,
            session.listenedMinutes,
        )
    }
}
