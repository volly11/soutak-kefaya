package com.ousha.voiceaccess.fix;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.provider.Settings;
import android.os.SystemClock;
import android.util.Log;
import com.ousha.voiceaccess.data.TaughtStore;
import com.ousha.voiceaccess.engine.RegistryMatcher;
import com.ousha.voiceaccess.service.SoutakService;
import com.ousha.voiceaccess.ui.TeachAppActivity;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;

/**
 * 1.0.12 helpers (Fix112), hooked thinly from smali (same pattern as Fix111).
 * Reference model: the matcher consults stored enrollment FIRST — every stored
 * form of every learned entry (+ generated written variants) is scored, and a
 * firing hit returns the best STORED form verbatim so the router's exact-form
 * lookup always succeeds. Logic mirrors fix112/matcher_test_112.py exactly.
 */
public final class Fix112 {
    private static final String TAG = "SoutakFix";

    // last reference-model hit, read by allowInWake / referenceEarlyOk
    public static volatile double lastRefScore = 0.0d;
    public static volatile double lastRefTail = 0.0d;
    public static volatile double lastRefMargin = 0.0d;
    public static volatile boolean lastRefHit = false;
    // last decode the matcher saw (normalized, echo/wake-stripped), set at the
    // head of referenceMatch on EVERY choose — the no-wake verb check reads it.
    public static volatile String lastSeenRaw = "";

    /** Last successfully routed command + when (elapsedRealtime). A tail of
     *  the same utterance re-firing the same command within 3000 ms is
     *  suppressed in allowInWake (Sim112 found the double-fire: an early-fire
     *  mid-utterance dispatch followed by the tail re-dispatching the same
     *  command). Different commands are unaffected. */
    private static volatile String lastRoutedCommand = null;
    private static volatile long lastRoutedAtMs = 0;

    /** Called after a successful route (handleRecognized cond_f + the
     *  one-breath flush path). */
    public static void noteRouted(String command) {
        lastRoutedCommand = command;
        lastRoutedAtMs = SystemClock.elapsedRealtime();
    }
    // set by the «سجّل القفل» button; consumed once by closeLabel() in the save hook
    public static volatile boolean closePass = false;

    private static final String[] OPEN_PREFIXES = {"افتح", "ءفتح", "نفتح", "فتح"};
    private static final String[] CLOSE_PREFIXES = {
        "اقفل", "ءقفل", "نقفل", "قفل", "اغلق", "ءغلق", "غلق", "تغلق", "اكفل"};
    private static final String[] WAKE_PREFIXES = {
        "يابطل", "يابطر", "يابطن", "يابت", "يابط", "يارادار", "يميوس"};
    // longest-first verb prefixes (normalized, no spaces) for name derivation
    private static final String[] OPEN_NAME_PREFIXES = {
        "افتحياوادبرنامج", "افتحياابنى", "افتحبرنامج", "افتحعلى", "افتح",
        "ءفتح", "نفتح", "فتح", "شغل", "على", "علا"};
    private static final String[] CLOSE_NAME_PREFIXES = {
        "اقفلياوادبرنامج", "اقفلبرنامج", "اقفلياابنى", "اقفلعلى", "اقفل",
        "ءقفل", "نقفل", "قفلعلى", "قفل", "اغلق", "فلعلي", "فل"};

    private Fix112() {}

    // ---------- shared helpers (same as Fix111) ----------
    private static String stripWake(String s) {
        String best = null;
        for (String p : WAKE_PREFIXES) {
            String np = FlexMatch.normalize(p);
            if (s.startsWith(np) && s.length() > np.length() + 2
                    && (best == null || np.length() > best.length())) {
                best = np;
            }
        }
        if (best == null) return s;
        String rest = s.substring(best.length());
        if (rest.equals("ان") || rest.equals("ين") || rest.equals("ات")
                || rest.equals("ت") || rest.equals("لان")) {
            return s;
        }
        return rest;
    }

    private static boolean hasCloseVerb(String s) {
        for (String p : CLOSE_PREFIXES) {
            int i = s.indexOf(FlexMatch.normalize(p));
            if (i >= 0 && i <= 8) return true;
        }
        int i = s.indexOf("فلعلي");
        if (i >= 0 && i <= 8) return true;
        return s.startsWith("فل") && s.length() > 6;
    }

