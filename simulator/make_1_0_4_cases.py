"""1.0.4 corrected-simulator cases.

User-speech timelines only: the «جاهز» (and other clip) echo is injected
DYNAMICALLY by Simulator4 when a clip actually plays (closed loop), using the
actual shipped clip assets decoded here from tree-1.0.3/assets/clips/*.mp3
(read-only) to cases104/clips/*.wav (16 kHz mono). Two extra *_baked.wav
timelines have the jahez echo pre-baked at the measured wake-flush time
(t=2.6 s, connect log case A) as a cross-check of the dynamic timing;
run those with echo=off in Simulator4 (mute window still triggers on play).

Timeline anchor (measured, logs/connect_1.0.3.log case A):
  sil 1.0 + batal_med (1.04 s) -> wake flush / jahez play at t=2.6 s,
  jahez clip 0.72 s -> ends 3.32 s. Polite command starts 3.9 s.
Split point in cmd_camera.wav: energy valley at 0.40-0.50 s
(«افتح» | «الكاميرا»), split at 0.48 s.
Noise: same traffic_noise/mix as make_connect_cases.py, seeds 80/75.
"""
import wave, numpy as np, pathlib, subprocess, re, collections
from scipy.signal import butter, sosfilt, resample_poly
from math import gcd
SR = 16000
root = pathlib.Path(__file__).parent
tts = root / 'tts'; cases = root / 'cases104'; clips = cases / 'clips'
clips.mkdir(parents=True, exist_ok=True)
ASSETS = root.parent / 'tree-1.0.3' / 'assets' / 'clips'

