package com.ousha.voiceaccess.engine

/**
 * Phoneme normalizer for the Misbar engine output.
 *
 * Faithful Kotlin port of our own `OushaSherpaMatcher.normalize()` from the
 * Radar build (`~/workspace/radarbot-work/misbar-merge/OushaSherpaMatcher.java`).
 * The registry (registry.json) and the live recognizer output MUST be
 * normalized with exactly this function, on both sides, or matching breaks.
 *
 * Rules (in this exact order — do not reorder):
 *   1. Map U+06E5 (small waw) -> و, U+06E6 (small yeh) -> ي.
 *      The model uses them INSTEAD of و / ي; stripping them deletes a letter.
 *   2. Strip Arabic diacritics / tanween / tashkeel / tatweel.
 *   3. Collapse runs of the same letter to one (madd-length repeats, e.g.
 *      "اااااا" -> "ا", "مَطَببِب" -> "مطب").
 *   4. Unify ة / ه -> ت EVERYWHERE (not just word-final): the model writes
 *      the word-final ة/ه sound mid-utterance too ("قفيه" inside a long
 *      stream is the same word as standalone "قفيت").
 *   5. Remove spaces (the stream output is one continuous phoneme run).
 *
 * Note the collapse (3) runs BEFORE the ة/ه -> ت replacement (4), exactly
 * as in the Java original: "هه" collapses to "ه" then becomes "ت", while
 * "ةه" stays two letters and becomes "تت".
 *
 * Pure Kotlin — no Android dependency, unit-testable on the JVM.
 */
object PhonemeNormalizer {

    /** True for code points stripped by [normalize] (rule 2). */
    fun isStripMark(cp: Int): Boolean {
        if (cp == 0x0640) return true                       // tatweel
        if (cp in 0x064B..0x065F) return true               // tanween/harakat/shadda/sukun
        if (cp == 0x0670) return true                       // dagger alef
        if (cp in 0x06D6..0x06DC) return true               // Quranic marks
        if (cp in 0x06DF..0x06E4) return true
        if (cp in 0x06E7..0x06E8) return true
        if (cp in 0x06EA..0x06ED) return true
        return false
    }

    /** Normalize diacritized phoneme text to the registry's canonical form. */
    fun normalize(s: String): String {
        if (s.isEmpty()) return ""
        val sb = StringBuilder(s.length)
        var prev = -1
        var i = 0
        while (i < s.length) {
            var cp = s.codePointAt(i)
            i += Character.charCount(cp)
            if (cp == 0x06E5) cp = 0x0648      // small waw -> و
            else if (cp == 0x06E6) cp = 0x064A // small yeh -> ي
            else if (cp == ' '.code || cp == 0x00A0) continue
            if (isStripMark(cp)) continue
            if (cp == prev) continue           // collapse runs
            sb.appendCodePoint(cp)
            prev = cp
        }
        // ة / ه -> ت everywhere (see class doc rule 4).
        var out = sb.toString()
        out = out.replace('ة', 'ت').replace('ه', 'ت')
        return out
    }
}
