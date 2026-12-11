package com.ousha.voiceaccess.fix;

import android.util.Log;
import androidx.core.app.NotificationCompat;
import com.ousha.voiceaccess.data.TaughtStore;
import com.ousha.voiceaccess.engine.RegistryMatcher;
import com.ousha.voiceaccess.fix.FlexMatch;
import com.ousha.voiceaccess.ui.SetupWizardActivity;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

public final class TaughtFuzzy {
    public static final double NEAR_MISS_LOW = 0.5d;
    public static final double NUMBER_THRESHOLD = 0.85d;
    public static final double PHRASE_THRESHOLD = 0.78d;
    private static final String TAG = "SoutakFix";
    public static final double TAUGHT_THRESHOLD = 0.62d;
    public static final double WAKE_THRESHOLD = 0.75d;
    private static final String[] OPEN_PREFIXES = {"افتح", "ءفتح", "نفتح", "فتح"};
    private static final String[] CLOSE_PREFIXES = {"اقفل", "ءقفل", "نقفل", "قفل", "اغلق", "ءغلق", "غلق", "تغلق", "اكفل"};
    private static final String[] WAKE_PREFIXES = {"يابطل", "يابطر", "يابطن", "يابت", "يابط", "يارادار", "يميوس"};
    private static final String[] ECHO_PREFIXES = {"يجاهز", "جاهز", "جاتز", "ياجاهز", "شاهز", "تجاهز", "تشاهز", "ياشاهز", "جاهس", "ءيبتتان", "يبتتان", "عيدتاني", "عيدتان", "يعدتاني", "تءتاني", "ءتاني", "ءيبتاني", "يبتاني", "بتاني", "ءيدتاني", "يدتاني", "عيدتاتي", "مافهمتش", "حمافحمتش", "مافحمتش"};
    public static volatile String lastKind = "none";
    public static volatile double lastScore = 0.0d;
    public static volatile double lastTail = 0.0d;
    public static volatile int lastWindowEnd = 0;
    public static volatile String lastUnderstood = "";
    public static volatile long lastUnderstoodAtMs = 0;
    private static volatile String nearMissTitle = null;
    private static final Map<String, List<String>> VARIANT_CACHE = new ConcurrentHashMap();
    private static volatile long nearMissAtMs = 0;
    private static final String[][] PHRASES = {new String[]{"اقفل", "CLOSE_FOREGROUND"}, new String[]{"ارجع للخلف", "ACTION:BACK"}, new String[]{"ارجع", "ACTION:BACK"}, new String[]{"ارجع للخمس", "ACTION:BACK"}, new String[]{"ارجع للخمف", "ACTION:BACK"}, new String[]{"رجع خمس", "ACTION:BACK"}, new String[]{"ارجع خمس", "ACTION:BACK"}, new String[]{"اغلق", "CLOSE_FOREGROUND"}, new String[]{"الرئيسيه", "ACTION:HOME"}, new String[]{"الشاشه الرئيسيه", "ACTION:HOME"}, new String[]{"الاشعارات", "ACTION:NOTIFICATIONS"}, new String[]{"الاعدادات السريعه", "ACTION:QUICK_SETTINGS"}, new String[]{"التطبيقات الاخيره", "ACTION:RECENTS"}, new String[]{"التطبيق اللي قبله", "ACTION:RECENTS"}, new String[]{"اقفل الشاشه", "ACTION:LOCK_SCREEN"}, new String[]{"اطفي الجهاز", "ACTION:POWER_DIALOG"}, new String[]{"خد لقطه شاشه", "ACTION:SCREENSHOT"}, new String[]{"افتح التطبيقات", "ACTION:OPEN_APP_DRAWER"}, new String[]{"افتح الشرح", "ACTION:OPEN_TUTORIAL"}, new String[]{"اعدادات البرنامج", "ACTION:OPEN_SETTINGS"}, new String[]{"اظهر كل الاوامر", "ACTION:OPEN_COMMANDS"}, new String[]{"اقول ايه", "ACTION:OPEN_COMMANDS"}, new String[]{"وقف الاستماع", "ACTION:STOP_LISTENING"}, new String[]{"تاني", "ACTION:REPEAT_LAST"}, new String[]{"الغاء", "ACTION:CANCEL"}, new String[]{"مرر فوق", "ACTION:SCROLL_UP"}, new String[]{"اطلع لفوق", "ACTION:SCROLL_UP"}, new String[]{"طلع لفوق", "ACTION:SCROLL_UP"}, new String[]{"اطلع لفوك", "ACTION:SCROLL_UP"}, new String[]{"مرر تحت", "ACTION:SCROLL_DOWN"}, new String[]{"انزل لتحت", "ACTION:SCROLL_DOWN"}, new String[]{"نزل لتحت", "ACTION:SCROLL_DOWN"}, new String[]{"انزل لتحط", "ACTION:SCROLL_DOWN"}, new String[]{"مرر يمين", "ACTION:SCROLL_RIGHT"}, new String[]{"مرر شمال", "ACTION:SCROLL_LEFT"}, new String[]{"مرر للاخر فوق", "ACTION:SCROLL_END_UP"}, new String[]{"مرر للاخر تحت", "ACTION:SCROLL_END_DOWN"}, new String[]{"اسحب لقدام", "ACTION:SWIPE_FORWARD"}, new String[]{"خش لقدام", "ACTION:SWIPE_FORWARD"}, new String[]{"اسحب لورا", "ACTION:SWIPE_BACK"}, new String[]{"ارجع لورا", "ACTION:SWIPE_BACK"}, new String[]{"قرب", "ACTION:PINCH_IN"}, new String[]{"بعد", "ACTION:PINCH_OUT"}, new String[]{"اظهر الارقام", "ACTION:SHOW_NUMBERS"}, new String[]{"اخفي الارقام", "ACTION:HIDE_NUMBERS"}, new String[]{"اظهر التسميات", "ACTION:SHOW_LABELS"}, new String[]{"اخفي التسميات", "ACTION:HIDE_LABELS"}, new String[]{"اظهر الشبكه", "ACTION:SHOW_GRID"}, new String[]{"اخفي الشبكه", "ACTION:HIDE_GRID"}, new String[]{"مربعات اكتر", "ACTION:GRID_MORE"}, new String[]{"مربعات اقل", "ACTION:GRID_FEWER"}, new String[]{"ابدا التكبير", "ACTION:MAGNIFY_START"}, new String[]{"وقف التكبير", "ACTION:MAGNIFY_STOP"}, new String[]{"كبر", "ACTION:MAGNIFY_IN"}, new String[]{"صغر", "ACTION:MAGNIFY_OUT"}, new String[]{"ابدا الكتابه", "ACTION:START_DICTATION"}, new String[]{"وقف الكتابه", "ACTION:STOP_DICTATION"}, new String[]{"تراجع", "ACTION:UNDO"}, new String[]{"اعاده", "ACTION:REDO"}, new String[]{"امسح الكل", "ACTION:DELETE_ALL"}, new String[]{"امسح المحدد", "ACTION:DELETE_SELECTION"}, new String[]{"حدد الكل", "ACTION:SELECT_ALL"}, new String[]{"الغاء التحديد", "ACTION:CLEAR_SELECTION"}, new String[]{"قص", "ACTION:CUT"}, new String[]{"انسخ", "ACTION:COPY"}, new String[]{"الصق", "ACTION:PASTE"}, new String[]{"اظهر الكيبورد", "ACTION:SHOW_KEYBOARD"}, new String[]{"اخفي الكيبورد", "ACTION:HIDE_KEYBOARD"}, new String[]{"علي الصوت", "ACTION:VOLUME_UP"}, new String[]{"وطي الصوت", "ACTION:VOLUME_DOWN"}, new String[]{"اكتم الصوت", "ACTION:CALL_MUTE"}, new String[]{"شغل الصوت", "ACTION:UNMUTE"}, new String[]{"وقف الفيديو", "ACTION:MEDIA_PAUSE"}, new String[]{"ايقاف الفيديو", "ACTION:MEDIA_PAUSE"}, new String[]{"شغل الفيديو", "ACTION:MEDIA_PLAY"}, new String[]{"اجري لقدام", "ACTION:MEDIA_FF"}, new String[]{"قدم شويه", "ACTION:MEDIA_FF"}, new String[]{"ارجع شويه لورا", "ACTION:MEDIA_REW"}, new String[]{"رجع شويه", "ACTION:MEDIA_REW"}, new String[]{"رد علي المكالمه", "ACTION:CALL_ANSWER"}, new String[]{"اقفلها", "ACTION:CALL_HANGUP"}, new String[]{"شغل البلوتوث", "ACTION:BLUETOOTH_ON"}, new String[]{"اطفي البلوتوث", "ACTION:BLUETOOTH_OFF"}, new String[]{"شغل الواي فاي", "ACTION:WIFI_ON"}, new String[]{"اطفي الواي فاي", "ACTION:WIFI_OFF"}, new String[]{"زود الاضاءه", "ACTION:BRIGHT_UP"}, new String[]{"قلل الاضاءه", "ACTION:BRIGHT_DOWN"}, new String[]{"شغل الكشاف", "ACTION:FLASHLIGHT_ON"}, new String[]{"اطفي الكشاف", "ACTION:FLASHLIGHT_OFF"}};