    private static boolean isCloseTaught(String label) {
        if (label == null) return false;
        String t = label.trim();
        return t.startsWith("اقفل") || t.startsWith("اغلق");
    }

    private static boolean isAppPkg(String pkg) {
        return pkg != null && !pkg.startsWith("ACTION:") && !pkg.startsWith("CLOSE:")
                && !pkg.startsWith("NUMBER:") && !TaughtStore.WAKE_COMMAND.equals(pkg);
    }

    private static void setLast(String kind, double score, double tail, int windowEnd,
                                String understood) {
        TaughtFuzzy.lastKind = kind;
        TaughtFuzzy.lastScore = score;
        TaughtFuzzy.lastTail = tail;
        TaughtFuzzy.lastWindowEnd = windowEnd;
        if (understood != null && !understood.trim().isEmpty()) {
            TaughtFuzzy.lastUnderstood = understood.trim();
            TaughtFuzzy.lastUnderstoodAtMs = System.currentTimeMillis();
        }
    }

    // ---------- name derivation + 9 written phrasings ----------
    private static String stripNamePrefix(String nf, String[] prefixes, boolean stripAla) {
        String best = null;
        for (String p : prefixes) {
            String np = FlexMatch.normalize(p);
            if (nf.startsWith(np) && nf.length() > np.length() + 2
                    && (best == null || np.length() > best.length())) {
                best = np;
            }
        }
        if (best == null) return nf;
        String rest = nf.substring(best.length());
        if (stripAla) {
            // «على <name>» / «افتح ياابنى على <name>» leave a leading على (both spellings)
            if (rest.startsWith("علي") && rest.length() > 4) {
                rest = rest.substring(3);
            } else if (rest.startsWith("علا") && rest.length() > 4) {
                rest = rest.substring(3);
            }
        }
        return rest;
    }

    // verb-only prefixes (على kept in the name — mirrors Fix111.addCloseForms)
    private static final String[] OPEN_VERB_ONLY = {
        "افتحياوادبرنامج", "افتحياابنى", "افتحبرنامج", "افتح",
        "ءفتح", "نفتح", "فتح", "شغل"};
    private static final String[] CLOSE_VERB_ONLY = {
        "اقفلياوادبرنامج", "اقفلبرنامج", "اقفلياابنى", "اقفل",
        "ءقفل", "نقفل", "قفل", "اغلق", "فلعلي", "فل"};

    /**
     * Base name(s) of an entry: two names per raw — verb-stripped with على kept
     * (e.g. علياكسبريس, the name Fix111 derives, whose clipped-tail forms catch
     * عليكبر/عليكبس) and the bare name with على stripped (اكسبريس).
     */
    private static List<String> baseNames(String label, List<String> forms) {
        List<String> names = new ArrayList<>();
        HashSet<String> seen = new HashSet<>();
        List<String> raws = new ArrayList<>();
        if (label != null) raws.add(label);
        if (forms != null) raws.addAll(forms);
        for (String raw : raws) {
            if (raw == null || raw.isEmpty()) continue;
            String nf = FlexMatch.normalize(raw);
            String full = stripNamePrefix(
                    stripNamePrefix(nf, OPEN_VERB_ONLY, false), CLOSE_VERB_ONLY, false);
            String bare = stripNamePrefix(
                    stripNamePrefix(nf, OPEN_NAME_PREFIXES, true), CLOSE_NAME_PREFIXES, true);
            if (full.length() >= 3 && seen.add(full)) names.add(full);
            if (bare.length() >= 3 && seen.add(bare)) names.add(bare);
        }
        return names;
    }

    private static void addForm(List<String> forms, HashSet<String> seen, String s) {
        if (s == null) return;
        String nf = FlexMatch.normalize(s);
        if (nf.length() >= 3 && seen.add(nf)) forms.add(nf);
    }

