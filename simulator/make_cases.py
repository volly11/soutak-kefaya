import wave, numpy as np, pathlib, shutil
from scipy.signal import butter, sosfilt, resample_poly
SR = 16000
root = pathlib.Path(__file__).parent
tts = root / 'tts'; cases = root / 'cases'; cases.mkdir(exist_ok=True)
radar_cases = root.parent.parent / 'radarbot-work/v2473/simulator/cases'

def load16k(path):
    w = wave.open(str(path)); sr = w.getframerate()
    x = np.frombuffer(w.readframes(w.getnframes()), dtype=np.int16).astype(np.float64) / 32768
    if sr != SR:
        from math import gcd
        g = gcd(SR, sr); x = resample_poly(x, SR // g, sr // g)
    return x

def sil(sec): return np.zeros(int(sec * SR))
def save(name, x):
    x = np.clip(x, -0.98, 0.98); pcm = (x * 32767).astype(np.int16)
    with wave.open(str(cases / name), 'wb') as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(SR); w.writeframes(pcm.tobytes())
    act = x[np.abs(x) > 0.02]
    arms = float(np.sqrt(np.mean(act * act))) if len(act) else 0.0
    print(name, round(len(x) / SR, 2), 's rms', round(float(np.sqrt(np.mean(x * x))), 4),
          'activeRMS', round(arms, 4), 'peak', round(float(np.max(np.abs(x))), 3))

def traffic_noise(sec, seed=7):
    # exact recipe from radarbot-work/v2473/simulator/make_cases.py
    rng = np.random.default_rng(seed); n = int(sec * SR); white = rng.standard_normal(n)
    sos = butter(4, [40, 900], btype='bandpass', fs=SR, output='sos'); x = sosfilt(sos, white)
    t = np.arange(n) / SR
    x *= 0.75 + 0.25 * np.sin(2 * np.pi * 0.13 * t) + 0.12 * np.sin(2 * np.pi * 0.047 * t + 1.7)
    for c in [2.0, 6.5, 11.0]:
        x += 0.35 * np.exp(-((t - c) ** 2) / (2 * 0.7 ** 2)) * sosfilt(
            butter(2, 180, btype='lowpass', fs=SR, output='sos'), rng.standard_normal(n))
    x /= np.sqrt(np.mean(x * x)); return x

def mix(speech, lead, trail, snr_db, seed):
    total = lead + len(speech) / SR + trail; noise = traffic_noise(total, seed)
    active = speech[np.abs(speech) > 0.02]
    srms = np.sqrt(np.mean(active * active)); nrms = srms / (10 ** (snr_db / 20))
    y = noise * nrms; a = int(lead * SR); y[a:a + len(speech)] += speech
    print(f' mix SNR={snr_db} speechActiveRMS={srms:.4f} noiseRMS={nrms:.4f} gateNoiseRMSint16={nrms * 32768:.0f}')
    return y

wake = load16k(tts / 'wake.wav')
cmd = load16k(tts / 'cmd_camera.wav')
wakecmd = load16k(tts / 'wakecmd.wav')
dictation = load16k(tts / 'dictation.wav')
nonwake = load16k(tts / 'nonwake.wav')
for n, x in [('tts wake', wake), ('tts cmd', cmd), ('tts wakecmd', wakecmd),
             ('tts dictation', dictation), ('tts nonwake', nonwake)]:
    act = x[np.abs(x) > 0.02]
    print(n, round(len(x) / SR, 2), 's activeRMS', round(float(np.sqrt(np.mean(act * act))), 4),
          'int16', round(float(np.sqrt(np.mean(act * act))) * 32768))

save('tts_wake_clear.wav', np.concatenate([sil(1), wake, sil(5)]))
save('tts_wakecmd_clear.wav', np.concatenate([sil(1), wakecmd, sil(5)]))
gap = np.concatenate([wake, sil(1.5), cmd])
save('tts_wakecmd_gap_clear.wav', np.concatenate([sil(1), gap, sil(5)]))
save('tts_nonwake.wav', np.concatenate([sil(1), nonwake, sil(5)]))
save('tts_wake_silence11_wake.wav', np.concatenate([sil(1), wake, sil(11), wake, sil(5)]))
seg = np.concatenate([sil(1), gap, sil(3)])
save('tts_repeat5_gap.wav', np.tile(seg, 5))
save('tts_dictation_clear.wav', np.concatenate([sil(1), dictation, sil(4)]))
for snr in [10, 5]:
    save(f'tts_wake_noise_snr{snr}.wav', mix(wake, 2, 5, snr, seed=10 + snr))
    save(f'tts_wakecmd_gap_noise_snr{snr}.wav', mix(gap, 2, 5, snr, seed=20 + snr))
save('tts_dictation_noise_snr10.wav', mix(dictation, 2, 4, 10, seed=33))
# noise-only at SNR+5 level relative to TTS wake, 12 s, no speech
act = wake[np.abs(wake) > 0.02]; srms = np.sqrt(np.mean(act * act))
nrms5 = srms / (10 ** (5 / 20))
print(f'noise-only SNR5 level: noiseRMS={nrms5:.4f} int16={nrms5 * 32768:.0f}')
save('noise_only_snr5level.wav', traffic_noise(12, seed=42) * nrms5)
save('silence10.wav', sil(10))

# user-voice cases reused verbatim from radar simulator
for f in ['wake_clear.wav', 'wakecmd_clear.wav', 'nonwake.wav', 'wake_silence_wake.wav',
          'repeat5.wav', 'wake_noise_snr10.wav', 'wake_noise_snr5.wav',
          'wakecmd_noise_snr10.wav', 'wakecmd_noise_snr5.wav']:
    shutil.copy(radar_cases / f, cases / ('user_' + f))
    x = load16k(cases / ('user_' + f))
    act = x[np.abs(x) > 0.02]
    print('user_' + f, round(len(x) / SR, 2), 's rms', round(float(np.sqrt(np.mean(x * x))), 4),
          'activeRMS', round(float(np.sqrt(np.mean(act * act))), 4) if len(act) else 0)
# dictation on user wakecmd audio (known speech: يا رادار في هنا مطب يا رادار)
save('user_dictation_wakecmd.wav', load16k(cases / 'user_wakecmd_clear.wav'))