    static double variantPenalty(String str, String str2) {
        int i;
        int length = str.length();
        int length2 = str2.length();
        int i2 = length2 + 1;
        int[] iArr = new int[i2];
        for (int i3 = 0; i3 <= length2; i3++) {
            iArr[i3] = i3;
        }
        int i4 = 1;
        while (i4 <= length) {
            int[] iArr2 = new int[i2];
            iArr2[0] = i4;
            for (int i5 = 1; i5 <= length2; i5++) {
                int i6 = i5 - 1;
                int min = Math.min(iArr[i5] + 1, iArr2[i6] + 1);
                int i7 = iArr[i6];
                if (str.charAt(i4 - 1) == str2.charAt(i6)) {
                    i = 0;
                } else {
                    i = 1;
                }
                iArr2[i5] = Math.min(min, i7 + i);
            }
            i4++;
            iArr = iArr2;
        }
        return Math.min(0.1d, iArr[length2] * 0.04d);
    }

    static List<String> expectedFor(String str, int i) {
        String str2 = i + ":" + str;
        List<String> list = VARIANT_CACHE.get(str2);
        if (list == null) {
            list = FlexMatch.expectedVariants(str, i);
            if (VARIANT_CACHE.size() < 512) {
                VARIANT_CACHE.put(str2, list);
            }
        }
        return list;
    }

    private TaughtFuzzy() {
    }

    public static String normalize(String str) {
        return str == null ? "" : phonemeNormalize(str.trim());
    }

    private static String phonemeNormalize(String str) {
        StringBuilder sb = new StringBuilder(str.length());
        int i = -1;
        int i2 = 0;
        while (i2 < str.length()) {
            int codePointAt = str.codePointAt(i2);
            i2 += Character.charCount(codePointAt);
            if (codePointAt != 32 && codePointAt != 160) {
                if (codePointAt == 1765) {
                    codePointAt = 1608;
                } else if (codePointAt == 1766) {
                    codePointAt = 1610;
                }
                if (!isStripMark(codePointAt)) {
                    if (codePointAt == 1577 || codePointAt == 1607) {
                        codePointAt = 1578;
                    }
                    if (codePointAt != i) {
                        sb.appendCodePoint(codePointAt);
                        i = codePointAt;
                    }
                }
            }
        }
        return sb.toString();
    }

    private static boolean isStripMark(int i) {
        if (i == 1600) {
            return true;
        }
        if ((i >= 1611 && i < 1632) || i == 1648) {
            return true;
        }
        if (i >= 1750 && i < 1757) {
            return true;
        }
        if (i >= 1759 && i < 1765) {
            return true;
        }
        if (i < 1767 || i >= 1769) {
            return i >= 1770 && i < 1774;
        }
        return true;
    }

    public static String stripOpen(String str) {
        if (str == null) {
            return "";
        }
        for (String str2 : OPEN_PREFIXES) {
            if (str.startsWith(str2) && str.length() > str2.length() + 2) {
                return str.substring(str2.length());
            }
        }
        return str;
    }

