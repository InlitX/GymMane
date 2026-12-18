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
import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.MethodChannel

object MotionBridge {
    const val CHANNEL = "gymmane/motion"
    private const val REQUEST_CODE = 4395
    private const val SEND_EVERY_MS = 1000L
    private val main = Handler(Looper.getMainLooper())
    private var channel: MethodChannel? = null
    private var pending: MethodChannel.Result? = null
    private var listener: SensorEventListener? = null
    private var latest = -1
    private var scheduled = false

    private val flush = Runnable {
        scheduled = false
        val value = latest
        if (value >= 0) channel?.invokeMethod("counter", value)
    }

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

    fun detach(context: Context) {
        stop(context)
        pending?.success(false)
        pending = null
        channel?.setMethodCallHandler(null)
        channel = null
    }

    fun onPermissionResult(requestCode: Int, grantResults: IntArray): Boolean {
        if (requestCode != REQUEST_CODE) return false
        val ok = grantResults.isNotEmpty() && grantResults[0] == PackageManager.PERMISSION_GRANTED
        pending?.success(ok)
        pending = null
        return true
    }

    // Distance in meters measured by Health Services (watch only).
    fun pushMeters(meters: Double) {
        main.post { channel?.invokeMethod("meters", meters) }
    }

    private fun manager(context: Context) = context.getSystemService(Context.SENSOR_SERVICE) as? SensorManager

    private fun sensor(context: Context): Sensor? = manager(context)?.getDefaultSensor(Sensor.TYPE_STEP_COUNTER)

    private fun granted(context: Context) =
        Build.VERSION.SDK_INT < 29 ||
            context.checkSelfPermission(Manifest.permission.ACTIVITY_RECOGNITION) == PackageManager.PERMISSION_GRANTED

    private fun ask(activity: Activity, result: MethodChannel.Result) {
        if (granted(activity)) {
            result.success(true)
            return
        }
        pending?.success(false)
        pending = result
        activity.requestPermissions(arrayOf(Manifest.permission.ACTIVITY_RECOGNITION), REQUEST_CODE)
    }

    private fun start(context: Context): Boolean {
        val sm = manager(context) ?: return false
        val sensor = sensor(context) ?: return false
        if (!granted(context)) return false
        stop(context)
        val watch = object : SensorEventListener {
            override fun onSensorChanged(event: SensorEvent) {
                val value = event.values.firstOrNull() ?: return
                latest = value.toLong().toInt()
                if (!scheduled) {
                    scheduled = true
                    main.postDelayed(flush, SEND_EVERY_MS)
                }
            }

            override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) {}
        }
        listener = watch
        val ok = try {
            sm.registerListener(watch, sensor, SensorManager.SENSOR_DELAY_NORMAL)
        } catch (e: Exception) {
            false
        }
        if (!ok) listener = null
        return ok
    }

    private fun stop(context: Context) {
        main.removeCallbacks(flush)
        scheduled = false
        latest = -1
        val watch = listener ?: return
        manager(context)?.unregisterListener(watch)
        listener = null
    }
}
