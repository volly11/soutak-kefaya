package com.ousha.voiceaccess.fix;

import android.database.sqlite.SQLiteDatabase;
import android.util.Log;
import com.ousha.voiceaccess.data.TaughtStore;
import com.ousha.voiceaccess.engine.RegistryMatcher;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;

/**
 * 1.0.11 helpers, hooked thinly from smali (same pattern as fix109).
 * Logic mirrors fix111/matcher_test_111.py port gates exactly.
 */
public final class Fix111 {
    private static final String TAG = "SoutakFix";
    private static final String[] RADAR_FORMS = {
        "يارادار", "يارادر", "يارادا", "يالادار", "يرادار", "يارادارر"};
    private static final String[] OPEN_PREFIXES = {"افتح", "ءفتح", "نفتح", "فتح"};
    private static final String[] CLOSE_PREFIXES = {
        "اقفل", "ءقفل", "نقفل", "قفل", "اغلق", "ءغلق", "غلق", "تغلق", "اكفل"};
    private static final String[] WAKE_PREFIXES = {
        "يابطل", "يابطر", "يابطن", "يابت", "يابط", "يارادار", "يميوس"};

    private Fix111() {}

    // ---- wake: يا رادار fuzzy family + learned forms always scored ----
    public static FlexMatch.Scored scoreWake(String inp, List<String> learnedForms) {
        if (inp == null) inp = "";
        FlexMatch.Scored best = null;
        if (inp.indexOf('ب') >= 0
                && (inp.indexOf('ط') >= 0 || inp.indexOf('ت') >= 0 || inp.indexOf('ك') >= 0)) {
            for (String f : FlexMatch.WAKE_FORMS) {
                FlexMatch.Scored s = FlexMatch.scoreForm(inp, f, null, 0.5d, true, 0.25d);
                if (best == null || s.score > best.score) best = s;
            }
        }
        if (inp.length() >= 6 && inp.indexOf('ر') >= 0 && inp.indexOf('د') >= 0
                && (inp.startsWith("يا") || inp.startsWith("ير"))) {
            for (String f : RADAR_FORMS) {
                FlexMatch.Scored s = FlexMatch.scoreForm(inp, f, null, 0.5d, true, 0.25d);
                if (best == null || s.score > best.score) best = s;
            }
        }
        if (learnedForms != null) {
            for (String f : learnedForms) {
                if (f == null) continue;
                String nf = FlexMatch.normalize(f);
                if (nf.length() >= 3 && (inp.length() >= 6 || nf.length() <= 5)) {
                    FlexMatch.Scored s = FlexMatch.scoreForm(inp, nf, null, 0.5d, true, 0.25d);
                    if (best == null || s.score > best.score) best = s;
                }
            }
        }
        if (best == null) {
            FlexMatch.Scored s = new FlexMatch.Scored();
            s.form = FlexMatch.WAKE_FORMS[0];
            s.score = 0.0d; s.whole = 0.0d; s.tail = 0.0d; s.coverage = 0.0d;
            return s;
        }
        return best;
    }

    // ---- derived close forms from label + every stored form ----
    private static String stripVerb(String nf, String[] verbs) {
        String best = null;
        for (String v : verbs) {
            String nv = FlexMatch.normalize(v);
            if (nf.startsWith(nv) && nf.length() > nv.length() + 2
                    && (best == null || nv.length() > best.length())) {
                best = nv;
            }
        }
        return best == null ? null : nf.substring(best.length());
    }

    private static void addForm(List<String> forms, HashSet<String> seen, String s) {
        if (s != null && s.length() >= 3 && seen.add(s)) forms.add(s);
    }

