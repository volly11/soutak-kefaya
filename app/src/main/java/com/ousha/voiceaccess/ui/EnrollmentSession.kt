package com.ousha.voiceaccess.ui

/**
 * آلة حالة تسجيل عيّنة صوت واحدة في كل مرة — مستخرجة من
 * SetupWizardActivity / TeachAppActivity عشان تتختبر بـ JUnit عادي
 * (plain Kotlin، مفيش أي اعتماد على أندرويد هنا).
 *
 * العيب اللي بتصلّحه (v1.0.1): في v1.0 كان `finish*Recording` بيرجع بدري
 * (`recorder ?: return`) من غير ما يصفّر خانة التسجيل، وكانت نتيجة
 * `stopAndTranscribe` بتصفّر `recorder` من غير ما تتأكد إنها لسه نفس
 * العيّنة اللي وقّفتها — فتسجيل جديد كان بيتمسح، والخانة بتفضل عالقة
 * للأبد وكل ضغطة «سجّل» بعدها بتطلع «خلّص التسجيل الحالي الأول».
 *
 * القواعد هنا:
 * 1. مفيش تسجيلين متداخلين أبدًا: `begin` بيرفض (BUSY) لو فيه تسجيل
 *    شغّال أو تحويل جاري — والواجهة لازم تعطّل الأزرار وقت التحويل.
 * 2. `finish` بتصفّر الخانة وتبطّل الـ auto-stop token **أولًا**، حتى لو
 *    الـ recorder بقى null — مفيش early-return بخانة عالقة.
 * 3. نتيجة التحويل بتتقبل بس لو الـ recorder اللي وصلت عنه هو لسه نفس
 *    الـ recorder اللي `finish` وقّفته (مقارنة هوية `===`)؛ أي نتيجة
 *    متأخرة بعد `cancelAll` أو بعد تسجيل جديد بتتجاهل.
 * 4. `cancelAll` (رجوع / تخطّي / مغادرة الخطوة) بيوقف أي تسجيل شغّال
 *    (من غير تحويل) وبيبطل أي تحويل معلّق.
 *
 * @param R نوع الـ recorder (VoiceSampleRecorder في البرنامج، fake في الاختبار).
 * @param transcribe بتوقف الـ recorder وتحوّل العيّنة، وبعدين تنادي
 *   onResult على خيط الواجهة — زي VoiceTranscriber.stopAndTranscribe.
 * @param discard بيوقف الـ recorder من غير تحويل (إلغاء) — زي release().
 * @param onResult بتتنادى (على خيط الواجهة) بصيغة العيّنة أو null لو
 *   مفيش صوت واضح؛ الـ Activity هي اللي بتخزّن الصيغة.
 */
class EnrollmentSession<R>(
    private val transcribe: (recorder: R, onResult: (String?) -> Unit) -> Unit,
    private val discard: (recorder: R) -> Unit,
    private val onResult: (slot: Int, form: String?) -> Unit,
) {

    enum class BeginResult { STARTED, BUSY, FAILED }

    /** الخانة اللي بتتسجّل دلوقتي، أو -1 لو مفيش تسجيل شغّال. */
    var recordingSlot: Int = -1
        private set

    /** true من لحظة `finish` لحد ما نتيجة التحويل توصل. */
    var isTranscribing: Boolean = false
        private set

    /** رقم جيل يتغيّر مع كل بداية/نهاية/إلغاء — الـ auto-stop لازم يتأكد
     *  إن الجيل لسه زي ما كان قبل ما ينادي `finish` (token قديم يتجاهل). */
    var generation: Int = 0
        private set

    val isBusy: Boolean get() = recordingSlot >= 0 || isTranscribing

    private var activeRecorder: R? = null
    private var transcribingRecorder: R? = null

    /**
     * يبدأ تسجيل [slot]. بيرجع BUSY لو فيه تسجيل أو تحويل جاري،
     * FAILED لو `create` رجّعت null (الميكروفون مش متاح مثلًا)،
     * وSTARTED لو التسجيل بدأ فعلًا.
     */
    fun begin(slot: Int, create: () -> R?): BeginResult {
        if (isBusy) return BeginResult.BUSY
        val rec = create() ?: return BeginResult.FAILED
        activeRecorder = rec
        recordingSlot = slot
        generation++
        return BeginResult.STARTED
    }

    /**
     * يوقف تسجيل [slot] ويبدأ تحويله. بيرجع false لو [slot] مش هو
     * التسجيل الشغّال (auto-stop قديم مثلًا) — من غير أي تغيير في الحالة.
     * الخانة بتتصفّر **قبل** التحويل، فمستحيل تعلق حتى لو الـ recorder
     * كان null (دفاعيًا: لو حصل، الخانة بتتصفّر برضه وبيرجع false).
     */
    fun finish(slot: Int): Boolean {
        if (recordingSlot != slot) return false
        recordingSlot = -1
        generation++
        val rec = activeRecorder
        activeRecorder = null
        if (rec == null) return false
        isTranscribing = true
        transcribingRecorder = rec
        transcribe(rec) { form ->
            // نتيجة متأخرة من تسجيل اتلغى أو اتبدّل؟ تجاهلها تمامًا —
            // ممنوع تمسح تسجيل أجدد أو تخزّن صيغة لخانة مبقتش بتتسجّل.
            if (transcribingRecorder !== rec) return@transcribe
            transcribingRecorder = null
            isTranscribing = false
            onResult(slot, form)
        }
        return true
    }

    /**
     * إلغاء كامل (رجوع / تخطّي / مغادرة الخطوة / destroy): يوقف أي
     * تسجيل شغّال من غير تحويل، ويبطل أي تحويل معلّق — نتيجته المتأخرة
     * هتتجاهل بفحص الهوية في `finish`. بعدها ممكن تسجيل جديد فورًا.
     */
    fun cancelAll() {
        generation++
        recordingSlot = -1
        val rec = activeRecorder
        activeRecorder = null
        transcribingRecorder = null
        isTranscribing = false
        if (rec != null) {
            try {
                discard(rec)
            } catch (_: Exception) {
            }
        }
    }
}
