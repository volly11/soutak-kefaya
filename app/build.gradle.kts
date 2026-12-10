plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
}

android {
    namespace = "com.ousha.voiceaccess"
    compileSdk = 35

    defaultConfig {
        applicationId = "com.ousha.voiceaccess"
        minSdk = 29
        targetSdk = 35
        versionCode = 2
        versionName = "1.0.1"
    }

    buildTypes {
        release {
            isMinifyEnabled = false
            // Release signing is done in CI with apksigner (see .github/workflows/build.yml);
            // the keystore never lives in this repo. The unsigned APK from
            // assembleRelease is zipaligned then signed in the workflow.
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
    kotlinOptions {
        jvmTarget = "17"
    }

    packaging {
        jniLibs {
            // sherpa-onnx AAR ships native libs for all ABIs; keep them all
            // in the single universal APK (stage 1).
            useLegacyPackaging = false
        }
    }
}

dependencies {
    // AndroidX platform libraries only — no other third-party dependencies.
    implementation("androidx.core:core-ktx:1.13.1")
    implementation("androidx.appcompat:appcompat:1.7.0")

    // sherpa-onnx 2.0.4 — public ASR library (same as the Radar build used).
    // Vendored AAR; CI verifies MD5 d994283a86670a9bfb74fe9e6d86795a.
    implementation(files("libs/sherpa-onnx-2.0.4.aar"))

    // Unit tests (engine matcher / normalizer / energy gate).
    testImplementation("junit:junit:4.13.2")
}
