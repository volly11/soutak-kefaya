# service/ — خدمة الوصول والاستماع

**المالك: Worker C (stage 3).** لا يكتب هنا غيره.

- `SoutakService.kt` — AccessibilityService (موجود كـ stub في stage 1)
- `ScreenReader.kt` — العقد ← قائمة مرقّمة (تخطّي نوافذ كلمات السر)
- `OverlayManager.kt` — TYPE_ACCESSIBILITY_OVERLAY: أرقام، شريط تغذية، شبكة، بالونة تلميح
- `ActionDispatcher.kt` — نقر/طويل/تمرير/سحب/قرّب، إجراءات عامة، كتابة نص، تكبير
- `CommandRouter.kt` — السجل ← فعل؛ الغموض ← «أي واحد؟»؛ الفشل ← «ما فهمتش» + تلميح
- `ListeningService.kt` — foreground service، إشعار دائم، ميك + محرك، كلمة التنبيه (موجود كـ stub في stage 1)

التفاصيل في ARCHITECTURE.md وPLAN.md §6.
