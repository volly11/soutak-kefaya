import com.ousha.voiceaccess.engine.*;
import com.ousha.voiceaccess.fix.*;
import java.io.*;
import java.util.*;

public class Bench {
    static List<RegistryMatcher.LearnedEntry> learned = new ArrayList<>();
    static RegistryMatcher matcher;
    static String registryPath;

    static void setup(List<RegistryMatcher.LearnedEntry> entries) throws Exception {
        learned = entries;
        matcher = new RegistryMatcher(new FileInputStream(registryPath), () -> learned);
    }
    static void probe(String label, String text) {
        long sf0 = FlexMatch.scoreFormCalls;
        long t0 = System.nanoTime();
        RegistryMatcher.MatchResult r = matcher.match(text);
        double ms = (System.nanoTime()-t0)/1e6;
        System.out.printf("%s text=«%s» -> %s kind=%s score=%.3f tail=%.3f forms=%d ms=%.1f%n",
            label, text, r, TaughtFuzzy.lastKind, TaughtFuzzy.lastScore, TaughtFuzzy.lastTail,
            FlexMatch.scoreFormCalls-sf0, ms);
    }
    public static void main(String[] args) throws Exception {
        registryPath = args[0];
        android.util.Log.verbose = false;
        String[] finals = {
            "ءلتحمرنااملعليهسبس", "ءناءييدتاني", "بدنامجعلصبرس", "ءفتحمدنامجعليلسبرس",
            "بتلتحبرنملعلتسبس", "فتفتحبدنامجعليكسبرس", "جاهزفتحبدنامجعليكسبرس",
            "تجااهزقفلعليكبرس", "ءرجعللخمس", "يابطل", "افتحعلياكسبريس", "علياكسبريس", "ءرجعلخمف", "ارجعل"};
        // sensitivity: taught entry variants
        List<List<RegistryMatcher.LearnedEntry>> variants = Arrays.asList(
            Arrays.asList(new RegistryMatcher.LearnedEntry("افتح على اكسبريس","com.ali.aliexpresshd",
                Arrays.asList("افتح على اكسبريس"))),
            Arrays.asList(new RegistryMatcher.LearnedEntry("على اكسبريس","com.ali.aliexpresshd",
                Arrays.asList("على اكسبريس"))),
            Arrays.asList(new RegistryMatcher.LearnedEntry("افتح على اكسبريس","com.ali.aliexpresshd",
                TaughtFuzzy.formsWithLabel("افتح على اكسبريس",
                    Arrays.asList("ءفتحعليكسبس","عفتحعليكسبسرس","فتحبدنامجعليكسبرس")))),
            Collections.emptyList());
        String[] vnames = {"old-label-full","label-ala","retaught-forms","no-taught"};
        for (int v = 0; v < variants.size(); v++) {
            setup(variants.get(v));
            System.out.println("== variant " + vnames[v] + " forms=" + variants.get(v).stream().mapToInt(e->e.getForms().size()).sum());
            for (String t : finals) probe(vnames[v], t);
        }
        // expected-variant census
        System.out.println("countExpected(افتحعلياكسبريس)=" + FlexMatch.countExpected("افتحعلياكسبريس"));
        System.out.println("expectedVariants cap256 size=" + FlexMatch.expectedVariants("افتحعلياكسبريس",256).size());
        System.out.println("countExpected(ارجعللخلف)=" + FlexMatch.countExpected("ارجعللخلف"));
        // latency bench: warm, per-partial match cost vs taught-entry count
        String[] partials = {"فتفتح","فتفتحبدن","فتفتحبدنامج","فتفتحبدنامجعليك","فتفتحبدنامجعليكسبرس",
                             "بتلتحبرنملعلتسبس","ءرجعللخمس","تجااهزقفلعليكبرس"};
        String[] appNames = {"واتساب","فيسبوك","يوتيوب","الكاميرا","الاعدادات","المعرض","الملفات","كروم",
            "تيليجرام","انستجرام","تيك توك","خرائط","الطقس","المنبه","الحاسبه","الملاحظات","البريد","المتصفح",
            "المتجر","الموسيقى","الفيديو","الصور","جهات الاتصال","الرسائل","التقويم","الساعه","المصباح",
            "المسجل","الراديو","الكتب"};
        for (int n : new int[]{1, 10}) {  // 1.0.9 gate: 1/10 only {
            List<RegistryMatcher.LearnedEntry> entries = new ArrayList<>();
            entries.add(new RegistryMatcher.LearnedEntry("افتح على اكسبريس","com.ali.aliexpresshd",
                Arrays.asList("افتح على اكسبريس")));
            for (int i = 1; i < n; i++)
                entries.add(new RegistryMatcher.LearnedEntry("افتح " + appNames[i % appNames.length] + i,
                    "com.example.app" + i, Arrays.asList("افتح " + appNames[i % appNames.length] + i)));
            setup(entries);
            // warmup (variant cache fill)
            for (int w = 0; w < 3; w++) for (String t : partials) matcher.match(t);
            long sf0 = FlexMatch.scoreFormCalls;
            long t0 = System.nanoTime();
            int reps = 20;
            for (int r = 0; r < reps; r++) for (String t : partials) matcher.match(t);
            double totalMs = (System.nanoTime()-t0)/1e6;
            int calls = reps * partials.length;
            System.out.printf("BENCH taught=%d calls=%d avgMs=%.2f formsPerCall=%d%n",
                n, calls, totalMs/calls, (FlexMatch.scoreFormCalls-sf0)/calls);
        }
    }
}
