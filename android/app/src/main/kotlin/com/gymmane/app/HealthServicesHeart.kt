package com.gymmane.app

import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import androidx.core.content.ContextCompat
import androidx.health.services.client.ExerciseUpdateCallback
import androidx.health.services.client.HealthServices
import androidx.health.services.client.data.Availability
import androidx.health.services.client.data.DataType
import androidx.health.services.client.data.DataTypeAvailability
import androidx.health.services.client.data.ExerciseCapabilities
import androidx.health.services.client.data.ExerciseConfig
import androidx.health.services.client.data.ExerciseLapSummary
import androidx.health.services.client.data.ExerciseType
import androidx.health.services.client.data.ExerciseUpdate
import com.google.common.util.concurrent.ListenableFuture

object HealthServicesHeart {
    private const val HS_PACKAGE = "com.google.android.wearable.healthservices"
    private const val OTHER_APP_IN_PROGRESS = 2
    private val main = Handler(Looper.getMainLooper())
    private var callback: ExerciseUpdateCallback? = null
    private var token = 0
    private var lastKcal = -1.0

    private class Plan(val type: ExerciseType, val dataTypes: Set<DataType<*, *>>)

    fun eligible(context: Context): Boolean {
        if (Build.VERSION.SDK_INT < 30) return false
        val pm = context.packageManager
        if (!pm.hasSystemFeature(PackageManager.FEATURE_WATCH)) return false
        return try {
            pm.getPackageInfo(HS_PACKAGE, 0)
            true
        } catch (e: Exception) {
            false
        }
    }

    fun supported(context: Context, done: (Boolean) -> Unit) {
        if (!eligible(context)) {
            done(false)
            return
        }
        try {
            val client = HealthServices.getClient(context).exerciseClient
            await(context, client.getCapabilitiesAsync()) { caps, error ->
                done(error == null && caps != null && plan(caps, false) != null)
            }
        } catch (e: Throwable) {
            done(false)
        }
    }

    fun start(
        context: Context,
        calories: Boolean,
        onSamples: (List<List<Long>>) -> Unit,
        onKcal: (Double) -> Unit,
        onLost: () -> Unit,
        done: (Boolean) -> Unit,
    ) {
        val my = ++token
        if (!eligible(context)) {
            done(false)
            return
        }
        try {
            val client = HealthServices.getClient(context).exerciseClient
            await(context, client.getCurrentExerciseInfoAsync()) { info, infoError ->
                if (my != token || infoError != null || info == null) {
                    done(false)
                } else if (info.exerciseTrackedStatus == OTHER_APP_IN_PROGRESS) {
                    done(false)
                } else {
                    loadCapabilities(context, my, calories, onSamples, onKcal, onLost, done)
                }
            }
        } catch (e: Throwable) {
            done(false)
        }
    }

    private fun loadCapabilities(
        context: Context,
        my: Int,
        calories: Boolean,
        onSamples: (List<List<Long>>) -> Unit,
        onKcal: (Double) -> Unit,
        onLost: () -> Unit,
        done: (Boolean) -> Unit,
    ) {
        try {
            val client = HealthServices.getClient(context).exerciseClient
            await(context, client.getCapabilitiesAsync()) { caps, error ->
                val chosen = if (error == null && caps != null) plan(caps, calories) else null
                if (my != token || chosen == null) {
                    done(false)
                } else {
                    begin(context, my, chosen, onSamples, onKcal, onLost, done)
                }
            }
        } catch (e: Throwable) {
            done(false)
        }
    }

    private fun begin(
        context: Context,
        my: Int,
        chosen: Plan,
        onSamples: (List<List<Long>>) -> Unit,
        onKcal: (Double) -> Unit,
        onLost: () -> Unit,
        done: (Boolean) -> Unit,
    ) {
        val cb = makeCallback(onSamples, onKcal, onLost)
        try {
            val client = HealthServices.getClient(context).exerciseClient
            val config = ExerciseConfig.builder(chosen.type)
                .setDataTypes(chosen.dataTypes)
                .setIsAutoPauseAndResumeEnabled(false)
                .setIsGpsEnabled(false)
                .build()
            lastKcal = -1.0
            callback = cb
            client.setUpdateCallback(cb)
            HeartExerciseService.start(context)
            await(context, client.startExerciseAsync(config)) { _, error ->
                if (error != null) {
                    if (callback === cb) callback = null
                    finish(context, cb, false)
                    done(false)
                } else if (my != token) {
                    finish(context, cb, true)
                    done(false)
                } else {
                    done(true)
                }
            }
        } catch (e: Throwable) {
            if (callback === cb) callback = null
            finish(context, cb, false)
            done(false)
        }
    }

