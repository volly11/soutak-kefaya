# engine/ — محرك مسبار (Misbar engine)

**المالك: Worker B (stage 2).** لا يكتب هنا غيره.

- `MisbarEngine.kt` — sherpa OnlineZipformer2Ctc: load/startStream/feed/poll/stop/release
- `MoonshineDictation.kt` — OfflineRecognizer.from_moonshine_v2 (يتحمّل في وضع الإملاء فقط)
- `EnergyGate.kt` — بوابة طاقة RMS + pre-roll 0.6 ثانية
- `PhonemeNormalizer.kt` — تجريد التشكيل وتوحيد ة/ه/ت (منقول من OushaSherpaMatcher)
- `RegistryMatcher.kt` — أطول تطابق أولًا فوق registry.json + تعلمات SQLite (المتعلم أولًا)
- `EngineStats.kt` — زمن التحميل، الخيوط، الرام، البطارية والحرارة لكل جلسة

قواعد: streaming فقط (chunks 610ms)، الستريم مفتوح على طول، خيطان (2 threads)،
النموذج يتحمّل عند الطلب فقط ويتفرّغ عند التوقف. التفاصيل في ARCHITECTURE.md.
