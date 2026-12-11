package com.gymmane.app

import android.Manifest
import android.app.Activity
import android.content.Context
import android.content.pm.PackageManager
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.os.Build
import io.flutter.plugin.common.MethodChannel

object HeartBridge {
    const val CHANNEL = "gymmane/heart"
    private const val REQUEST_CODE = 4392
    private var channel: MethodChannel? = null
    private var pending: MethodChannel.Result? = null
    private var listener: SensorEventListener? = null

    private val permission: String
        get() = if (Build.VERSION.SDK_INT >= 36) "android.permission.health.READ_HEART_RATE" else Manifest.permission.BODY_SENSORS

    fun attach(activity: Activity, ch: MethodChannel) {
        channel = ch
        ch.setMethodCallHandler { call, result ->
            when (call.method) {
                "available" -> result.success(sensor(activity) != null)
                "granted" -> result.success(granted(activity))
                "permission" -> ask(activity, result)
                "start" -> result.success(start(activity))
                "stop" -> {
                    stop(activity)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    fun onPermissionResult(requestCode: Int, grantResults: IntArray): Boolean {
        if (requestCode != REQUEST_CODE) return false
        pending?.success(grantResults.firstOrNull() == PackageManager.PERMISSION_GRANTED)
        pending = null
        return true
    }

    private fun manager(context: Context) = context.getSystemService(Context.SENSOR_SERVICE) as? SensorManager

    private fun sensor(context: Context): Sensor? = manager(context)?.getDefaultSensor(Sensor.TYPE_HEART_RATE)

    private fun granted(context: Context) = context.checkSelfPermission(permission) == PackageManager.PERMISSION_GRANTED

    private fun ask(activity: Activity, result: MethodChannel.Result) {
        if (granted(activity)) {
            result.success(true)
            return
        }
        pending?.success(false)
        pending = result
        activity.requestPermissions(arrayOf(permission), REQUEST_CODE)
    }

    private fun start(context: Context): Boolean {
        val sm = manager(context) ?: return false
        val hr = sensor(context) ?: return false
        if (!granted(context)) return false
        stop(context)
        val watch = object : SensorEventListener {
            override fun onSensorChanged(event: SensorEvent) {
                if (event.accuracy == SensorManager.SENSOR_STATUS_NO_CONTACT ||
                    event.accuracy == SensorManager.SENSOR_STATUS_UNRELIABLE
                ) return
                val bpm = event.values.firstOrNull()?.toInt() ?: return
                if (bpm <= 0) return
                channel?.invokeMethod("bpm", bpm)
            }

            override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) {}
        }
        listener = watch
        return sm.registerListener(watch, hr, SensorManager.SENSOR_DELAY_NORMAL)
    }

    private fun stop(context: Context) {
        val watch = listener ?: return
        manager(context)?.unregisterListener(watch)
        listener = null
    }
}
