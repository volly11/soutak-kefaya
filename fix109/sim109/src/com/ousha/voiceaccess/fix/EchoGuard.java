package com.ousha.voiceaccess.fix;

import android.os.SystemClock;
import android.util.Log;

public final class EchoGuard {
    private static final long PROVISIONAL_MS = 1800;
    private static final String TAG = "SoutakFix";
    private static final long TAIL_MS = 300;
    private static volatile long muteUntilMs = 0;
    private static volatile int pendingClips = 0;
    private static volatile boolean mutedFrameSeen = false;
    private static volatile boolean unmutePending = false;
    private static volatile int commandMisses = 0;

    private EchoGuard() {
    }

    public static synchronized void clipRequested() {
        synchronized (EchoGuard.class) {
            pendingClips++;
            long elapsedRealtime = SystemClock.elapsedRealtime() + PROVISIONAL_MS;
            if (elapsedRealtime > muteUntilMs) {
                muteUntilMs = elapsedRealtime;
            }
            Log.i(TAG, "echo guard: clip requested, mic muted");
        }
    }

    public static synchronized void clipStarted(int i) {
        synchronized (EchoGuard.class) {
            long j = i > 0 ? i : 900L;
            long elapsedRealtime = SystemClock.elapsedRealtime() + j + TAIL_MS;
            if (elapsedRealtime > muteUntilMs) {
                muteUntilMs = elapsedRealtime;
            }
            Log.i(TAG, "echo guard: clip started dur=" + j + "ms, mute +" + (TAIL_MS + j) + "ms");
        }
    }

    public static synchronized void clipFinished() {
        synchronized (EchoGuard.class) {
            if (pendingClips > 0) {
                pendingClips--;
            }
            if (pendingClips == 0) {
                long elapsedRealtime = SystemClock.elapsedRealtime() + TAIL_MS;
                if (elapsedRealtime < muteUntilMs) {
                    muteUntilMs = elapsedRealtime;
                }
            }
            Log.i(TAG, "echo guard: clip finished, tail 300ms");
        }
    }

    public static boolean isMuted() {
        return SystemClock.elapsedRealtime() < muteUntilMs;
    }

    public static synchronized boolean noteMutedFrame() {
        synchronized (EchoGuard.class) {
            if (mutedFrameSeen) {
                return false;
            }
            mutedFrameSeen = true;
            unmutePending = true;
            return true;
        }
    }

    public static synchronized boolean consumeUnmute() {
        synchronized (EchoGuard.class) {
            if (unmutePending && !isMuted()) {
                unmutePending = false;
                mutedFrameSeen = false;
                Log.i(TAG, "echo guard: mic unmuted");
                return true;
            }
            return false;
        }
    }

    public static boolean isEchoOnly(String str) {
        if (str == null || str.length() == 0) {
            return true;
        }
        StringBuilder sb = new StringBuilder(str.length());
        char c = 0;
        for (int i = 0; i < str.length(); i++) {
            char charAt = str.charAt(i);
            if (charAt != ' ' && charAt != 160 && charAt != 1600 && ((charAt < 1611 || charAt > 1631) && charAt != 1648)) {
                if (charAt == 1577 || charAt == 1607) {
                    charAt = 1578;
                }
                if (charAt != c) {
                    sb.append(charAt);
                    c = charAt;
                }
            }
        }
        String sb2 = sb.toString();
        while (sb2.length() > 0 && (sb2.charAt(0) == 1569 || sb2.charAt(0) == 1581)) {
            sb2 = sb2.substring(1);
        }
        if (sb2.length() > 7 || !(sb2.contains("جاهز") || sb2.contains("جاتز") || sb2.contains("جاحز") || sb2.contains("جاحس") || sb2.contains("جاهس"))) {
            return (sb2.length() <= 11 && (sb2.contains("فهمتش") || sb2.contains("فحمتش") || sb2.contains("فهمتشت") || sb2.contains("مافتمتش") || sb2.contains("مافحمتش"))) || sb2.equals("عيدتاني") || sb2.equals("عيتاني") || sb2.equals("عيدتاتي");
        }
        return true;
    }

    public static synchronized void onWake() {
        synchronized (EchoGuard.class) {
            commandMisses = 0;
        }
    }

    public static synchronized void resetCommand() {
        synchronized (EchoGuard.class) {
            commandMisses = 0;
        }
    }

    public static synchronized int onCommandMiss() {
        int i;
        synchronized (EchoGuard.class) {
            commandMisses++;
            Log.i(TAG, "command window: miss " + commandMisses);
            i = commandMisses;
        }
        return i;
    }
}
