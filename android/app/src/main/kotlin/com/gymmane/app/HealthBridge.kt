package com.gymmane.app

import android.app.Activity
import android.content.Intent
import android.content.pm.PackageManager
import android.health.connect.AggregateRecordsGroupedByPeriodResponse
import android.health.connect.AggregateRecordsRequest
import android.health.connect.AggregateRecordsResponse
import android.health.connect.HealthConnectException
import android.health.connect.HealthConnectManager
import android.health.connect.HealthPermissions
import android.health.connect.InsertRecordsResponse
import android.health.connect.RecordIdFilter
import android.health.connect.LocalTimeRangeFilter
import android.health.connect.ReadRecordsRequestUsingFilters
import android.health.connect.ReadRecordsResponse
import android.health.connect.TimeInstantRangeFilter
import android.health.connect.datatypes.ActiveCaloriesBurnedRecord
import android.health.connect.datatypes.AggregationType
import android.health.connect.datatypes.BloodPressureRecord
import android.health.connect.datatypes.BodyTemperatureRecord
import android.health.connect.datatypes.CervicalMucusRecord
import android.health.connect.datatypes.DistanceRecord
import android.health.connect.datatypes.ElevationGainedRecord
import android.health.connect.datatypes.ExerciseRoute
import android.health.connect.datatypes.ExerciseSegment
import android.health.connect.datatypes.ExerciseSegmentType
import android.health.connect.datatypes.ExerciseSessionRecord
import android.health.connect.datatypes.ExerciseSessionType
import android.health.connect.datatypes.FloorsClimbedRecord
import android.health.connect.datatypes.HeartRateRecord
import android.health.connect.datatypes.HeartRateVariabilityRmssdRecord
import android.health.connect.datatypes.MealType
import android.health.connect.datatypes.Metadata
import android.health.connect.datatypes.MenstruationFlowRecord
import android.health.connect.datatypes.MenstruationPeriodRecord
import android.health.connect.datatypes.NutritionRecord
import android.health.connect.datatypes.OxygenSaturationRecord
import android.health.connect.datatypes.Record
import android.health.connect.datatypes.RespiratoryRateRecord
import android.health.connect.datatypes.RestingHeartRateRecord
import android.health.connect.datatypes.SleepSessionRecord
import android.health.connect.datatypes.StepsRecord
import android.health.connect.datatypes.WeightRecord
import android.health.connect.datatypes.units.Energy
import android.health.connect.datatypes.units.Mass
import android.os.Build
import android.os.OutcomeReceiver
import androidx.annotation.RequiresApi
import io.flutter.plugin.common.MethodChannel
import java.time.Instant
import java.time.LocalDateTime
import java.time.Period
import java.time.ZoneId
import java.util.concurrent.atomic.AtomicBoolean
import java.util.concurrent.atomic.AtomicInteger

object HealthBridge {
    const val CHANNEL = "gymmane/health"
    private const val REQUEST_CODE = 4271
    private const val ROUTE_REQUEST = 4272
    private var pending: MethodChannel.Result? = null
    private var pendingRoute: MethodChannel.Result? = null
    var channel: MethodChannel? = null

    private val supported get() = Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE

    private const val MAX_ROWS = 20000

    private val metrics = mapOf(
        "restingHr" to "android.permission.health.READ_RESTING_HEART_RATE",
        "heartRate" to "android.permission.health.READ_HEART_RATE",
        "hrv" to "android.permission.health.READ_HEART_RATE_VARIABILITY",
        "spo2" to "android.permission.health.READ_OXYGEN_SATURATION",
        "respiration" to "android.permission.health.READ_RESPIRATORY_RATE",
        "bloodPressure" to "android.permission.health.READ_BLOOD_PRESSURE",
        "temperature" to "android.permission.health.READ_BODY_TEMPERATURE",
        "sleep" to "android.permission.health.READ_SLEEP",
        "distance" to "android.permission.health.READ_DISTANCE",
        "workouts" to "android.permission.health.READ_EXERCISE",
        "workoutRoutes" to "android.permission.health.READ_EXERCISE_ROUTES",
        "floors" to "android.permission.health.READ_FLOORS_CLIMBED",
        "elevation" to "android.permission.health.READ_ELEVATION_GAINED",
        "activeKcal" to "android.permission.health.READ_ACTIVE_CALORIES_BURNED",
        "workoutHr" to "android.permission.health.READ_HEART_RATE",
        "weight" to "android.permission.health.READ_WEIGHT",
        "writeWorkouts" to "android.permission.health.WRITE_EXERCISE",
        "writeNutrition" to "android.permission.health.WRITE_NUTRITION",
        "menstruation" to "android.permission.health.READ_MENSTRUATION",
        "writeMenstruation" to "android.permission.health.WRITE_MENSTRUATION",
        "cervicalMucus" to "android.permission.health.READ_CERVICAL_MUCUS",
        "writeCervicalMucus" to "android.permission.health.WRITE_CERVICAL_MUCUS",
        "steps" to "android.permission.health.READ_STEPS",
    )

    private val segmentTypes = mapOf(
        "weightlifting" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_WEIGHTLIFTING,
        "unknown" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_UNKNOWN,
        "deadlift" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_DEADLIFT,
        "hipThrust" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_HIP_THRUST,
        "legPress" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_LEG_PRESS,
        "legCurl" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_LEG_CURL,
        "legExtension" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_LEG_EXTENSION,
        "legRaise" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_LEG_RAISE,
        "lunge" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_LUNGE,
        "burpee" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_BURPEE,
        "squat" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_SQUAT,
        "benchPress" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_BENCH_PRESS,
        "latPullDown" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_LAT_PULL_DOWN,
        "pullUp" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_PULL_UP,
        "singleArmTricepsExtension" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_SINGLE_ARM_TRICEPS_EXTENSION,
        "doubleArmTricepsExtension" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_DOUBLE_ARM_TRICEPS_EXTENSION,
        "dumbbellLateralRaise" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_DUMBBELL_LATERAL_RAISE,
        "lateralRaise" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_LATERAL_RAISE,
        "dumbbellFrontRaise" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_DUMBBELL_FRONT_RAISE,
        "frontRaise" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_FRONT_RAISE,
        "armCurl" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_ARM_CURL,
        "barbellShoulderPress" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_BARBELL_SHOULDER_PRESS,
        "shoulderPress" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_SHOULDER_PRESS,
        "dumbbellRow" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_DUMBBELL_ROW,
        "plank" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_PLANK,
        "crunch" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_CRUNCH,
        "sitUp" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_SIT_UP,
        "kettlebellSwing" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_KETTLEBELL_SWING,
        "backExtension" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_BACK_EXTENSION,
        "mountainClimber" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_MOUNTAIN_CLIMBER,
        "jumpingJack" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_JUMPING_JACK,
        "jumpRope" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_JUMP_ROPE,
        "ballSlam" to ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_BALL_SLAM,
    )

