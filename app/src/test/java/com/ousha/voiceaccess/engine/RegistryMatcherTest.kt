package com.ousha.voiceaccess.engine

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

/**
 * Registry-matcher tests against the real registry.json
 * (app/src/test/resources/registry.json — a copy of the asset; keep in sync).
 *
 * The EXHAUSTIVE check (every one of the 146 proven forms maps to its
 * command) runs in the Python mirror — build/engine-test/matcher_test.py —
 * because it needs to parse the JSON independently. These Kotlin tests
 * cover the matching RULES with curated cases.
 */
class RegistryMatcherTest {

    private fun matcher(provider: RegistryMatcher.LearnedProvider? = null): RegistryMatcher {
        val stream = javaClass.classLoader!!.getResourceAsStream("registry.json")
            ?: throw IllegalStateException("test resource registry.json missing")
        return RegistryMatcher(stream, provider)
    }

    @Test
    fun registryLoads() {
        val m = matcher()
        // 53 proven entries with forms (the 54th, NUM_2, lost its only form
        // in stage 5 — تنن collapsed to تن and false-fired inside words —
        // and the 55th, WAKE_BATAL, has status NEEDS_ENROLLMENT and no
        // forms; both are skipped by design). 143 proven forms (146 - 3
        // dropped smear forms: فت/ففت/تنن).
        assertEquals(53, m.entryCount)
        assertEquals(143, m.formCount)
    }

    @Test
    fun longestMatchFirst_bumpFamily() {
        val m = matcher()
        assertEquals("BUMP_INDUSTRIAL", m.match("مطبصناعن")?.command)
        assertEquals("مطبصناعن", m.match("مطبصناعن")?.matchedForm)
        assertEquals("BUMP_INDUSTRIAL", m.match("مطبصنعن")?.command)
        // بلاغ مطب beats bare مطب (longer form wins).
        assertEquals("BLAG_BUMP", m.match("بلاغمطب")?.command)
        assertEquals("BLAG_BUMP", m.match("بلاغلمطب")?.command)
        assertEquals("BUMP", m.match("مطب")?.command)
        // Inside a longer stream the industrial form still wins.
        assertEquals("BUMP_INDUSTRIAL", m.match("ءعضرمطبصنعن")?.command)
    }

    @Test
    fun longestMatchFirst_carBeatsNearest() {
        val m = matcher()
        // "عربيتي" contains "رب" — longest-match-first must win (rule 1),
        // and the bare-اقرب gate (rule 4) is the second line of defence.
        assertEquals("WHERE_IS_MY_CAR", m.match("عربيتي")?.command)
        assertEquals("WHERE_IS_MY_CAR", m.match("فينعربيتي")?.command)
        assertEquals("WHERE_IS_MY_CAR", m.match("فينعربيتي")?.command)
    }

    @Test
    fun nearestOnlyWithFollowingPlaceWord() {
        val m = matcher()
        // Bare اقرب, nothing after it: NO match.
        assertNull(m.match("ءرب"))
        assertNull(m.match("رب"))
        // اقرب + place word: the full phrase wins.
        assertEquals("NEAREST_MOSQUE", m.match("ءربمسجد")?.command)
        assertEquals("NEAREST_MOSQUE", m.match("ءعربمسجد")?.command)
        assertEquals("NEAREST_MOSQUE", m.match("ربنسجد")?.command)
        assertEquals("NEAREST_HOSPITAL", m.match("ءعربمستشفا")?.command)
        assertEquals("NEAREST_PHARMACY", m.match("ءعربسيدلي")?.command)
        assertEquals("NEAREST_GAS", m.match("ءربنز")?.command)
        assertEquals("NEAREST_ATM", m.match("ماكانتصرفت")?.command)
        assertEquals("NEAREST_ATM", m.match("صرفت")?.command)
        assertEquals("NEAREST_ATM", m.match("فرفت")?.command)
    }

    @Test
    fun keywordWithinPhrase() {
        val m = matcher()
        // rec6 r6_02: يا رادار + بلاغ كاميرا in one output.
        val all = m.matchAll("يرداربلاغكمرت").map { it.command }
        assertTrue(all.contains("BLAG_CAMERA"))
        assertTrue(all.contains("WAKE_RADAR"))
        // Longest single match is the report, not the wake word.
        assertEquals("BLAG_CAMERA", m.match("يرداربلاغكمرت")?.command)
    }

    @Test
    fun numbers() {
        val m = matcher()
        assertEquals("NUM_6", m.match("ستت")?.command)
        assertEquals("NUM_60", m.match("سكين")?.command)
        assertEquals("NUM_50", m.match("مسين")?.command)
        assertEquals("NUM_20", m.match("شرين")?.command)
        assertEquals("NUM_9", m.match("كس")?.command)
        assertEquals("NUM_3", m.match("قلاتا")?.command)
        // Stage 5 registry fix: the smear forms فت/ففت (NUM_6) and تنن
        // (NUM_2, collapsing to تن) were DROPPED — they false-fired inside
        // «افتح…» and other words. Clean ستت still works; تنن matches
        // nothing now («اتنين» is enrolled in-app instead).
        assertNull(m.match("تنن"))
        assertNull(m.match("فت"))
        assertNull(m.match("افتح"))
    }

    @Test
    fun fullPhraseUnitsNeverTheirParts() {
        val m = matcher()
        assertEquals("OPEN_HOME_MENU", m.match("افتحقيملرئيسيت")?.command)
        assertEquals("REPORT_BAD_ROAD", m.match("طريقغيرمحد")?.command)
        assertEquals("REPORT_BAD_ROAD", m.match("طريقترمحد")?.command)
        assertEquals("REPORT_BAD_ROAD2", m.match("طريقتسيء")?.command)
        assertEquals("NAV_HERE", m.match("الااهنا")?.command)
        // No bare form exists for these parts, so they match nothing alone.
        assertNull(m.match("طريق"))
        assertNull(m.match("الاا"))
    }

