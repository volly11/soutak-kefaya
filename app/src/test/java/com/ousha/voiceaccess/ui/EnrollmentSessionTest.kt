package com.ousha.voiceaccess.ui

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

/**
 * Regression tests for the v1.0.1 wake-word enrollment stuck-state bug.
 *
 * The bug (user's phone, SetupWizard step 8): after «يا بطل» was recorded
 * wrong and «وقف التسجيل» was tapped during transcription, every later
 * «سجّل» press showed «خلّص التسجيل الحالي الأول» forever — the slot
 * flag was stuck because finish*Recording early-returned on a null
 * recorder without clearing it, and a stale stopAndTranscribe callback
 * unconditionally wiped a newer, actively-recording recorder.
 *
 * These tests fail against the v1.0 logic (early return + unconditional
 * recorder=null in the callback) and pass against EnrollmentSession.
 */
class EnrollmentSessionTest {

    private class FakeRecorder(val id: Int)

    /** Fake transcriber: captures the callback; the test decides when the
     *  (slow, first-run model load) transcription "finishes". */
    private class FakeTranscriber {
        var pending: ((String?) -> Unit)? = null
        var pendingRecorder: FakeRecorder? = null
        var transcribeCalls = 0

        fun transcribe(recorder: FakeRecorder, onResult: (String?) -> Unit) {
            transcribeCalls++
            pendingRecorder = recorder
            pending = onResult
        }

        fun complete(form: String?) {
            val cb = pending ?: error("no transcription in flight")
            pending = null
            pendingRecorder = null
            cb(form)
        }
    }

    private class Harness {
        val transcriber = FakeTranscriber()
        val discarded = mutableListOf<FakeRecorder>()
        val results = mutableListOf<Pair<Int, String?>>()
        val session = EnrollmentSession<FakeRecorder>(
            transcribe = { rec, cb -> transcriber.transcribe(rec, cb) },
            discard = { discarded += it },
            onResult = { slot, form -> results += slot to form },
        )
        var nextId = 0
        fun newRecorder() = FakeRecorder(++nextId)
    }

    @Test
    fun doubleTapDuringTranscriptionDoesNotStuckSlot() {
        // (a) The exact user sequence: record slot 0, stop (transcription
        // starts, ~3 s), tap again during transcription -> must be BUSY
        // (no overlapping second recording), and once the transcription
        // lands the slot is free and a fresh record works end to end.
        val h = Harness()
        assertEquals(EnrollmentSession.BeginResult.STARTED, h.session.begin(0) { h.newRecorder() })
        assertTrue(h.session.finish(0))
        assertTrue(h.session.isTranscribing)
        // Second tap during transcription: rejected, nothing started.
        assertEquals(EnrollmentSession.BeginResult.BUSY, h.session.begin(0) { h.newRecorder() })
        assertEquals(1, h.transcriber.transcribeCalls)
        // Transcription lands: form stored, state fully cleared.
        h.transcriber.complete("يابطل")
        assertFalse(h.session.isTranscribing)
        assertFalse(h.session.isBusy)
        assertEquals(listOf(0 to "يابطل"), h.results)
        // Fresh re-record of the same slot works and stops cleanly.
        assertEquals(EnrollmentSession.BeginResult.STARTED, h.session.begin(0) { h.newRecorder() })
        assertTrue(h.session.finish(0))
        h.transcriber.complete("يابطل")
        assertFalse(h.session.isBusy)
        assertEquals(listOf(0 to "يابطل", 0 to "يابطل"), h.results)
    }

    @Test
    fun staleTranscriptionCallbackNeverWipesNewerRecording() {
        // The v1.0 killer: transcription A finishes AFTER a newer
        // recording B started (via cancel + re-record) — A's callback must
        // NOT clear B, must NOT deliver A's form, and B must stop cleanly.
        val h = Harness()
        val recA = h.newRecorder()
        assertEquals(EnrollmentSession.BeginResult.STARTED, h.session.begin(0) { recA })
        assertTrue(h.session.finish(0))
        val staleCallback = h.transcriber.pending ?: error("expected pending transcription")
        // User hits back (cancel) and re-records slot 0: new recorder B.
        h.session.cancelAll()
        assertFalse(h.session.isBusy)
        val recB = h.newRecorder()
        assertEquals(EnrollmentSession.BeginResult.STARTED, h.session.begin(0) { recB })
        // A's late callback arrives now: must be ignored entirely.
        staleCallback("يابطلا")
        assertEquals(0, h.session.recordingSlot)
        assertTrue(h.results.isEmpty())
        assertEquals(1, h.transcriber.transcribeCalls)
        // B stops cleanly and its form is the one stored.
        assertTrue(h.session.finish(0))
        h.transcriber.complete("يابطل")
        assertFalse(h.session.isBusy)
        assertEquals(listOf(0 to "يابطل"), h.results)
    }

