package android.os;
public final class SystemClock {
    public static long simNowMs = -1;
    public static long elapsedRealtime() { return simNowMs >= 0 ? simNowMs : System.currentTimeMillis(); }
}
