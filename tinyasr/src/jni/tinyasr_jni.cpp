// tinyasr_jni.cpp — thin JNI bridge over the TinyASR C API (v9).
//
// The trial links the prebuilt Rust static library libtinyasr.a
// (aarch64-linux-android, SHA-256 caacde39...88f17) into libtinyasr.so.
// Every function is NULL-tolerant and never throws: a bad handle returns
// 0 / "" and the Java side treats that as "engine unavailable".
// All calls are serialized by TinyAsrEngine's synchronized methods; the
// library is single-threaded here (1 thread, no core pinning — RTF ~0.04
// on the eval VM leaves 25x headroom, and the phone stays cool).
//
// Audio: mono float, 16 kHz, [-1, 1]. Session events come back as the
// library's JSON (commit/partial/eou/language) and are parsed in Java.
// File transcription extracts word texts here and returns plain text.

#include <jni.h>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <string>
#include <vector>

#include "tinyasr.h"

namespace {

std::string jstringToStd(JNIEnv* env, jstring s) {
    if (s == nullptr) return std::string();
    const char* c = env->GetStringUTFChars(s, nullptr);
    if (c == nullptr) return std::string();
    std::string out(c);
    env->ReleaseStringUTFChars(s, c);
    return out;
}

// Extract every "text":"..." value from a file_next() JSON piece and
// append the words (space-joined) to `out`. Tiny hand-rolled scanner:
// the library emits {"text":"...","start":..,"end":..} objects.
void appendFilePiece(const char* json, std::string& out) {
    if (json == nullptr) return;
    const char* p = json;
    while ((p = strstr(p, "\"text\":\"")) != nullptr) {
        p += 8;  // past "text":"
        std::string word;
        while (*p != '\0' && *p != '"') {
            if (*p == '\\' && p[1] != '\0') {
                ++p;
                switch (*p) {
                    case 'n': word += '\n'; break;
                    case 't': word += '\t'; break;
                    case 'r': word += '\r'; break;
                    case 'u': {
                        // \uXXXX — TinyASR emits raw UTF-8, not \u escapes,
                        // in practice; skip the escape rather than corrupt.
                        if (p[1] && p[2] && p[3] && p[4]) p += 4;
                        break;
                    }
                    default: word += *p; break;
                }
                ++p;
            } else {
                word += *p++;
            }
        }
        if (!word.empty()) {
            if (!out.empty()) out += ' ';
            out += word;
        }
        if (*p == '"') ++p;
    }
}

std::vector<float> shortsToFloats(JNIEnv* env, jshortArray pcm, jint count) {
    std::vector<float> out;
    if (pcm == nullptr || count <= 0) return out;
    jsize len = env->GetArrayLength(pcm);
    if (count > len) count = len;
    out.resize(static_cast<size_t>(count));
    jshort* body = env->GetShortArrayElements(pcm, nullptr);
    if (body == nullptr) {
        out.clear();
        return out;
    }
    for (jint i = 0; i < count; ++i) out[static_cast<size_t>(i)] = body[i] / 32768.0f;
    env->ReleaseShortArrayElements(pcm, body, JNI_ABORT);
    return out;
}

}  // namespace

