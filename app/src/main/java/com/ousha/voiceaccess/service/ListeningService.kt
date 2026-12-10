package com.ousha.voiceaccess.service

import android.app.Service
import android.content.Intent
import android.os.IBinder

/**
 * Stage 1 stub. The real implementation (foreground service, persistent
 * notification, mic + Misbar engine host, wake word — ARCHITECTURE.md
 * `service/`) comes in stage 2/3. For now it does nothing yet.
 */
class ListeningService : Service() {

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        // Stage 2/3: start the foreground notification and the engine here.
        return START_STICKY
    }
}
