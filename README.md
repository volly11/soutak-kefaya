# صوتك كفايه

تحكم صوتي عربي كامل في الهاتف — **أوفلاين بالكامل، من غير نت خالص**.

تقول «كاميرا» تفتح الكاميرا، تقول «اظهر الأرقام» وتدوس على أي حاجة برقمها،
تمرّر وترجع وتكتب — كله بصوتك بالعربي المصري.

المحرك اللي بيسمع هو محرك **مسبار** (Zipformer عربي)، والسجل بيحوّل اللي اتسمع
لأوامر. مفيش صوت بيطلع من تليفونك أبدًا.

## الحالة

**هيكل أولي (stage 1)** — المشروع بيتبني وبيتوقّع في CI، بس المحرك والخدمة
والواجهة الكاملة لسه في المراحل الجاية. مفيش نسخة للتجربة على الهاتف لحد ما
تخلص مرحلة التكامل.

## البناء

```sh
./gradlew assembleRelease
```

البناء الرسمي على GitHub Actions (`.github/workflows/build.yml`) — بيوقّع الـ APK
بمفتاح soutak من GitHub secrets وبيتحقق منه بـ `apksigner verify` و`zipalign -c`.

- الحزمة: `com.ousha.voiceaccess`
- النسخة: 1.0 (versionCode 1)
- minSdk 29، targetSdk 35، compileSdk 35، JDK 17
- مكتبة واحدة بس: sherpa-onnx 2.0.4 (AAR في `app/libs/`) + مكتبات AndroidX

## الرخصة

كودنا Apache-2.0 (ملف LICENSE). الإملاء الحر بـ Moonshine Base Arabic v2 —
رخصتها غير تجارية ومرفقة في `app/src/main/assets/moonshine-LICENSE.txt`،
و«Powered by Moonshine AI» في شاشة «عن البرنامج».
