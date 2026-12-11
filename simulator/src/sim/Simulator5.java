package sim;

import com.ousha.voiceaccess.engine.RegistryMatcher;
import com.ousha.voiceaccess.fix.AppLabelRank;
import com.ousha.voiceaccess.fix.BackgroundGuard;
import com.ousha.voiceaccess.fix.RtlBanner;
import com.ousha.voiceaccess.fix.TaughtFuzzy;
import java.nio.file.*;
import java.util.*;

/**
 * 1.0.5 simulator: taught entry present for the first time.
 * Actual shipped helper sources (TaughtFuzzy/AppLabelRank/RtlBanner/
 * BackgroundGuard) compiled against stubs; audio decoded by the real model
 * via Simulator3.transcribeOnce; exact scan = learned forms (longest first)
 * then built-in registry, mirroring RegistryMatcher.scanInternal.
 */
public class Simulator5 {
    static int pass, fail;
    static final String LABEL = "افتح على اكسبريس";
    static final String PKG = "com.alibaba.aliexpresshd";
    static List<RegistryMatcher.LearnedEntry> learned;

    static void check(String name, boolean cond, String detail) {
        System.out.printf("[%s] %s %s%n", cond ? "PASS" : "FAIL", name, detail);
        if (cond) pass++; else fail++;
    }

    static RegistryMatcher.MatchResult exact(String norm) {
        // learned exact first, longest form first (scanInternal order)
        String bestForm = null; String bestLabel = null;
        for (RegistryMatcher.LearnedEntry e : learned)
            for (String f : e.getForms()) {
                String nf = Simulator3.normalize(f);
                if (!nf.isEmpty() && norm.contains(nf)
                        && (bestForm == null || nf.length() > bestForm.length())) {
                    bestForm = nf; bestLabel = e.getLabel();
                }
            }
        if (bestForm != null)
            return new RegistryMatcher.MatchResult(bestLabel, bestForm, bestForm.length());
        Simulator3.Found f = Simulator3.matchNorm(norm);
        return f == null ? null
                : new RegistryMatcher.MatchResult(f.command, f.form, f.form.length());
    }

    static RegistryMatcher.MatchResult route(String norm) {
        return TaughtFuzzy.choose(norm, () -> learned, exact(norm));
    }

    static String decode(Path wav) throws Exception {
        short[] pcm = Simulator3.readWav(wav);
        String text = Simulator3.transcribeOnce(pcm);
        return Simulator3.normalize(text);
    }

