import com.k2fsa.sherpa.onnx.*;
import java.io.*;
import java.nio.file.*;
import java.util.*;

/** Streaming partial decode at 100 ms cadence, shipped config
 *  (zipformer2-CTC int8, greedy, 16k/80-dim, 2 threads, endpoint off).
 *  Also reports per-chunk decode wall time. Usage: Decode model tokens wav... */
public class Decode {
    static short[] readWav(Path p) throws Exception {
        byte[] b = Files.readAllBytes(p);
        int off = 12;
        while (off + 8 <= b.length) {
            String id = new String(b, off, 4, "ASCII");
            int sz = (b[off+4]&0xff) | ((b[off+5]&0xff)<<8) | ((b[off+6]&0xff)<<16) | ((b[off+7]&0xff)<<24);
            if (id.equals("data")) {
                short[] s = new short[sz/2];
                for (int i = 0; i < s.length; i++)
                    s[i] = (short)((b[off+8+2*i]&0xff) | (b[off+9+2*i]<<8));
                return s;
            }
            off += 8 + sz + (sz & 1);
        }
        throw new IOException("no data chunk " + p);
    }
    public static void main(String[] args) throws Exception {
        OnlineModelConfig mc = OnlineModelConfig.builder()
            .setZipformer2Ctc(OnlineZipformer2CtcModelConfig.builder().setModel(args[0]).build())
            .setTokens(args[1]).setNumThreads(2).setProvider("cpu").build();
        OnlineRecognizerConfig cfg = OnlineRecognizerConfig.builder()
            .setFeatureConfig(FeatureConfig.builder().setSampleRate(16000).setFeatureDim(80).setDither(0.0f).build())
            .setOnlineModelConfig(mc).setEnableEndpoint(false)
            .setDecodingMethod("greedy_search").build();
        OnlineRecognizer rec = new OnlineRecognizer(cfg);
        for (int a = 2; a < args.length; a++) {
            Path wav = Paths.get(args[a]);
            short[] pcm = readWav(wav);
            System.out.printf("== %s dur=%.2fs%n", wav.getFileName(), pcm.length/16000.0);
            OnlineStream s = rec.createStream();
            String prev = "";
            long tDecodeTotal = 0; int chunks = 0; long tChunkMax = 0;
            // 100 ms chunks + 1.0 s tail silence (flush), like transcribeOnce tail
            int total = pcm.length + 16000;
            for (int off = 0; off < total; off += 1600) {
                int n = Math.min(1600, total - off);
                float[] buf = new float[n];
                for (int i = 0; i < n; i++)
                    buf[i] = (off + i < pcm.length) ? pcm[off+i]/32768.0f : 0f;
                long t0 = System.nanoTime();
                s.acceptWaveform(buf, 16000);
                int dec = 0;
                while (rec.isReady(s)) { rec.decode(s); dec++; }
                String text = rec.getResult(s).getText();
                if (text == null) text = "";
                text = text.trim();
                long dt = System.nanoTime() - t0;
                tDecodeTotal += dt; chunks++; tChunkMax = Math.max(tChunkMax, dt);
                if (!text.equals(prev)) {
                    System.out.printf("  t=%.1fs dec=%d chunkMs=%.1f partial=«%s»%n",
                        (off+n)/16000.0, dec, dt/1e6, text);
                    prev = text;
                }
            }
            System.out.printf("  FINAL=«%s» chunks=%d decodeMsTotal=%.0f decodeMsPerChunk=%.1f maxChunkMs=%.1f%n",
                prev, chunks, tDecodeTotal/1e6, tDecodeTotal/1e6/chunks, tChunkMax/1e6);
            s.release();
        }
    }
}
