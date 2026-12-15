package com.gymmane.app

import android.app.Activity
import android.content.Context
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.os.SystemClock
import io.flutter.plugin.common.MethodChannel
import kotlin.math.abs
import kotlin.math.sqrt

object ShakeBridge {
    const val CHANNEL = "gymmane/shake"
    private var listener: SensorEventListener? = null

    fun attach(activity: Activity, channel: MethodChannel) {
        val sensors = activity.getSystemService(Context.SENSOR_SERVICE) as? SensorManager
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "start" -> result.success(start(sensors, channel))
                "stop" -> {
                    stop(sensors)
                    result.success(true)
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun start(sensors: SensorManager?, channel: MethodChannel): Boolean {
        if (sensors == null) return false
        if (listener != null) return true
        val sensor = sensors.getDefaultSensor(Sensor.TYPE_ACCELEROMETER) ?: return false
        val l = object : SensorEventListener {
            var peaks = 0
            var firstPeak = 0L
            var lastPeak = 0L
            var lastShake = 0L
            var push = 0f

            override fun onSensorChanged(event: SensorEvent) {
                val x = event.values[0]
                val y = event.values[1]
                val z = event.values[2]
                val g = sqrt(x * x + y * y + z * z) / SensorManager.GRAVITY_EARTH
                val now = SystemClock.elapsedRealtime()
                if (g < 2.2f || now - lastPeak < 90) return
                if (now - firstPeak > 900) {
                    peaks = 0
                    firstPeak = now
                    push = 0f
                }
                peaks++
                lastPeak = now
                if (abs(x) > abs(push)) push = x
                if (peaks >= 2 && now - lastShake > 1200) {
                    lastShake = now
                    peaks = 0
                    val dir = if (push > 0) -1 else 1
                    try {
                        channel.invokeMethod("shake", dir)
                    } catch (_: Exception) {
                    }
                }
            }

            override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) {}
        }
        return try {
            sensors.registerListener(l, sensor, SensorManager.SENSOR_DELAY_GAME)
            listener = l
            true
        } catch (_: Exception) {
            false
        }
    }

    private fun stop(sensors: SensorManager?) {
        val l = listener ?: return
        listener = null
        try {
            sensors?.unregisterListener(l)
        } catch (_: Exception) {
        }
    }
}