    fun stop(context: Context) {
        token++
        val cb = callback ?: return
        callback = null
        finish(context, cb, true)
    }

    private fun finish(context: Context, cb: ExerciseUpdateCallback, endExercise: Boolean) {
        try {
            val client = HealthServices.getClient(context).exerciseClient
            if (endExercise) {
                await(context, client.endExerciseAsync()) { _, _ ->
                    clear(context, cb)
                }
            } else {
                clear(context, cb)
            }
        } catch (e: Throwable) {
            HeartExerciseService.stop(context)
        }
    }

    private fun clear(context: Context, cb: ExerciseUpdateCallback) {
        try {
            val client = HealthServices.getClient(context).exerciseClient
            await(context, client.clearUpdateCallbackAsync(cb)) { _, _ ->
                HeartExerciseService.stop(context)
            }
        } catch (e: Throwable) {
            HeartExerciseService.stop(context)
        }
    }

    private fun plan(caps: ExerciseCapabilities, calories: Boolean): Plan? {
        val supported = caps.supportedExerciseTypes
        val candidates = listOf(ExerciseType.STRENGTH_TRAINING, ExerciseType.WEIGHTLIFTING, ExerciseType.WORKOUT)
        for (type in candidates) {
            if (!supported.contains(type)) continue
            val data = caps.getExerciseTypeCapabilities(type).supportedDataTypes
            if (!data.contains(DataType.HEART_RATE_BPM)) continue
            val wanted = mutableSetOf<DataType<*, *>>(DataType.HEART_RATE_BPM)
            if (calories && data.contains(DataType.CALORIES_TOTAL)) wanted.add(DataType.CALORIES_TOTAL)
            return Plan(type, wanted)
        }
        return null
    }

    private fun makeCallback(
        onSamples: (List<List<Long>>) -> Unit,
        onKcal: (Double) -> Unit,
        onLost: () -> Unit,
    ): ExerciseUpdateCallback = object : ExerciseUpdateCallback {
        override fun onRegistered() {}

        override fun onRegistrationFailed(throwable: Throwable) {}

        override fun onExerciseUpdateReceived(update: ExerciseUpdate) {
            val samples = update.latestMetrics.getData(DataType.HEART_RATE_BPM)
            val boot = System.currentTimeMillis() - SystemClock.elapsedRealtime()
            val values = ArrayList<List<Long>>()
            for (sample in samples) {
                val bpm = Math.round(sample.value)
                if (bpm > 0) values.add(listOf(boot + sample.timeDurationFromBoot.toMillis(), bpm))
            }
            val kcal = update.latestMetrics.getData(DataType.CALORIES_TOTAL)?.total
            main.post {
                if (values.isNotEmpty()) onSamples(values)
                if (kcal != null && kcal > 0.0 && kcal != lastKcal) {
                    lastKcal = kcal
                    onKcal(kcal)
                }
            }
        }

        override fun onLapSummaryReceived(lapSummary: ExerciseLapSummary) {}

        override fun onAvailabilityChanged(dataType: DataType<*, *>, availability: Availability) {
            if (dataType == DataType.HEART_RATE_BPM && availability != DataTypeAvailability.AVAILABLE) {
                main.post { onLost() }
            }
        }
    }

    private fun <T> await(context: Context, future: ListenableFuture<T>, block: (T?, Throwable?) -> Unit) {
        future.addListener(
            {
                var value: T? = null
                var error: Throwable? = null
                try {
                    value = future.get()
                } catch (t: Throwable) {
                    error = t
                }
                block(value, error)
            },
            ContextCompat.getMainExecutor(context),
        )
    }
}
