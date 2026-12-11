package com.ousha.voiceaccess.fix;

import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;

public final class FlexMatch {
    public static long scoreFormCalls = 0;
    public static long alignCalls = 0;
    public static final double ANCHOR_CAP = 0.5d;
    public static final double ANCHOR_MIN = 0.6d;
    public static final String[] WAKE_FORMS = {"يابطل", "يابطر", "يابطن", "يابت", "يابط", "تبطل", "تبطر"};
    public static final String[][] NUMBER_FORMS = {new String[]{"3", "قلاتا"}, new String[]{"4", "اربعت"}, new String[]{"5", "عمست"}, new String[]{"5", "مست"}, new String[]{"6", "ستت"}, new String[]{"7", "سبعت"}, new String[]{"8", "تتمانيت"}, new String[]{"9", "كس"}, new String[]{"10", "عشرت"}, new String[]{"20", "شرين"}, new String[]{"30", "تلاتين"}, new String[]{"40", "اربعين"}, new String[]{"50", "مسين"}, new String[]{"60", "سكين"}};
    private static final String[][] CONFUSIONS = {new String[]{"ق", "ءكغ"}, new String[]{"ك", "ءقت"}, new String[]{"غ", "ققخ"}, new String[]{"خ", "عحم"}, new String[]{"ل", "رمين"}, new String[]{"م", "نبل"}, new String[]{"ن", "مل"}, new String[]{"ب", "فم"}, new String[]{"ف", "بسقخ"}, new String[]{"س", "صفزت"}, new String[]{"ص", "سف"}, new String[]{"د", "ضت"}, new String[]{"ض", "د"}, new String[]{"ت", "طديس"}, new String[]{"ط", "تر"}, new String[]{"ع", "ءخش"}, new String[]{"ش", "جسع"}, new String[]{"ج", "ش"}, new String[]{"ر", "لنط"}, new String[]{"ح", "خ"}, new String[]{"ز", "ذسد"}, new String[]{"ث", "س"}, new String[]{"ذ", "ز"}, new String[]{"ي", "تا"}, new String[]{"ا", "ءي"}, new String[]{"ء", "عقاك"}, new String[]{"و", "ء"}, new String[]{"ه", "ت"}, new String[]{"ة", "ت"}};

    public static final class Align {
        public double coverage;
        public double score;
        public int windowEnd;
    }

    public static final class NumberHit {
        public double margin;
        public String number;
        public Scored scored;
    }

    public static final class Scored {
        public double coverage;
        public String form;
        public double score;
        public double tail;
        public double whole;
        public int windowEnd;
    }

    private FlexMatch() {
    }

