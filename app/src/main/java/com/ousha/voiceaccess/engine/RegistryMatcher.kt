package com.ousha.voiceaccess.engine

import android.content.Context
import java.io.InputStream

/**
 * Registry matcher: phoneme text -> command.
 *
 * Input: normalized phoneme text (see [PhonemeNormalizer]) from the Misbar
 * streaming engine. Output: the command whose observed phoneme form
 * matches, or null.
 *
 * Rules (registry.json `match_rules`, proven in NOTES.md rec1–rec9):
 *   1. LONGEST-MATCH-FIRST: the longest form present wins
 *      ("مطب صناعي" > "بلاغ مطب" > "مطب"; "عربيتي" > "اقرب").
 *      Matched spans are blanked, so a shorter form can never re-fire
 *      inside an already-matched longer phrase.
 *   2. KEYWORD-WITHIN-PHRASE: a form matches anywhere inside the text
 *      ("يا رادار افتح الكاميرا" still contains "افتح الكاميرا").
 *   3. LEARNED-FIRST: entries the user taught ("علّم برنامج جديد",
 *      Worker D, SQLite `alias` table) are consulted BEFORE the static
 *      registry — even when a static form is longer.
 *   4. "اقرب" (bare NEAREST, forms "ءرب"/"رب") matches ONLY when followed
 *      by a place word (مسجد/صيدلية/مستشفى/بنزينه/صرافة/كافيه/مطعم).
 *      This is the second line of defence after rule 1: "عربيتي" contains
 *      "رب" as a substring, so a bare "رب" must never fire on its own.
 *      ("مطعم" has no proven phoneme forms yet, so اقرب+مطعم cannot
 *      match until it is enrolled — see the registry's `to_enroll_in_app`.)
 *   5. Full-phrase units, never their parts alone: "افتح القايمة الرئيسية"
 *      as one unit (never "قيم" alone), "طريق+غير+ممهّد" and "طريق+سيء"
 *      as units (never "طريق" alone), "تعال هنا" as one unit (never "الاا"
 *      alone). The registry simply contains no bare forms for these, so
 *      the rule holds by construction — it is restated here so nobody
 *      adds a bare form later.
 *   6. The registry holds OBSERVED forms only, never dictionary spelling
 *      ("مطبصناعن", not "مطبصناعي"). Noisy forms are NOT registered
 *      (unstable — rely on clean forms + retry).
 *
 * [match] returns the single best match: learned first, then the longest
 * static form present (ties: earliest position). Callers that need every
 * command in one utterance (e.g. wake word + command, "يا رادار مطب")
 * use [matchAll], which is the faithful port of the Radar Java matcher
 * (`OushaSherpaMatcher.match()` — all matches, position order).
 *
 * Known limitation (inherited from the Java port, documented not fixed):
 * in RAPID continuous speech, two adjacent commands can share ONE letter
 * after collapse ("سبعت"+"تمانيت" share the ت, "قلاتا"+"اربعت" share
 * the ا) — the longer match blanks the shared letter, so the neighbour
 * drops (proven in build/engine-test/matcher_test.py, rec7a case).
 * Single-command use is unaffected: wake word + command never share a
 * boundary letter ("يارادارمطب", "ياراداربلاغكمرت", ...). Do not "fix"
 * this by weakening the blanking — it is what stops "مطب" re-firing
 * inside "مطب صناعي".
 *
 * The registry is parsed with a small hand-rolled JSON parser (below) on
 * purpose: it keeps this engine pure Kotlin with zero dependencies, so it
 * runs in local unit tests (org.json is stubbed out on the JVM) and stays
 * portable to the next program that reuses this engine.
 */