    public static void addCloseForms(List<String> forms, HashSet<String> seen,
                                     RegistryMatcher.LearnedEntry entry) {
        if (forms == null || seen == null || entry == null) return;
        List<String> raws = new ArrayList<>();
        raws.add(entry.getLabel() == null ? "" : entry.getLabel());
        if (entry.getForms() != null) raws.addAll(entry.getForms());
        for (String raw : raws) {
            if (raw == null || raw.isEmpty()) continue;
            String nf = FlexMatch.normalize(raw);
            String name;
            String rest = stripVerb(nf, CLOSE_PREFIXES);
            if (rest != null) {
                addForm(forms, seen, nf);
                addForm(forms, seen, "اقفل" + rest);
                addForm(forms, seen, "قفل" + rest);
                name = rest;
            } else {
                rest = stripVerb(nf, OPEN_PREFIXES);
                name = rest != null ? rest : nf;
                addForm(forms, seen, "اقفل" + name);
                addForm(forms, seen, "قفل" + name);
                addForm(forms, seen, "فل" + name);
            }
            // clipped-tail forms: drop final char(s); س/ص-drop + clip
            if (name.length() >= 5) {
                addForm(forms, seen, "اقفل" + name.substring(0, name.length() - 1));
                addForm(forms, seen, "قفل" + name.substring(0, name.length() - 1));
            }
            if (name.length() >= 6) {
                addForm(forms, seen, "اقفل" + name.substring(0, name.length() - 2));
                addForm(forms, seen, "قفل" + name.substring(0, name.length() - 2));
                for (int i = 0; i < name.length(); i++) {
                    char c = name.charAt(i);
                    if (c == 'س' || c == 'ص') {
                        String v = name.substring(0, i) + name.substring(i + 1);
                        addForm(forms, seen, "اقفل" + v.substring(0, v.length() - 1));
                        addForm(forms, seen, "قفل" + v.substring(0, v.length() - 1));
                    }
                }
            }
        }
    }


    // ---- taught-close entry must not hijack open commands ----
    public static boolean skipEntry(String s, RegistryMatcher.LearnedEntry entry) {
        if (s == null || entry == null) return false;
        String pkg = entry.getPackageName();
        boolean isApp = pkg != null && !pkg.startsWith("ACTION:")
                && !pkg.startsWith("CLOSE:") && !pkg.startsWith("NUMBER:")
                && !TaughtStore.WAKE_COMMAND.equals(pkg);
        if (!isApp) return false;
        String label = entry.getLabel() == null ? "" : entry.getLabel().trim();
        boolean closeTaught = label.startsWith("اقفل") || label.startsWith("اغلق");
        return closeTaught && !hasCloseVerb(s);
    }

    // ---- taught candidate beats builtin; own-label builtin never hijacks ----
    public static boolean taughtBeatsBuiltIn(TaughtFuzzy.Candidate candidate,
                                             RegistryMatcher.MatchResult matchResult,
                                             String str) {
        if (matchResult == null) return true;
        String command = matchResult.getCommand();
        if (command != null && command.startsWith("WAKE_")) {
            return candidate.scored.score >= 0.65d;
        }
        if (candidate.entry != null && command != null
                && command.equals(candidate.entry.getLabel())) {
            return true;
        }
        String matchedForm = matchResult.getMatchedForm();
        if (matchedForm == null || matchedForm.length() < 6 || str == null || str.isEmpty()
                || (double) matchedForm.length() / (double) str.length() < 0.7d
                || candidate.scored.score >= 0.92d) {
            return true;
        }
        return false;
    }

    // ---- choose() pre-hook: exact taught-close + learned-wake label hijack ----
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

