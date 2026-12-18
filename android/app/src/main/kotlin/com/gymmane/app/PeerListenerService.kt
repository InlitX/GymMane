package com.gymmane.app

import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.os.Build
import androidx.core.app.NotificationCompat
import androidx.core.app.NotificationManagerCompat
import com.google.android.gms.wearable.DataEvent
import com.google.android.gms.wearable.DataEventBuffer
import com.google.android.gms.wearable.MessageEvent
import com.google.android.gms.wearable.WearableListenerService

class PeerListenerService : WearableListenerService() {
    override fun onMessageReceived(event: MessageEvent) {
        if (!event.path.startsWith("/gm/")) return
        handle(event.path, String(event.data, Charsets.UTF_8), event.sourceNodeId)
    }

    override fun onDataChanged(events: DataEventBuffer) {
        for (event in events) {
            if (event.type != DataEvent.TYPE_CHANGED) continue
            val path = event.dataItem.uri.path ?: continue
            if (!path.startsWith("/gm/")) continue
            val bytes = event.dataItem.data ?: continue
            handle(path, String(bytes, Charsets.UTF_8), null)
        }
    }

    private fun handle(path: String, data: String, from: String?) {
        if (PeerBridge.attached) {
            if (from != null) PeerBridge.deliverMessage(path, data, from) else PeerBridge.deliverData(path, data)
            return
        }
        PeerBridge.storePending(this, path, data)
        if (data.contains("\"kind\":\"live\"")) {
            notifyLive()
        } else if (data.contains("\"kind\":\"end\"")) {
            NotificationManagerCompat.from(this).cancel(NOTIFICATION_ID)
        }
    }

    private fun notifyLive() {
        val manager = NotificationManagerCompat.from(this)
        if (!manager.areNotificationsEnabled()) return
        val system = getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O && system.getNotificationChannel(CHANNEL_ID) == null) {
            system.createNotificationChannel(
                NotificationChannel(CHANNEL_ID, getString(R.string.peer_live_title), NotificationManager.IMPORTANCE_DEFAULT)
            )
        }
        val open = Intent(this, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP
        }
        val pending = PendingIntent.getActivity(this, 0, open, PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT)
        val notification = NotificationCompat.Builder(this, CHANNEL_ID)
            .setSmallIcon(R.drawable.ic_stat_gymmane)
            .setContentTitle(getString(R.string.peer_live_title))
            .setContentText(getString(R.string.peer_live_text))
            .setContentIntent(pending)
            .setAutoCancel(true)
            .setPriority(NotificationCompat.PRIORITY_DEFAULT)
            .build()
        try {
            manager.notify(NOTIFICATION_ID, notification)
        } catch (e: SecurityException) {
        }
    }

    companion object {
        private const val CHANNEL_ID = "peer_live"
        private const val NOTIFICATION_ID = 1006
    }
}
