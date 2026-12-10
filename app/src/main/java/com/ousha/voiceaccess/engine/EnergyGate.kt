package com.ousha.voiceaccess.engine

/**
 * Cheap RMS energy gate over 16 kHz mic frames — the main battery/heat saver
 * (ARCHITECTURE.md §COOL, rule 3).
 *
 * How it works: every incoming mic frame passes this gate BEFORE the
 * recognizer. In silence the frames are NOT fed to the stream — the stream
 * object stays OPEN (no reset, no compute, no lost onset) and the model
 * sleeps. On speech energy, feeding resumes with the 0.6 s ring-buffer
 * pre-roll, so the wake-word onset is kept.
 *
 *   - Sleep after ~[SLEEP_AFTER_SILENCE_MS] of continuous silence.
 *   - Wake on any frame whose RMS reaches [DEFAULT_RMS_THRESHOLD].
 *   - No polling loops: this is purely reactive — the caller calls
 *     [process] once per AudioRecord frame and acts on the decision.
 *
 * Threshold scale (16-bit PCM, RMS of one frame):
 *   quiet room ......... ~100–300
 *   normal speech ...... ~1000–5000
 *   loud / close speech  >5000
 * The default 400 sits just above a quiet room and well below speech, so a
 * quiet room sleeps and a normal voice wakes. It is a `const` so Worker C
 * (ListeningService) can tune it from Settings later if the user's room is
 * noisier — do NOT hard-code a different value here without re-measuring.
 *
 * The mic + this gate still run while listening is on (AudioRecord needs
 * the CPU); the saving is in model inference, which sleeps in silence.
 *
 * Pure Kotlin — no Android dependency, unit-testable on the JVM.
 * Not thread-safe: call from one thread only (the mic thread).
 */
class EnergyGate(
    /** RMS threshold at/above which a frame counts as speech. */
    val rmsThreshold: Int = DEFAULT_RMS_THRESHOLD,
) {

    enum class GateDecision { FEED, IDLE }

    companion object {
        const val SAMPLE_RATE = 16000

        /** 0.6 s of pre-roll kept so the wake-word onset is never lost. */
        const val PRE_ROLL_MS = 600
        const val PRE_ROLL_SAMPLES = SAMPLE_RATE * PRE_ROLL_MS / 1000 // 9600

        /** Continuous silence after which the gate reports sleeping. */
        const val SLEEP_AFTER_SILENCE_MS = 3000

        /**
         * Default RMS threshold (16-bit scale). Quiet room ~100–300,
         * speech ~1000–5000. 400 = just above a quiet room.
         */
        const val DEFAULT_RMS_THRESHOLD = 400
    }

    /** RMS of the most recent frame (0 if no frame processed yet). */
    var lastRms: Int = 0
        private set

    /** True once [SLEEP_AFTER_SILENCE_MS] of silence has passed. */
    var isSleeping: Boolean = false
        private set

    /** True when the previous frame was speech (used to detect wake edges). */
    var wasFeeding: Boolean = false
        private set

    private val ring = ShortArray(PRE_ROLL_SAMPLES)
    private var ringWrite = 0
    private var ringCount = 0
    private var silentSamples = 0

    /**
     * Decide what to do with one mic frame.
     *
     * Always appends the frame to the pre-roll ring first, so
     * [drainPreRoll] can hand the caller the 0.6 s before the wake.
     *
     * Returns FEED when the frame is speech (or while speech continues),
     * IDLE when it is silence. When the decision flips IDLE -> FEED the
     * caller MUST call [drainPreRoll] first and feed that to the stream
     * before the current frame, otherwise the wake-word onset is lost.
     */
    fun process(samples: ShortArray, count: Int): GateDecision {
        if (count <= 0) return GateDecision.IDLE

        // 1. Always keep the last 0.6 s in the ring (pre-roll).
        var n = 0
        while (n < count) {
            ring[ringWrite] = samples[n]
            ringWrite = (ringWrite + 1) % PRE_ROLL_SAMPLES
            if (ringCount < PRE_ROLL_SAMPLES) ringCount++
            n++
        }

        // 2. RMS of this frame (Long sum — no overflow: 32768^2 * count).
        var sumSq = 0L
        for (i in 0 until count) {
            val v = samples[i].toLong()
            sumSq += v * v
        }
        val rms = kotlin.math.sqrt(sumSq.toDouble() / count).toInt()
        lastRms = rms

        return if (rms >= rmsThreshold) {
            silentSamples = 0
            isSleeping = false
            wasFeeding = true
            GateDecision.FEED
        } else {
            silentSamples += count
            if (silentSamples >= SAMPLE_RATE * SLEEP_AFTER_SILENCE_MS / 1000) {
                isSleeping = true
            }
            wasFeeding = false
            GateDecision.IDLE
        }
    }

    /**
     * The buffered pre-roll (oldest sample first), then clears the ring.
     * Call it exactly once per IDLE -> FEED transition and feed the result
     * to the stream before the waking frame.
     */
    fun drainPreRoll(): ShortArray {
        if (ringCount == 0) return ShortArray(0)
        val out = ShortArray(ringCount)
        // Oldest sample is at (ringWrite - ringCount).
        var idx = (ringWrite - ringCount + PRE_ROLL_SAMPLES * 2) % PRE_ROLL_SAMPLES
        for (i in out.indices) {
            out[i] = ring[idx]
            idx = (idx + 1) % PRE_ROLL_SAMPLES
        }
        ringCount = 0
        return out
    }

    /** How many pre-roll samples are currently buffered (0..9600). */
    fun preRollBuffered(): Int = ringCount

    /** Clear the ring, the silence counter and the sleep state. */
    fun reset() {
        ringCount = 0
        ringWrite = 0
        silentSamples = 0
        lastRms = 0
        isSleeping = false
        wasFeeding = false
    }
}

/**
 * Top-level alias for the public engine API: callers import
 * `com.ousha.voiceaccess.engine.GateDecision` (ListeningService does).
 * The enum itself stays nested in [EnergyGate] — this is the same type.
 */
typealias GateDecision = EnergyGate.GateDecision