    /** Generated written variants for one base name (open or close). */
    private static void addVariants(List<String> forms, HashSet<String> seen,
                                    String name, boolean close) {
        String clip1 = name.length() >= 5 ? name.substring(0, name.length() - 1) : name;
        if (close) {
            addForm(forms, seen, "اقفل" + name);
            addForm(forms, seen, "قفل" + name);
            addForm(forms, seen, "اقفل على" + name);
            addForm(forms, seen, "اغلق" + name);
            addForm(forms, seen, "اقفل برنامج" + name);
            addForm(forms, seen, "اقفل ياابنى" + name);
            addForm(forms, seen, "اقفل يا واد برنامج" + name);
            addForm(forms, seen, "اقفل" + clip1);
            addForm(forms, seen, "قفل على" + name);
        } else {
            addForm(forms, seen, "افتح" + name);
            addForm(forms, seen, name);
            addForm(forms, seen, "افتح ياابنى" + name);
            addForm(forms, seen, "افتح على" + name);
            addForm(forms, seen, "على" + name);
            addForm(forms, seen, "افتح برنامج" + name);
            addForm(forms, seen, "افتح يا واد برنامج" + name);
            addForm(forms, seen, "شغل" + name);
            addForm(forms, seen, "افتح" + clip1);
        }
        // س/ص-drop + clip (Fix111.addCloseForms pattern — اكسبريس->اكبري)
        if (name.length() >= 6) {
            for (int i = 0; i < name.length(); i++) {
                char c = name.charAt(i);
                if (c == 'س' || c == 'ص') {
                    String v = name.substring(0, i) + name.substring(i + 1);
                    String vv = v.substring(0, v.length() - 1);
                    addForm(forms, seen, (close ? "اقفل" : "افتح") + vv);
                    if (close) addForm(forms, seen, "قفل" + vv);
                }
            }
        }
    }

    /** Generated variants for one entry's label direction (used by expandForms). */
    private static List<String> generatedForms(String label, List<String> forms) {
        List<String> out = new ArrayList<>();
        HashSet<String> seen = new HashSet<>();
        boolean close = isCloseTaught(label);
        for (String name : baseNames(label, forms)) {
            addVariants(out, seen, name, close);
        }
        return out;
    }

    /** App entry: generated variants in BOTH directions (open + close). */
    private static List<String> generatedFormsApp(String label, List<String> forms) {
        List<String> out = new ArrayList<>();
        HashSet<String> seen = new HashSet<>();
        for (String name : baseNames(label, forms)) {
            addVariants(out, seen, name, false);
            addVariants(out, seen, name, true);
        }
        return out;
    }

    // ---------- save hook: 9 written phrasings, no schema change ----------
    /**
     * Chained after Fix111.mergeForms in TaughtStore.save. Expands the merged
     * form list to >=9 written phrasings (label direction: open or close).
     * Stored forms are kept verbatim; generated variants are normalized.
     */
    public static List<String> expandForms(String label, String pkg, List<String> forms) {
        try {
            if (label == null || forms == null) return forms;
            List<String> out = new ArrayList<>();
            HashSet<String> seen = new HashSet<>();
            for (String f : forms) {
                if (f != null && !f.trim().isEmpty() && seen.add(f)) out.add(f);
            }
            boolean close = isCloseTaught(label);
            List<String> gen = new ArrayList<>();
            HashSet<String> gseen = new HashSet<>();
            for (String name : baseNames(label, forms)) {
                addVariants(gen, gseen, name, close);
            }
            for (String g : gen) {
                if (seen.add(g)) out.add(g);
            }
            return out.isEmpty() ? forms : out;
        } catch (Exception e) {
            return forms;
        }
    }

    /** Consumes closePass: rewrites the save label to «اقفل <name>» for that pass. */
    public static String closeLabel(String label) {
        try {
            if (!closePass) return label;
            closePass = false;
            if (label == null) return label;
            String base = label.trim();
            if (isCloseTaught(base)) return base;
            if (base.startsWith("افتح ")) base = base.substring(5).trim();
            if (base.startsWith("على ")) base = base.substring(4).trim();
            if (base.startsWith("افتح")) base = base.substring(4).trim();
            if (base.startsWith("على")) base = base.substring(3).trim();
            if (base.isEmpty()) return label;
            return "اقفل " + base;
        } catch (Exception e) {
            return label;
        }
    }

