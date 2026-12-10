package com.ousha.voiceaccess.ui

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.media.AudioFormat
import android.media.AudioRecord
import android.media.MediaRecorder
import android.os.Handler
import android.os.Looper
import androidx.core.content.ContextCompat
import com.ousha.voiceaccess.engine.MisbarEngine
import com.ousha.voiceaccess.engine.PhonemeNormalizer

/**
 * تسجيل عيّنة صوت قصيرة (للتسجيل في الإعداد والتعليم فقط — مش للاستماع المستمر).
 *
 * AudioRecord 16 kHz أحادي، مصدر VOICE_RECOGNITION — نفس إعدادات محرك مسبار.
 * الصوت بيتسجّل في الذاكرة بس، ويتحوّل لأصوات على الجهاز، ويتمسح فورًا —
 * لا ملف صوتي بيتكتب على التليفون أبدًا.
 */
class VoiceSampleRecorder(val context: Context) {

    @Volatile
    var isRecording: Boolean = false
        private set

    private var recorder: AudioRecord? = null
    private var worker: Thread? = null
    private val chunks = mutableListOf<ShortArray>()

    /** يبدأ التسجيل (بحد أقصى [maxSeconds] ثانية). يرجّع false لو الميكروفون مش متاح. */
    fun start(maxSeconds: Int = MAX_SECONDS): Boolean {
        if (isRecording) return true
        if (ContextCompat.checkSelfPermission(context, Manifest.permission.RECORD_AUDIO) !=
            PackageManager.PERMISSION_GRANTED
        ) return false
        val minBuffer = AudioRecord.getMinBufferSize(
            SAMPLE_RATE,
            AudioFormat.CHANNEL_IN_MONO,
            AudioFormat.ENCODING_PCM_16BIT,
        )
        if (minBuffer <= 0) return false
        val record = AudioRecord(
            MediaRecorder.AudioSource.VOICE_RECOGNITION,
            SAMPLE_RATE,
            AudioFormat.CHANNEL_IN_MONO,
            AudioFormat.ENCODING_PCM_16BIT,
            minBuffer * 2,
        )
        if (record.state != AudioRecord.STATE_INITIALIZED) {
            record.release()
            return false
        }
        chunks.clear()
        recorder = record
        isRecording = true
        val maxSamples = SAMPLE_RATE * maxSeconds
        worker = Thread {
            val buffer = ShortArray(1024)
            var collected = 0
            record.startRecording()
            while (isRecording && collected < maxSamples) {
                val read = record.read(buffer, 0, buffer.size)
                if (read > 0) {
                    chunks += buffer.copyOf(read)
                    collected += read
                } else if (read < 0) {
                    break
                }
            }
            try {
                record.stop()
            } catch (_: Exception) {
            }
            record.release()
            isRecording = false
        }.apply { start() }
        return true
    }

    /**
     * يوقف التسجيل ويرجّع العيّنات (قد تكون فارغة لو مفيش صوت).
     * لازم يتنادى من خيط الواجهة — بيستنى خيط التسجيل يخلّص.
     */
    fun stop(): ShortArray {
        isRecording = false
        try {
            worker?.join(1000)
        } catch (_: InterruptedException) {
        }
        worker = null
        recorder = null
        var total = 0
        for (chunk in chunks) total += chunk.size
        val out = ShortArray(total)
        var pos = 0
        for (chunk in chunks) {
            chunk.copyInto(out, pos)
            pos += chunk.size
        }
        chunks.clear()
        return out
    }

    fun release() {
        isRecording = false
        try {
            worker?.join(500)
        } catch (_: InterruptedException) {
        }
        recorder?.release()
        recorder = null
        worker = null
    }

    companion object {
        const val SAMPLE_RATE = 16000
        const val MAX_SECONDS = 4
    }
}

/**
 * تسجيل + تحويل لصيغة أصوات مطبّعة في خطوة واحدة، على خيط خلفي.
 *
 * عقد المحرك (Worker B): MisbarEngine is an INSTANCE class —
 * `MisbarEngine().load(context)` then `transcribeOnce(samples)`; there is
 * no static transcribeOnce. The shared engine below loads the model on
 * demand (once per process, ~2.8 s) and stays loaded for later samples.
 * PhonemeNormalizer.normalize(text) is a static object call, unchanged.
 */
object VoiceTranscriber {

    private val mainHandler = Handler(Looper.getMainLooper())

    /** Shared enrollment engine (loads on demand, released never — the
     *  wizard/enrollment screens are short-lived; the process owns it). */
    private val engine = MisbarEngine()

    /**
     * يسجّل عيّنة (المتحكم [recorder] لازم يكون شغّال بالفعل عبر start())،
     * يوقفها، يحوّلها لأصوات، يطبّعها، وينادي [onResult] على خيط الواجهة
     * بالصيغة المطبّعة، أو null لو مفيش صوت/مفيش نتيجة.
     */
    fun stopAndTranscribe(recorder: VoiceSampleRecorder, onResult: (String?) -> Unit) {
        Thread {
            val samples = recorder.stop()
            val result = transcribe(recorder.context, samples)
            mainHandler.post { onResult(result) }
        }.start()
    }

    /** يحوّل عيّنات جاهزة لأصوات مطبّعة (خيط خلفي — لا يتنادى من الواجهة). */
    fun transcribe(context: Context, samples: ShortArray): String? {
        if (samples.size < MIN_SAMPLES) return null
        return try {
            if (!engine.isLoaded) engine.load(context)
            val raw = engine.transcribeOnce(samples)
            val normalized = PhonemeNormalizer.normalize(raw)
            normalized.ifBlank { null }
        } catch (_: Exception) {
            null
        }
    }

    /** أقل طول عيّنة يقبلها المحرك (~0.61 ثانية — مقاطع أقصر لا تخرج نتيجة). */
    private const val MIN_SAMPLES = 9800 // 0.61s × 16000
}
