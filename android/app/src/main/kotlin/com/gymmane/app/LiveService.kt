package com.gymmane.app

import android.app.Notification
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.os.Build
import android.os.IBinder
import androidx.core.app.ServiceCompat

class LiveService : Service() {
    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        starting = false
        val n = latest ?: shown
        if (n != null) {
            val type = if (Build.VERSION.SDK_INT >= 34) ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE else 0
            try {
                ServiceCompat.startForeground(this, LiveNotifier.ID, n, type)
                running = true
            } catch (_: Exception) {
            }
        }
        if (!running || latest == null) {
            ServiceCompat.stopForeground(this, ServiceCompat.STOP_FOREGROUND_REMOVE)
            stopSelf()
        }
        return START_NOT_STICKY
    }

    override fun onDestroy() {
        running = false
        super.onDestroy()
    }

    companion object {
        @Volatile private var running = false
        @Volatile private var starting = false
        @Volatile private var latest: Notification? = null
        @Volatile private var shown: Notification? = null

        fun show(ctx: Context, n: Notification) {
            latest = n
            shown = n
            if (running || starting) return
            starting = true
            try {
                val intent = Intent(ctx, LiveService::class.java)
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) ctx.startForegroundService(intent) else ctx.startService(intent)
            } catch (_: Exception) {
                starting = false
            }
        }

        fun stop(ctx: Context) {
            latest = null
            if (!running) return
            running = false
            ctx.stopService(Intent(ctx, LiveService::class.java))
        }
    }
}
