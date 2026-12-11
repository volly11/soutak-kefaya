package com.ousha.voiceaccess.fix;

/**
 * 1.0.9 per-code variant-scan dedupe for TaughtFuzzy.scorePhrases.
 * Synonym rows of the same code (e.g. 5x ACTION:BACK) each scanned
 * 128 expected variants; the first scan alone reaches the outcome.
 * Skip a row's variant scan iff the same code was already scanned in
 * this call and (result >= 0.80 or scanned base >= this base + 0.10).
 * ThreadLocal: matcher now runs on worker + flush threads.
 */
public final class PhraseScanDedupe {
    private static final class State {
        final String[] codes = new String[16];
        final double[] results = new double[16];
        final double[] bases = new double[16];
        int count;
        String pendingCode;
        double pendingBase;
    }

    private static final ThreadLocal<State> LOCAL = new ThreadLocal<State>() {
        @Override protected State initialValue() { return new State(); }
    };

    private PhraseScanDedupe() {}

    public static void begin() {
        LOCAL.get().count = 0;
    }

    public static boolean shouldScan(String code, double base) {
        State s = LOCAL.get();
        for (int i = 0; i < s.count; i++) {
            if (s.codes[i].equals(code)) {
                if (s.results[i] >= 0.80) return false;
                if (s.bases[i] >= base + 0.10) return false;
                break;
            }
        }
        s.pendingCode = code;
        s.pendingBase = base;
        return true; // fail-open
    }

    public static void record(double result) {
        State s = LOCAL.get();
        String code = s.pendingCode;
        double base = s.pendingBase;
        if (code == null) return;
        s.pendingCode = null;
        for (int i = 0; i < s.count; i++) {
            if (s.codes[i].equals(code)) {
                if (result > s.results[i]) s.results[i] = result;
                if (base > s.bases[i]) s.bases[i] = base;
                return;
            }
        }
        if (s.count < s.codes.length) {
            s.codes[s.count] = code;
            s.results[s.count] = result;
            s.bases[s.count] = base;
            s.count++;
        }
    }
}
