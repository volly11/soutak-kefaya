package com.ousha.voiceaccess.engine;

import com.ousha.voiceaccess.fix.TaughtFuzzy;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.util.regex.*;

/** JVM port of shipped 1.0.8 RegistryMatcher (jadx decompile):
 *  registry.json "proven" rows only, longest-form-first exact scan
 *  (learned forms first, blanking), match() = TaughtFuzzy.choose(norm, provider, firstExact).
 *  JSON parsing simplified to regex extraction of command/forms/status triples. */
public final class RegistryMatcher {
    public interface LearnedProvider { List<LearnedEntry> learnedForms(); }

    public static final class MatchResult {
        private final String command, matchedForm; private final int length;
        public MatchResult(String command, String matchedForm, int length) {
            this.command = command; this.matchedForm = matchedForm; this.length = length;
        }
        public String getCommand() { return command; }
        public String getMatchedForm() { return matchedForm; }
        public int getLength() { return length; }
        public String toString() { return command + "(" + matchedForm + ")"; }
    }
    public static final class LearnedEntry {
        private final String label, packageName; private final List<String> forms;
        public LearnedEntry(String label, String packageName, List<String> forms) {
            this.label = label; this.packageName = packageName; this.forms = forms;
        }
        public String getLabel() { return label; }
        public String getPackageName() { return packageName; }
        public List<String> getForms() { return forms; }
    }
    static final class Entry {
        final String form, command;
        Entry(String f, String c) { form = f; command = c; }
    }
    static final class Found {
        final String command, form; final int start;
        Found(String c, String f, int s) { command = c; form = f; start = s; }
    }

    private static final Set<String> PLACE_COMMANDS = new HashSet<>(Arrays.asList("MOSQUE","PHARMACY","GAS","CAFE"));
    private static final Set<String> PLACE_CORE_COMMANDS = new HashSet<>(Arrays.asList("NEAREST_HOSPITAL","NEAREST_ATM"));
    private final LearnedProvider learnedProvider;
    private final List<Entry> registry = new ArrayList<>();
    private final Set<String> placeForms = new HashSet<>();

    public RegistryMatcher(InputStream registryJson, LearnedProvider learnedProvider) throws IOException {
        this.learnedProvider = learnedProvider;
        String json = new String(registryJson.readAllBytes(), StandardCharsets.UTF_8);
        // proven rows: objects containing "command": "...", "forms": [...], "status": "proven" (any order within row)
        Matcher rows = Pattern.compile("\\{[^{}]*\"command\"\\s*:\\s*\"([^\"]+)\"[^{}]*\"forms\"\\s*:\\s*\\[([^\\]]*)\\][^{}]*\\}").matcher(json);
        while (rows.find()) {
            String row = rows.group(0);
            if (!row.contains("\"proven\"")) continue;
            String command = rows.group(1);
            Matcher fm = Pattern.compile("\"([^\"]+)\"").matcher(rows.group(2));
            while (fm.find()) {
                String norm = PhonemeNormalizer.INSTANCE.normalize(fm.group(1));
                if (!norm.isEmpty()) registry.add(new Entry(norm, command));
            }
        }
        registry.sort((a, b) -> {
            int c = Integer.compare(b.form.length(), a.form.length());
            return c != 0 ? c : a.form.compareTo(b.form);
        });
        for (Entry e : registry) {
            if (PLACE_COMMANDS.contains(e.command)) placeForms.add(e.form);
            if (PLACE_CORE_COMMANDS.contains(e.command) && !e.form.startsWith("ءرب") && !e.form.startsWith("رب"))
                placeForms.add(e.form);
        }
    }

    public int getFormCount() { return registry.size(); }
    public int getEntryCount() {
        Set<String> s = new HashSet<>();
        for (Entry e : registry) s.add(e.command);
        return s.size();
    }

    public MatchResult match(String rawText) {
        List<MatchResult> scan = scan(rawText);
        return TaughtFuzzy.choose(rawText, learnedProvider, scan.isEmpty() ? null : scan.get(0));
    }
    public List<MatchResult> matchAll(String rawText) {
        String norm = PhonemeNormalizer.INSTANCE.normalize(rawText);
        if (norm.isEmpty()) return Collections.emptyList();
        List<Found> found = scanInternal(norm);
        found.sort(Comparator.comparingInt(f -> f.start));
        List<MatchResult> out = new ArrayList<>();
        for (Found f : found) out.add(new MatchResult(f.command, f.form, f.form.length()));
        return out;
    }
    private List<MatchResult> scan(String rawText) {
        String norm = PhonemeNormalizer.INSTANCE.normalize(rawText);
        if (norm.isEmpty()) return Collections.emptyList();
        List<MatchResult> out = new ArrayList<>();
        for (Found f : scanInternal(norm)) out.add(new MatchResult(f.command, f.form, f.form.length()));
        return out;
    }
    private List<Found> scanInternal(String text) {
        List<Found> out = new ArrayList<>();
        StringBuilder sb = new StringBuilder(text);
        List<LearnedEntry> learned;
        try {
            learned = learnedProvider == null ? null : learnedProvider.learnedForms();
        } catch (Exception e) { learned = null; }
        if (learned == null) learned = Collections.emptyList();
        List<Entry> learnedEntries = new ArrayList<>();
        for (LearnedEntry le : learned)
            for (String f : le.getForms()) {
                String norm = PhonemeNormalizer.INSTANCE.normalize(f);
                if (!norm.isEmpty()) learnedEntries.add(new Entry(norm, le.getLabel()));
            }
        learnedEntries.sort((a, b) -> {
            int c = Integer.compare(b.form.length(), a.form.length());
            return c != 0 ? c : a.form.compareTo(b.form);
        });
        for (Entry e : learnedEntries) {
            int idx = indexOf(sb, e.form, 0);
            while (idx >= 0) {
                out.add(new Found(e.command, e.form, idx));
                blank(sb, idx, e.form.length());
                idx = indexOf(sb, e.form, 0);
            }
        }
        for (Entry e : registry) {
            int idx = indexOf(sb, e.form, 0);
            while (idx >= 0) {
                if (com.ousha.voiceaccess.fix.ScanGuard.reject(e.command, e.form, text, idx)) {
                    idx = indexOf(sb, e.form, idx + 1);  // 1.0.9 guard: advance, no blank
                } else if (e.command.equals("NEAREST") && !followedByPlace(text, idx + e.form.length())) {
                    idx = indexOf(sb, e.form, idx + 1);
                } else {
                    out.add(new Found(e.command, e.form, idx));
                    blank(sb, idx, e.form.length());
                    idx = indexOf(sb, e.form, 0);
                }
            }
        }
        return out;
    }
    private boolean followedByPlace(String text, int pos) {
        if (pos >= text.length()) return false;
        String rest = text.substring(pos);
        for (String p : placeForms) if (rest.startsWith(p)) return true;
        return false;
    }
    private void blank(StringBuilder work, int start, int length) {
        for (int i = start; i < start + length; i++) work.setCharAt(i, (char) 1);
    }
    private int indexOf(StringBuilder sb, String form, int from) {
        int limit = sb.length() - form.length();
        if (from > limit) return -1;
        while (true) {
            boolean ok = true;
            for (int i = 0; i < form.length(); i++)
                if (sb.charAt(from + i) != form.charAt(i)) { ok = false; break; }
            if (ok) return from;
            if (from == limit) return -1;
            from++;
        }
    }
}