    /** «سجّل القفل» button: next enrollment pass saves as a close command. */
    public static void onCloseRecordTap(TeachAppActivity activity) {
        closePass = true;
        if (activity != null) TeachAppActivity.access$onRecordTap(activity);
    }

    // ---------- reference-model scoring (mirrors TaughtFuzzy.scoreEntry) ----------
    // ECHO_PREFIXES copied from TaughtFuzzy (private there); inputs() mirrors it.
    private static final String[] ECHO_PREFIXES = {"يجاهز", "جاهز", "جاتز", "ياجاهز",
        "شاهز", "تجاهز", "تشاهز", "ياشاهز", "جاهس", "ءيبتتان", "يبتتان", "عيدتاني",
        "عيدتان", "يعدتاني", "تءتاني", "ءتاني", "ءيبتاني", "يبتاني", "بتاني",
        "ءيدتاني", "يدتاني", "عيدتاتي", "مافهمتش", "حمافحمتش", "مافحمتش"};

    private static List<String> inputs(String s) {
        List<String> out = new ArrayList<>();
        out.add(s);
        for (String p : ECHO_PREFIXES) {
            String np = FlexMatch.normalize(p);
            int i = s.indexOf(np);
            if (i > 0 && s.length() > np.length() + i + 2) {
                String v = s.substring(i + np.length());
                if (!out.contains(v)) out.add(v);
            }
        }
        String sw = stripWake(s);
        if (!sw.equals(s)) out.add(sw);
        String so = TaughtFuzzy.stripOpen(s);
        if (!so.equals(s) && !out.contains(so)) out.add(so);
        return out;
    }

    private static final class ScoredInput {
        final FlexMatch.Scored scored;
        final int inputLen;
        ScoredInput(FlexMatch.Scored s, int l) { scored = s; inputLen = l; }
    }

    /** Best over variants(form) x inputs(s), with the shipped len-ok rule. */
    private static ScoredInput bestOver(String s, List<String> forms, String[] tokens) {
        List<String> inps = inputs(s);
        ScoredInput best = null, bestLenOk = null;
        for (String f : forms) {
            for (String v : FlexMatch.variants(f)) {
                for (String inp : inps) {
                    FlexMatch.Scored sc = FlexMatch.scoreForm(inp, v, tokens);
                    if (sc == null) continue;
                    if (best == null || sc.score > best.scored.score) {
                        best = new ScoredInput(sc, inp.length());
                    }
                    if (inp.length() <= sc.form.length() + 5
                            && (bestLenOk == null || sc.score > bestLenOk.scored.score)) {
                        bestLenOk = new ScoredInput(sc, inp.length());
                    }
                }
            }
        }
        if (best != null && best.inputLen > best.scored.form.length() + 5
                && bestLenOk != null) {
            return bestLenOk;
        }
        return best;
    }

    /** Expected-variant pass with penalty (mirrors scoreEntry). */
    private static ScoredInput expectedPass(String s, ScoredInput best, String baseNorm,
                                            String[] tokens, HashSet<String> seen) {
        if (s.length() >= 5 && (best == null || best.scored.score < 0.92d)) {
            List<String> inps = inputs(s);
            for (String v : TaughtFuzzy.expectedFor(baseNorm, 256)) {
                if (seen.contains(v)) continue;
                double pen = TaughtFuzzy.variantPenalty(baseNorm, v);
                for (String inp : inps) {
                    if (inp.length() > v.length() + 5) continue;
                    FlexMatch.Scored sc = FlexMatch.scoreForm(inp, v, tokens);
                    if (sc == null) continue;
                    sc.score -= pen;
                    if (best == null || sc.score > best.scored.score) {
                        best = new ScoredInput(sc, inp.length());
                    }
                }
            }
        }
        return best;
    }

    // ---------- reference model: enrollment consulted first ----------
    private static final class Hit {
        RegistryMatcher.LearnedEntry entry;
        FlexMatch.Scored bestAny;
        FlexMatch.Scored bestStored;
        String bestStoredForm;
        String command;
        String kind;
    }

