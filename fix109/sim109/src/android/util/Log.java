package android.util;
public final class Log {
    public static boolean verbose = true;
    public static int i(String t, String m) { if (verbose) System.out.println("LOG " + t + " " + m); return 0; }
    public static int w(String t, String m) { if (verbose) System.out.println("LOGW " + t + " " + m); return 0; }
}
