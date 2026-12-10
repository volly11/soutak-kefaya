package com.ousha.voiceaccess.engine

import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.BatteryManager

/**
 * Per-listening-session battery + heat measurement (ARCHITECTURE.md
 * §MEASURE), so the user's phone test can judge battery drain and warmth.
 *
 * Logged to an on-device file by Worker D's SessionLog — never leaves the
 * phone. Settings → «البطارية والحرارة» shows the last session: drain
 * (%/hour) + peak temperature. NO numbers are claimed before his phone
 * test; these helpers only READ what the phone reports.
 *
 * Battery temperature comes from `BatteryManager.EXTRA_TEMPERATURE`,
 * which is in TENTHS of a degree Celsius — divide by 10. (Misbar's
 * slight warmth on his HONOR X7b was at the bottom of the phone, around
 * the charger port + mic area; the battery sensor is the closest
 * on-device proxy we have.)
 *
 * Pure functions taking Context — no UI imports, no singletons, no I/O.
 * A session is "in progress" while [SessionStats.endMs] == 0L.
 */
object EngineStats {

    /** One listening session. Unknown values use the documented sentinels. */
    data class SessionStats(
        val startMs: Long,
        val endMs: Long = 0L,
        val batteryStartPct: Int = -1,
        val batteryEndPct: Int = -1,
        val tempStartC: Float = Float.NaN,
        val tempPeakC: Float = Float.NaN,
        val tempEndC: Float = Float.NaN,
        val loadTimeMs: Long = 0L,
        val threads: Int = MisbarEngine.NUM_THREADS,
        val listenedMinutes: Float = 0f,
        val idleMinutes: Float = 0f,
    ) {
        /** Session length in minutes (0 while in progress). */
        val durationMinutes: Float
            get() = if (endMs > startMs) (endMs - startMs) / 60000f else 0f

        /**
         * Battery drain in %/hour, or null when it cannot be computed
         * (session too short, or battery readings missing).
         */
        val drainPerHour: Float?
            get() {
                if (endMs <= startMs || batteryStartPct < 0 || batteryEndPct < 0) return null
                val hours = (endMs - startMs) / 3600000f
                if (hours <= 0f) return null
                return (batteryStartPct - batteryEndPct) / hours
            }
    }

    /** Battery level 0–100, or -1 when the phone does not report it. */
    fun batteryPercent(context: Context): Int {
        val bm = context.getSystemService(Context.BATTERY_SERVICE) as? BatteryManager
            ?: return -1
        val pct = bm.getIntProperty(BatteryManager.BATTERY_PROPERTY_CAPACITY)
        return if (pct < 0) -1 else pct
    }

    /**
     * Battery temperature in °C, or null when unavailable.
     * `EXTRA_TEMPERATURE` is in tenths °C — hence the / 10f.
     */
    fun batteryTemperatureC(context: Context): Float? {
        val intent = context.registerReceiver(
            null,
            IntentFilter(Intent.ACTION_BATTERY_CHANGED),
        ) ?: return null
        val tenths = intent.getIntExtra(BatteryManager.EXTRA_TEMPERATURE, Int.MIN_VALUE)
        if (tenths == Int.MIN_VALUE) return null
        return tenths / 10f
    }

    /** Start a session: captures start time, battery %, temperature. */
    fun startSession(context: Context, loadTimeMs: Long, threads: Int): SessionStats {
        val temp = batteryTemperatureC(context) ?: Float.NaN
        return SessionStats(
            startMs = System.currentTimeMillis(),
            batteryStartPct = batteryPercent(context),
            tempStartC = temp,
            tempPeakC = temp,
            loadTimeMs = loadTimeMs,
            threads = threads,
        )
    }

    /**
     * Fold a fresh temperature reading into the session peak.
     * Call periodically while listening (e.g. once a minute).
     */
    fun recordPeakTemp(stats: SessionStats, tempC: Float): SessionStats {
        if (tempC.isNaN()) return stats
        val peak = if (stats.tempPeakC.isNaN()) tempC else maxOf(stats.tempPeakC, tempC)
        return stats.copy(tempPeakC = peak)
    }

    /** Same as [recordPeakTemp] but reads the temperature from the phone. */
    fun updatePeakTemp(context: Context, stats: SessionStats): SessionStats {
        val temp = batteryTemperatureC(context) ?: return stats
        return recordPeakTemp(stats, temp)
    }

    /**
     * Close a session: captures end time, battery %, temperature.
     * [listenedMinutes] = minutes the model was actually fed audio;
     * [idleMinutes] = minutes the [EnergyGate] held the model asleep.
     */
    fun endSession(
        context: Context,
        stats: SessionStats,
        listenedMinutes: Float,
        idleMinutes: Float,
    ): SessionStats {
        val temp = batteryTemperatureC(context) ?: Float.NaN
        val peak = when {
            temp.isNaN() -> stats.tempPeakC
            stats.tempPeakC.isNaN() -> temp
            else -> maxOf(stats.tempPeakC, temp)
        }
        return stats.copy(
            endMs = System.currentTimeMillis(),
            batteryEndPct = batteryPercent(context),
            tempEndC = temp,
            tempPeakC = peak,
            listenedMinutes = listenedMinutes,
            idleMinutes = idleMinutes,
        )
    }
}