def load16k(path):
    w = wave.open(str(path)); sr = w.getframerate()
    x = np.frombuffer(w.readframes(w.getnframes()), dtype=np.int16).astype(np.float64) / 32768
    if sr != SR:
        g = gcd(SR, sr); x = resample_poly(x, SR // g, sr // g)
    return x

def sil(sec): return np.zeros(int(round(sec * SR)))
def save(name, x):
    x = np.clip(x, -0.98, 0.98); pcm = (x * 32767).astype(np.int16)
    with wave.open(str(cases / name), 'wb') as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(SR); w.writeframes(pcm.tobytes())
    act = x[np.abs(x) > 0.02]
    print(name, round(len(x) / SR, 2), 's activeRMS',
          round(float(np.sqrt(np.mean(act * act))), 4) if len(act) else 0)

# --- decode actual shipped clips (read-only source) ---
for name in ['jahez', 'ma_fahemtesh', 'eid_tani', 'hader', 'tam', 'ayy_wahed']:
    src = ASSETS / (name + '.mp3'); dst = clips / (name + '.wav')
    subprocess.run(['ffmpeg', '-v', 'error', '-y', '-i', str(src),
                    '-ar', str(SR), '-ac', '1', str(dst)], check=True)
    x = load16k(dst)
    print(f'clip {name}: {len(x)/SR:.2f}s peak={np.abs(x).max():.3f} '
          f'rms={np.sqrt(np.mean(x*x)):.4f}  <- {src}')

batal = load16k(tts / 'batal_med.wav')          # «يا بطل» 1.04 s
cmd = load16k(tts / 'cmd_camera.wav')           # «افتح الكاميرا» 1.75 s
cmd_open = cmd[:int(0.48 * SR)]                 # «افتح»
cmd_cam = cmd[int(0.48 * SR):]                  # «الكاميرا»
nonwake = load16k(tts / 'nonwake.wav')
dictation = load16k(tts / 'dictation.wav')
jahez = load16k(clips / 'jahez.wav')
print(f'batal={len(batal)/SR:.2f}s cmd={len(cmd)/SR:.2f}s '
      f'cmd_open={len(cmd_open)/SR:.2f}s cmd_cam={len(cmd_cam)/SR:.2f}s')

def at(parts, dur=None):
    """parts: list of (start_sec, audio); returns timeline."""
    end = max(s + len(a) / SR for s, a in parts)
    y = np.zeros(int(np.ceil((dur if dur else end + 5.0) * SR)))
    for s, a in parts:
        i = int(round(s * SR)); y[i:i + len(a)] += a
    return y

WAKE_T = 1.0            # wake speech start; flush/jahez at ~2.6
POLITE_T = 3.9          # after jahez ends (3.32) + 0.58 s
save('polite_wait.wav',        at([(WAKE_T, batal), (POLITE_T, cmd)]))
save('immediate.wav',          at([(WAKE_T, batal), (2.8, cmd)]))   # speaks over jahez
save('immediate_after.wav',    at([(WAKE_T, batal), (3.4, cmd)]))   # just after jahez end
save('split_0.9.wav',          at([(WAKE_T, batal), (POLITE_T, cmd_open),
                                   (POLITE_T + 0.48 + 0.9, cmd_cam)]))
save('echo_only.wav',          at([(WAKE_T, batal)], dur=17))
save('miss_then_retry.wav',    at([(WAKE_T, batal), (POLITE_T, cmd_open),
                                   (POLITE_T + 2.6, cmd)]))
save('two_misses_then_cmd.wav', at([(WAKE_T, batal), (POLITE_T, cmd_open),
                                    (POLITE_T + 2.6, cmd_open),
                                    (POLITE_T + 5.2, cmd)]))
save('onebreath.wav',          at([(WAKE_T, load16k(tts / 'batal_cmd.wav'))]))
save('nonwake.wav',            at([(WAKE_T, nonwake)]))
save('dictation.wav',          at([(WAKE_T, dictation)]))
save('wake_timeout_rewake.wav', at([(WAKE_T, batal), (14.0, batal), (16.9, cmd)], dur=24))
# baked-echo cross-checks (jahez echo gain 0.5; flush at t=2.6, echo audible
# from next frame t=2.7 -- baking at 2.6 merges echo into the wake utterance)
save('polite_wait_baked.wav',  at([(WAKE_T, batal), (2.7, jahez * 0.5), (POLITE_T, cmd)]))
save('echo_only_baked.wav',    at([(WAKE_T, batal), (2.7, jahez * 0.5)], dur=17))
# echo-leak: jahez echo arriving AFTER the 104 mute window (mute until ~3.62)
# e.g. room reverb / late playback; exercises the echo-only-ignore layer.
save('echo_leak.wav',          at([(WAKE_T, batal), (3.8, jahez * 0.5), (5.6, cmd)]))

# --- noise (same method/seeds as make_connect_cases.py) ---
def traffic_noise(sec, seed=7):
    rng = np.random.default_rng(seed); n = int(sec * SR); white = rng.standard_normal(n)
    sos = butter(4, [40, 900], btype='bandpass', fs=SR, output='sos'); x = sosfilt(sos, white)
    t = np.arange(n) / SR
    x *= 0.75 + 0.25 * np.sin(2 * np.pi * 0.13 * t) + 0.12 * np.sin(2 * np.pi * 0.047 * t + 1.7)
    for c in [2.0, 6.5, 11.0]:
        x += 0.35 * np.exp(-((t - c) ** 2) / (2 * 0.7 ** 2)) * sosfilt(
            butter(2, 180, btype='lowpass', fs=SR, output='sos'), rng.standard_normal(n))
    x /= np.sqrt(np.mean(x * x)); return x

def mix(speech, snr_db, seed):
    noise = traffic_noise(len(speech) / SR, seed)
    active = speech[np.abs(speech) > 0.02]
    srms = np.sqrt(np.mean(active * active)); nrms = srms / (10 ** (snr_db / 20))
    print(f' mix SNR={snr_db} seed={seed} speechActiveRMS={srms:.4f} noiseRMS={nrms:.4f}')
    return speech + noise * nrms

polite = at([(WAKE_T, batal), (POLITE_T, cmd)])
for snr in [10, 5]:
    save(f'polite_noise_snr{snr}.wav', mix(polite, snr, seed=70 + snr))
save('noise_only.wav', traffic_noise(12, seed=75) * 0.1026)  # SNR+5 noise level, no speech

# --- wake-variant candidate false-positive corpus scan (decoded texts in logs) ---
# Normalizer port (same rules as Simulator3.normalize).
def STRIP(cp):  # exact port of Simulator3.isStripMark (decimal ranges)
    if cp == 1600: return True
    if 1611 <= cp < 1632 or cp == 1648: return True
    if 1750 <= cp < 1757: return True
    if 1759 <= cp < 1765: return True
    if cp < 1767 or cp >= 1769: return 1770 <= cp < 1774
    return True
def normalize(s):
    out, prev = [], -1
    for ch in s:
        cp = ord(ch)
        if cp in (32, 160): continue
        if cp == 0x06CB: cp = 0x0648
        elif cp == 0x06CC: cp = 0x064A
        if not STRIP(cp) and cp != prev:
            out.append(chr(cp)); prev = cp
    return ''.join(out).replace('ة', 'ت').replace('ه', 'ت')

variants = ['تَتَاابَتل', 'يَاابَكَ', 'ءِيَاابَكَعبُدُوَ', 'كَاارَبَاا',
            'يَاابَطَ', 'ءِيَاابَلَطَرَ', 'يَبَطَ', 'ءِذيَاابَدَ', 'ءِييَاابَطَلُ']
candidates = ['يابك', 'يابط', 'يبط', 'يابلطر', 'يابد', 'تابتل', 'كاربا', 'يابطل']
texts = []
for log in sorted((root / 'logs').glob('*.log')):
    for m in re.finditer(r'decoded=«([^»]*)»|text=«([^»]*)»', log.read_text(errors='ignore')):
        texts.append(m.group(1) or m.group(2))
norms = [normalize(t) for t in texts]
lines = [f'corpus: {len(texts)} decoded utterances from {len(list((root/"logs").glob("*.log")))} log files',
         'field variants normalized:']
for v in variants:
    lines.append(f'  {v} -> {normalize(v)}')
lines.append('candidate substring hits in corpus (all utterances / non-wake-intent utterances):')
# non-wake-intent proxy: utterances whose norm contains no current WAKE_BATAL form
wake_forms = ['يابطل', 'يابطر', 'يابطن', 'يابت']
nonwake_norms = [n for n in norms if not any(f in n for f in wake_forms)]
for c in candidates:
    hits = [n for n in norms if c in n]
    nhits = [n for n in nonwake_norms if c in n]
    lines.append(f'  {c}: total={len(hits)} nonwake={len(nhits)} examples={sorted(set(nhits))[:6]}')
# everyday-word collision probes (constructed, labelled as such)
probes = ['يا بكره', 'يا بكر', 'يبطل', 'يبطئ', 'يا بطل', 'يابكي', 'تابتل', 'كاربون']
lines.append('constructed everyday-word probes (normalized -> candidate hits):')
for p in probes:
    n = normalize(p)
    lines.append(f'  {p} -> {n}: {[c for c in candidates if c in n]}')
out = '\n'.join(lines)
print(out)
(cases / 'wake_candidate_corpus.txt').write_text(out + '\n')