    public static RegistryMatcher.MatchResult preChoose(
            String raw, RegistryMatcher.LearnedProvider provider,
            RegistryMatcher.MatchResult matchResult) {
        try {
            if (matchResult == null || provider == null) return null;
            String norm = FlexMatch.normalize(raw == null ? "" : raw);
            if (TaughtFuzzy.isEchoOnly(norm)) return null;
            String s = TaughtFuzzy.stripEcho(stripWake(TaughtFuzzy.stripEcho(norm)));
            if (TaughtFuzzy.isEchoOnly(s)) return null;
            String command = matchResult.getCommand();
            String matched = matchResult.getMatchedForm();
            if (command == null || matched == null) return null;
            List<RegistryMatcher.LearnedEntry> entries = provider.learnedForms();
            if (entries == null) return null;
            RegistryMatcher.LearnedEntry byLabel = null;
            List<String> wakeForms = null;
            for (RegistryMatcher.LearnedEntry e : entries) {
                if (TaughtStore.WAKE_COMMAND.equals(e.getPackageName())) {
                    wakeForms = e.getForms();
                } else if (command.equals(e.getLabel())) {
                    byLabel = e;
                }
            }
            // learned wake form hit in scan returns the wake label -> WAKE_BATAL
            if (wakeForms != null && s.length() <= matched.length() + 6) {
                for (String f : wakeForms) {
                    if (f != null && FlexMatch.normalize(f).equals(FlexMatch.normalize(matched))) {
                        setLast("built-in", 1.0d, 1.0d, s.length(), "يا رادار");
                        Log.i(TAG, "route decoded=" + s
                                + " action=WAKE_BATAL reason=built-in-wake-learned form=" + matched);
                        return new RegistryMatcher.MatchResult(
                                TaughtStore.WAKE_COMMAND, matched, matched.length());
                    }
                }
            }
            // exact taught form of an app entry + close verb -> CLOSE:pkg
            if (byLabel != null) {
                String pkg = byLabel.getPackageName();
                boolean isApp = pkg != null && !pkg.startsWith("ACTION:")
                        && !pkg.startsWith("CLOSE:") && !pkg.startsWith("NUMBER:")
                        && !TaughtStore.WAKE_COMMAND.equals(pkg);
                String label = byLabel.getLabel() == null ? "" : byLabel.getLabel().trim();
                boolean closeTaught = label.startsWith("اقفل") || label.startsWith("اغلق");
                if (isApp && (hasCloseVerb(s) || closeTaught)
                        && s.length() <= matched.length() + 8) {
                    setLast("close", 1.0d, 1.0d, s.length(), label);
                    Log.i(TAG, "route decoded=" + s + " action=CLOSE:" + pkg
                            + " reason=taught-close-exact form=" + matched);
                    return new RegistryMatcher.MatchResult(
                            "CLOSE:" + pkg, matched, matched.length());
                }
            }
            return null;
        } catch (Exception e) {
            return null;
        }
    }

    // ---- multi-form enrollment: re-teach merges into existing entry ----
    public static List<String> mergeForms(TaughtStore store, String label,
                                          String pkg, List<String> forms) {
        try {
            if (store == null || label == null || pkg == null || forms == null) return forms;
            List<String> merged = new ArrayList<>();
            HashSet<String> seen = new HashSet<>();
            for (TaughtStore.TaughtRow row : store.queryRows()) {
                if (label.trim().equals(row.getLabel() == null ? "" : row.getLabel().trim())
                        && pkg.equals(row.getPackageName()) && row.getForms() != null) {
                    for (String f : row.getForms()) {
                        if (f != null && !f.trim().isEmpty() && seen.add(f)) merged.add(f);
                    }
                }
            }
            for (String f : forms) {
                if (f != null && !f.trim().isEmpty() && seen.add(f)) merged.add(f);
            }
            return merged.isEmpty() ? forms : merged;
        } catch (Exception e) {
            return forms;
        }
    }

    // ---- TaughtStore.onUpgrade: safe migration, never DROP ----
    public static void onUpgradeSafe(SQLiteDatabase db, int oldVersion, int newVersion) {
        db.execSQL("CREATE TABLE IF NOT EXISTS alias (id INTEGER PRIMARY KEY AUTOINCREMENT, "
                + "label TEXT NOT NULL, packageName TEXT NOT NULL, forms TEXT NOT NULL, "
                + "useCount INTEGER NOT NULL DEFAULT 0)");
        try {
            db.execSQL("ALTER TABLE alias ADD COLUMN useCount INTEGER NOT NULL DEFAULT 0");
        } catch (Exception ignored) {
            // column already exists on current schema
        }
        Log.i(TAG, "taught store upgrade " + oldVersion + "->" + newVersion + " rows preserved");
    }

    // ---- early-fire tail easing: close kind only (ambiguity guard in choose
    //      already requires first/second margin; no global threshold change) ----
    public static boolean earlyTaughtCloseOk() {
        String kind = TaughtFuzzy.lastKind;
        double score = TaughtFuzzy.lastScore;
        double tail = TaughtFuzzy.lastTail;
        if ("close".equals(kind)) return score >= 0.70d && tail >= 0.60d;
        return score >= 0.70d && tail >= 0.65d;
    }
}