    @Test
    fun appOpeningAndNavigation() {
        val m = matcher()
        assertEquals("OPEN_CAMERA", m.match("افتحلكمر")?.command)
        assertEquals("OPEN_STORE", m.match("افتحملجربوغلبليش")?.command)
        assertEquals("OPEN_NOTES", m.match("افتحنوت")?.command)
        assertEquals("NAV_UP", m.match("اطلعلفوق")?.command)
        assertEquals("NAV_DOWN", m.match("نزل")?.command)
        assertEquals("NAV_BACK", m.match("رجعورا")?.command)
        assertEquals("NAV_FORWARD", m.match("بششلقدام")?.command)
        assertEquals("NAV_CLOSER", m.match("قربمني")?.command)
        assertEquals("HOME", m.match("روحلبيت")?.command)
    }

    @Test
    fun reportsAndPlaces() {
        val m = matcher()
        assertEquals("REPORT_BUMP", m.match("فيتنامطب")?.command)
        assertEquals("REPORT_CAMERA", m.match("فيتناكمرت")?.command)
        assertEquals("REPORT_TRAFFIC", m.match("لمكانزحمت")?.command)
        assertEquals("REPORT_TRAFFIC", m.match("شارزحمت")?.command)
        assertEquals("REPORT_BROKEN", m.match("لمكانمكسر")?.command)
        assertEquals("BLAG_TRAFFIC", m.match("بلاغزحمت")?.command)
        assertEquals("BLAG_BAD_ROAD", m.match("بلاغطريقترمحد")?.command)
        assertEquals("TRAFFIC", m.match("زحمت")?.command)
        assertEquals("TRAFFIC", m.match("سحمت")?.command)
        assertEquals("CAFE", m.match("قفه")?.command)
        assertEquals("PHARMACY", m.match("سيدلي")?.command)
        assertEquals("MOSQUE", m.match("مسجد")?.command)
        assertEquals("GAS", m.match("بنز")?.command)
    }

    @Test
    fun ambiguousCameraFormMapsToACameraAction() {
        // "كمر"/"كبر" are forms of BOTH OPEN_CAMERA and CAMERA — both open
        // the camera, so either command is correct.
        val m = matcher()
        val cmd = m.match("كمر")?.command
        assertTrue(cmd == "CAMERA" || cmd == "OPEN_CAMERA")
    }

    @Test
    fun rawDiacritizedInputMatchesToo() {
        // match() normalizes defensively — callers may pass raw text.
        val m = matcher()
        assertEquals("BUMP", m.match("مَطَببِب")?.command)
        assertEquals("WAKE_RADAR", m.match("يَاارَااضَاار")?.command)
    }

    @Test
    fun noMatchCases() {
        val m = matcher()
        assertNull(m.match(""))
        assertNull(m.match("xyz"))
        // Wake word يا بطل has NO proven forms yet (NEEDS_ENROLLMENT).
        assertNull(m.match("يابطل"))
    }

    @Test
    fun learnedEntriesWinOverStatic() {
        val provider = RegistryMatcher.LearnedProvider {
            listOf(
                RegistryMatcher.LearnedEntry(
                    label = "كاميرتي",
                    packageName = "com.example.camera",
                    forms = listOf("كمر"),
                ),
            )
        }
        val m = matcher(provider)
        // Learned "كمر" beats the static CAMERA/OPEN_CAMERA forms.
        assertEquals("كاميرتي", m.match("كمر")?.command)
    }

    @Test
    fun learnedLongerFormBeatsStaticShorter() {
        val provider = RegistryMatcher.LearnedProvider {
            listOf(
                RegistryMatcher.LearnedEntry(
                    label = "افتح كاميرتي",
                    packageName = "com.example.camera",
                    forms = listOf("افتحلكمر"),
                ),
            )
        }
        val m = matcher(provider)
        assertEquals("افتح كاميرتي", m.match("افتحلكمر")?.command)
    }

    @Test
    fun matchAllOnRec4FullStream() {
        // rec4 full decode (normalized): all five targets present.
        val m = matcher()
        val text = "برءعرضماكاانفرفتيرضاارءعربسيدليياايارادارءربمستشفااردارفنعربيتييدارروحلبيت"
        val found = m.matchAll(text).map { it.command }.toSet()
        assertTrue(found.contains("NEAREST_ATM"))
        assertTrue(found.contains("NEAREST_PHARMACY"))
        assertTrue(found.contains("NEAREST_HOSPITAL"))
        assertTrue(found.contains("WHERE_IS_MY_CAR"))
        assertTrue(found.contains("HOME"))
    }

    @Test
    fun matchAllOnRec6FullStream() {
        // rec6 full decode (normalized): all five phrases present.
        val m = matcher()
        val text = "ءعضرمطبصناعنياراداربلاغكمرتءرضاربلاغلمطبيارضربلاغزحمتيرضربلاغطريقلابمحد"
        val found = m.matchAll(text).map { it.command }.toSet()
        assertTrue(found.contains("BUMP_INDUSTRIAL"))
        assertTrue(found.contains("BLAG_CAMERA"))
        assertTrue(found.contains("BLAG_BUMP"))
        assertTrue(found.contains("BLAG_TRAFFIC"))
        assertTrue(found.contains("BLAG_BAD_ROAD"))
    }
}
