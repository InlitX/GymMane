package com.gymmane.app

import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.ServiceConnection
import android.content.pm.PackageManager
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.Message
import android.os.Messenger
import android.os.RemoteException
import io.flutter.plugin.common.MethodChannel

object LibrePodsBridge {
    const val CHANNEL = "gymmane/librepods"

    private const val PACKAGE = "me.kavishdevar.librepods"
    private const val ACTION = "me.kavishdevar.librepods.action.HEART_RATE_CONTROL"
    private const val MSG_REQUEST_START = 1
    private const val MSG_RELEASE = 2

    private val main = Handler(Looper.getMainLooper())

    private val replies = Messenger(Handler(Looper.getMainLooper()) { true })

    private var service: Messenger? = null
    private var bound = false
    private var wanted = false

    private val connection = object : ServiceConnection {
        override fun onServiceConnected(name: ComponentName, binder: IBinder) {
            service = Messenger(binder)
            if (wanted) send(MSG_REQUEST_START)
        }

        override fun onServiceDisconnected(name: ComponentName) {
            service = null
        }

        override fun onBindingDied(name: ComponentName) {
            service = null
            bound = false
        }

        override fun onNullBinding(name: ComponentName) {
            service = null
            bound = false
        }
    }

    fun attach(context: Context, channel: MethodChannel) {
        val app = context.applicationContext
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "installed" -> result.success(installed(app))
                "request" -> result.success(request(app))
                "release" -> result.success(release(app))
                else -> result.notImplemented()
            }
        }
    }

    private fun installed(context: Context): Boolean = try {
        context.packageManager.getPackageInfo(PACKAGE, 0)
        true
    } catch (e: PackageManager.NameNotFoundException) {
        false
    }

    private fun request(context: Context): Boolean {
        wanted = true
        if (service != null) return send(MSG_REQUEST_START)
        if (bound) return true
        return try {
            bound = context.bindService(
                Intent(ACTION).setPackage(PACKAGE),
                connection,
                Context.BIND_AUTO_CREATE,
            )
            bound
        } catch (e: SecurityException) {
            bound = false
            false
        }
    }

    private fun release(context: Context): Boolean {
        wanted = false
        if (service != null) send(MSG_RELEASE)
        if (bound) {
            try {
                context.unbindService(connection)
            } catch (e: IllegalArgumentException) {
            }
        }
        bound = false
        service = null
        return true
    }

    private fun send(what: Int): Boolean {
        val target = service ?: return false
        return try {
            target.send(Message.obtain(null, what).also { it.replyTo = replies })
            true
        } catch (e: RemoteException) {
            false
        }
    }
}
