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
        current = this
        if (!promote(this) || synchronized(shown) { shown.isEmpty() }) {
            ServiceCompat.stopForeground(this, ServiceCompat.STOP_FOREGROUND_REMOVE)
            stopSelf()
        }
        return START_NOT_STICKY
    }

    override fun onDestroy() {
        running = false
        current = null
        super.onDestroy()
    }

    companion object {
        @Volatile private var running = false
        @Volatile private var starting = false
        @Volatile private var current: LiveService? = null
        @Volatile private var lastShown: Pair<Int, Notification>? = null
        private val shown = LinkedHashMap<Int, Notification>()

        private fun promote(service: LiveService): Boolean {
            val first = synchronized(shown) { shown.entries.firstOrNull()?.toPair() }
            val (id, n) = first ?: lastShown ?: return false
            val type = if (Build.VERSION.SDK_INT >= 34) ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE else 0
            return try {
                ServiceCompat.startForeground(service, id, n, type)
                running = true
                true
            } catch (_: Exception) {
                false
            }
        }

        fun show(ctx: Context, id: Int, n: Notification) {
            synchronized(shown) { shown[id] = n }
            lastShown = id to n
            if (running || starting) return
            starting = true
            try {
                val intent = Intent(ctx, LiveService::class.java)
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) ctx.startForegroundService(intent) else ctx.startService(intent)
            } catch (_: Exception) {
                starting = false
            }
        }

        fun stop(ctx: Context, id: Int) {
            val empty = synchronized(shown) {
                shown.remove(id)
                shown.isEmpty()
            }
            if (!running) return
            if (!empty) {
                current?.let { promote(it) }
                return
            }
            running = false
            ctx.stopService(Intent(ctx, LiveService::class.java))
        }
    }
}