    private static String stripWake(String str) {
        if (str == null) {
            return "";
        }
        String[] strArr = (String[]) WAKE_PREFIXES.clone();
        Arrays.sort(strArr, new Comparator() { // from class: com.ousha.voiceaccess.fix.TaughtFuzzy$$ExternalSyntheticLambda0
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                return TaughtFuzzy.lambda$stripWake$0((String) obj, (String) obj2);
            }
        });
        for (String str2 : strArr) {
            String normalize = FlexMatch.normalize(str2);
            if (str.startsWith(normalize) && str.length() > normalize.length() + 2) {
                String substring = str.substring(normalize.length());
                if (!substring.equals("ان") && !substring.equals("ين") && !substring.equals("ات") && !substring.equals("ت") && !substring.equals("لان")) {
                    return substring;
                }
            }
        }
        return str;
    }

    static /* synthetic */ int lambda$stripWake$0(String str, String str2) {
        return str2.length() - str.length();
    }

    public static String stripEcho(String str) {
        boolean z;
        boolean z2;
        int indexOf;
        if (str == null) {
            return "";
        }
        for (int i = 0; i < 2; i++) {
            String[] strArr = ECHO_PREFIXES;
            int length = strArr.length;
            int i2 = 0;
            while (true) {
                z = true;
                if (i2 >= length) {
                    z2 = false;
                    break;
                }
                String normalize = FlexMatch.normalize(strArr[i2]);
                if (!str.startsWith(normalize) || str.length() <= normalize.length() + 2) {
                    i2++;
                } else {
                    str = str.substring(normalize.length());
                    z2 = true;
                    break;
                }
            }
            if (!z2 && (indexOf = str.indexOf("تاني")) >= 0 && indexOf <= 7 && str.length() > indexOf + 7) {
                str = str.substring(indexOf + 4);
                z2 = true;
            }
            if (!z2) {
                String[] strArr2 = {"جاهز", "شاهز", "جاتز"};
                for (int i3 = 0; i3 < 3; i3++) {
                    String str2 = strArr2[i3];
                    int indexOf2 = str.indexOf(str2);
                    if (indexOf2 > 0 && indexOf2 <= 3 && str.length() > str2.length() + indexOf2 + 2) {
                        str = str.substring(indexOf2 + str2.length());
                        break;
                    }
                }
            }
            z = z2;
            if (!z) {
                break;
            }
        }
        return str;
    }

    public static boolean isEchoOnly(String str) {
        if (str == null || str.isEmpty()) {
            return true;
        }
        for (String str2 : ECHO_PREFIXES) {
            String normalize = FlexMatch.normalize(str2);
            if (str.equals(normalize)) {
                return true;
            }
            if (str.startsWith(normalize) && str.length() <= normalize.length() + 2) {
                return true;
            }
        }
        int indexOf = str.indexOf("تاني");
        if (indexOf > 0 && indexOf <= 7 && str.length() <= indexOf + 6) {
            return true;
        }
        String[] strArr = {"جاهز", "شاهز", "جاتز"};
        for (int i = 0; i < 3; i++) {
            String str3 = strArr[i];
            int indexOf2 = str.indexOf(str3);
            if (indexOf2 >= 0 && indexOf2 <= 3 && str.length() <= indexOf2 + str3.length() + 2) {
                return true;
            }
        }
        return false;
    }

    public static List<String> formsWithLabel(String str, List<String> list) {
        ArrayList arrayList = new ArrayList();
        HashSet hashSet = new HashSet();
        if (str != null) {
            addForm(arrayList, hashSet, normalize(str));
            addForm(arrayList, hashSet, stripOpen(normalize(str)));
            for (String str2 : FlexMatch.variants(FlexMatch.normalize(str))) {
                addForm(arrayList, hashSet, str2);
                addForm(arrayList, hashSet, stripOpen(str2));
            }
        }
        if (list != null) {
            for (String str3 : list) {
                if (str3 != null) {
                    addForm(arrayList, hashSet, normalize(str3));
                    addForm(arrayList, hashSet, stripOpen(normalize(str3)));
                }
            }
        }
        return arrayList.size() > 24 ? new ArrayList(arrayList.subList(0, 24)) : arrayList;
    }

    private static void addForm(List<String> list, HashSet<String> hashSet, String str) {
        if (str == null || str.length() < 2 || !hashSet.add(str)) {
            return;
        }
        list.add(str);
    }

    public static String teachStatus(String str, int i) {
        String normalize = str == null ? "" : FlexMatch.normalize(str);
        if (i < 3) {
            return "سمعتها كده: " + normalize + " — تسجيلة " + i + " من 3. سجّل تاني عشان البرنامج يفهمك في كل الظروف، ولو غلط سجّل من جديد";
        }
        return "سمعتها كده: " + normalize + " — اتسجّل " + i + " صيغة. لو غلط سجّل تاني، ولو صح دوس حفظ";
    }

    public static void logRoute(RegistryMatcher.MatchResult matchResult, String str) {
        String command = matchResult == null ? "none" : matchResult.getCommand();
        String matchedForm = matchResult == null ? "" : matchResult.getMatchedForm();
        Log.i(TAG, "route decoded=" + FlexMatch.normalize(str) + " action=" + command + " form=" + matchedForm + " kind=" + lastKind + " score=" + fmt(lastScore));
    }

    public static String hintText() {
        String str = nearMissTitle;
        if (str != null && System.currentTimeMillis() - nearMissAtMs < 15000) {
            return "قصدك «" + str + "»؟ قولها تاني براحة";
        }
        return "جرّب تقول «اضغط 7» أو «افتح الكاميرا»";
    }

    private static final class Candidate {
        String command;
        RegistryMatcher.LearnedEntry entry;
        int inputLen;
        String kind;
        String returnForm;
        FlexMatch.Scored scored;
        String understood;

        private Candidate() {
        }
    }