    public static String normalize(String str) {
        if (str == null) {
            return "";
        }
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
                    } else if (codePointAt == 1609) {
                        codePointAt = 1610;
                    } else if (codePointAt == 1571 || codePointAt == 1573 || codePointAt == 1570) {
                        codePointAt = 1575;
                    } else if (codePointAt == 1572) {
                        codePointAt = 1608;
                    } else if (codePointAt == 1574) {
                        codePointAt = 1610;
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

    private static double subCost(char c, char c2) {
        if (c == c2) {
            return 0.0d;
        }
        if (isWeak(c) && isWeak(c2)) {
            return 0.35d;
        }
        if (!pair(c, c2, (char) 1576, (char) 1601) && !pair(c, c2, (char) 1578, (char) 1603) && !pair(c, c2, (char) 1582, (char) 1593) && !pair(c, c2, (char) 1582, (char) 1605) && !pair(c, c2, (char) 1583, (char) 1590) && !pair(c, c2, (char) 1583, (char) 1578) && !pair(c, c2, (char) 1587, (char) 1601) && !pair(c, c2, (char) 1589, (char) 1587) && !pair(c, c2, (char) 1589, (char) 1601) && !pair(c, c2, (char) 1593, (char) 1588) && !pair(c, c2, (char) 1594, (char) 1578) && !pair(c, c2, (char) 1594, (char) 1602) && !pair(c, c2, (char) 1602, (char) 1569) && !pair(c, c2, (char) 1602, (char) 1603) && !pair(c, c2, (char) 1604, (char) 1606) && !pair(c, c2, (char) 1605, (char) 1606) && !pair(c, c2, (char) 1605, (char) 1576)) {
            if (pair(c, c2, (char) 1591, (char) 1578) || pair(c, c2, (char) 1591, (char) 1603) || pair(c, c2, (char) 1603, (char) 1602) || pair(c, c2, (char) 1586, (char) 1584) || pair(c, c2, (char) 1579, (char) 1587) || pair(c, c2, (char) 1594, (char) 1582) || pair(c, c2, (char) 1604, (char) 1585) || pair(c, c2, (char) 1591, (char) 1585) || pair(c, c2, (char) 1581, (char) 1582) || pair(c, c2, (char) 1580, (char) 1588) || pair(c, c2, (char) 1593, (char) 1569) || pair(c, c2, (char) 1604, (char) 1610) || pair(c, c2, (char) 1604, (char) 1605) || pair(c, c2, (char) 1601, (char) 1582) || pair(c, c2, (char) 1588, (char) 1587)) {
                return 0.45d;
            }
            if (pair(c, c2, (char) 1610, (char) 1578)) {
                return 0.3d;
            }
            if (pair(c, c2, (char) 1587, (char) 1586) || pair(c, c2, (char) 1583, (char) 1586) || pair(c, c2, (char) 1576, (char) 1605) || pair(c, c2, (char) 1606, (char) 1605) || pair(c, c2, (char) 1585, (char) 1606) || pair(c, c2, (char) 1601, (char) 1602)) {
                return 0.55d;
            }
            return 1.0d;
        }
        return 0.4d;
    }

    private static boolean pair(char c, char c2, char c3, char c4) {
        return (c == c3 && c2 == c4) || (c == c4 && c2 == c3);
    }

    private static boolean isWeak(char c) {
        return c == 1575 || c == 1610 || c == 1608 || c == 1569;
    }

    private static double delCost(char c) {
        // restored from shipped smali sparse-switch (jadx mangled the switch)
        switch (c) {
            case 1569: return 0.2d;   // ء
            case 1575: return 0.3d;   // ا
            case 1585: return 0.5d;   // ر
            case 1593: return 0.4d;   // ع
            case 1602: return 0.35d;  // ق
            case 1603: return 0.25d;  // ك
            case 1604: return 0.5d;   // ل
            case 1605: case 1606: return 0.6d; // م ن
            case 1608: case 1610: return 0.35d; // و ي
            default: return 0.9d;
        }
    }

    private static double insCost(char c) {
        if (isWeak(c)) {
            return 0.3d;
        }
        if (c == 1604 || c == 1585 || c == 1606) {
            return 0.5d;
        }
        return 0.7d;
    }

    public static Align align(String str, String str2) {
        return align(str, str2, 0.15d, false, 0.0d);
    }

    public static Align align(String str, String str2, double d, boolean z, double d2) {
        alignCalls++;
        double[][] dArr;
        double d3;
        int i;
        String str3 = str2;
        boolean z2 = z;
        Align align = new Align();
        int length = str.length();
        int length2 = str2.length();
        if (length2 == 0 || length == 0) {
            align.score = 0.0d;
            align.windowEnd = 0;
            align.coverage = 0.0d;
            return align;
        }
        double d4 = 0.0d;
        for (int i2 = 0; i2 < length2; i2++) {
            d4 += delCost(str3.charAt(i2));
        }
        int i3 = length + 1;
        int i4 = 1;
        double[][] dArr2 = (double[][]) Array.newInstance((Class<?>) Double.TYPE, length2 + 1, i3);
        for (int i5 = 1; i5 <= length; i5++) {
            int i6 = i5 - 1;
            dArr2[0][i5] = dArr2[0][i6] + (insCost(str.charAt(i6)) * d2);
        }
        int i7 = 1;
        while (true) {
            dArr = dArr2;
            if (i7 > length2) {
                break;
            }
            int i8 = i7 - 1;
            double delCost = delCost(str3.charAt(i8));
            if (z2 && i7 == i4) {
                i = i8;
                delCost = Math.max(delCost, 0.9d);
            } else {
                i = i8;
            }
            dArr[i7][0] = dArr[i][0] + delCost;
            i7++;
            dArr2 = dArr;
            i4 = 1;
        }
        int i9 = 1;
        while (i9 <= length2) {
            int i10 = i9 - 1;
            double delCost2 = delCost(str3.charAt(i10));
            if (z2 && i9 == 1) {
                d3 = d4;
                delCost2 = Math.max(delCost2, 0.9d);
            } else {
                d3 = d4;
            }
            int i11 = 1;
            while (i11 <= length) {
                int i12 = i11 - 1;
                dArr[i9][i11] = Math.min(dArr[i10][i12] + subCost(str3.charAt(i10), str.charAt(i12)), Math.min(dArr[i10][i11] + delCost2, dArr[i9][i12] + insCost(str.charAt(i12))));
                i11++;
                str3 = str2;
                i10 = i10;
            }
            i9++;
            str3 = str2;
            z2 = z;
            d4 = d3;
        }
        double d5 = d4;
        double[] dArr3 = new double[i3];
        for (int i13 = length - 1; i13 >= 0; i13--) {
            dArr3[i13] = dArr3[i13 + 1] + insCost(str.charAt(i13));
        }
        double d6 = Double.MAX_VALUE;
        int i14 = 0;
        for (int i15 = 0; i15 <= length; i15++) {
            double d7 = dArr[length2][i15] + (dArr3[i15] * d);
            if (d7 < d6) {
                i14 = i15;
                d6 = d7;
            }
        }
        align.score = Math.max(0.0d, 1.0d - (d6 / d5));
        align.windowEnd = i14;
        align.coverage = tracebackCoverage(str, str2, dArr, i14, z);
        return align;
    }

    private static double tracebackCoverage(String str, String str2, double[][] dArr, int i, boolean z) {
        // else-if chain restored (jadx dropped it; smali goto structure confirms)
        int length = str2.length();
        int i2 = 0;
        for (int i3 = 0; i3 < str2.length(); i3++) {
            if (!isWeak(str2.charAt(i3))) i2++;
        }
        int i4 = 0;
        int i5 = length;
        int i6 = i;
        while (i5 > 0) {
            int i7 = i5 - 1;
            double delCost = delCost(str2.charAt(i7));
            if (z && i5 == 1) delCost = Math.max(delCost, 0.9d);
            if (i6 > 0 && Math.abs(dArr[i5][i6] - (dArr[i7][i6 - 1] + subCost(str2.charAt(i7), str.charAt(i6 - 1)))) < 1.0E-9d) {
                if (!isWeak(str2.charAt(i7)) && subCost(str2.charAt(i7), str.charAt(i6 - 1)) <= 0.55d) i4++;
                i5--; i6--;
            } else if (Math.abs(dArr[i5][i6] - (dArr[i7][i6] + delCost)) < 1.0E-9d) {
                i5--;
            } else if (i6 > 0) {
                i6--;
            } else {
                i5--;
            }
        }
        if (i2 == 0) return 1.0d;
        return i4 / (double) i2;
    }

    public static Scored scoreForm(String str, String str2, String[] strArr) {
        return scoreForm(str, str2, strArr, 0.15d, false, 0.0d);
    }

    public static Scored scoreForm(String str, String str2, String[] strArr, double d, boolean z, double d2) {
        scoreFormCalls++;
        Scored scored = new Scored();
        scored.form = str2;
        Align align = align(str, str2, d, z, d2);
        scored.whole = align.score;
        scored.coverage = align.coverage;
        scored.windowEnd = align.windowEnd;
        String distinctiveToken = distinctiveToken(str2, strArr);
        if (distinctiveToken != null && distinctiveToken.length() >= 3 && distinctiveToken.length() < str2.length()) {
            scored.tail = align(str, distinctiveToken, d, false, d2).score;
            scored.score = (scored.whole * 0.55d) + (scored.tail * 0.45d);
            if (scored.tail < 0.6d) {
                scored.score = Math.min(scored.score, 0.5d);
            }
        } else {
            scored.tail = scored.whole;
            scored.score = scored.whole;
        }
        return scored;
    }

    public static String distinctiveToken(String str, String[] strArr) {
        String str2 = null;
        if (strArr != null) {
            for (String str3 : strArr) {
                if (str3 != null) {
                    String normalize = normalize(str3);
                    if (normalize.length() >= 3 && (str2 == null || normalize.length() > str2.length())) {
                        str2 = normalize;
                    }
                }
            }
        }
        if (str2 == null) {
            return str.length() > 7 ? str.substring(str.length() - 7) : str;
        }
        if (!str.contains(str2) && str.length() > str2.length()) {
            return str.substring(str.length() - str2.length());
        }
        return str2;
    }

    public static List<String> variants(String str) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(str);
        for (int i = 0; i < str.length(); i++) {
            if (str.charAt(i) == 1603) {
                String str2 = str.substring(0, i) + str.substring(i + 1);
                if (!arrayList.contains(str2)) {
                    arrayList.add(str2);
                }
            }
        }
        if (str.length() > 3 && (str.charAt(0) == 1575 || str.charAt(0) == 1569)) {
            String substring = str.substring(1);
            if (!arrayList.contains(substring)) {
                arrayList.add(substring);
            }
        }
        return arrayList;
    }