    /**
     * Head of TaughtFuzzy.choose (before Fix111.preChoose). Scores EVERY stored
     * form of every learned entry plus generated written variants, exactly the
     * way scoreEntry scores (variants x inputs + expected-variant pass); fires
     * only if best >= 0.70 and margin over the second-best DIFFERENT entry
     * >= 0.03. matchedForm is always the best STORED form verbatim, so the
     * router's exact-form lookup always succeeds. WAKE + NUMBER entries skipped.
     */
    public static RegistryMatcher.MatchResult referenceMatch(
            String raw, RegistryMatcher.LearnedProvider provider,
            RegistryMatcher.MatchResult builtin) {
        lastRefHit = false;
        lastRefScore = 0.0d;
        lastRefTail = 0.0d;
        lastRefMargin = 0.0d;
        try {
            if (provider == null) return null;
            if (builtin != null && builtin.getCommand() != null) {
                String bc = builtin.getCommand();
                if (bc.startsWith("WAKE_")) return null;
                // exact builtin-action scan hit wins (OPEN_CAMERA / OPEN_STORE /
                // OPEN_NOTES / OPEN_HOME_MENU / NUM_*): the reference model must
                // never hijack a builtin command the registry scan matched exactly.
                if (bc.startsWith("NUM_") || bc.startsWith("OPEN_")) return null;
            }
            String norm = FlexMatch.normalize(raw == null ? "" : raw);
            if (TaughtFuzzy.isEchoOnly(norm)) return null;
            String s = TaughtFuzzy.stripEcho(stripWake(TaughtFuzzy.stripEcho(norm)));
            if (TaughtFuzzy.isEchoOnly(s)) return null;
            // Record the decode for allowInWake's verb check: referenceMatch
            // runs at the head of EVERY choose, so this is always the decode
            // that produced the hit allowInWake is judging (flush decode,
            // not a stale partial).
            lastSeenRaw = s;
            List<RegistryMatcher.LearnedEntry> entries = provider.learnedForms();
            if (entries == null) return null;
            boolean closeVerb = hasCloseVerb(s);
            Hit best = null, second = null;
            for (RegistryMatcher.LearnedEntry e : entries) {
                if (e == null) continue;
                String pkg = e.getPackageName();
                if (pkg == null || TaughtStore.WAKE_COMMAND.equals(pkg)
                        || pkg.startsWith("NUMBER:")) {
                    continue;
                }
                String label = e.getLabel() == null ? "" : e.getLabel();
                boolean closeTaught = isCloseTaught(label);
                // close-taught entry never scores on a decode without a close verb
                if (closeTaught && !closeVerb) continue;
                String[] tokens = label.trim().isEmpty()
                        ? null : label.trim().split("\\s+");
                List<String> forms = new ArrayList<>();
                HashSet<String> seen = new HashSet<>();
                addForm(forms, seen, FlexMatch.normalize(label));
                addForm(forms, seen, TaughtFuzzy.stripOpen(FlexMatch.normalize(label)));
                if (e.getForms() != null) {
                    for (String f : e.getForms()) {
                        if (f != null) {
                            addForm(forms, seen, FlexMatch.normalize(f));
                            addForm(forms, seen,
                                    TaughtFuzzy.stripOpen(FlexMatch.normalize(f)));
                        }
                    }
                }
                if (isAppPkg(pkg)) {
                    for (String g : generatedFormsApp(label, e.getForms())) {
                        addForm(forms, seen, g);
                    }
                }
                if (forms.isEmpty()) continue;
                ScoredInput cand = bestOver(s, forms, tokens);
                cand = expectedPass(s, cand, FlexMatch.normalize(label), tokens, seen);
                if (cand == null) continue;
                // Name check (Sim112 NEG regression): the decode must contain
                // a recognizable fragment of the entry's NAME, not just the
                // verb + على. Short generated variants otherwise score >=0.70
                // on the verb alone («افتح على البيت» 0.772, «فتحت شباك»
                // 0.714). Align the verb-stripped decode against each base
                // name; require form-coverage >= 0.50. False max 0.40, true
                // min 0.60 (field/open32/close32 probes).
                List<String> names = baseNames(label, e.getForms());
                if (!names.isEmpty()) {
                    String namePart = stripNamePrefix(
                            stripNamePrefix(s, OPEN_NAME_PREFIXES, true),
                            CLOSE_NAME_PREFIXES, true);
                    double nameCov = 0.0d;
                    for (String bn : names) {
                        FlexMatch.Scored nc = FlexMatch.scoreForm(namePart, bn, null);
                        if (nc != null && nc.coverage > nameCov) nameCov = nc.coverage;
                    }
                    if (nameCov < 0.50d) continue;
                }
                // best stored form verbatim (for the router's exact-form lookup):
                // track the stored-form STRING, not the scoring variant.
                List<String> stored = new ArrayList<>();
                stored.add(FlexMatch.normalize(label));
                if (e.getForms() != null) {
                    for (String f : e.getForms()) {
                        if (f != null) stored.add(FlexMatch.normalize(f));
                    }
                }
                ScoredInput bs = null;
                String bestStoredForm = null;
                for (String f : stored) {
                    List<String> one = new ArrayList<>();
                    one.add(f);
                    ScoredInput c = bestOver(s, one, tokens);
                    if (c != null && (bs == null || c.scored.score > bs.scored.score)) {
                        bs = c;
                        bestStoredForm = f;
                    }
                }
                if (bs == null || bestStoredForm == null) continue;
                Hit h = new Hit();
                h.entry = e;
                h.bestAny = cand.scored;
                h.bestStored = bs.scored;
                h.bestStoredForm = bestStoredForm;
                if (pkg.startsWith("ACTION:") || pkg.startsWith("CLOSE:")) {
                    h.command = pkg;
                    h.kind = pkg.startsWith("CLOSE:") ? "close"
                            : (pkg.startsWith("ACTION:CALL_") ? "call" : "action");
                } else if (closeVerb || closeTaught) {
                    h.command = "CLOSE:" + pkg;
                    h.kind = "close";
                } else {
                    // open app: command is the entry LABEL (1.0.11 contract —
                    // the router resolves the app via learnedLookup(matchedForm))
                    h.command = label;
                    h.kind = "taught";
                }
                if (best == null || h.bestAny.score > best.bestAny.score) {
                    if (best != null && best.entry != h.entry) second = best;
                    best = h;
                } else if (h.entry != best.entry
                        && (second == null || h.bestAny.score > second.bestAny.score)) {
                    second = h;
                }
            }
            if (best == null || best.bestAny.score < 0.70d) return null;
            double margin = second == null
                    ? best.bestAny.score
                    : best.bestAny.score - second.bestAny.score;
            if (margin < 0.03d) return null;
            lastRefHit = true;
            lastRefScore = best.bestAny.score;
            lastRefTail = best.bestAny.tail;
            lastRefMargin = margin;
            // matchedForm is the best STORED form verbatim (bestStoredForm), never
            // the scoring variant (bestStored.form) — the router's exact-form
            // lookup needs a stored form.
            String matchedForm = best.bestStoredForm;
            String understood = best.entry.getLabel();
            if ("close".equals(best.kind)) {
                understood = isCloseTaught(best.entry.getLabel())
                        ? best.entry.getLabel() : closeLabel(best.entry.getLabel());
            }
            setLast(best.kind, best.bestAny.score, best.bestAny.tail,
                    best.bestAny.windowEnd, understood);
            Log.i(TAG, "route decoded=" + s + " action=" + best.command
                    + " reason=reference best=" + best.bestAny.score
                    + " second=" + (second == null ? "-" : second.bestAny.score)
                    + " margin=" + margin + " form=" + matchedForm);
            return new RegistryMatcher.MatchResult(
                    best.command, matchedForm, matchedForm.length());
        } catch (Exception e) {
            lastRefHit = false;
            return null;
        }
    }