class RegistryMatcher(
    registryJson: InputStream,
    private val learnedProvider: LearnedProvider? = null,
) {

    /** One match: command id, the registry form that matched, its length. */
    data class MatchResult(val command: String, val matchedForm: String, val length: Int)

    /** One taught entry (Worker D implements the provider over SQLite). */
    data class LearnedEntry(val label: String, val packageName: String, val forms: List<String>)

    /** Supplies taught entries; consulted FIRST (rule 3). Nullable = none.
     *  A `fun interface` so callers can pass a lambda (tests do). */
    fun interface LearnedProvider {
        fun learnedForms(): List<LearnedEntry>
    }

    companion object {
        private const val REGISTRY_ASSET = "registry.json"

        /** The bare "اقرب" command — gated by rule 4. */
        private const val NEAREST_COMMAND = "NEAREST"

        /** Commands whose forms ARE place words (rule 4). */
        private val PLACE_COMMANDS = setOf("MOSQUE", "PHARMACY", "GAS", "CAFE")

        /** Commands whose non-"اقرب" forms are place cores (مستشفا، صرفت...). */
        private val PLACE_CORE_COMMANDS = setOf("NEAREST_HOSPITAL", "NEAREST_ATM")

        /** Load from the app's assets (`registry.json`). Null on any failure. */
        fun fromAssets(context: Context, learnedProvider: LearnedProvider? = null): RegistryMatcher? {
            return try {
                context.assets.open(REGISTRY_ASSET).use { RegistryMatcher(it, learnedProvider) }
            } catch (_: Exception) {
                null
            }
        }
    }

    private data class Entry(val form: String, val command: String)

    /** Static entries, longest form first (ties: form text, as in Java). */
    private val registry: List<Entry>

    /** Normalized place-word forms, for the NEAREST gate (rule 4). */
    private val placeForms: Set<String>

    /** Number of proven registry entries (commands) loaded. */
    val entryCount: Int get() = registry.map { it.command }.distinct().size

    /** Number of proven forms loaded. */
    val formCount: Int get() = registry.size

    init {
        val entries = ArrayList<Entry>()
        val parsed = JsonParser(registryJson.bufferedReader(Charsets.UTF_8).readText()).parse()
        val proven = (parsed as? Map<*, *>)?.get("proven") as? List<*> ?: emptyList<Any?>()
        for (raw in proven) {
            val obj = raw as? Map<*, *> ?: continue
            // Only proven entries ship as matchable: the wake word "يا بطل"
            // has status NEEDS_ENROLLMENT and no forms — it must be
            // enrolled in-app (Worker D) before it can match anything.
            if (obj["status"] as? String != "proven") continue
            val command = obj["command"] as? String ?: continue
            val forms = obj["forms"] as? List<*> ?: continue
            for (form in forms) {
                val f = form as? String ?: continue
                val normalized = PhonemeNormalizer.normalize(f)
                if (normalized.isNotEmpty()) entries.add(Entry(normalized, command))
            }
        }
        // Longest first; ties broken by form text (same as the Java sort).
        entries.sortWith(compareByDescending<Entry> { it.form.length }.thenBy { it.form })
        registry = entries

        val places = HashSet<String>()
        for (e in entries) {
            if (e.command in PLACE_COMMANDS) places.add(e.form)
            if (e.command in PLACE_CORE_COMMANDS &&
                !e.form.startsWith("ءرب") && !e.form.startsWith("رب")
            ) {
                places.add(e.form)
            }
        }
        placeForms = places
    }

    /**
     * The single best match in [rawText] (raw or already-normalized —
     * normalization is idempotent, so it is applied defensively here).
     * Learned entries first, then longest static form. Null = no match.
     */
    fun match(rawText: String): MatchResult? {
        return scan(rawText).firstOrNull()
    }

    /**
     * All matches in [rawText], in position order — faithful port of
     * `OushaSherpaMatcher.match()`. Each registry form fires at most once
     * per call; matched spans are blanked so shorter forms cannot re-fire
     * inside longer phrases.
     */
    fun matchAll(rawText: String): List<MatchResult> {
        val text = PhonemeNormalizer.normalize(rawText)
        if (text.isEmpty()) return emptyList()
        val found = scanInternal(text)
        return found.sortedBy { it.start }
            .map { MatchResult(it.command, it.form, it.form.length) }
    }

    // ---- internals -------------------------------------------------------

    private data class Found(val command: String, val form: String, val start: Int)

    /**
     * Longest-first scan, in match order: learned hits first, then static
     * hits (longest form first). The first element is [match]'s answer.
     */
    private fun scan(rawText: String): List<MatchResult> {
        val text = PhonemeNormalizer.normalize(rawText)
        if (text.isEmpty()) return emptyList()
        return scanInternal(text).map { MatchResult(it.command, it.form, it.form.length) }
    }

    private fun scanInternal(text: String): List<Found> {
        val found = ArrayList<Found>()
        // Work on a mutable copy; blank matched spans so a shorter form
        // cannot re-fire inside an already-matched longer phrase.
        val work = StringBuilder(text)

        // Phase 1 — learned entries first (rule 3), longest form first.
        val learned = try {
            learnedProvider?.learnedForms() ?: emptyList()
        } catch (_: Exception) {
            emptyList()
        }
        val learnedForms = ArrayList<Entry>()
        for (entry in learned) {
            for (form in entry.forms) {
                val normalized = PhonemeNormalizer.normalize(form)
                if (normalized.isNotEmpty()) {
                    learnedForms.add(Entry(normalized, entry.label))
                }
            }
        }
        learnedForms.sortWith(
            compareByDescending<Entry> { it.form.length }.thenBy { it.form },
        )
        for (e in learnedForms) {
            var idx = indexOf(work, e.form)
            while (idx >= 0) {
                found.add(Found(e.command, e.form, idx))
                blank(work, idx, e.form.length)
                idx = indexOf(work, e.form)
            }
        }

        // Phase 2 — static registry, longest first (rule 1).
        for (e in registry) {
            var idx = indexOf(work, e.form)
            while (idx >= 0) {
                // Rule 4: bare "اقرب" only when a place word follows.
                if (e.command == NEAREST_COMMAND && !followedByPlace(text, idx + e.form.length)) {
                    idx = indexOf(work, e.form, idx + 1)
                    continue
                }
                found.add(Found(e.command, e.form, idx))
                blank(work, idx, e.form.length)
                idx = indexOf(work, e.form)
            }
        }
        return found
    }

    /** True when [text] from [pos] starts with any known place form. */
    private fun followedByPlace(text: String, pos: Int): Boolean {
        if (pos >= text.length) return false
        val tail = text.substring(pos)
        for (place in placeForms) {
            if (tail.startsWith(place)) return true
        }
        return false
    }

    private fun blank(work: StringBuilder, start: Int, length: Int) {
        for (k in start until start + length) work.setCharAt(k, '\u0001')
    }

    private fun indexOf(sb: StringBuilder, form: String, from: Int = 0): Int {
        outer@ for (i in from..sb.length - form.length) {
            for (j in form.indices) {
                if (sb[i + j] != form[j]) continue@outer
            }
            return i
        }
        return -1
    }

    // ---- minimal JSON parser (objects / arrays / strings / numbers /
    // booleans / null). Registry.json is a fixed, simple shape; this keeps
    // the engine dependency-free and JVM-unit-testable. ----

    private class JsonParser(private val src: String) {
        private var pos = 0

        fun parse(): Any? {
            skipWs()
            val v = value()
            skipWs()
            return v
        }

        private fun value(): Any? {
            skipWs()
            if (pos >= src.length) return null
            return when (src[pos]) {
                '{' -> obj()
                '[' -> arr()
                '"' -> str()
                't' -> { expect("true"); true }
                'f' -> { expect("false"); false }
                'n' -> { expect("null"); null }
                else -> num()
            }
        }

        private fun obj(): Map<String, Any?> {
            val map = LinkedHashMap<String, Any?>()
            pos++ // {
            skipWs()
            if (pos < src.length && src[pos] == '}') {
                pos++
                return map
            }
            while (pos < src.length) {
                skipWs()
                val key = str()
                skipWs()
                if (pos < src.length && src[pos] == ':') pos++
                map[key] = value()
                skipWs()
                if (pos < src.length && src[pos] == ',') {
                    pos++
                    continue
                }
                if (pos < src.length && src[pos] == '}') pos++
                break
            }
            return map
        }

        private fun arr(): List<Any?> {
            val list = ArrayList<Any?>()
            pos++ // [
            skipWs()
            if (pos < src.length && src[pos] == ']') {
                pos++
                return list
            }
            while (pos < src.length) {
                list.add(value())
                skipWs()
                if (pos < src.length && src[pos] == ',') {
                    pos++
                    continue
                }
                if (pos < src.length && src[pos] == ']') pos++
                break
            }
            return list
        }

        private fun str(): String {
            // src[pos] == '"'
            pos++
            val sb = StringBuilder()
            while (pos < src.length) {
                val c = src[pos++]
                if (c == '"') break
                if (c == '\\' && pos < src.length) {
                    when (val e = src[pos++]) {
                        '"' -> sb.append('"')
                        '\\' -> sb.append('\\')
                        '/' -> sb.append('/')
                        'b' -> sb.append('\b')
                        'f' -> sb.append('\u000C')
                        'n' -> sb.append('\n')
                        'r' -> sb.append('\r')
                        't' -> sb.append('\t')
                        'u' -> {
                            val hex = src.substring(pos, (pos + 4).coerceAtMost(src.length))
                            pos += 4
                            sb.append(hex.toIntOrNull(16)?.toChar() ?: '?')
                        }
                        else -> sb.append(e)
                    }
                } else {
                    sb.append(c)
                }
            }
            return sb.toString()
        }

        private fun num(): Double {
            val start = pos
            while (pos < src.length && src[pos] in "-+0123456789.eE") pos++
            return src.substring(start, pos).toDoubleOrNull() ?: 0.0
        }

        private fun expect(word: String) {
            if (src.startsWith(word, pos)) pos += word.length
        }

        private fun skipWs() {
            while (pos < src.length && src[pos].isWhitespace()) pos++
        }
    }
}

/**
 * Top-level aliases for the public engine API: callers import
 * `com.ousha.voiceaccess.engine.LearnedEntry` / `LearnedProvider`
 * (TaughtStore implements the provider over SQLite; the constructor
 * parameter is [RegistryMatcher.LearnedProvider]). The types themselves
 * stay nested in [RegistryMatcher] — these are the same types.
 */
typealias LearnedEntry = RegistryMatcher.LearnedEntry
typealias LearnedProvider = RegistryMatcher.LearnedProvider