    public static Scored scoreWake(String str, List<String> list) {
        boolean z = true;
        boolean z2 = str.indexOf(1576) >= 0;
        if (str.indexOf(1591) < 0 && str.indexOf(1578) < 0 && str.indexOf(1603) < 0) {
            z = false;
        }
        if (!z2 || !z) {
            Scored scored = new Scored();
            scored.score = 0.0d;
            scored.whole = 0.0d;
            scored.tail = 0.0d;
            scored.coverage = 0.0d;
            scored.form = WAKE_FORMS[0];
            return scored;
        }
        Scored scored2 = null;
        for (String str2 : WAKE_FORMS) {
            Scored scoreForm = scoreForm(str, str2, null, 0.5d, true, 0.25d);
            if (scored2 == null || scoreForm.score > scored2.score) {
                scored2 = scoreForm;
            }
        }
        if (list != null) {
            for (String str3 : list) {
                if (str3 != null) {
                    String normalize = normalize(str3);
                    if (normalize.length() >= 3) {
                        Scored scoreForm2 = scoreForm(str, normalize, null, 0.5d, true, 0.25d);
                        if (scored2 == null || scoreForm2.score > scored2.score) {
                            scored2 = scoreForm2;
                        }
                    }
                }
            }
        }
        return scored2;
    }