    // ---------- WAKE-mode routing for strong taught/reference hits ----------
    /**
     * Replaces MediaAudioGuard.allowInWake in ListeningService.handleRecognized
     * cond_d. Old behaviour kept (CALL while ringing); plus a reference/taught
     * hit with score >= 0.85, tail >= 0.60, margin >= 0.03 (reference) and not
     * echo-only. Weak/builtin-only matches still require a wake word.
     */
    public static boolean allowInWake(Context ctx, String command) {
        try {
            if (MediaAudioGuard.allowInWake(ctx, command)) return true;
        } catch (Exception ignored) {
            // fall through to the reference/taught check
        }
        if (command == null) return false;
        if ("none".equals(TaughtFuzzy.lastKind)) return false;
        String kind = TaughtFuzzy.lastKind;
        boolean strongKind = lastRefHit
                || "taught".equals(kind) || "close".equals(kind)
                || "taught-exact".equals(kind);
        if (!strongKind) return false;
        if (TaughtFuzzy.lastScore < 0.85d || TaughtFuzzy.lastTail < 0.60d) return false;
        if (lastRefHit && lastRefMargin < 0.03d) return false;
        // Verb check (Sim112 close_prog regression): a no-wake OPEN must be
        // verb-led. The tail of a close utterance («برنامج على اكسبريس» after
        // «اقفل برنامج على اكسبريس» early-fired) is a bare name fragment that
        // matches open at 1.000 — without this, the app closes then
        // immediately re-opens. A verb-led open («افتح…», «شغل…») is a real
        // instruction; a bare name is not, without a wake word. Closes and
        // builtins (CLOSE:/ACTION:/WAKE_/NUM_/OPEN_) are unaffected — a close
        // entry cannot match without a close verb at all (skipEntry), and a
        // bare-name close cannot exist. With a wake word this check never
        // runs (cond_d is WAKE-mode only).
        if (!command.startsWith("CLOSE:") && !command.startsWith("ACTION:")
                && !command.startsWith("WAKE_") && !command.startsWith("NUM_")
                && !command.startsWith("OPEN_")) {
            boolean hasVerb = false;
            for (String v : OPEN_VERB_ONLY) {
                if (lastSeenRaw.startsWith(v)) { hasVerb = true; break; }
            }
            if (!hasVerb) {
                // Garbled leading junk on the verb itself (streaming «ل» artifact
                // gives «لتفتح…»): allow the verb root within the first 3 chars.
                int f = lastSeenRaw.indexOf("فتح");
                int g = lastSeenRaw.indexOf("شغل");
                if ((f >= 0 && f <= 2) || (g >= 0 && g <= 2)) hasVerb = true;
            }
            if (!hasVerb) return false;
        }
        // same-command tail re-fire: the tail of an utterance whose command
        // already routed within 3000 ms is suppressed (StreamAligner's
        // same-fire-norm window). A different command is unaffected.
        if (command.equals(lastRoutedCommand)
                && SystemClock.elapsedRealtime() - lastRoutedAtMs < 3000) {
            return false;
        }
        return true;
    }

