package com.ousha.voiceaccess.engine;

/** Verbatim logic from jadx decompile of shipped 1.0.8 PhonemeNormalizer. */
public final class PhonemeNormalizer {
    public static final PhonemeNormalizer INSTANCE = new PhonemeNormalizer();
    private PhonemeNormalizer() {}
    public boolean isStripMark(int cp) {
        if (cp == 1600) return true;
        if ((1611 <= cp && cp < 1632) || cp == 1648) return true;
        if (1750 <= cp && cp < 1757) return true;
        if (1759 <= cp && cp < 1765) return true;
        if (1767 > cp || cp >= 1769) return 1770 <= cp && cp < 1774;
        return true;
    }
    public String normalize(String s) {
        if (s.length() == 0) return "";
        StringBuilder sb = new StringBuilder(s.length());
        int prev = -1, i = 0;
        while (i < s.length()) {
            int cp = s.codePointAt(i);
            i += Character.charCount(cp);
            if (cp != 32 && cp != 160) {
                if (cp == 1765) cp = 1608;
                else if (cp == 1766) cp = 1610;
                if (!isStripMark(cp) && cp != prev) { sb.appendCodePoint(cp); prev = cp; }
            }
        }
        return sb.toString().replace((char) 1577, (char) 1578).replace((char) 1607, (char) 1578);
    }
}
