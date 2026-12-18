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
    private const val STRENGTH = "strength"
    private val main = Handler(Looper.getMainLooper())
    private var callback: ExerciseUpdateCallback? = null
    private var token = 0
    private var lastKcal = -1.0
    private var lastMeters = -1.0

    // Requested kind (remembered before start) and what is running now.
    private var kind = STRENGTH
    private var activeKind: String? = null
    private var activeType: ExerciseType? = null
    private var wantCalories = false
    private var onSamplesKeep: ((List<List<Long>>) -> Unit)? = null
    private var onKcalKeep: ((Double) -> Unit)? = null
    private var onLostKeep: (() -> Unit)? = null

    // Totals carried across activity segments.
    private var kcalBase = 0.0
    private var metersBase = 0.0
    private var segKcal = 0.0
    private var segMeters = 0.0

    // Switch serialization: only the latest queued kind is applied afterwards.
    private var switching = false
    private var queued: String? = null
    private var queuedDone: ((Boolean) -> Unit)? = null

    private class Plan(val type: ExerciseType, val dataTypes: Set<DataType<*, *>>, val kind: String)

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
                done(error == null && caps != null && plan(caps, false, STRENGTH) != null)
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
        resetSegments()
        wantCalories = calories
        onSamplesKeep = onSamples
        onKcalKeep = onKcal
        onLostKeep = onLost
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
                val chosen = if (error == null && caps != null) plan(caps, calories, kind) else null
                if (my != token || chosen == null) {
                    done(false)
                } else {
                    begin(context, my, chosen, onSamples, onKcal, onLost) { ok ->
                        done(ok)
                        // The kind may have changed while starting.
                        if (ok && my == token && kind != chosen.kind) activity(context, kind) {}
                    }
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
            callback = cb
            activeType = chosen.type
            activeKind = chosen.kind
            client.setUpdateCallback(cb)
            HeartExerciseService.start(context)
            await(context, client.startExerciseAsync(config)) { _, error ->
                if (error != null) {
                    if (callback === cb) {
                        callback = null
                        activeType = null
                        activeKind = null
                    }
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
            if (callback === cb) {
                callback = null
                activeType = null
                activeKind = null
            }
            finish(context, cb, false)
            done(false)
        }
    }

    // Switches the running exercise to the type of [newKind]; true when it (or a fallback) is active.
    fun activity(context: Context, newKind: String, done: (Boolean) -> Unit) {
        kind = newKind
        if (switching) {
            // Only the latest request survives.
            queuedDone?.invoke(true)
            queued = newKind
            queuedDone = done
            return
        }
        if (!eligible(context)) {
            done(false)
            return
        }
        if (callback == null) {
            // Not running yet: remembered for the next start.
            done(true)
            return
        }
        if (newKind == activeKind) {
            done(true)
            return
        }
        switchTo(context, newKind, done)
    }

    private fun switchTo(context: Context, target: String, done: (Boolean) -> Unit) {
        val my = token
        val onSamples = onSamplesKeep
        val onKcal = onKcalKeep
        val onLost = onLostKeep
        if (onSamples == null || onKcal == null || onLost == null) {
            done(false)
            return
        }
        switching = true
        try {
            val client = HealthServices.getClient(context).exerciseClient
            await(context, client.getCapabilitiesAsync()) { caps, error ->
                val chosen = if (error == null && caps != null) plan(caps, wantCalories, target) else null
                val old = callback
                if (my != token) {
                    done(false)
                } else if (old == null || chosen == null) {
                    endSwitch(context, false, done)
                } else if (chosen.type == activeType) {
                    activeKind = target
                    endSwitch(context, true, done)
                } else {
                    // Bank the segment totals, then end and start the new type.
                    kcalBase += segKcal
                    metersBase += segMeters
                    segKcal = 0.0
                    segMeters = 0.0
                    callback = null
                    await(context, client.endExerciseAsync()) { _, _ ->
                        await(context, client.clearUpdateCallbackAsync(old)) { _, _ ->
                            if (my != token) {
                                if (callback == null) HeartExerciseService.stop(context)
                                done(false)
                            } else {
                                begin(context, my, chosen, onSamples, onKcal, onLost) { ok ->
                                    if (ok || my != token) {
                                        if (my == token) endSwitch(context, true, done) else done(false)
                                    } else {
                                        // Never leave the heart rate without an exercise.
                                        recover(context, my, caps, onSamples, onKcal, onLost, done)
                                    }
                                }
                            }
                        }
                    }
                }
            }
        } catch (e: Throwable) {
            endSwitch(context, false, done)
        }
    }

    private fun recover(
        context: Context,
        my: Int,
        caps: ExerciseCapabilities?,
        onSamples: (List<List<Long>>) -> Unit,
        onKcal: (Double) -> Unit,
        onLost: () -> Unit,
        done: (Boolean) -> Unit,
    ) {
        val fallback = if (caps != null) plan(caps, wantCalories, STRENGTH) else null
        if (fallback == null || my != token) {
            if (my == token) {
                switching = false
                queued = null
                queuedDone = null
                onLost()
            }
            done(false)
            return
        }
        begin(context, my, fallback, onSamples, onKcal, onLost) { ok ->
            if (my != token) {
                done(false)
            } else {
                if (!ok) onLost()
                endSwitch(context, false, done)
            }
        }
    }

    private fun endSwitch(context: Context, ok: Boolean, done: (Boolean) -> Unit) {
        switching = false
        done(ok)
        val next = queued ?: return
        val nextDone = queuedDone
        queued = null
        queuedDone = null
        activity(context, next) { r -> nextDone?.invoke(r) }
    }

    private fun resetSegments() {
        kcalBase = 0.0
        metersBase = 0.0
        segKcal = 0.0
        segMeters = 0.0
        lastKcal = -1.0
        lastMeters = -1.0
        switching = false
        activeKind = null
        activeType = null
        val waiting = queuedDone
        queued = null
        queuedDone = null
        waiting?.invoke(false)
    }

    fun stop(context: Context) {
        token++
        resetSegments()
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

    private fun strengthChain() = listOf(ExerciseType.STRENGTH_TRAINING, ExerciseType.WEIGHTLIFTING, ExerciseType.WORKOUT)

    // Preferred types for a kind; every chain ends with the strength chain.
    private fun chain(kind: String): List<ExerciseType> {
        val first = when (kind) {
            "walk" -> listOf(ExerciseType.WALKING)
            "run" -> listOf(ExerciseType.RUNNING)
            "run_treadmill" -> listOf(ExerciseType.RUNNING_TREADMILL, ExerciseType.RUNNING)
            "hike" -> listOf(ExerciseType.HIKING, ExerciseType.WALKING)
            "bike" -> listOf(ExerciseType.BIKING)
            "bike_stationary" -> listOf(ExerciseType.BIKING_STATIONARY, ExerciseType.BIKING)
            "elliptical" -> listOf(ExerciseType.ELLIPTICAL)
            "rowing" -> listOf(ExerciseType.ROWING_MACHINE, ExerciseType.ROWING)
            "stairs" -> listOf(ExerciseType.STAIR_CLIMBING_MACHINE, ExerciseType.STAIR_CLIMBING)
            "cardio" -> listOf(ExerciseType.WORKOUT)
            else -> emptyList()
        }
        return (first + strengthChain()).distinct()
    }

    private fun plan(caps: ExerciseCapabilities, calories: Boolean, kind: String): Plan? {
        val supported = caps.supportedExerciseTypes
        for (type in chain(kind)) {
            if (!supported.contains(type)) continue
            val data = caps.getExerciseTypeCapabilities(type).supportedDataTypes
            if (!data.contains(DataType.HEART_RATE_BPM)) continue
            val wanted = mutableSetOf<DataType<*, *>>(DataType.HEART_RATE_BPM)
            if (calories && data.contains(DataType.CALORIES_TOTAL)) wanted.add(DataType.CALORIES_TOTAL)
            if (data.contains(DataType.DISTANCE_TOTAL)) wanted.add(DataType.DISTANCE_TOTAL)
            return Plan(type, wanted, kind)
        }
        return null
    }

    private fun makeCallback(
        onSamples: (List<List<Long>>) -> Unit,
        onKcal: (Double) -> Unit,
        onLost: () -> Unit,
    ): ExerciseUpdateCallback = object : ExerciseUpdateCallback {
        private val self: ExerciseUpdateCallback get() = this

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
            val meters = update.latestMetrics.getData(DataType.DISTANCE_TOTAL)?.total
            main.post {
                // Ignore updates from a segment that already ended.
                if (callback !== self) return@post
                if (values.isNotEmpty()) onSamples(values)
                if (kcal != null && kcal > 0.0) {
                    segKcal = kcal
                    val sum = kcalBase + kcal
                    if (sum != lastKcal) {
                        lastKcal = sum
                        onKcal(sum)
                    }
                }
                if (meters != null && meters >= 0.0) {
                    segMeters = meters
                    val sum = metersBase + meters
                    if (sum != lastMeters) {
                        lastMeters = sum
                        MotionBridge.pushMeters(sum)
                    }
                }
            }
        }

        override fun onLapSummaryReceived(lapSummary: ExerciseLapSummary) {}

        override fun onAvailabilityChanged(dataType: DataType<*, *>, availability: Availability) {
            if (dataType == DataType.HEART_RATE_BPM && availability != DataTypeAvailability.AVAILABLE) {
                // A switch in progress is intentional: no `lost`.
                main.post { if (callback === self && !switching) onLost() }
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
