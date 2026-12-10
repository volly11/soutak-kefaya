package com.ousha.voiceaccess.engine

import org.junit.Assert.assertEquals
import org.junit.Test

/**
 * Normalizer tests — expected values hand-computed from the raw model
 * outputs in ~/workspace/radarbot-work/voice-test/NOTES.md (rec1–rec9).
 * The Kotlin port must behave EXACTLY like OushaSherpaMatcher.normalize().
 */
class PhonemeNormalizerTest {

    @Test
    fun stripsDiacriticsAndCollapsesRepeats() {
        // r1_02 'مَطَببِب' (مطب)
        assertEquals("مطب", PhonemeNormalizer.normalize("مَطَببِب"))
        // r1_03 'يَاارَااضَاار' (يا رادار, ض for د)
        assertEquals("ياراضار", PhonemeNormalizer.normalize("يَاارَااضَاار"))
        // r1_05 'يَاارَاادَاار' (يا رادار, clean)
        assertEquals("يارادار", PhonemeNormalizer.normalize("يَاارَاادَاار"))
    }

    @Test
    fun smallWawAndYehMapToLettersNotStripped() {
        // r3_04 'قَفِۦۦه' (كافيه, ق for ك) — ۦ is U+06E6 small yeh -> ي
        assertEquals("قفيت", PhonemeNormalizer.normalize("قَفِۦۦه"))
        // r4_08 'رُۥۥحلبَيت' (روح على البيت) — ۥ is U+06E5 small waw -> و
        assertEquals("روحلبيت", PhonemeNormalizer.normalize("رُۥۥحلبَيت"))
        // r5_13 'ططَرِۦۦسَييِء' (الطريق سيء)
        assertEquals("طريسيء", PhonemeNormalizer.normalize("ططَرِۦۦسَييِء"))
    }

    @Test
    fun unifiesTehMarbutaAndHehToTehEverywhere() {
        // بنزينه -> بنزينت (Egyptian pausal ت, mid-utterance too)
        assertEquals("بنزينت", PhonemeNormalizer.normalize("بَنزِۦۦنَه"))
        assertEquals("قفيت", PhonemeNormalizer.normalize("قفيه"))
    }

    @Test
    fun collapseRunsBeforeTehUnification() {
        // "هه" collapses to "ه" then becomes "ت" (one letter, not two).
        assertEquals("ت", PhonemeNormalizer.normalize("هه"))
        // "ةه" are different code points — no collapse — becomes "تت".
        assertEquals("تت", PhonemeNormalizer.normalize("ةه"))
    }

    @Test
    fun stripsTatweelAndSpaces() {
        assertEquals("مطب", PhonemeNormalizer.normalize("مـــطــب"))
        assertEquals("مطب", PhonemeNormalizer.normalize("مطب "))
        assertEquals("مطب", PhonemeNormalizer.normalize("مط ب"))
    }

    @Test
    fun slowSoloNumbers() {
        // rec9 'سِتتَت' (ستة, twice) — clean slow form, not the rapid-fire smear.
        // Collapse rule: "ستتت" -> "ست". The registry form "ستت" collapses
        // to "ست" too, so the matcher still pairs them (see RegistryMatcherTest).
        assertEquals("ست", PhonemeNormalizer.normalize("سِتتَت"))
        // rec8 'سِككِۦۦن' (ستين -> سكّين)
        assertEquals("سكين", PhonemeNormalizer.normalize("سِككِۦۦن"))
    }

    @Test
    fun emptyAndAlreadyNormalizedAreStable() {
        assertEquals("", PhonemeNormalizer.normalize(""))
        assertEquals("مطبصناعن", PhonemeNormalizer.normalize("مطبصناعن"))
    }
}