/** Reconstructed from jadx --show-bad-code decompile of shipped 1.0.8 choose().
     *  Decision order/thresholds as decompiled; branch polarity restored logically. */
    public static RegistryMatcher.MatchResult choose(String str, RegistryMatcher.LearnedProvider learnedProvider,
                                                    RegistryMatcher.MatchResult matchResult) {
        String normalize = FlexMatch.normalize(str == null ? "" : str);
        if (isEchoOnly(normalize)) {
            setLast("none", 0.0d, 0.0d, 0);
            return null;
        }
        String stripEcho = stripEcho(stripWake(stripEcho(normalize)));
        if (isEchoOnly(stripEcho)) {
            setLast("none", 0.0d, 0.0d, 0);
            return null;
        }
        List<RegistryMatcher.LearnedEntry> learned = learned(learnedProvider);
        ArrayList<RegistryMatcher.LearnedEntry> entries = new ArrayList<>();
        ArrayList<String[]> numberForms = new ArrayList<>();
        List<String> wakeForms = null;
        for (RegistryMatcher.LearnedEntry e : learned) {
            String pkg = e.getPackageName();
            if (TaughtStore.WAKE_COMMAND.equals(pkg)) {
                wakeForms = e.getForms();
            } else if (pkg != null && pkg.startsWith(TaughtStore.NUMBER_COMMAND_PREFIX)) {
                String num = pkg.substring(TaughtStore.NUMBER_COMMAND_PREFIX.length());
                if (e.getForms() != null)
                    for (String f : e.getForms()) numberForms.add(new String[]{num, f});
            } else {
                entries.add(e);
            }
        }
        boolean hasCloseVerb = hasCloseVerb(stripEcho);
        // 1.0.9: hangup-prefix trap copy 1 deleted
        if (stripEcho.equals("للخمس") || stripEcho.equals("للخمف")
                || stripEcho.equals("لخمس") || stripEcho.equals("لخمف")) {
            setLast("phrase", 0.95d, 0.95d, stripEcho.length());
            setUnderstood("ارجع للخلف");
            RegistryMatcher.MatchResult r = new RegistryMatcher.MatchResult("ACTION:BACK", "ارجعللخلف", 9);
            Log.i(TAG, "route decoded=" + stripEcho + " action=ACTION:BACK reason=bare-lilkhams");
            return r;
        }
        Candidate best = null, second = null;
        for (RegistryMatcher.LearnedEntry e : entries) {
            Candidate[] cands = {scoreEntry(stripEcho, e), scoreDerivedClose(stripEcho, e)};
            for (Candidate c : cands) {
                if (c == null) continue;
                if (best == null || c.scored.score > best.scored.score) { second = best; best = c; }
                else if (second == null || c.scored.score > second.scored.score) { second = c; }
            }
        }
        FlexMatch.Scored scoreWake = FlexMatch.scoreWake(stripEcho, wakeForms);
        FlexMatch.NumberHit scoreNumbers = FlexMatch.scoreNumbers(stripEcho, numberForms);
        PhraseHit scorePhrases = scorePhrases(stripEcho);
        double taughtBar = (best != null && ("action".equals(best.kind)
                || NotificationCompat.CATEGORY_CALL.equals(best.kind))) ? 0.76d : TAUGHT_THRESHOLD;
        boolean taughtOk = best != null && best.scored.score >= taughtBar
                && passesLengthGuard(stripEcho, best)
                && ("taught".equals(best.kind) || best.scored.coverage >= 0.6d);
        boolean wakeOk = scoreWake.score >= WAKE_THRESHOLD
                && stripEcho.length() <= scoreWake.form.length() + 6;
        boolean numberOk = scoreNumbers != null && scoreNumbers.scored.score >= NUMBER_THRESHOLD
                && (scoreNumbers.scored.score >= 0.95d || scoreNumbers.margin >= 0.08d)
                && (stripEcho.length() > 3 || scoreNumbers.scored.score >= 0.92d);
        boolean phraseOk = scorePhrases != null && scorePhrases.scored.score >= PHRASE_THRESHOLD
                && scorePhrases.scored.coverage >= 0.7d;
        // exact taught form hit in registry scan
        if (matchResult != null && isExactTaught(matchResult, entries)) {
            RegistryMatcher.LearnedEntry entry = entryByLabel(matchResult.getCommand(), entries);
            String pkg = entry == null ? null : entry.getPackageName();
            if (pkg != null && (pkg.startsWith("ACTION:") || pkg.startsWith("CLOSE:"))
                    && stripEcho.length() <= matchResult.getMatchedForm().length() + 8) {
                setLast(kindOf(pkg), 1.0d, 1.0d, stripEcho.length());
                setUnderstood(entry.getLabel());
                RegistryMatcher.MatchResult r = new RegistryMatcher.MatchResult(
                        pkg, matchResult.getMatchedForm(), matchResult.getMatchedForm().length());
                logRoute(stripEcho, r, "taught-exact-encoded", 1.0d);
                return r;
            }
            if (!hasCloseVerb && stripEcho.length() <= matchResult.getMatchedForm().length() + 8) {
                setLast("taught-exact", 1.0d, 1.0d, stripEcho.length());
                setUnderstood(entry.getLabel());
                logRoute(stripEcho, matchResult, "taught-exact", 1.0d);
                return matchResult;
            }
        }
        // ambiguity between two taught candidates
        if (!taughtOk && second != null && second.scored.score >= TAUGHT_THRESHOLD
                && best != null && best.scored.score - second.scored.score < 0.03d
                && best.scored.score < 0.85d && !sameApp(best, second)) {
            setLast("taught-ambiguous", best.scored.score, best.scored.tail, best.scored.windowEnd);
            Log.i(TAG, "route decoded=" + stripEcho + " action=none reason=taught-ambiguous best="
                    + best.command + " score=" + fmt(best.scored.score)
                    + " second=" + second.command + " score2=" + fmt(second.scored.score));
            return matchResult;
        }
        if (phraseOk && !(taughtOk && scorePhrases.scored.score < best.scored.score + 0.05d
                && !(stripEcho.length() <= 6 && "close".equals(best.kind)))) {
            setLast(scorePhrases.kind, scorePhrases.scored.score, scorePhrases.scored.tail,
                    scorePhrases.scored.windowEnd);
            setUnderstood(scorePhrases.clean);
            RegistryMatcher.MatchResult r = new RegistryMatcher.MatchResult(
                    scorePhrases.code, scorePhrases.phrase, scorePhrases.phrase.length());
            Log.i(TAG, "route decoded=" + stripEcho + " action=" + scorePhrases.code
                    + " form=" + scorePhrases.phrase + " reason=phrase-flex score=" + fmt(scorePhrases.scored.score));
            nearMissTitle = null;
            return r;
        }
        if (taughtOk && taughtBeatsBuiltIn(best, matchResult, stripEcho)) {
            RegistryMatcher.MatchResult r = new RegistryMatcher.MatchResult(
                    best.command, best.returnForm, best.returnForm.length());
            setLast(best.kind, best.scored.score, best.scored.tail, best.scored.windowEnd);
            setUnderstood(best.understood != null ? best.understood : best.entry.getLabel());
            Log.i(TAG, "route decoded=" + stripEcho + " action=" + r.getCommand() + " form=" + r.getMatchedForm()
                    + " pkg=" + best.entry.getPackageName() + " reason=" + best.kind + "-flex score="
                    + fmt(best.scored.score) + " whole=" + fmt(best.scored.whole) + " tail=" + fmt(best.scored.tail)
                    + (matchResult != null ? " over=" + matchResult.getCommand() + "/" + matchResult.getMatchedForm() : ""));
            nearMissTitle = null;
            return r;
        }
        if (matchResult != null && isExactTaught(matchResult, entries)
                && stripEcho.length() > matchResult.getMatchedForm().length() + 8 && !taughtOk) {
            setLast("none", best == null ? 0.0d : best.scored.score, best == null ? 0.0d : best.scored.tail, 0);
            logRoute(stripEcho, null, "long-embed-guard", 0.0d);
            return null;
        }
        if (matchResult != null && matchResult.getCommand() != null
                && matchResult.getCommand().startsWith("WAKE_")
                && isWakeSuffixWord(stripEcho, matchResult.getMatchedForm())) {
            setLast("none", scoreWake.score, scoreWake.tail, 0);
            logRoute(stripEcho, null, "wake-suffix-word", scoreWake.score);
            return null;
        }
        if (matchResult != null && matchResult.getCommand() != null
                && matchResult.getCommand().startsWith("WAKE_")
                && stripEcho.length() > matchResult.getMatchedForm().length() + 6 && !taughtOk) {
            setLast("none", scoreWake.score, scoreWake.tail, 0);
            logRoute(stripEcho, null, "wake-long-embed", scoreWake.score);
            return null;
        }
        if (matchResult != null && !flexibleOverridesBuiltIn(matchResult, scoreWake, scoreNumbers)) {
            setLast("built-in", 1.0d, 1.0d, stripEcho.length());
            logRoute(stripEcho, matchResult, "built-in", best != null ? best.scored.score : 0.0d);
            recordNearMiss(best, taughtOk);
            return matchResult;
        }
        if (wakeOk && (!numberOk || scoreWake.score >= scoreNumbers.scored.score)) {
            RegistryMatcher.MatchResult r = new RegistryMatcher.MatchResult(
                    TaughtStore.WAKE_COMMAND, scoreWake.form, scoreWake.form.length());
            setLast("wake", scoreWake.score, scoreWake.tail, scoreWake.windowEnd);
            setUnderstood(SetupWizardActivity.WAKE_WORD);
            Log.i(TAG, "route decoded=" + stripEcho + " action=WAKE_BATAL form=" + scoreWake.form
                    + " reason=wake-flex score=" + fmt(scoreWake.score));
            return r;
        }
        if (numberOk) {
            RegistryMatcher.MatchResult r = new RegistryMatcher.MatchResult(
                    "NUM_" + scoreNumbers.number, scoreNumbers.scored.form, scoreNumbers.scored.form.length());
            setLast("number", scoreNumbers.scored.score, scoreNumbers.scored.tail, scoreNumbers.scored.windowEnd);
            setUnderstood("رقم " + scoreNumbers.number);
            Log.i(TAG, "route decoded=" + stripEcho + " action=" + r.getCommand() + " form=" + r.getMatchedForm()
                    + " reason=number-flex score=" + fmt(scoreNumbers.scored.score)
                    + " margin=" + fmt(scoreNumbers.margin));
            return r;
        }
        recordNearMiss(best, taughtOk);
        setLast("none", best == null ? 0.0d : best.scored.score, best == null ? 0.0d : best.scored.tail, 0);
        logRoute(stripEcho, matchResult, matchResult == null ? "no-match" : "built-in",
                best == null ? 0.0d : best.scored.score);
        return matchResult;
    }

    public static RegistryMatcher.MatchResult wakeMatch(String str, RegistryMatcher.LearnedProvider learnedProvider) {
        if (str == null) {
            str = "";
        }
        String stripEcho = stripEcho(FlexMatch.normalize(str));
        List<String> list = null;
        for (RegistryMatcher.LearnedEntry learnedEntry : learned(learnedProvider)) {
            if (TaughtStore.WAKE_COMMAND.equals(learnedEntry.getPackageName())) {
                list = learnedEntry.getForms();
            }
        }
        FlexMatch.Scored scoreWake = FlexMatch.scoreWake(stripEcho, list);
        if (scoreWake.score < 0.75d) {
            return null;
        }
        Log.i(TAG, "route decoded=" + stripEcho + " action=WAKE_BATAL form=" + scoreWake.form + " reason=wake-flex-flush score=" + fmt(scoreWake.score));
        return new RegistryMatcher.MatchResult(TaughtStore.WAKE_COMMAND, scoreWake.form, scoreWake.form.length());
    }

    private static boolean isWakeSuffixWord(String str, String str2) {
        if (str2 == null || str == null) {
            return false;
        }
        String normalize = FlexMatch.normalize(str2);
        if (!str.startsWith(normalize)) {
            return false;
        }
        String substring = str.substring(normalize.length());
        return substring.equals("ان") || substring.equals("ت") || substring.equals("ه") || substring.equals("ين") || substring.equals("ات");
    }

    private static boolean hasCloseVerb(String str) {
        return closeVerbIndex(str) >= 0;
    }

    private static int closeVerbIndex(String str) {
        for (String str2 : CLOSE_PREFIXES) {
            int indexOf = str.indexOf(FlexMatch.normalize(str2));
            if (indexOf >= 0 && indexOf <= 8) {
                return indexOf;
            }
        }
        int indexOf2 = str.indexOf("فلعلي");
        if (indexOf2 >= 0 && indexOf2 <= 8) {
            return indexOf2;
        }
        if (str.startsWith("فل") && str.length() > 6) {
            return 0;
        }
        if (str.length() > 5) {
            str = str.substring(0, 5);
        }
        for (int min = Math.min(4, str.length()); min >= 3; min--) {
            if (FlexMatch.scoreForm(str.substring(0, min), "اقفل", null, 0.5d, false, 0.0d).whole >= 0.72d) {
                return 0;
            }
        }
        return -1;
    }

    private static int openVerbIndex(String str) {
        for (String str2 : OPEN_PREFIXES) {
            int indexOf = str.indexOf(FlexMatch.normalize(str2));
            if (indexOf >= 0 && indexOf <= 8) {
                return indexOf;
            }
        }
        return -1;
    }

    private static boolean passesLengthGuard(String str, Candidate candidate) {
        if (!"taught".equals(candidate.kind) || str.length() >= 6 || candidate.scored.tail >= 0.8d) {
            return (candidate.inputLen > 0 ? candidate.inputLen : str.length()) <= candidate.scored.form.length() + 5;
        }
        return false;
    }

    private static boolean sameApp(Candidate candidate, Candidate candidate2) {
        return (candidate.entry == null || candidate2.entry == null || candidate.entry.getPackageName() == null || !candidate.entry.getPackageName().equals(candidate2.entry.getPackageName())) ? false : true;
    }

    private static String kindOf(String str) {
        if (str == null) {
            return "taught";
        }
        return str.startsWith("CLOSE:") ? "close" : str.startsWith("ACTION:CALL_") ? NotificationCompat.CATEGORY_CALL : str.startsWith("ACTION:") ? "action" : "taught";
    }

    private static String storedForm(RegistryMatcher.LearnedEntry learnedEntry) {
        if (learnedEntry.getForms() != null) {
            for (String str : learnedEntry.getForms()) {
                if (str != null && !str.trim().isEmpty()) {
                    return normalize(str);
                }
            }
        }
        return normalize(learnedEntry.getLabel() == null ? "" : learnedEntry.getLabel());
    }

    private static boolean hasOpenVerb(String str) {
        for (String str2 : OPEN_PREFIXES) {
            String normalize = FlexMatch.normalize(str2);
            if (str.startsWith(normalize)) {
                return true;
            }
            int indexOf = str.indexOf(normalize);
            if (indexOf >= 0 && indexOf <= 3) {
                return true;
            }
        }
        return false;
    }

    private static Candidate scoreEntry(String str, RegistryMatcher.LearnedEntry learnedEntry) {
        String str2;
        Candidate candidate;
        String str3;
        Iterator<String> it;
        String packageName = learnedEntry.getPackageName();
        boolean z = (packageName == null || packageName.startsWith("ACTION:") || packageName.startsWith("CLOSE:")) ? false : true;
        int closeVerbIndex = closeVerbIndex(str);
        openVerbIndex(str);
        
        if (z && closeVerbIndex >= 0) {
            return null;
        }
        String label = learnedEntry.getLabel() == null ? "" : learnedEntry.getLabel();
        String[] split = label.trim().isEmpty() ? null : label.trim().split("\\s+");
        ArrayList arrayList = new ArrayList();
        HashSet hashSet = new HashSet();
        addCandidateForm(arrayList, hashSet, FlexMatch.normalize(label));
        addCandidateForm(arrayList, hashSet, stripOpen(FlexMatch.normalize(label)));
        if (learnedEntry.getForms() != null) {
            for (String str4 : learnedEntry.getForms()) {
                if (str4 != null) {
                    addCandidateForm(arrayList, hashSet, FlexMatch.normalize(str4));
                    addCandidateForm(arrayList, hashSet, stripOpen(FlexMatch.normalize(str4)));
                }
            }
        }
        if ("ACTION:BACK".equals(packageName)) {
            String[] strArr = {"ارجعللخمس", "ارجعللخمف", "رجعخمس", "ارجعخمس"};
            for (int i = 0; i < 4; i++) {
                addCandidateForm(arrayList, hashSet, strArr[i]);
            }
        }
        List<String> inputs = inputs(str);
        // Gate fix 2026-12-11: jadx reconstruction overwrote bestLenOk unconditionally;
        // shipped smali .line 759-768 keeps max-score best + max-score len-ok candidate
        // (matches matcher_test.py _best_over). Rewritten clean to shipped logic.
        Candidate candidate2 = null, candidate3 = null;
        for (Object fo : arrayList) {
            for (String form : FlexMatch.variants((String) fo)) {
                for (String input : inputs) {
                    FlexMatch.Scored scoreForm = FlexMatch.scoreForm(input, form, split);
                    Candidate c = new Candidate();
                    c.entry = learnedEntry; c.scored = scoreForm; c.inputLen = input.length();
                    if (candidate2 == null || scoreForm.score > candidate2.scored.score) candidate2 = c;
                    if (input.length() <= scoreForm.form.length() + 5
                            && (candidate3 == null || scoreForm.score > candidate3.scored.score)) candidate3 = c;
                }
            }
        }
        if (candidate2 != null && candidate2.inputLen > candidate2.scored.form.length() + 5 && candidate3 != null) {
            candidate2 = candidate3;
        }
        if (str.length() >= 5 && (candidate2 == null || candidate2.scored.score < 0.92d)) {
            // Gate fix 2026-12-11: jadx reconstruction overwrote candidate2 with every
            // expected variant (last-wins); shipped logic keeps max (matcher_test.py
            // _expected_pass). Rewritten clean.
            String normalize = FlexMatch.normalize(label);
            for (String variant : expectedFor(normalize, 256)) {
                if (hashSet.contains(variant)) continue;
                double penalty = variantPenalty(normalize, variant);
                for (String input : inputs) {
                    if (input.length() > variant.length() + 5) continue;
                    FlexMatch.Scored scored = FlexMatch.scoreForm(input, variant, split);
                    scored.score -= penalty;
                    if (candidate2 == null || scored.score > candidate2.scored.score) {
                        Candidate c = new Candidate();
                        c.entry = learnedEntry; c.scored = scored; c.inputLen = input.length();
                        candidate2 = c;
                    }
                }
            }
        }
        if (candidate2 == null) {
            return null;
        }
        String packageName2 = learnedEntry.getPackageName();
        if (packageName2 != null && (packageName2.startsWith("ACTION:") || packageName2.startsWith("CLOSE:"))) {
            candidate2.command = packageName2;
            candidate2.kind = kindOf(packageName2);
        } else {
            candidate2.command = label;
            candidate2.kind = "taught";
        }
        candidate2.returnForm = storedForm(learnedEntry);
        return candidate2;
    }

