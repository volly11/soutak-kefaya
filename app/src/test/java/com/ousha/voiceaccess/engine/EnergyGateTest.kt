package com.ousha.voiceaccess.engine

import com.ousha.voiceaccess.engine.EnergyGate.GateDecision
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

/**
 * Energy-gate tests. Frames are 100 ms (1600 samples at 16 kHz) unless
 * noted; a constant-amplitude frame has RMS == its amplitude.
 */
class EnergyGateTest {

    private fun frame(amplitude: Short, samples: Int = 1600): ShortArray =
        ShortArray(samples) { amplitude }

    @Test
    fun silenceIsIdleAndSleepsAfterThreeSeconds() {
        val gate = EnergyGate()
        val silence = frame(0)
        repeat(29) { assertEquals(GateDecision.IDLE, gate.process(silence, silence.size)) }
        assertFalse(gate.isSleeping)
        // 30th 100 ms frame = 3.0 s of silence -> sleeping.
        assertEquals(GateDecision.IDLE, gate.process(silence, silence.size))
        assertTrue(gate.isSleeping)
    }

    @Test
    fun speechFeedsAndWakesFromSleep() {
        val gate = EnergyGate()
        val silence = frame(0)
        val speech = frame(2000)
        repeat(30) { gate.process(silence, silence.size) }
        assertTrue(gate.isSleeping)
        assertEquals(GateDecision.FEED, gate.process(speech, speech.size))
        assertFalse(gate.isSleeping)
        assertTrue(gate.wasFeeding)
    }

    @Test
    fun thresholdBoundary() {
        val gate = EnergyGate() // default threshold 400
        assertEquals(GateDecision.IDLE, gate.process(frame(399), 1600))
        assertEquals(GateDecision.FEED, gate.process(frame(400), 1600))
    }

    @Test
    fun quietRoomBelowThresholdLoudRoomAbove() {
        // Quiet room ~100-300 RMS stays idle; normal speech ~1000-5000 feeds.
        val gate = EnergyGate()
        assertEquals(GateDecision.IDLE, gate.process(frame(250), 1600))
        assertEquals(GateDecision.FEED, gate.process(frame(1500), 1600))
    }

    @Test
    fun preRollKeepsLastPointSixSeconds() {
        val gate = EnergyGate()
        // 1.0 s of distinct-valued silence, then a speech frame.
        val before = ShortArray(16000) { (it % 30000).toShort() }
        gate.process(before, before.size)
        gate.process(frame(2000), 1600)
        val preRoll = gate.drainPreRoll()
        assertEquals(EnergyGate.PRE_ROLL_SAMPLES, preRoll.size)
        // Ring holds the last 9600 of (16000 before + 1600 speech):
        // oldest kept sample is before[8000].
        assertEquals(8000.toShort(), preRoll[0])
        assertEquals(2000.toShort(), preRoll.last())
        // Draining again gives nothing (ring cleared).
        assertEquals(0, gate.drainPreRoll().size)
    }

    @Test
    fun shortSilenceDoesNotSleep() {
        val gate = EnergyGate()
        val silence = frame(0)
        repeat(10) { gate.process(silence, silence.size) } // 1.0 s only
        assertFalse(gate.isSleeping)
    }

    @Test
    fun resetClearsEverything() {
        val gate = EnergyGate()
        repeat(30) { gate.process(frame(0), 1600) }
        assertTrue(gate.isSleeping)
        gate.reset()
        assertFalse(gate.isSleeping)
        assertEquals(0, gate.preRollBuffered())
        assertEquals(0, gate.lastRms)
    }
}
