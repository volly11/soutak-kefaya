import wave, numpy as np, pathlib
from scipy.signal import butter, sosfilt, resample_poly
from math import gcd
SR = 16000
root = pathlib.Path(__file__).parent
tts = root / 'tts'; cases = root / 'cases'

def load16k(path):
    w = wave.open(str(path)); sr = w.getframerate()
    x = np.frombuffer(w.readframes(w.getnframes()), dtype=np.int16).astype(np.float64) / 32768
    if sr != SR:
        g = gcd(SR, sr); x = resample_poly(x, SR // g, sr // g)
    return x

def sil(sec): return np.zeros(int(sec * SR))
def save(name, x):
    x = np.clip(x, -0.98, 0.98); pcm = (x * 32767).astype(np.int16)
    with wave.open(str(cases / name), 'wb') as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(SR); w.writeframes(pcm.tobytes())
    act = x[np.abs(x) > 0.02]
    print(name, round(len(x) / SR, 2), 's activeRMS',
          round(float(np.sqrt(np.mean(act * act))), 4) if len(act) else 0)

def traffic_noise(sec, seed=7):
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
    print(f' mix SNR={snr_db} speechActiveRMS={srms:.4f} noiseRMS={nrms:.4f} int16={nrms * 32768:.0f}')
    return y

variants = ['batal_med', 'batal_med_slow', 'batal_med_fast', 'batal_low', 'batal_repeat', 'batal_cmd']
audio = {}
for v in variants:
    audio[v] = load16k(tts / (v + '.wav'))
    save('raw_' + v + '.wav', audio[v])                       # direct transcribe probe
    save(v + '_clear.wav', np.concatenate([sil(1), audio[v], sil(5)]))
for snr in [10, 5]:
    save(f'batal_med_noise_snr{snr}.wav', mix(audio['batal_med'], 2, 5, snr, seed=50 + snr))
    save(f'batal_repeat_noise_snr{snr}.wav', mix(audio['batal_repeat'], 2, 5, snr, seed=60 + snr))
cmd = load16k(tts / 'cmd_camera.wav')
gap = np.concatenate([audio['batal_med'], sil(1.5), cmd])
save('batal_gap_cmd_clear.wav', np.concatenate([sil(1), gap, sil(5)]))
seg = np.concatenate([sil(1), audio['batal_med'], sil(4)])
save('batal_repeat5_clear.wav', np.tile(seg, 5))