/** Reconstructed from jadx --show-bad-code decompile of shipped 1.0.8 scoreDerivedClose(). */
    private static Candidate scoreDerivedClose(String str, RegistryMatcher.LearnedEntry learnedEntry) {
        String packageName = learnedEntry.getPackageName();
        if (packageName == null || packageName.startsWith("ACTION:") || packageName.startsWith("CLOSE:")
                || packageName.startsWith(TaughtStore.NUMBER_COMMAND_PREFIX)
                || TaughtStore.WAKE_COMMAND.equals(packageName)) {
            return null;
        }
        String trim = learnedEntry.getLabel() == null ? "" : learnedEntry.getLabel().trim();
        if (trim.isEmpty()) return null;
        String[] split = trim.split("\s+");
        if (split.length > 1 && (split[0].equals("افتح") || split[0].equals("اقفل"))) {
            StringBuilder sb = new StringBuilder();
            for (int i = 1; i < split.length; i++) {
                if (sb.length() > 0) sb.append(' ');
                sb.append(split[i]);
            }
            trim = sb.toString();
            split = trim.split("\s+");
        }
        if (split[0].equals("اقفل")) {  // 1.0.9: trap copy 2 deleted
            return null;
        }
        java.util.List<String> inputs109 = inputs(str);  // 1.0.9 inputsCache109 hoist
        String closeLabel = "اقفل " + trim;
        String[] split2 = closeLabel.split("\s+");
        ArrayList<String> forms = new ArrayList<>();
        HashSet<String> seen = new HashSet<>();
        addCandidateForm(forms, seen, FlexMatch.normalize(closeLabel));
        for (String v : FlexMatch.variants(FlexMatch.normalize(closeLabel)))
            addCandidateForm(forms, seen, v);
        String normName = FlexMatch.normalize(trim);
        for (String verb : new String[]{"قفل", "اغلق", "غلق", "فل", "اكفل"})
            addCandidateForm(forms, seen, verb + normName);
        Candidate best = null, bestLenOk = null;
        for (String form : forms) {
            for (String input : inputs109) {
                FlexMatch.Scored scored = FlexMatch.scoreForm(input, form, split2);
                Candidate c = new Candidate();
                c.entry = learnedEntry; c.scored = scored; c.inputLen = input.length();
                if (best == null || scored.score > best.scored.score) best = c;
                if (input.length() <= scored.form.length() + 5
                        && (bestLenOk == null || scored.score > bestLenOk.scored.score)) bestLenOk = c;
            }
        }
        if (best != null && best.inputLen > best.scored.form.length() + 5 && bestLenOk != null)
            best = bestLenOk;
        if (str.length() >= 5 && (best == null || best.scored.score < 0.92d)) {
            String normClose = FlexMatch.normalize(closeLabel);
            for (String variant : expectedFor(normClose, 256)) {
                if (seen.contains(variant)) continue;
                double penalty = variantPenalty(normClose, variant);
                for (String input : inputs109) {
                    if (input.length() > variant.length() + 5) continue;
                    FlexMatch.Scored scored = FlexMatch.scoreForm(input, variant, split2);
                    scored.score -= penalty;
                    if (best == null || scored.score > best.scored.score) {
                        Candidate c = new Candidate();
                        c.entry = learnedEntry; c.scored = scored; c.inputLen = input.length();
                        best = c;
                    }
                }
            }
        }
        if (best == null) return null;
        if (!hasCloseVerb(str) && best.scored.score < 0.92d) return null;
        int closeIdx = closeVerbIndex(str);
        int openIdx = openVerbIndex(str);
        if (openIdx > closeIdx && openIdx >= 0) return null;
        best.command = "CLOSE:" + packageName;
        best.kind = "close";
        best.understood = closeLabel;
        best.returnForm = storedForm(learnedEntry);
        return best;
    }

    private static List<String> inputs(String str) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(str);
        for (String str2 : ECHO_PREFIXES) {
            String normalize = FlexMatch.normalize(str2);
            int indexOf = str.indexOf(normalize);
            if (indexOf > 0 && str.length() > normalize.length() + indexOf + 2) {
                String substring = str.substring(indexOf + normalize.length());
                if (!arrayList.contains(substring)) {
                    arrayList.add(substring);
                }
            }
        }
        String stripWake = stripWake(str);
        if (!stripWake.equals(str)) {
            arrayList.add(stripWake);
        }
        String stripOpen = stripOpen(str);
        if (!stripOpen.equals(str) && !arrayList.contains(stripOpen)) {
            arrayList.add(stripOpen);
        }
        return arrayList;
    }

    private static final class PhraseHit {
        String clean;
        String code;
        String kind;
        String phrase;
        FlexMatch.Scored scored;

        private PhraseHit() {
        }
    }

    private static PhraseHit scorePhrases(String str) {
        PhraseScanDedupe.begin();  // 1.0.9
        if (str.length() < 3) {
            return null;
        }
        PhraseHit phraseHit = null;
        for (String[] strArr : PHRASES) {
            String normalize = FlexMatch.normalize(strArr[0]);
            if (str.length() <= normalize.length() + 6) {
                String[] split = strArr[0].trim().split("\\s+");
                FlexMatch.Scored scoreForm = FlexMatch.scoreForm(str, normalize, split, 0.5d, false, 0.25d);
                if (isKeyPhrase(strArr[1]) && str.length() >= 5 && scoreForm.score >= 0.45d && scoreForm.score < 0.95d
                        && PhraseScanDedupe.shouldScan(strArr[1], scoreForm.score)) {
                    for (String str2 : expectedFor(normalize, 128)) {
                        if (str.length() <= str2.length() + 6) {
                            FlexMatch.Scored scoreForm2 = FlexMatch.scoreForm(str, str2, split, 0.5d, false, 0.25d);
                            if (scoreForm2.whole - 0.05d > scoreForm2.score) {
                                scoreForm2.score = scoreForm2.whole - 0.05d;
                            }
                            scoreForm2.score -= variantPenalty(normalize, str2);
                            if (scoreForm2.score > scoreForm.score) {
                                scoreForm = scoreForm2;
                            }
                        }
                    }
                }
                PhraseScanDedupe.record(scoreForm.score);  // 1.0.9 :cond_5 pre-cap
                if (scoreForm.whole - 0.05d > scoreForm.score) {
                    scoreForm.score = scoreForm.whole - 0.05d;
                }
                if (phraseHit == null || scoreForm.score > phraseHit.scored.score) {
                    phraseHit = new PhraseHit();
                    phraseHit.phrase = normalize;
                    phraseHit.clean = strArr[0];
                    phraseHit.code = strArr[1];
                    phraseHit.kind = strArr[1].startsWith("ACTION:CALL_") ? NotificationCompat.CATEGORY_CALL : "phrase";
                    phraseHit.scored = scoreForm;
                }
            }
        }
        return phraseHit;
    }

    private static boolean isKeyPhrase(String str) {
        return str.equals("ACTION:BACK") || str.equals("ACTION:SCROLL_UP") || str.equals("ACTION:SCROLL_DOWN") || str.equals("CLOSE_FOREGROUND") || str.startsWith("ACTION:CALL_") || str.startsWith("ACTION:MEDIA_") || str.equals("ACTION:HOME") || str.equals("ACTION:RECENTS") || str.equals("ACTION:VOLUME_UP") || str.equals("ACTION:VOLUME_DOWN");
    }

    private static void recordNearMiss(Candidate candidate, boolean z) {
        if (!z && candidate != null && candidate.scored.score >= 0.5d && candidate.scored.score < 0.62d) {
            nearMissTitle = candidate.entry.getLabel();
            nearMissAtMs = System.currentTimeMillis();
        }
    }

    private static boolean flexibleOverridesBuiltIn(RegistryMatcher.MatchResult matchResult, FlexMatch.Scored scored, FlexMatch.NumberHit numberHit) {
        String matchedForm;
        String command = matchResult.getCommand();
        if ((command == null || !command.startsWith("WAKE_")) && (matchedForm = matchResult.getMatchedForm()) != null && matchedForm.length() <= 2) {
            if (scored.score >= 0.85d) {
                return true;
            }
            if (numberHit != null && numberHit.scored.score >= 0.92d) {
                return true;
            }
        }
        return false;
    }

    private static boolean taughtBeatsBuiltIn(Candidate candidate, RegistryMatcher.MatchResult matchResult, String str) {
        if (matchResult == null) {
            return true;
        }
        String command = matchResult.getCommand();
        if (command != null && command.startsWith("WAKE_")) {
            if (candidate.scored.score >= 0.65d) {
                return true;
            }
            return false;
        }
        String matchedForm = matchResult.getMatchedForm();
        if (matchedForm == null || matchedForm.length() < 6 || str.length() <= 0 || matchedForm.length() / str.length() < 0.7d || candidate.scored.score >= 0.92d) {
            return true;
        }
        return false;
    }

    private static void addCandidateForm(List<String> list, HashSet<String> hashSet, String str) {
        if (str == null || str.length() < 3 || !hashSet.add(str)) {
            return;
        }
        list.add(str);
    }

    private static RegistryMatcher.LearnedEntry entryByLabel(String str, List<RegistryMatcher.LearnedEntry> list) {
        if (str == null) {
            return null;
        }
        for (RegistryMatcher.LearnedEntry learnedEntry : list) {
            if (str.equals(learnedEntry.getLabel())) {
                return learnedEntry;
            }
        }
        return null;
    }

    private static boolean isExactTaught(RegistryMatcher.MatchResult matchResult, List<RegistryMatcher.LearnedEntry> list) {
        return entryByLabel(matchResult.getCommand(), list) != null;
    }

    private static List<RegistryMatcher.LearnedEntry> learned(RegistryMatcher.LearnedProvider learnedProvider) {
        if (learnedProvider == null) {
            return new ArrayList();
        }
        try {
            List<RegistryMatcher.LearnedEntry> learnedForms = learnedProvider.learnedForms();
            return learnedForms == null ? new ArrayList() : learnedForms;
        } catch (Exception e) {
            return new ArrayList();
        }
    }

    public static void setUnderstood(String str) {
        if (str != null && !str.trim().isEmpty()) {
            lastUnderstood = str.trim();
            lastUnderstoodAtMs = System.currentTimeMillis();
        }
    }

    public static String cleanForCode(String str) {
        if (str == null) {
            return "";
        }
        if (str.equals("CLOSE_FOREGROUND")) {
            return "اقفل";
        }
        if (str.equals(TaughtStore.WAKE_COMMAND)) {
            return SetupWizardActivity.WAKE_WORD;
        }
        for (String[] strArr : PHRASES) {
            if (strArr[1].equals(str)) {
                return strArr[0];
            }
        }
        return "";
    }

    private static void setLast(String str, double d, double d2, int i) {
        lastKind = str;
        lastScore = d;
        lastTail = d2;
        lastWindowEnd = i;
    }

    private static void logRoute(String str, RegistryMatcher.MatchResult matchResult, String str2, double d) {
        Log.i(TAG, "route decoded=" + str + " action=" + (matchResult == null ? "none" : matchResult.getCommand()) + " form=" + (matchResult == null ? "" : matchResult.getMatchedForm()) + " reason=" + str2 + " taughtScore=" + fmt(d));
    }

    private static String fmt(double d) {
        return String.format(Locale.US, "%.3f", Double.valueOf(d));
    }
}