extern "C" {

JNIEXPORT jint JNICALL
Java_com_ousha_voiceaccess_engine_TinyAsrJni_nativeVersion(JNIEnv* /*env*/, jclass /*cls*/) {
    return static_cast<jint>(tinyasr_version());
}

JNIEXPORT jlong JNICALL
Java_com_ousha_voiceaccess_engine_TinyAsrJni_nativeLoad(JNIEnv* env, jclass /*cls*/,
                                                        jbyteArray asr, jbyteArray vad) {
    if (asr == nullptr || vad == nullptr) return 0;
    jsize asrLen = env->GetArrayLength(asr);
    jsize vadLen = env->GetArrayLength(vad);
    if (asrLen <= 0 || vadLen <= 0) return 0;
    jbyte* asrBody = env->GetByteArrayElements(asr, nullptr);
    jbyte* vadBody = env->GetByteArrayElements(vad, nullptr);
    if (asrBody == nullptr || vadBody == nullptr) {
        if (asrBody != nullptr) env->ReleaseByteArrayElements(asr, asrBody, JNI_ABORT);
        if (vadBody != nullptr) env->ReleaseByteArrayElements(vad, vadBody, JNI_ABORT);
        return 0;
    }
    char err[256];
    err[0] = '\0';
    tinyasr_models* m = tinyasr_load(
        reinterpret_cast<const uint8_t*>(asrBody), static_cast<size_t>(asrLen),
        reinterpret_cast<const uint8_t*>(vadBody), static_cast<size_t>(vadLen),
        err, sizeof(err));
    env->ReleaseByteArrayElements(asr, asrBody, JNI_ABORT);
    env->ReleaseByteArrayElements(vad, vadBody, JNI_ABORT);
    // The library copies the model bytes; the Java arrays are free after load.
    return static_cast<jlong>(reinterpret_cast<uintptr_t>(m));
}

JNIEXPORT void JNICALL
Java_com_ousha_voiceaccess_engine_TinyAsrJni_nativeFreeModels(JNIEnv* /*env*/, jclass /*cls*/,
                                                              jlong models) {
    auto* m = reinterpret_cast<tinyasr_models*>(static_cast<uintptr_t>(models));
    tinyasr_free(m);  // NULL-safe by contract.
}

JNIEXPORT jlong JNICALL
Java_com_ousha_voiceaccess_engine_TinyAsrJni_nativeNewSession(JNIEnv* env, jclass /*cls*/,
                                                              jlong models, jstring langs) {
    auto* m = reinterpret_cast<tinyasr_models*>(static_cast<uintptr_t>(models));
    if (m == nullptr) return 0;
    std::string l = jstringToStd(env, langs);
    tinyasr_session* s = tinyasr_session_new(m, l.empty() ? nullptr : l.c_str(),
                                             nullptr, nullptr, 0, 0);
    return static_cast<jlong>(reinterpret_cast<uintptr_t>(s));
}

JNIEXPORT jstring JNICALL
Java_com_ousha_voiceaccess_engine_TinyAsrJni_nativePush(JNIEnv* env, jclass /*cls*/,
                                                        jlong session, jshortArray pcm,
                                                        jint count) {
    auto* s = reinterpret_cast<tinyasr_session*>(static_cast<uintptr_t>(session));
    if (s == nullptr) return env->NewStringUTF("");
    std::vector<float> floats = shortsToFloats(env, pcm, count);
    if (floats.empty()) return env->NewStringUTF("");
    const char* json = tinyasr_session_push(s, floats.data(), floats.size());
    return env->NewStringUTF(json == nullptr ? "" : json);
}

JNIEXPORT jstring JNICALL
Java_com_ousha_voiceaccess_engine_TinyAsrJni_nativeFinish(JNIEnv* env, jclass /*cls*/,
                                                          jlong session) {
    auto* s = reinterpret_cast<tinyasr_session*>(static_cast<uintptr_t>(session));
    if (s == nullptr) return env->NewStringUTF("");
    const char* json = tinyasr_session_finish(s);
    return env->NewStringUTF(json == nullptr ? "" : json);
}

JNIEXPORT void JNICALL
Java_com_ousha_voiceaccess_engine_TinyAsrJni_nativeFreeSession(JNIEnv* /*env*/, jclass /*cls*/,
                                                               jlong session) {
    auto* s = reinterpret_cast<tinyasr_session*>(static_cast<uintptr_t>(session));
    tinyasr_session_free(s);  // NULL-safe by contract.
}

JNIEXPORT jstring JNICALL
Java_com_ousha_voiceaccess_engine_TinyAsrJni_nativeTranscribeFile(JNIEnv* env, jclass /*cls*/,
                                                                  jlong models, jshortArray pcm,
                                                                  jint count, jstring langs) {
    auto* m = reinterpret_cast<tinyasr_models*>(static_cast<uintptr_t>(models));
    if (m == nullptr) return env->NewStringUTF("");
    std::vector<float> floats = shortsToFloats(env, pcm, count);
    if (floats.empty()) return env->NewStringUTF("");
    std::string l = jstringToStd(env, langs);
    tinyasr_file* f = tinyasr_file_new(m, floats.data(), floats.size(),
                                       l.empty() ? nullptr : l.c_str(), 0);
    if (f == nullptr) return env->NewStringUTF("");
    std::string out;
    for (;;) {
        const char* piece = tinyasr_file_next(f);
        if (piece == nullptr) break;
        appendFilePiece(piece, out);
    }
    tinyasr_file_free(f);
    return env->NewStringUTF(out.c_str());
}

}  // extern "C"