    public static void main(String[] args) throws Exception {
        Path cases = Paths.get(args[2]);
        Simulator3.recognizer = Simulator3.makeRecognizer(args[0], args[1]);

        // --- teach: record phrase, store label forms + recorded form ---
        String recorded = decode(cases.resolve("teach_full.wav"));
        List<String> forms = TaughtFuzzy.formsWithLabel(LABEL, Arrays.asList(recorded));
        System.out.println("TEACH recordedForm=«" + recorded + "» storedForms=" + forms);
        check("teach-status shows heard form",
                TaughtFuzzy.teachStatus(recorded, forms.size()).contains(recorded),
                TaughtFuzzy.teachStatus(recorded, forms.size()));
        learned = Arrays.asList(new RegistryMatcher.LearnedEntry(LABEL, PKG, forms));

        // --- audio cases: wake modelled as separate utterance before command ---
        String wakeNorm = decode(cases.resolve("wake.wav"));
        RegistryMatcher.MatchResult wake = route(wakeNorm);
        check("wake decodes to WAKE", wake != null && wake.getCommand().startsWith("WAKE_"),
                "norm=«" + wakeNorm + "» -> " + wake);

        String[][] audio = {
            {"teach_full.wav", "TAUGHT"}, {"cmd_ali.wav", "TAUGHT"},
            {"cmd_express.wav", "TAUGHT"}, {"teach_fast.wav", "TAUGHT"},
            {"teach_slow.wav", "TAUGHT"}, {"teach_pitchup.wav", "TAUGHT"},
            {"teach_pitchdown.wav", "TAUGHT"}, {"teach_noise10.wav", "TAUGHT"},
            {"teach_noise5.wav", "TAUGHT"},
            {"cmd_camera.wav", "OPEN_CAMERA"},
            {"false_souq.wav", "NOT_TAUGHT"}, {"dictation.wav", "NOT_TAUGHT"},
        };
        for (String[] c : audio) {
            String norm = decode(cases.resolve(c[0]));
            RegistryMatcher.MatchResult m = route(norm);
            String got = m == null ? "none" : m.getCommand();
            boolean ok = c[1].equals("TAUGHT") ? got.equals(LABEL)
                    : c[1].equals("OPEN_CAMERA") ? got.equals("OPEN_CAMERA")
                    : !got.equals(LABEL);
            check("audio " + c[0] + " expect " + c[1], ok,
                    "norm=«" + norm + "» -> " + m);
            if (c[1].equals("TAUGHT"))
                check("audio " + c[0] + " camera NOT opened",
                        !got.equals("OPEN_CAMERA"), "got=" + got);
        }
        // noise on «على اكسبريس» alone (wake_ files contain wake+cmd; use phrase part via text probe below)
        for (String f : new String[]{"wake_teach_noise10.wav", "wake_teach_noise5.wav",
                "wake_cmd_ali_noise10.wav", "wake_cmd_ali_noise5.wav"}) {
            String norm = decode(cases.resolve(f));
            RegistryMatcher.MatchResult m = route(norm);
            check("audio one-breath " + f + " expect TAUGHT",
                    m != null && m.getCommand().equals(LABEL),
                    "norm=«" + norm + "» -> " + m);
        }

        // --- existing DB entry (recorded form only, no label form stored) ---
        learned = Arrays.asList(new RegistryMatcher.LearnedEntry(
                LABEL, PKG, Arrays.asList(recorded)));
        for (String probe : new String[]{"ءفتحعلاكسبريس", "علاكسبريس", "علاءفسبريس", "سبريس"}) {
            RegistryMatcher.MatchResult m = route(probe);
            check("existing-entry probe «" + probe + "»", m != null && m.getCommand().equals(LABEL),
                    "-> " + m + " storedForm=" + (m == null ? "-" : m.getMatchedForm()));
        }
        learned = Arrays.asList(new RegistryMatcher.LearnedEntry(LABEL, PKG, forms));

        // --- text probes: garbles, camera, false positives ---
        String[][] probes = {
            {"ءفتحعلاكسبريس", "TAUGHT"}, {"علاكسبريس", "TAUGHT"},
            {"علاءفسبريس", "TAUGHT"}, {"اكسبريس", "TAUGHT"}, {"سبريس", "TAUGHT"},
            {"يابطلعلاكسبريس", "TAUGHT"},
            {"افتحلكمر", "OPEN_CAMERA"}, {"كامير", "OPEN_CAMERA"}, {"كبر", "OPEN_CAMERA"},
            {"علىالسوق", "NOT_TAUGHT"}, {"السوق", "NOT_TAUGHT"}, {"سبعت", "NOT_TAUGHT"},
            {"لجوتحلو", "NOT_TAUGHT"}, {"يابطل", "WAKE"},
            {"يابطللجوحلو", "NOT_TAUGHT"}, {"يابطلعلىالسوق", "NOT_TAUGHT"},
        };
        for (String[] p : probes) {
            RegistryMatcher.MatchResult m = route(p[0]);
            String got = m == null ? "none" : m.getCommand();
            boolean ok = p[1].equals("TAUGHT") ? got.equals(LABEL)
                    : p[1].equals("NOT_TAUGHT") ? !got.equals(LABEL)
                    : got.startsWith(p[1]);
            check("probe «" + p[0] + "» expect " + p[1], ok, "-> " + m);
        }

        // --- launchAppByLabel ranking ---
        check("rank exact<starts<contains<unrelated",
                AppLabelRank.rank("كاميرت", "كاميرت") == 0
                && AppLabelRank.rank("كاميرت", "كامي") == 1
                && AppLabelRank.rank("لكاميرت", "كامي") == 2
                && AppLabelRank.rank("لسوق", "كامي") == -1
                && AppLabelRank.rank("", "كامي") == -1
                && AppLabelRank.rank("ك", "كامي") == -1, "");

        // --- RTL banner text transforms (view props verified in smali) ---
        check("rtl prefixes once, no reversal",
                RtlBanner.heard("علاكسبريس").equals("سمعت: علاكسبريس")
                && RtlBanner.result("فتحت على اكسبريس").equals("النتيجة: فتحت على اكسبريس")
                && RtlBanner.result("النتيجة: ما فهمتش").equals("النتيجة: ما فهمتش")
                && RtlBanner.hint("عيد تاني؟").equals("ملحوظة: عيد تاني؟"), "");

        // --- background lifecycle model (BackgroundGuard.shouldRestart) ---
        check("bg task-removed while enabled -> restart",
                BackgroundGuard.shouldRestart(true, false, false), "");
        check("bg explicit stop (enabled=false) -> no restart",
                !BackgroundGuard.shouldRestart(false, false, false), "");
        check("bg user pause -> no restart",
                !BackgroundGuard.shouldRestart(true, true, false), "");
        check("bg refusal -> no restart loop",
                !BackgroundGuard.shouldRestart(true, false, true), "");
        // sequence: listening -> task removed -> restart -> wake+taught dispatch;
        // explicit stop -> no dispatch
        boolean enabled = true, paused = false, listening = true;
        boolean restart = BackgroundGuard.shouldRestart(enabled, paused, false);
        listening = restart; // FGS re-asserted by alarm/sticky
        RegistryMatcher.MatchResult after = listening ? route("علاكسبريس") : null;
        check("bg sequence close UI -> listening -> taught dispatch",
                after != null && after.getCommand().equals(LABEL), "-> " + after);
        enabled = false; listening = false;
        check("bg sequence explicit stop -> no restart, no dispatch",
                !BackgroundGuard.shouldRestart(enabled, paused, false) && !listening, "");

        System.out.printf("SIMULATOR5 pass=%d fail=%d%n", pass, fail);
        if (fail > 0) System.exit(1);
    }
}
