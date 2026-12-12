package com.ousha.voiceaccess.engine;

/**
 * Adapter from TinyASR's clean word text to the matcher's input.
 *
 * TinyASR outputs punctuated Egyptian Arabic WITH word spaces
 * ("افتح برنامج علي اكسبرس."). The matcher (TaughtFuzzy / Fix112
 * referenceMatch) flex-normalizes its input internally — strips spaces,
 * folds alef/hamza, collapses repeats, maps ة/ه to ت — so the adapter's
 * job is only what NO downstream normalizer does:
 *
 *   1. Strip punctuation (".", "،", "؟", "!", "؛", ":", quotes, "…").
 *      Neither FlexMatch nor PhonemeNormalizer strips these, and a
 *      trailing "." would otherwise ride into the matcher.
 *   2. Strip diacritics / tanween / tashkeel / tatweel (same code points
 *      as PhonemeNormalizer.isStripMark).
 *   3. Fold letter variants the matcher expects folded anyway, but
 *      WITHOUT destroying word shape: ؤ -> و, ئ -> ي, أ/إ/آ -> ا, ى -> ي,
 *      ة -> ه (Egyptian convention; the matcher maps ه -> ت downstream,
 *      so ة and ه end up equal either way).
 *   4. Map the small waw/yeh (U+06E5/U+06E6) to و/ي.
 *   5. Keep word boundaries (spaces) — the matcher strips them itself.
 *
 * NEVER pass TinyASR output through PhonemeNormalizer: it strips spaces
 * AND collapses repeats AND maps ة/ه -> ت in one pass, which is the
 * sherpa-phoneme-garble treatment. The adapter + the matcher's own
 * flex-normalize is the exact pipeline the pre-merge dispatch test
 * measured (TinyASR raw text -> choose -> 47/52 ar, 46/52 ar-EG).
 *
 * Pure Java — no Android dependency, unit-testable on the JVM.
 */
public final class ArabicTextAdapter {

    private ArabicTextAdapter() {
    }

    /** True for code points stripped by adapt() (rule 2). */
    public static boolean isStripMark(int cp) {
        if (cp == 0x0640) return true;                       // tatweel
        if (cp >= 0x064B && cp <= 0x065F) return true;       // tanween/harakat/shadda/sukun
        if (cp == 0x0670) return true;                       // dagger alef
        if (cp >= 0x06D6 && cp <= 0x06DC) return true;       // Quranic marks
        if (cp >= 0x06DF && cp <= 0x06E4) return true;
        if (cp >= 0x06E7 && cp <= 0x06E8) return true;
        if (cp >= 0x06EA && cp <= 0x06ED) return true;
        return false;
    }

    /** True for punctuation stripped by adapt() (rule 1). */
    public static boolean isPunctuation(int cp) {
        switch (cp) {
            case '.':
            case ',':
            case '?':
            case '!':
            case ':':
            case ';':
            case '"':
            case '\'':
            case '(':
            case ')':
            case '[':
            case ']':
            case 0x060C: // ، Arabic comma
            case 0x061B: // ؛ Arabic semicolon
            case 0x061F: // ؟ Arabic question mark
            case 0x066B: // ٫ Arabic decimal separator
            case 0x066C: // ٬ Arabic thousands separator
            case 0x06D4: // ۔ Arabic full stop
            case 0x2026: // …
            case 0x00AB: // «
            case 0x00BB: // »
                return true;
            default:
                return false;
        }
    }

    /**
     * Adapt TinyASR text for the matcher. Returns "" for null/blank.
     * Idempotent with the matcher's flex-normalize: adapt(adapt(s)) ==
     * adapt(s), and flex(adapt(s)) == flex(s minus punctuation).
     */
    public static String adapt(String s) {
        if (s == null) return "";
        StringBuilder sb = new StringBuilder(s.length());
        int i = 0;
        while (i < s.length()) {
            int cp = s.codePointAt(i);
            i += Character.charCount(cp);
            if (cp == 0x06E5) cp = 0x0648;      // small waw -> و
            else if (cp == 0x06E6) cp = 0x064A; // small yeh -> ي
            else if (cp == 0x0624) cp = 0x0648; // ؤ -> و
            else if (cp == 0x0626) cp = 0x064A; // ئ -> ي
            else if (cp == 0x0622 || cp == 0x0623 || cp == 0x0625) cp = 0x0627; // أ/إ/آ -> ا
            else if (cp == 0x0649) cp = 0x064A; // ى -> ي
            else if (cp == 0x0629) cp = 0x0647; // ة -> ه
            if (isPunctuation(cp)) continue;
            if (isStripMark(cp)) continue;
            sb.appendCodePoint(cp);
        }
        // Collapse whitespace runs to single spaces and trim.
        String out = sb.toString();
        StringBuilder sb2 = new StringBuilder(out.length());
        boolean lastSpace = true; // trims leading whitespace
        for (int j = 0; j < out.length(); j++) {
            char c = out.charAt(j);
            boolean sp = (c == ' ' || c == '\u00A0' || c == '\t'
                    || c == '\n' || c == '\r');
            if (sp) {
                if (!lastSpace) sb2.append(' ');
                lastSpace = true;
            } else {
                sb2.append(c);
                lastSpace = false;
            }
        }
        // Trim a single trailing space if present.
        int len = sb2.length();
        if (len > 0 && sb2.charAt(len - 1) == ' ') sb2.setLength(len - 1);
        return sb2.toString();
    }
}