    public static NumberHit scoreNumbers(String str, List<String[]> list) {
        ArrayList<String[]> arrayList = new ArrayList();
        for (String[] strArr : NUMBER_FORMS) {
            arrayList.add(strArr);
        }
        if (list != null) {
            arrayList.addAll(list);
        }
        NumberHit numberHit = null;
        double d = 0.0d;
        int i = 0;
        for (String[] strArr2 : arrayList) {
            boolean z = true;
            String normalize = normalize(strArr2[1]);
            Scored scoreForm = scoreForm(str, normalize, null, 0.5d, false, 0.5d);
            if (numberHit != null && scoreForm.score <= numberHit.scored.score + 1.0E-9d && (Math.abs(scoreForm.score - numberHit.scored.score) > 1.0E-9d || normalize.length() <= numberHit.scored.form.length())) {
                z = false;
            }
            if (z) {
                if (numberHit != null && !numberHit.number.equals(strArr2[0]) && numberHit.scored.score > d) {
                    d = numberHit.scored.score;
                    i = numberHit.scored.form.length();
                }
                numberHit = new NumberHit();
                numberHit.number = strArr2[0];
                numberHit.scored = scoreForm;
            } else if (!strArr2[0].equals(numberHit.number) && scoreForm.score > d) {
                d = scoreForm.score;
                i = normalize.length();
            }
        }
        if (numberHit != null) {
            numberHit.margin = i >= numberHit.scored.form.length() ? numberHit.scored.score - d : 1.0d;
        }
        return numberHit;
    }

    private static String confusionTargets(char c) {
        for (String[] strArr : CONFUSIONS) {
            if (strArr[0].charAt(0) == c) {
                return strArr[1];
            }
        }
        return "";
    }

    public static List<String> neighbours(String str) {
        ArrayList arrayList = new ArrayList();
        for (int i = 0; i < str.length(); i++) {
            char charAt = str.charAt(i);
            String confusionTargets = confusionTargets(charAt);
            for (int i2 = 0; i2 < confusionTargets.length(); i2++) {
                String str2 = str.substring(0, i) + confusionTargets.charAt(i2) + str.substring(i + 1);
                if (!arrayList.contains(str2)) {
                    arrayList.add(str2);
                }
            }
            if ((isWeak(charAt) || charAt == 1603 || charAt == 1602 || charAt == 1604 || i == 0) && str.length() > 3) {
                String str3 = str.substring(0, i) + str.substring(i + 1);
                if (!arrayList.contains(str3)) {
                    arrayList.add(str3);
                }
            }
        }
        return arrayList;
    }

    public static List<String> expectedVariants(String str, int i) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(str);
        List<String> neighbours = neighbours(str);
        for (String str2 : neighbours) {
            if (arrayList.size() >= i) {
                return arrayList;
            }
            if (!arrayList.contains(str2)) {
                arrayList.add(str2);
            }
        }
        Iterator<String> it = neighbours.iterator();
        while (it.hasNext()) {
            for (String str3 : neighbours(it.next())) {
                if (arrayList.size() >= i) {
                    return arrayList;
                }
                if (str3.length() >= str.length() - 1 && !arrayList.contains(str3)) {
                    arrayList.add(str3);
                }
            }
        }
        return arrayList;
    }

    public static int countExpected(String str) {
        HashSet hashSet = new HashSet();
        hashSet.add(str);
        List<String> neighbours = neighbours(str);
        hashSet.addAll(neighbours);
        Iterator<String> it = neighbours.iterator();
        while (it.hasNext()) {
            hashSet.addAll(neighbours(it.next()));
        }
        return hashSet.size();
    }
}
