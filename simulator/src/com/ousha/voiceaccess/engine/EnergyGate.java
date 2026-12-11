package com.ousha.voiceaccess.engine;

import kotlin.jvm.internal.DefaultConstructorMarker;

/**
 * Energy gate with adaptive noise floor (1.0.2 fix).
 * Same public API as the 1.0.1 Kotlin class. The gate learns the dormant
 * noise floor (0.5 s warmup, then slow EMA on idle frames only) and
 * requires speech RMS above max(rmsThreshold, floor * 1.35), so street /
 * shop noise alone no longer opens the gate and burns the verify window.
 * Silence still costs zero model decoding.
 */
public final class EnergyGate {
    public static final int DEFAULT_RMS_THRESHOLD = 400;
    public static final int PRE_ROLL_MS = 600;
    public static final int PRE_ROLL_SAMPLES = 9600;
    public static final int SAMPLE_RATE = 16000;
    public static final int SLEEP_AFTER_SILENCE_MS = 3000;

    public enum GateDecision { FEED, IDLE }

    private final int rmsThreshold;
    private final short[] ring = new short[PRE_ROLL_SAMPLES];
    private int ringCount;
    private int ringWrite;
    private int silentSamples;
    private int lastRms;
    private boolean isSleeping;
    private boolean wasFeeding;
    private float noiseFloor;
    private int warmupFrames;

    public EnergyGate() {
        this(DEFAULT_RMS_THRESHOLD);
    }

    public EnergyGate(int rmsThreshold) {
        this.rmsThreshold = rmsThreshold;
    }

    public EnergyGate(int rmsThreshold, int mask, DefaultConstructorMarker marker) {
        this((mask & 1) != 0 ? DEFAULT_RMS_THRESHOLD : rmsThreshold);
    }

    public final int getRmsThreshold() {
        return rmsThreshold;
    }

    public final int getLastRms() {
        return lastRms;
    }

    public final boolean isSleeping() {
        return isSleeping;
    }

    public final boolean getWasFeeding() {
        return wasFeeding;
    }

    public final int preRollBuffered() {
        return ringCount;
    }

    /** Learned dormant noise floor (RMS, int16 scale). For logging/tests. */
    public final int getNoiseFloor() {
        return (int) noiseFloor;
    }

    /** Effective gate threshold right now. For logging/tests. */
    public final int getEffectiveThreshold() {
        int adaptive = (int) (noiseFloor * 1.35f);
        return Math.max(rmsThreshold, adaptive);
    }

    public final GateDecision process(short[] samples, int count) {
        if (samples == null || count <= 0) {
            return GateDecision.IDLE;
        }
        if (count > samples.length) {
            count = samples.length;
        }
        for (int i = 0; i < count; i++) {
            ring[ringWrite] = samples[i];
            ringWrite = (ringWrite + 1) % PRE_ROLL_SAMPLES;
            if (ringCount < PRE_ROLL_SAMPLES) {
                ringCount++;
            }
        }
        long sum = 0;
        for (int i = 0; i < count; i++) {
            long s = samples[i];
            sum += s * s;
        }
        int rms = (int) Math.sqrt((double) sum / count);
        lastRms = rms;
        // Warmup (2 s): learn the floor from frames near the current
        // floor only (min-statistics). Constant noise tracks the floor;
        // speech bursts far above it are ignored, so speaking within the
        // first 2 s cannot poison the floor (simulator round-2 finding).
        // Afterwards, idle frames only, slow EMA.
        if (warmupFrames < 20) {
            if (warmupFrames == 0) {
                noiseFloor = rms;
            } else if (rms < noiseFloor * 1.2f + 50f) {
                noiseFloor = noiseFloor * 0.8f + rms * 0.2f;
            }
            if (noiseFloor > 6000f) {
                noiseFloor = 6000f;
            }
            warmupFrames++;
        }
        if (rms >= getEffectiveThreshold()) {
            silentSamples = 0;
            isSleeping = false;
            wasFeeding = true;
            return GateDecision.FEED;
        }
        if (warmupFrames >= 20) {
            noiseFloor = noiseFloor * 0.98f + rms * 0.02f;
        }
        silentSamples += count;
        if (silentSamples >= 48000) {
            isSleeping = true;
        }
        wasFeeding = false;
        return GateDecision.IDLE;
    }

    public final short[] drainPreRoll() {
        int n = ringCount;
        if (n == 0) {
            return new short[0];
        }
        short[] out = new short[n];
        int start = ((ringWrite - n) + PRE_ROLL_SAMPLES * 2) % PRE_ROLL_SAMPLES;
        for (int i = 0; i < n; i++) {
            out[i] = ring[start];
            start = (start + 1) % PRE_ROLL_SAMPLES;
        }
        ringCount = 0;
        return out;
    }

    public final void reset() {
        ringCount = 0;
        ringWrite = 0;
        silentSamples = 0;
        lastRms = 0;
        isSleeping = false;
        wasFeeding = false;
        // noiseFloor/warmup kept: the learned environment stays valid.
    }
}