    @Test
    fun backOrSkipWithActiveRecordingClearsStateAndFreshRecordWorks() {
        // (b) Back / skip while recording: cancelAll discards the live
        // recorder, clears the slot, and a fresh record works immediately.
        val h = Harness()
        val rec = h.newRecorder()
        assertEquals(EnrollmentSession.BeginResult.STARTED, h.session.begin(1) { rec })
        assertTrue(h.session.isBusy)
        h.session.cancelAll()
        assertEquals(-1, h.session.recordingSlot)
        assertFalse(h.session.isBusy)
        assertEquals(listOf(rec), h.discarded)
        assertEquals(EnrollmentSession.BeginResult.STARTED, h.session.begin(1) { h.newRecorder() })
        assertTrue(h.session.finish(1))
        h.transcriber.complete("يابطل")
        assertFalse(h.session.isBusy)
        assertEquals(listOf(1 to "يابطل"), h.results)
    }

    @Test
    fun backDuringTranscriptionInvalidatesPendingResult() {
        // Back while a transcription is in flight: the pending result must
        // not land in the (now abandoned) slot afterwards.
        val h = Harness()
        assertEquals(EnrollmentSession.BeginResult.STARTED, h.session.begin(2) { h.newRecorder() })
        assertTrue(h.session.finish(2))
        val pending = h.transcriber.pending ?: error("expected pending transcription")
        h.session.cancelAll()
        assertFalse(h.session.isTranscribing)
        pending("يابطل")
        assertTrue(h.results.isEmpty())
        assertFalse(h.session.isBusy)
    }

    @Test
    fun reRecordOfFilledSlotReplacesForm() {
        // (c) Re-recording an already-filled slot replaces its form and
        // never blocks.
        val h = Harness()
        assertEquals(EnrollmentSession.BeginResult.STARTED, h.session.begin(0) { h.newRecorder() })
        assertTrue(h.session.finish(0))
        h.transcriber.complete("يابطلا")
        assertEquals(listOf(0 to "يابطلا"), h.results)
        assertEquals(EnrollmentSession.BeginResult.STARTED, h.session.begin(0) { h.newRecorder() })
        assertTrue(h.session.finish(0))
        h.transcriber.complete("يابطل")
        assertEquals(listOf(0 to "يابطلا", 0 to "يابطل"), h.results)
        assertFalse(h.session.isBusy)
    }

    @Test
    fun finishOnIdleSlotIsNoopAndNeverSticksState() {
        // Defensive: finish() with no active recording (the v1.0
        // `recorder ?: return` path) must leave the session usable.
        val h = Harness()
        assertFalse(h.session.finish(0))
        assertFalse(h.session.isBusy)
        assertEquals(EnrollmentSession.BeginResult.STARTED, h.session.begin(0) { h.newRecorder() })
        assertTrue(h.session.finish(0))
        h.transcriber.complete(null)
        assertEquals(listOf(0 to null), h.results)
        assertFalse(h.session.isBusy)
    }

    @Test
    fun beginFailsCleanlyWhenRecorderUnavailable() {
        // Mic unavailable: begin returns FAILED and the session stays free.
        val h = Harness()
        assertEquals(EnrollmentSession.BeginResult.FAILED, h.session.begin(0) { null })
        assertFalse(h.session.isBusy)
        assertEquals(EnrollmentSession.BeginResult.STARTED, h.session.begin(0) { h.newRecorder() })
    }

    @Test
    fun generationChangesOnEveryTransitionSoStaleAutoStopIsIgnored() {
        // The auto-stop token: each begin/finish/cancel bumps the
        // generation, so a delayed auto-stop from an old generation can
        // be recognised as stale by the Activity and skipped.
        val h = Harness()
        val g0 = h.session.generation
        assertEquals(EnrollmentSession.BeginResult.STARTED, h.session.begin(0) { h.newRecorder() })
        assertTrue(h.session.generation > g0)
        val g1 = h.session.generation
        assertTrue(h.session.finish(0))
        assertTrue(h.session.generation > g1)
        val g2 = h.session.generation
        h.session.cancelAll()
        assertTrue(h.session.generation > g2)
    }
}
