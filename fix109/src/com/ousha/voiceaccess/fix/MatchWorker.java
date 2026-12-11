package com.ousha.voiceaccess.fix;

import com.ousha.voiceaccess.engine.RegistryMatcher;

/**
 * 1.0.9: matching off the audio loop thread.
 * Latest-wins mailbox: loop thread submits the newest cumulative norm,
 * worker thread runs RegistryMatcher.match, loop polls the completed
 * result for exactly that norm. Captured TaughtFuzzy side-channel values
 * are restored on the loop thread at poll time so the existing
 * StreamAligner gate reads coherent kind/score/tail.
 */
public final class MatchWorker {
    private static final Object LOCK = new Object();
    private static RegistryMatcher matcher;
    private static String pendingNorm;
    private static String lastSubmittedNorm;
    private static String doneNorm;
    private static RegistryMatcher.MatchResult doneResult;
    private static String doneKind;
    private static double doneScore;
    private static double doneTail;
    private static Thread thread;

    public static volatile String capKind;
    public static volatile double capScore;
    public static volatile double capTail;
    public static volatile long lastMatchMs;
    public static volatile RegistryMatcher.MatchResult lastResult;

    private MatchWorker() {}

    /** Returns the match result for {@code norm} if the worker finished it,
     *  otherwise submits it (latest-wins) and returns null. A null result
     *  from the matcher itself is indistinguishable from not-ready; both
     *  mean "no fire this chunk" to the caller, same as 1.0.8. */
    public static RegistryMatcher.MatchResult pollOrSubmit(RegistryMatcher m, String norm) {
        if (m == null || norm == null) return null;
        synchronized (LOCK) {
            if (doneNorm != null && doneNorm.equals(norm)) {
                capKind = doneKind;
                capScore = doneScore;
                capTail = doneTail;
                TaughtFuzzy.lastKind = doneKind;
                TaughtFuzzy.lastScore = doneScore;
                TaughtFuzzy.lastTail = doneTail;
                RegistryMatcher.MatchResult r = doneResult;
                lastResult = r;
                doneNorm = null;
                doneResult = null;
                return r;
            }
            matcher = m;
            if (!norm.equals(lastSubmittedNorm)) {
                lastSubmittedNorm = norm;
                pendingNorm = norm;
                ensureThreadLocked();
                LOCK.notifyAll();
            }
            return null;
        }
    }

    private static void ensureThreadLocked() {
        if (thread != null && thread.isAlive()) return;
        thread = new Thread(new Runnable() {
            @Override public void run() { loop(); }
        }, "soutak-match");
        thread.setDaemon(true);
        thread.start();
    }

    private static void loop() {
        while (true) {
            RegistryMatcher m;
            String norm;
            synchronized (LOCK) {
                while (pendingNorm == null) {
                    try { LOCK.wait(); } catch (InterruptedException e) { return; }
                }
                norm = pendingNorm;
                pendingNorm = null;
                m = matcher;
            }
            long t0 = System.currentTimeMillis();
            RegistryMatcher.MatchResult r = null;
            String kind = null;
            double score = 0, tail = 0;
            try {
                r = m.match(norm);
                kind = TaughtFuzzy.lastKind;
                score = TaughtFuzzy.lastScore;
                tail = TaughtFuzzy.lastTail;
            } catch (Throwable ignored) {
            }
            lastMatchMs = System.currentTimeMillis() - t0;
            synchronized (LOCK) {
                // Only publish if this is still the newest request;
                // a newer pending norm makes this result stale.
                if (pendingNorm == null && norm.equals(lastSubmittedNorm)) {
                    doneNorm = norm;
                    doneResult = r;
                    doneKind = kind;
                    doneScore = score;
                    doneTail = tail;
                }
            }
        }
    }
}