    private val importKinds = listOf(
        ExerciseSessionType.EXERCISE_SESSION_TYPE_RUNNING to "outdoor-run",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_RUNNING_TREADMILL to "running",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_WALKING to "outdoor-walk",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_HIKING to "outdoor-hike",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_BIKING to "outdoor-cycling",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_BIKING_STATIONARY to "cycling",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_ROWING to "rowing",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_ROWING_MACHINE to "rowing",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_ELLIPTICAL to "elliptical",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_STAIR_CLIMBING to "stair-climber",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_STAIR_CLIMBING_MACHINE to "stair-climber",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_SWIMMING_POOL to "swim",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_SWIMMING_OPEN_WATER to "swim",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_ROCK_CLIMBING to "climbing",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_SOCCER to "football",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_BASKETBALL to "basketball",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_VOLLEYBALL to "volleyball",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_TENNIS to "tennis",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_RACQUETBALL to "padel",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_BADMINTON to "badminton",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_SQUASH to "squash",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_TABLE_TENNIS to "table-tennis",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_HANDBALL to "handball",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_RUGBY to "rugby",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_BOXING to "boxing",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_MARTIAL_ARTS to "martial-arts",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_SKIING to "skiing",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_SURFING to "surfing",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_DANCING to "dance",
        ExerciseSessionType.EXERCISE_SESSION_TYPE_GOLF to "golf",
    )

    private val strengthTypes = setOf(
        ExerciseSessionType.EXERCISE_SESSION_TYPE_STRENGTH_TRAINING,
        ExerciseSessionType.EXERCISE_SESSION_TYPE_WEIGHTLIFTING,
        ExerciseSessionType.EXERCISE_SESSION_TYPE_CALISTHENICS,
    )

    private val ropeTitle = Regex("jump.?rope|rope.?(jump|skip)|skipping|comba", RegexOption.IGNORE_CASE)

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun importKind(record: ExerciseSessionRecord): Int {
        val known = importKinds.indexOfFirst { it.first == record.exerciseType }
        if (known >= 0) return known
        val rope = record.segments.any { it.segmentType == ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_JUMP_ROPE } ||
            ropeTitle.containsMatchIn(record.title ?: "")
        return when {
            rope -> importKinds.size
            record.exerciseType in strengthTypes -> importKinds.size + 2
            record.exerciseType == ExerciseSessionType.EXERCISE_SESSION_TYPE_OTHER_WORKOUT -> importKinds.size + 1
            else -> -1
        }
    }

    private val sessionTypes = mapOf(
        "strength" to ExerciseSessionType.EXERCISE_SESSION_TYPE_STRENGTH_TRAINING,
        "running" to ExerciseSessionType.EXERCISE_SESSION_TYPE_RUNNING,
        "treadmill" to ExerciseSessionType.EXERCISE_SESSION_TYPE_RUNNING_TREADMILL,
        "walking" to ExerciseSessionType.EXERCISE_SESSION_TYPE_WALKING,
        "biking" to ExerciseSessionType.EXERCISE_SESSION_TYPE_BIKING,
        "stationaryBike" to ExerciseSessionType.EXERCISE_SESSION_TYPE_BIKING_STATIONARY,
        "rowing" to ExerciseSessionType.EXERCISE_SESSION_TYPE_ROWING_MACHINE,
        "elliptical" to ExerciseSessionType.EXERCISE_SESSION_TYPE_ELLIPTICAL,
        "stairs" to ExerciseSessionType.EXERCISE_SESSION_TYPE_STAIR_CLIMBING_MACHINE,
        "swimming" to ExerciseSessionType.EXERCISE_SESSION_TYPE_SWIMMING_POOL,
        "hiit" to ExerciseSessionType.EXERCISE_SESSION_TYPE_HIGH_INTENSITY_INTERVAL_TRAINING,
        "calisthenics" to ExerciseSessionType.EXERCISE_SESSION_TYPE_CALISTHENICS,
        "yoga" to ExerciseSessionType.EXERCISE_SESSION_TYPE_YOGA,
        "stretching" to ExerciseSessionType.EXERCISE_SESSION_TYPE_STRETCHING,
        "football" to ExerciseSessionType.EXERCISE_SESSION_TYPE_SOCCER,
        "basketball" to ExerciseSessionType.EXERCISE_SESSION_TYPE_BASKETBALL,
        "volleyball" to ExerciseSessionType.EXERCISE_SESSION_TYPE_VOLLEYBALL,
        "tennis" to ExerciseSessionType.EXERCISE_SESSION_TYPE_TENNIS,
        "padel" to ExerciseSessionType.EXERCISE_SESSION_TYPE_RACQUETBALL,
        "badminton" to ExerciseSessionType.EXERCISE_SESSION_TYPE_BADMINTON,
        "squash" to ExerciseSessionType.EXERCISE_SESSION_TYPE_SQUASH,
        "table-tennis" to ExerciseSessionType.EXERCISE_SESSION_TYPE_TABLE_TENNIS,
        "handball" to ExerciseSessionType.EXERCISE_SESSION_TYPE_HANDBALL,
        "rugby" to ExerciseSessionType.EXERCISE_SESSION_TYPE_RUGBY,
        "boxing" to ExerciseSessionType.EXERCISE_SESSION_TYPE_BOXING,
        "martial-arts" to ExerciseSessionType.EXERCISE_SESSION_TYPE_MARTIAL_ARTS,
        "climbing" to ExerciseSessionType.EXERCISE_SESSION_TYPE_ROCK_CLIMBING,
        "skiing" to ExerciseSessionType.EXERCISE_SESSION_TYPE_SKIING,
        "surfing" to ExerciseSessionType.EXERCISE_SESSION_TYPE_SURFING,
        "dance" to ExerciseSessionType.EXERCISE_SESSION_TYPE_DANCING,
        "golf" to ExerciseSessionType.EXERCISE_SESSION_TYPE_GOLF,
    )

