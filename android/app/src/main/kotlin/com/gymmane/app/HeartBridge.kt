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
    private var requested: Array<String> = emptyArray()
    private var listener: SensorEventListener? = null
    private var healthActive = false
    private var startToken = 0

    private val permission: String
        get() = if (Build.VERSION.SDK_INT >= 36) "android.permission.health.READ_HEART_RATE" else Manifest.permission.BODY_SENSORS

    fun attach(activity: Activity, ch: MethodChannel) {
        channel = ch
        ch.setMethodCallHandler { call, result ->
            when (call.method) {
                "available" -> available(activity, result)
                "granted" -> result.success(granted(activity))
                "permission" -> ask(activity, result)
                "start" -> begin(activity, result)
                "stop" -> {
                    stop(activity)
                    result.success(null)
                }
                "activity" -> {
                    // Argument is the kind string (a {"kind": ...} map is also accepted).
                    val args = call.arguments
                    val kind = (args as? String) ?: (args as? Map<*, *>)?.get("kind") as? String ?: "strength"
                    HealthServicesHeart.activity(activity, kind) { ok -> result.success(ok) }
                }
                else -> result.notImplemented()
            }
        }
    }

    fun onPermissionResult(requestCode: Int, grantResults: IntArray): Boolean {
        if (requestCode != REQUEST_CODE) return false
        val index = requested.indexOf(permission)
        val ok = index >= 0 && index < grantResults.size && grantResults[index] == PackageManager.PERMISSION_GRANTED
        pending?.success(ok)
        pending = null
        return true
    }

    private fun manager(context: Context) = context.getSystemService(Context.SENSOR_SERVICE) as? SensorManager

    private fun sensor(context: Context): Sensor? = manager(context)?.getDefaultSensor(Sensor.TYPE_HEART_RATE)

    private fun granted(context: Context) = context.checkSelfPermission(permission) == PackageManager.PERMISSION_GRANTED

    private fun recognitionGranted(context: Context) =
        Build.VERSION.SDK_INT < 29 ||
            context.checkSelfPermission(Manifest.permission.ACTIVITY_RECOGNITION) == PackageManager.PERMISSION_GRANTED

    private fun available(context: Context, result: MethodChannel.Result) {
        if (sensor(context) != null) {
            result.success(true)
            return
        }
        HealthServicesHeart.supported(context) { ok -> result.success(ok) }
    }

    private fun ask(activity: Activity, result: MethodChannel.Result) {
        if (granted(activity) && recognitionGranted(activity)) {
            result.success(true)
            return
        }
        val wanted = ArrayList<String>()
        wanted.add(permission)
        if (Build.VERSION.SDK_INT >= 29) wanted.add(Manifest.permission.ACTIVITY_RECOGNITION)
        pending?.success(false)
        pending = result
        requested = wanted.toTypedArray()
        activity.requestPermissions(requested, REQUEST_CODE)
    }

    private fun begin(context: Context, result: MethodChannel.Result) {
        stop(context)
        if (!granted(context)) {
            result.success(false)
            return
        }
        val my = ++startToken
        if (!HealthServicesHeart.eligible(context)) {
            result.success(startSensor(context))
            return
        }
        HealthServicesHeart.start(
            context,
            recognitionGranted(context),
            { samples -> channel?.invokeMethod("hrs", samples) },
            { kcal -> channel?.invokeMethod("kcal", kcal) },
            { channel?.invokeMethod("lost", null) },
        ) { ok ->
            if (my != startToken) {
                result.success(false)
            } else if (ok) {
                healthActive = true
                result.success(true)
            } else {
                result.success(startSensor(context))
            }
        }
    }

    private fun startSensor(context: Context): Boolean {
        val sm = manager(context) ?: return false
        val hr = sensor(context) ?: return false
        if (!granted(context)) return false
        stopSensor(context)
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

    private fun stopSensor(context: Context) {
        val watch = listener ?: return
        manager(context)?.unregisterListener(watch)
        listener = null
    }

    private fun stop(context: Context) {
        startToken++
        if (healthActive) {
            healthActive = false
            HealthServicesHeart.stop(context)
        } else if (HealthServicesHeart.eligible(context)) {
            HealthServicesHeart.stop(context)
        }
        stopSensor(context)
    }
}