    /** StreamAligner early-fire: a STRONG reference hit fires immediately
     *  (no tail gate). Weak reference hits (0.70-0.85) go through the
     *  Aligner109 pending hold: a short prefix partial such as «ءفتحلكمي»
     *  (0.702, camera in progress) must not fire before the text stabilizes.
     *  0.85 is the same strong-hit bar as allowInWake. */
    public static boolean referenceEarlyOk() {
        return lastRefHit && lastRefScore >= 0.85d && lastRefMargin >= 0.03d;
    }

    // ---------- per-feature permission at the execute choke point ----------
    /**
     * ActionExec.execute head for BRIGHT_*: if WRITE_SETTINGS is not granted,
     * open the system settings page + feedback and block (return true = handled,
     * execute returns false). Volume needs no permission (AudioManager).
     */
    public static boolean brightGate(SoutakService svc, String command) {
        try {
            if (svc == null || command == null) return false;
            if (!command.startsWith("ACTION:BRIGHT_")) return false;
            if (Settings.System.canWrite(svc)) return false;
            Intent intent = new Intent(Settings.ACTION_MANAGE_WRITE_SETTINGS);
            intent.setData(Uri.parse("package:" + svc.getPackageName()));
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            svc.startActivity(intent);
            svc.showFeedback("لازم صلاحية تعديل إعدادات النظام — فعّلها وارجع قول الأمر تاني");
            Log.i(TAG, "bright gate: WRITE_SETTINGS requested, command blocked until granted");
            return true;
        } catch (Exception e) {
            return false;
        }
    }
}
