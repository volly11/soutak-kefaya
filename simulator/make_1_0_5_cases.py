"""1.0.5 taught-command cases: Piper kareem-medium phrases + variants."""
import pathlib, subprocess, wave
import numpy as np
from scipy.signal import resample_poly
from math import gcd
SR = 16000
root = pathlib.Path(__file__).parent
out = root / 'cases105'; out.mkdir(exist_ok=True)
model = pathlib.Path.home() / 'workspace/radarbot-work/v2473/simulator/downloads/ar_JO-kareem-medium.onnx'
piper = root / 'tts/pylibs/bin/piper'
phrases = {
    'teach_full': 'افتح على اكسبريس',
    'cmd_ali': 'على اكسبريس',
    'cmd_express': 'اكسبريس',
    'cmd_camera': 'افتح الكاميرا',
    'false_souq': 'على السوق',
    'dictation': 'الجو حلو النهارده وهنروح السوق بعد العصر',
    'wake': 'يا بطل',
}
for name, text in phrases.items():
    dst = out / (name + '_raw.wav')
    subprocess.run([str(piper), '--model', str(model), '--output_file', str(dst)],
                   input=text.encode(), check=True,
                   env={'PYTHONPATH': str(root / 'tts/pylibs'), 'PATH': '/usr/bin:/bin'})
    print(name, text)

def load16k(path):
    w = wave.open(str(path)); sr = w.getframerate()
    x = np.frombuffer(w.readframes(w.getnframes()), dtype=np.int16).astype(np.float64) / 32768
    if sr != SR:
        g = gcd(SR, sr); x = resample_poly(x, SR // g, sr // g)
    # trim leading/trailing near-silence, keep 80ms pad
    idx = np.where(np.abs(x) > 0.02)[0]
    if len(idx):
        x = x[max(0, idx[0] - 1280): idx[-1] + 1280]
    return x

def save(name, x):
    x = np.clip(x, -0.98, 0.98)
    with wave.open(str(out / name), 'wb') as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(SR)
        w.writeframes((x * 32767).astype(np.int16).tobytes())
    print(name, round(len(x) / SR, 2), 's')

def sil(s): return np.zeros(int(s * SR))
def noise_mix(x, snr_db, seed):
    rng = np.random.default_rng(seed)
    n = rng.standard_normal(len(x))
    # lowpass-ish traffic rumble via cumulative smoothing
    n = np.convolve(n, np.ones(24) / 24, mode='same')
    sig = np.sqrt(np.mean(x ** 2)); noi = np.sqrt(np.mean(n ** 2))
    return x + n * (sig / noi) * 10 ** (-snr_db / 20)

audio = {k: load16k(out / (k + '_raw.wav')) for k in phrases}
for k, x in audio.items():
    save(k + '.wav', np.concatenate([sil(0.3), x, sil(0.3)]))
wake = audio['wake']
for name in ['teach_full', 'cmd_ali', 'cmd_express', 'cmd_camera', 'false_souq', 'dictation']:
    save('wake_' + name + '.wav',
         np.concatenate([sil(0.5), wake, sil(1.2), audio[name], sil(0.5)]))
# speed / pitch variants of the taught phrase (ffmpeg on the phrase wav)
for name, filt in [('teach_fast', 'atempo=1.3'), ('teach_slow', 'atempo=0.8'),
                   ('teach_pitchup', 'asetrate=16000*1.15,aresample=16000,atempo=0.87'),
                   ('teach_pitchdown', 'asetrate=16000*0.87,aresample=16000,atempo=1.15')]:
    subprocess.run(['ffmpeg', '-v', 'error', '-y', '-i', str(out / 'teach_full.wav'),
                    '-filter:a', filt, '-ar', str(SR), '-ac', '1',
                    str(out / (name + '.wav'))], check=True)
    x = load16k(out / (name + '.wav'))
    save('wake_' + name + '.wav', np.concatenate([sil(0.5), wake, sil(1.2), x, sil(0.5)]))
# noise variants
for snr, seed in [(10, 105), (5, 106)]:
    x = noise_mix(audio['teach_full'], snr, seed)
    save(f'teach_noise{snr}.wav', np.concatenate([sil(0.3), x, sil(0.3)]))
    save(f'wake_teach_noise{snr}.wav',
         np.concatenate([sil(0.5), wake, sil(1.2), x, sil(0.5)]))
    x2 = noise_mix(audio['cmd_ali'], snr, seed + 10)
    save(f'wake_cmd_ali_noise{snr}.wav',
         np.concatenate([sil(0.5), wake, sil(1.2), x2, sil(0.5)]))
print('cases in', out)