    fun attach(activity: Activity, channel: MethodChannel) {
        this.channel = channel
        channel.setMethodCallHandler { call, result ->
            if (call.method == "takeUsage") {
                result.success(takeUsage(activity.intent))
                return@setMethodCallHandler
            }
            if (!supported) {
                result.success(if (call.method == "status") "unsupported" else null)
                return@setMethodCallHandler
            }
            when (call.method) {
                "status" -> result.success(status(activity))
                "request" -> request(activity, result)
                "stepsBackground" -> stepsBackground(activity, call.argument<Boolean>("ask") ?: false, result)
                "openSettings" -> result.success(openSettings(activity))
                "readSteps" -> readSteps(activity, call.argument<List<List<Number>>>("ranges").orEmpty(), result)
                "metricsGranted" -> result.success(metricsGranted(activity))
                "requestMetrics" -> requestMetrics(activity, call.argument<List<String>>("metrics").orEmpty(), result)
                "readMetric" -> readMetric(
                    activity,
                    call.argument<String>("metric").orEmpty(),
                    call.argument<Number>("from")?.toLong() ?: 0L,
                    call.argument<Number>("to")?.toLong() ?: 0L,
                    result,
                )
                "readPeriods" -> readPeriods(
                    activity,
                    call.argument<Number>("from")?.toLong() ?: 0L,
                    call.argument<Number>("to")?.toLong() ?: 0L,
                    result,
                )
                "readPeriodDetails" -> readPeriodDetails(
                    activity,
                    call.argument<Number>("from")?.toLong() ?: 0L,
                    call.argument<Number>("to")?.toLong() ?: 0L,
                    result,
                )
                "writePeriod" -> writePeriod(
                    activity,
                    call.argument<String>("id").orEmpty(),
                    call.argument<Number>("start")?.toLong() ?: 0L,
                    call.argument<Number>("end")?.toLong() ?: 0L,
                    result,
                )
                "writePeriodDetail" -> writePeriodDetail(
                    activity,
                    call.argument<String>("id").orEmpty(),
                    call.argument<Number>("date")?.toLong() ?: 0L,
                    call.argument<String>("kind").orEmpty(),
                    call.argument<String>("value").orEmpty(),
                    result,
                )
                "writeWorkout" -> writeWorkout(
                    activity,
                    call.argument<String>("id").orEmpty(),
                    call.argument<Number>("start")?.toLong() ?: 0L,
                    call.argument<Number>("end")?.toLong() ?: 0L,
                    call.argument<String>("type").orEmpty(),
                    call.argument<String>("title").orEmpty(),
                    call.argument<String>("notes").orEmpty(),
                    call.argument<Boolean>("manual") ?: false,
                    call.argument<List<Map<String, Any?>>>("segments").orEmpty(),
                    result,
                )
                "workoutRoute" -> workoutRoute(
                    activity,
                    call.argument<Number>("start")?.toLong() ?: 0L,
                    call.argument<Number>("end")?.toLong() ?: 0L,
                    call.argument<Boolean>("ask") ?: false,
                    result,
                )
                "deleteWorkout" -> deleteWorkout(activity, call.argument<String>("id").orEmpty(), result)
                "writeFoods" -> writeFoods(activity, call.argument<List<Map<String, Any?>>>("foods").orEmpty(), result)
                "deleteFoods" -> deleteFoods(activity, call.argument<List<String>>("ids").orEmpty(), result)
                else -> result.notImplemented()
            }
        }
    }

    fun onPermissionResult(requestCode: Int, results: IntArray): Boolean {
        if (requestCode != REQUEST_CODE) return false
        val result = pending ?: return true
        pending = null
        result.success(results.isNotEmpty() && results.all { it == PackageManager.PERMISSION_GRANTED })
        return true
    }

    fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != ROUTE_REQUEST) return false
        val result = pendingRoute ?: return true
        pendingRoute = null
        if (!supported || resultCode != Activity.RESULT_OK || data == null) {
            result.success(null)
            return true
        }
        val route = if (Build.VERSION.SDK_INT >= 33) {
            data.getParcelableExtra(HealthConnectManager.EXTRA_EXERCISE_ROUTE, ExerciseRoute::class.java)
        } else {
            null
        }
        result.success(route?.let { routeRows(it) })
        return true
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun routeRows(route: ExerciseRoute): List<List<Double>> = route.routeLocations.map {
        listOf(it.time.toEpochMilli().toDouble(), it.latitude, it.longitude, it.altitude?.inMeters ?: Double.NaN)
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun workoutRoute(activity: Activity, start: Long, end: Long, ask: Boolean, result: MethodChannel.Result) {
        val manager = activity.getSystemService(HealthConnectManager::class.java)
        if (manager == null || end <= start ||
            activity.checkSelfPermission(metrics.getValue("workouts")) != PackageManager.PERMISSION_GRANTED
        ) {
            return result.success(null)
        }
        val request = ReadRecordsRequestUsingFilters.Builder(ExerciseSessionRecord::class.java)
            .setTimeRangeFilter(
                TimeInstantRangeFilter.Builder()
                    .setStartTime(Instant.ofEpochMilli(start - 60_000))
                    .setEndTime(Instant.ofEpochMilli(end + 60_000))
                    .build(),
            )
            .setPageSize(50)
            .build()
        try {
            manager.readRecords(
                request,
                activity.mainExecutor,
                object : OutcomeReceiver<ReadRecordsResponse<ExerciseSessionRecord>, HealthConnectException> {
                    override fun onResult(response: ReadRecordsResponse<ExerciseSessionRecord>) {
                        val record = response.records
                            .filter { it.hasRoute() && it.metadata.dataOrigin.packageName != activity.packageName }
                            .maxByOrNull { minOf(end, it.endTime.toEpochMilli()) - maxOf(start, it.startTime.toEpochMilli()) }
                            ?: return result.success(null)
                        record.route?.let { return result.success(routeRows(it)) }
                        if (ask) askRoute(activity, record.metadata.id, result) else result.success(null)
                    }

                    override fun onError(error: HealthConnectException) = result.success(null)
                },
            )
        } catch (e: Exception) {
            result.success(null)
        }
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    @Suppress("DEPRECATION")
    private fun askRoute(activity: Activity, id: String, result: MethodChannel.Result) {
        pendingRoute?.success(null)
        pendingRoute = result
        try {
            activity.startActivityForResult(
                Intent(HealthConnectManager.ACTION_REQUEST_EXERCISE_ROUTE)
                    .putExtra(HealthConnectManager.EXTRA_SESSION_ID, id),
                ROUTE_REQUEST,
            )
        } catch (e: Exception) {
            pendingRoute = null
            result.success(null)
        }
    }

    fun takeUsage(intent: Intent?): Boolean {
        if (intent?.action != Intent.ACTION_VIEW_PERMISSION_USAGE) return false
        intent.action = Intent.ACTION_MAIN
        return true
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun status(activity: Activity): String = when {
        activity.getSystemService(HealthConnectManager::class.java) == null -> "unsupported"
        activity.checkSelfPermission(HealthPermissions.READ_STEPS) == PackageManager.PERMISSION_GRANTED -> "granted"
        else -> "denied"
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun request(activity: Activity, result: MethodChannel.Result) {
        if (status(activity) == "granted") return result.success(true)
        pending?.success(false)
        pending = result
        activity.requestPermissions(arrayOf(HealthPermissions.READ_STEPS), REQUEST_CODE)
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun stepsBackground(activity: Activity, ask: Boolean, result: MethodChannel.Result) {
        val exists = runCatching { activity.packageManager.getPermissionInfo(STEPS_BACKGROUND, 0) }.isSuccess
        if (!exists || status(activity) != "granted") return result.success(null)
        if (stepsInBackground(activity)) return result.success(true)
        if (!ask) return result.success(false)
        pending?.success(false)
        pending = result
        activity.requestPermissions(arrayOf(STEPS_BACKGROUND), REQUEST_CODE)
    }

    private fun metricsGranted(activity: Activity): List<String> =
        metrics.filterValues { activity.checkSelfPermission(it) == PackageManager.PERMISSION_GRANTED }.keys.toList()

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun requestMetrics(activity: Activity, keys: List<String>, result: MethodChannel.Result) {
        if (activity.getSystemService(HealthConnectManager::class.java) == null) return result.success(false)
        val wanted = keys.mapNotNull { metrics[it] }
            .filter { activity.checkSelfPermission(it) != PackageManager.PERMISSION_GRANTED }
        if (wanted.isEmpty()) return result.success(keys.all { it in metrics })
        pending?.success(false)
        pending = result
        activity.requestPermissions(wanted.toTypedArray(), REQUEST_CODE)
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun canWrite(activity: Activity, key: String = "writeWorkouts"): HealthConnectManager? {
        val manager = activity.getSystemService(HealthConnectManager::class.java) ?: return null
        val granted = activity.checkSelfPermission(metrics.getValue(key)) == PackageManager.PERMISSION_GRANTED
        return if (granted) manager else null
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun readPeriods(activity: Activity, from: Long, to: Long, result: MethodChannel.Result) {
        val manager = activity.getSystemService(HealthConnectManager::class.java)
        if (manager == null || to <= from ||
            activity.checkSelfPermission(metrics.getValue("menstruation")) != PackageManager.PERMISSION_GRANTED
        ) return result.success(null)
        val filter = TimeInstantRangeFilter.Builder()
            .setStartTime(Instant.ofEpochMilli(from))
            .setEndTime(Instant.ofEpochMilli(to))
            .build()
        val rows = mutableListOf<Map<String, Any>>()
        fun page(token: Long?) {
            val builder = ReadRecordsRequestUsingFilters.Builder(MenstruationPeriodRecord::class.java)
                .setTimeRangeFilter(filter)
                .setPageSize(1000)
            if (token != null) builder.setPageToken(token)
            try {
                manager.readRecords(
                    builder.build(),
                    activity.mainExecutor,
                    object : OutcomeReceiver<ReadRecordsResponse<MenstruationPeriodRecord>, HealthConnectException> {
                        override fun onResult(response: ReadRecordsResponse<MenstruationPeriodRecord>) {
                            response.records
                                .filter { it.metadata.dataOrigin.packageName != activity.packageName }
                                .forEach { record ->
                                    rows.add(
                                        mapOf(
                                            "id" to record.metadata.id,
                                            "start" to record.startTime.toEpochMilli(),
                                            "end" to record.endTime.toEpochMilli(),
                                        ),
                                    )
                                }
                            val next = response.nextPageToken
                            if (next != -1L && rows.size < MAX_ROWS) page(next) else result.success(rows)
                        }

                        override fun onError(error: HealthConnectException) {
                            result.success(if (rows.isEmpty()) null else rows)
                        }
                    },
                )
            } catch (e: Exception) {
                result.success(if (rows.isEmpty()) null else rows)
            }
        }
        page(null)
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun readPeriodDetails(activity: Activity, from: Long, to: Long, result: MethodChannel.Result) {
        val manager = activity.getSystemService(HealthConnectManager::class.java)
        if (manager == null || to <= from) return result.success(null)
        val canReadFlow = activity.checkSelfPermission(metrics.getValue("menstruation")) == PackageManager.PERMISSION_GRANTED
        val canReadMucus = activity.checkSelfPermission(metrics.getValue("cervicalMucus")) == PackageManager.PERMISSION_GRANTED
        if (!canReadFlow && !canReadMucus) return result.success(emptyList<Map<String, Any>>())
        val filter = TimeInstantRangeFilter.Builder()
            .setStartTime(Instant.ofEpochMilli(from))
            .setEndTime(Instant.ofEpochMilli(to))
            .build()
        val rows = mutableListOf<Map<String, Any>>()

        fun readMucus() {
            if (!canReadMucus) return result.success(rows)
            fun page(token: Long?) {
                val builder = ReadRecordsRequestUsingFilters.Builder(CervicalMucusRecord::class.java)
                    .setTimeRangeFilter(filter)
                    .setPageSize(1000)
                if (token != null) builder.setPageToken(token)
                try {
                    manager.readRecords(
                        builder.build(),
                        activity.mainExecutor,
                        object : OutcomeReceiver<ReadRecordsResponse<CervicalMucusRecord>, HealthConnectException> {
                            override fun onResult(response: ReadRecordsResponse<CervicalMucusRecord>) {
                                response.records
                                    .filter { it.metadata.dataOrigin.packageName != activity.packageName }
                                    .forEach { record ->
                                        val appearance = when (record.appearance) {
                                            CervicalMucusRecord.CervicalMucusAppearance.APPEARANCE_DRY -> "dry"
                                            CervicalMucusRecord.CervicalMucusAppearance.APPEARANCE_STICKY -> "sticky"
                                            CervicalMucusRecord.CervicalMucusAppearance.APPEARANCE_CREAMY -> "creamy"
                                            CervicalMucusRecord.CervicalMucusAppearance.APPEARANCE_WATERY -> "watery"
                                            CervicalMucusRecord.CervicalMucusAppearance.APPEARANCE_EGG_WHITE -> "eggWhite"
                                            else -> "unknown"
                                        }
                                        if (appearance != "unknown") {
                                            rows.add(
                                                mapOf(
                                                    "id" to record.metadata.id,
                                                    "date" to record.time.toEpochMilli(),
                                                    "kind" to "cervicalMucus",
                                                    "value" to appearance,
                                                ),
                                            )
                                        }
                                    }
                                val next = response.nextPageToken
                                if (next != -1L && rows.size < MAX_ROWS) page(next) else result.success(rows)
                            }

                            override fun onError(error: HealthConnectException) {
                                result.success(if (rows.isEmpty()) null else rows)
                            }
                        },
                    )
                } catch (e: Exception) {
                    result.success(if (rows.isEmpty()) null else rows)
                }
            }
            page(null)
        }

        fun readFlow() {
            if (!canReadFlow) return readMucus()
            fun page(token: Long?) {
                val builder = ReadRecordsRequestUsingFilters.Builder(MenstruationFlowRecord::class.java)
                    .setTimeRangeFilter(filter)
                    .setPageSize(1000)
                if (token != null) builder.setPageToken(token)
                try {
                    manager.readRecords(
                        builder.build(),
                        activity.mainExecutor,
                        object : OutcomeReceiver<ReadRecordsResponse<MenstruationFlowRecord>, HealthConnectException> {
                            override fun onResult(response: ReadRecordsResponse<MenstruationFlowRecord>) {
                                response.records
                                    .filter { it.metadata.dataOrigin.packageName != activity.packageName }
                                    .forEach { record ->
                                        val flow = when (record.flow) {
                                            MenstruationFlowRecord.MenstruationFlowType.FLOW_LIGHT -> "light"
                                            MenstruationFlowRecord.MenstruationFlowType.FLOW_MEDIUM -> "medium"
                                            MenstruationFlowRecord.MenstruationFlowType.FLOW_HEAVY -> "heavy"
                                            else -> "unknown"
                                        }
                                        if (flow != "unknown") {
                                            rows.add(
                                                mapOf(
                                                    "id" to record.metadata.id,
                                                    "date" to record.time.toEpochMilli(),
                                                    "kind" to "flow",
                                                    "value" to flow,
                                                ),
                                            )
                                        }
                                    }
                                val next = response.nextPageToken
                                if (next != -1L && rows.size < MAX_ROWS) page(next) else readMucus()
                            }

                            override fun onError(error: HealthConnectException) = readMucus()
                        },
                    )
                } catch (e: Exception) {
                    readMucus()
                }
            }
            page(null)
        }

        readFlow()
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun writePeriod(activity: Activity, id: String, start: Long, end: Long, result: MethodChannel.Result) {
        val manager = activity.getSystemService(HealthConnectManager::class.java)
        if (manager == null || id.isEmpty() || end <= start ||
            activity.checkSelfPermission(metrics.getValue("writeMenstruation")) != PackageManager.PERMISSION_GRANTED
        ) return result.success(false)
        try {
            val metadata = Metadata.Builder()
                .setClientRecordId(id)
                .setClientRecordVersion(System.currentTimeMillis())
                .setRecordingMethod(Metadata.RECORDING_METHOD_MANUAL_ENTRY)
                .build()
            val startInstant = Instant.ofEpochMilli(start)
            val endInstant = Instant.ofEpochMilli(end)
            val zone = ZoneId.systemDefault()
            val record = MenstruationPeriodRecord.Builder(metadata, startInstant, endInstant)
                .setStartZoneOffset(zone.rules.getOffset(startInstant))
                .setEndZoneOffset(zone.rules.getOffset(endInstant))
                .build()
            manager.insertRecords(
                listOf(record),
                activity.mainExecutor,
                object : OutcomeReceiver<InsertRecordsResponse, HealthConnectException> {
                    override fun onResult(response: InsertRecordsResponse) = result.success(true)

                    override fun onError(error: HealthConnectException) = result.success(false)
                },
            )
        } catch (e: Exception) {
            result.success(false)
        }
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun writePeriodDetail(
        activity: Activity,
        id: String,
        date: Long,
        kind: String,
        value: String,
        result: MethodChannel.Result,
    ) {
        val manager = activity.getSystemService(HealthConnectManager::class.java)
        val permission = when (kind) {
            "flow" -> metrics.getValue("writeMenstruation")
            "cervicalMucus" -> metrics.getValue("writeCervicalMucus")
            else -> return result.success(false)
        }
        if (manager == null || id.isEmpty() ||
            activity.checkSelfPermission(permission) != PackageManager.PERMISSION_GRANTED
        ) return result.success(false)
        try {
            val metadata = Metadata.Builder()
                .setClientRecordId(id)
                .setClientRecordVersion(System.currentTimeMillis())
                .setRecordingMethod(Metadata.RECORDING_METHOD_MANUAL_ENTRY)
                .build()
            val instant = Instant.ofEpochMilli(date)
            val record: Record = when (kind) {
                "flow" -> {
                    val flow = when (value) {
                        "light" -> MenstruationFlowRecord.MenstruationFlowType.FLOW_LIGHT
                        "medium" -> MenstruationFlowRecord.MenstruationFlowType.FLOW_MEDIUM
                        "heavy" -> MenstruationFlowRecord.MenstruationFlowType.FLOW_HEAVY
                        else -> return result.success(false)
                    }
                    MenstruationFlowRecord.Builder(metadata, instant, flow).build()
                }
                else -> {
                    val appearance = when (value) {
                        "dry" -> CervicalMucusRecord.CervicalMucusAppearance.APPEARANCE_DRY
                        "sticky" -> CervicalMucusRecord.CervicalMucusAppearance.APPEARANCE_STICKY
                        "creamy" -> CervicalMucusRecord.CervicalMucusAppearance.APPEARANCE_CREAMY
                        "watery" -> CervicalMucusRecord.CervicalMucusAppearance.APPEARANCE_WATERY
                        "eggWhite" -> CervicalMucusRecord.CervicalMucusAppearance.APPEARANCE_EGG_WHITE
                        else -> return result.success(false)
                    }
                    CervicalMucusRecord.Builder(
                        metadata,
                        instant,
                        CervicalMucusRecord.CervicalMucusSensation.SENSATION_UNKNOWN,
                        appearance,
                    ).build()
                }
            }
            manager.insertRecords(
                listOf(record),
                activity.mainExecutor,
                object : OutcomeReceiver<InsertRecordsResponse, HealthConnectException> {
                    override fun onResult(response: InsertRecordsResponse) = result.success(true)

                    override fun onError(error: HealthConnectException) = result.success(false)
                },
            )
        } catch (e: Exception) {
            result.success(false)
        }
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun segment(raw: Map<String, Any?>, start: Long, end: Long): ExerciseSegment? {
        val from = (raw["start"] as? Number)?.toLong() ?: return null
        val to = (raw["end"] as? Number)?.toLong() ?: return null
        if (from < start || to > end || to <= from) return null
        val type = segmentTypes[raw["type"] as? String] ?: ExerciseSegmentType.EXERCISE_SEGMENT_TYPE_WEIGHTLIFTING
        val reps = (raw["reps"] as? Number)?.toInt() ?: 0
        return ExerciseSegment.Builder(Instant.ofEpochMilli(from), Instant.ofEpochMilli(to), type).apply {
            if (reps in 1..100_000) setRepetitionsCount(reps)
        }.build()
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun writeWorkout(
        activity: Activity,
        id: String,
        start: Long,
        end: Long,
        type: String,
        title: String,
        notes: String,
        manual: Boolean,
        segments: List<Map<String, Any?>>,
        result: MethodChannel.Result,
    ) {
        val manager = canWrite(activity)
        if (manager == null || id.isEmpty() || end <= start) return result.success(false)
        val parts = segments.mapNotNull { runCatching { segment(it, start, end) }.getOrNull() }
            .sortedBy { it.startTime }
            .fold(mutableListOf<ExerciseSegment>()) { kept, next ->
                if (kept.isEmpty() || !next.startTime.isBefore(kept.last().endTime)) kept.add(next)
                kept
            }
        fun insert(withParts: List<ExerciseSegment>) {
            val record = try {
                val metadata = Metadata.Builder()
                    .setClientRecordId(id)
                    .setClientRecordVersion(System.currentTimeMillis())
                    .setRecordingMethod(
                        if (manual) Metadata.RECORDING_METHOD_MANUAL_ENTRY else Metadata.RECORDING_METHOD_ACTIVELY_RECORDED,
                    )
                    .build()
                ExerciseSessionRecord.Builder(
                    metadata,
                    Instant.ofEpochMilli(start),
                    Instant.ofEpochMilli(end),
                    sessionTypes[type] ?: ExerciseSessionType.EXERCISE_SESSION_TYPE_OTHER_WORKOUT,
                ).apply {
                    if (title.isNotEmpty()) setTitle(title)
                    if (notes.isNotEmpty()) setNotes(notes)
                    if (withParts.isNotEmpty()) setSegments(withParts)
                }.build()
            } catch (e: Exception) {
                if (withParts.isNotEmpty()) return insert(emptyList())
                return result.success(false)
            }
            try {
                manager.insertRecords(
                    listOf(record),
                    activity.mainExecutor,
                    object : OutcomeReceiver<InsertRecordsResponse, HealthConnectException> {
                        override fun onResult(response: InsertRecordsResponse) = result.success(true)

                        override fun onError(error: HealthConnectException) {
                            if (withParts.isNotEmpty()) insert(emptyList()) else result.success(false)
                        }
                    },
                )
            } catch (e: Exception) {
                if (withParts.isNotEmpty()) insert(emptyList()) else result.success(false)
            }
        }
        insert(parts)
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun foodRecord(food: Map<String, Any?>, version: Long): NutritionRecord? {
        val id = food["id"] as? String ?: return null
        val at = (food["at"] as? Number)?.toLong() ?: return null
        fun num(key: String): Double? = (food[key] as? Number)?.toDouble()?.takeIf { it.isFinite() && it > 0 }
        fun grams(key: String, max: Double) = num(key)?.takeIf { it <= max }?.let { Mass.fromGrams(it) }
        fun milligrams(key: String, max: Double) = num(key)?.takeIf { it <= max }?.let { Mass.fromGrams(it / 1000) }
        val metadata = Metadata.Builder()
            .setClientRecordId(id)
            .setClientRecordVersion(version)
            .setRecordingMethod(Metadata.RECORDING_METHOD_MANUAL_ENTRY)
            .build()
        return NutritionRecord.Builder(metadata, Instant.ofEpochMilli(at), Instant.ofEpochMilli(at + 60_000)).apply {
            (food["name"] as? String)?.takeIf { it.isNotBlank() }?.let { setMealName(it.take(100)) }
            setMealType(
                when (food["meal"]) {
                    "breakfast" -> MealType.MEAL_TYPE_BREAKFAST
                    "lunch" -> MealType.MEAL_TYPE_LUNCH
                    "dinner" -> MealType.MEAL_TYPE_DINNER
                    "snacks" -> MealType.MEAL_TYPE_SNACK
                    else -> MealType.MEAL_TYPE_UNKNOWN
                },
            )
            num("kcal")?.takeIf { it <= 100_000 }?.let { setEnergy(Energy.fromCalories(it * 1000)) }
            grams("protein", 100_000.0)?.let { setProtein(it) }
            grams("carbs", 100_000.0)?.let { setTotalCarbohydrate(it) }
            grams("fat", 100_000.0)?.let { setTotalFat(it) }
            grams("fiber", 100_000.0)?.let { setDietaryFiber(it) }
            grams("sugar", 100_000.0)?.let { setSugar(it) }
            grams("sat", 100_000.0)?.let { setSaturatedFat(it) }
            grams("trans", 100_000.0)?.let { setTransFat(it) }
            grams("mono", 100_000.0)?.let { setMonounsaturatedFat(it) }
            grams("poly", 100_000.0)?.let { setPolyunsaturatedFat(it) }
            milligrams("sodium", 100_000_000.0)?.let { setSodium(it) }
            milligrams("chol", 100_000_000.0)?.let { setCholesterol(it) }
            milligrams("iron", 100_000_000.0)?.let { setIron(it) }
            milligrams("potassium", 100_000_000.0)?.let { setPotassium(it) }
        }.build()
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun writeFoods(activity: Activity, foods: List<Map<String, Any?>>, result: MethodChannel.Result) {
        val manager = canWrite(activity, "writeNutrition") ?: return result.success(false)
        val version = System.currentTimeMillis()
        val records = foods.mapNotNull { runCatching { foodRecord(it, version) }.getOrNull() }
        if (records.isEmpty()) return result.success(foods.isEmpty())
        try {
            manager.insertRecords(
                records,
                activity.mainExecutor,
                object : OutcomeReceiver<InsertRecordsResponse, HealthConnectException> {
                    override fun onResult(response: InsertRecordsResponse) = result.success(true)

                    override fun onError(error: HealthConnectException) = result.success(false)
                },
            )
        } catch (e: Exception) {
            result.success(false)
        }
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun deleteFoods(activity: Activity, ids: List<String>, result: MethodChannel.Result) {
        val manager = canWrite(activity, "writeNutrition") ?: return result.success(false)
        if (ids.isEmpty()) return result.success(true)
        try {
            manager.deleteRecords(
                ids.map { RecordIdFilter.fromClientRecordId(NutritionRecord::class.java, it) },
                activity.mainExecutor,
                object : OutcomeReceiver<Void, HealthConnectException> {
                    override fun onResult(response: Void?) = result.success(true)

                    override fun onError(error: HealthConnectException) = result.success(false)
                },
            )
        } catch (e: Exception) {
            result.success(false)
        }
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun deleteWorkout(activity: Activity, id: String, result: MethodChannel.Result) {
        val manager = canWrite(activity)
        if (manager == null || id.isEmpty()) return result.success(false)
        try {
            manager.deleteRecords(
                listOf(RecordIdFilter.fromClientRecordId(ExerciseSessionRecord::class.java, id)),
                activity.mainExecutor,
                object : OutcomeReceiver<Void, HealthConnectException> {
                    override fun onResult(response: Void?) = result.success(true)

                    override fun onError(error: HealthConnectException) = result.success(false)
                },
            )
        } catch (e: Exception) {
            result.success(false)
        }
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun readMetric(activity: Activity, key: String, from: Long, to: Long, result: MethodChannel.Result) {
        val manager = activity.getSystemService(HealthConnectManager::class.java)
        val permission = metrics[key]
        if (manager == null || permission == null || to <= from ||
            activity.checkSelfPermission(permission) != PackageManager.PERMISSION_GRANTED
        ) {
            return result.success(null)
        }
        val reader = Reader(activity, manager, from, to, result)
        when (key) {
            "restingHr" -> reader.daily(RestingHeartRateRecord.BPM_AVG) { it.toDouble() }
            "heartRate" -> reader.daily(HeartRateRecord.BPM_AVG) { it.toDouble() }
            "distance" -> reader.daily(DistanceRecord.DISTANCE_TOTAL) { it.inMeters }
            "floors" -> reader.daily(FloorsClimbedRecord.FLOORS_CLIMBED_TOTAL) { it }
            "elevation" -> reader.daily(ElevationGainedRecord.ELEVATION_GAINED_TOTAL) { it.inMeters }
            "activeKcal" -> reader.daily(ActiveCaloriesBurnedRecord.ACTIVE_CALORIES_TOTAL) { it.inCalories / 1000 }
            "hrv" -> reader.records(HeartRateVariabilityRmssdRecord::class.java) {
                listOf(it.time.toEpochMilli().toDouble(), it.heartRateVariabilityMillis)
            }
            "spo2" -> reader.records(OxygenSaturationRecord::class.java) {
                listOf(it.time.toEpochMilli().toDouble(), it.percentage.value)
            }
            "respiration" -> reader.records(RespiratoryRateRecord::class.java) {
                listOf(it.time.toEpochMilli().toDouble(), it.rate)
            }
            "bloodPressure" -> reader.records(BloodPressureRecord::class.java) {
                listOf(
                    it.time.toEpochMilli().toDouble(),
                    it.systolic.inMillimetersOfMercury,
                    it.diastolic.inMillimetersOfMercury,
                )
            }
            "temperature" -> reader.records(BodyTemperatureRecord::class.java) {
                listOf(it.time.toEpochMilli().toDouble(), it.temperature.inCelsius)
            }
            "workoutHr" -> reader.flat(HeartRateRecord::class.java) { record ->
                record.samples.map { listOf(it.time.toEpochMilli().toDouble(), it.beatsPerMinute.toDouble()) }
            }
            "workouts" -> reader.flat(ExerciseSessionRecord::class.java) { record ->
                val kind = importKind(record)
                if (kind < 0 || record.metadata.dataOrigin.packageName == activity.packageName) {
                    emptyList()
                } else {
                    listOf(
                        listOf(
                            record.startTime.toEpochMilli().toDouble(),
                            record.endTime.toEpochMilli().toDouble(),
                            kind.toDouble(),
                            if (record.hasRoute()) 1.0 else 0.0,
                        ),
                    )
                }
            }
            "weight" -> reader.records(WeightRecord::class.java) {
                listOf(it.time.toEpochMilli().toDouble(), it.weight.inGrams / 1000.0)
            }
            "sleep" -> reader.records(SleepSessionRecord::class.java) {
                val start = it.startTime.toEpochMilli()
                val end = it.endTime.toEpochMilli()
                listOf(end.toDouble(), (end - start) / 60000.0)
            }
            else -> result.success(null)
        }
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private class Reader(
        val activity: Activity,
        val manager: HealthConnectManager,
        val from: Long,
        val to: Long,
        val result: MethodChannel.Result,
    ) {
        fun <T> daily(type: AggregationType<T>, value: (T) -> Double) {
            val zone = ZoneId.systemDefault()
            val filter = LocalTimeRangeFilter.Builder()
                .setStartTime(LocalDateTime.ofInstant(Instant.ofEpochMilli(from), zone))
                .setEndTime(LocalDateTime.ofInstant(Instant.ofEpochMilli(to), zone))
                .build()
            val request = AggregateRecordsRequest.Builder<T>(filter).addAggregationType(type).build()
            try {
                manager.aggregateGroupByPeriod(
                    request,
                    Period.ofDays(1),
                    activity.mainExecutor,
                    object : OutcomeReceiver<List<AggregateRecordsGroupedByPeriodResponse<T>>, HealthConnectException> {
                        override fun onResult(groups: List<AggregateRecordsGroupedByPeriodResponse<T>>) {
                            result.success(
                                groups.mapNotNull { g ->
                                    val v: T = g.get(type) ?: return@mapNotNull null
                                    listOf(g.startTime.atZone(zone).toInstant().toEpochMilli().toDouble(), value(v))
                                },
                            )
                        }

                        override fun onError(error: HealthConnectException) {
                            result.success(null)
                        }
                    },
                )
            } catch (e: Exception) {
                result.success(null)
            }
        }

        fun <T : Record> records(type: Class<T>, row: (T) -> List<Double>) = flat(type) { listOf(row(it)) }

        fun <T : Record> flat(type: Class<T>, rowsOf: (T) -> List<List<Double>>) {
            val filter = TimeInstantRangeFilter.Builder()
                .setStartTime(Instant.ofEpochMilli(from))
                .setEndTime(Instant.ofEpochMilli(to))
                .build()
            val rows = mutableListOf<List<Double>>()
            fun page(token: Long?) {
                val builder = ReadRecordsRequestUsingFilters.Builder(type)
                    .setTimeRangeFilter(filter)
                    .setPageSize(1000)
                if (token != null) builder.setPageToken(token)
                try {
                    manager.readRecords(
                        builder.build(),
                        activity.mainExecutor,
                        object : OutcomeReceiver<ReadRecordsResponse<T>, HealthConnectException> {
                            override fun onResult(response: ReadRecordsResponse<T>) {
                                response.records.forEach { rows.addAll(rowsOf(it)) }
                                val next = response.nextPageToken
                                if (next != -1L && rows.size < MAX_ROWS) page(next) else result.success(rows)
                            }

                            override fun onError(error: HealthConnectException) {
                                result.success(if (rows.isEmpty()) null else rows)
                            }
                        },
                    )
                } catch (e: Exception) {
                    result.success(if (rows.isEmpty()) null else rows)
                }
            }
            page(null)
        }
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun openSettings(activity: Activity): Boolean {
        val tries = listOf(
            Intent(HealthConnectManager.ACTION_MANAGE_HEALTH_PERMISSIONS)
                .putExtra(Intent.EXTRA_PACKAGE_NAME, activity.packageName),
            Intent("android.health.connect.action.HEALTH_HOME_SETTINGS"),
            Intent(android.provider.Settings.ACTION_APPLICATION_DETAILS_SETTINGS)
                .setData(android.net.Uri.fromParts("package", activity.packageName, null)),
        )
        for (intent in tries) {
            try {
                activity.startActivity(intent)
                return true
            } catch (e: Exception) {
            }
        }
        return false
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun readSteps(activity: Activity, ranges: List<List<Number>>, result: MethodChannel.Result) {
        val manager = activity.getSystemService(HealthConnectManager::class.java)
        if (manager == null || ranges.isEmpty() || status(activity) != "granted") return result.success(null)
        val counts = LongArray(ranges.size)
        val left = AtomicInteger(ranges.size)
        val failed = AtomicBoolean(false)
        fun finish() {
            if (left.decrementAndGet() == 0) result.success(if (failed.get()) null else counts.toList())
        }
        ranges.forEachIndexed { i, range ->
            val filter = TimeInstantRangeFilter.Builder()
                .setStartTime(Instant.ofEpochMilli(range[0].toLong()))
                .setEndTime(Instant.ofEpochMilli(range[1].toLong()))
                .build()
            val request = AggregateRecordsRequest.Builder<Long>(filter)
                .addAggregationType(StepsRecord.STEPS_COUNT_TOTAL)
                .build()
            try {
                manager.aggregate(
                    request,
                    activity.mainExecutor,
                    object : OutcomeReceiver<AggregateRecordsResponse<Long>, HealthConnectException> {
                        override fun onResult(response: AggregateRecordsResponse<Long>) {
                            counts[i] = response.get(StepsRecord.STEPS_COUNT_TOTAL) ?: 0L
                            finish()
                        }

                        override fun onError(error: HealthConnectException) {
                            failed.set(true)
                            finish()
                        }
                    },
                )
            } catch (e: Exception) {
                failed.set(true)
                finish()
            }
        }
    }
}
