package com.gymmane.app

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.content.pm.PackageManager
import android.graphics.Color
import android.health.connect.AggregateRecordsRequest
import android.health.connect.AggregateRecordsResponse
import android.health.connect.HealthConnectException
import android.health.connect.HealthConnectManager
import android.health.connect.TimeInstantRangeFilter
import android.health.connect.datatypes.StepsRecord
import android.os.Build
import android.os.Bundle
import android.os.OutcomeReceiver
import android.text.format.DateFormat
import android.widget.RemoteViews
import androidx.annotation.RequiresApi
import es.antonborri.home_widget.HomeWidgetPlugin
import java.text.NumberFormat
import java.text.SimpleDateFormat
import java.time.Instant
import java.util.Calendar
import java.util.Date
import java.util.Locale
import java.util.concurrent.atomic.AtomicBoolean
import java.util.concurrent.atomic.AtomicInteger

const val STEPS_BACKGROUND = "android.permission.health.READ_HEALTH_DATA_IN_BACKGROUND"
private const val STEPS_READ = "android.permission.health.READ_STEPS"

fun stepsInBackground(context: Context) = Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE &&
    context.checkSelfPermission(STEPS_READ) == PackageManager.PERMISSION_GRANTED &&
    context.checkSelfPermission(STEPS_BACKGROUND) == PackageManager.PERMISSION_GRANTED

class StepsWidgetProvider : DayWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        draw(context, appWidgetManager, appWidgetIds, widgetData)
        scheduleNewDay(context)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE &&
            widgetData.getString("steps_on", null) == "1" && stepsInBackground(context)
        ) {
            val hold = goAsync()
            read(context, widgetData) { fresh ->
                if (fresh) draw(context, appWidgetManager, appWidgetIds, widgetData)
                hold?.finish()
            }
        }
    }

    override fun onAppWidgetOptionsChanged(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetId: Int,
        newOptions: Bundle?
    ) {
        draw(context, appWidgetManager, intArrayOf(appWidgetId), HomeWidgetPlugin.getData(context))
    }

    private fun draw(context: Context, manager: AppWidgetManager, ids: IntArray, saved: SharedPreferences) {
        val ready = saved.getString("steps_goal", null) != null
        val shown = if (ready) data(context, saved) else null
        ids.forEach { id ->
            val (w, h) = WidgetCanvas.size(context, manager.getAppWidgetOptions(id))
            fun image(night: Boolean) = shown?.let { data ->
                WidgetCanvas.paint(context, w, h) { StepsArt(it, w, h, data, tones(saved, night), WidgetCanvas.font(context)).draw() }
            }
            val views = RemoteViews(context.packageName, R.layout.widget_art).apply {
                bindThemedBitmaps(context, image(false), image(true), R.drawable.preview_steps)
                bindCard(saved)
                val open = openRoute(context, 7401, "steps")
                setOnClickPendingIntent(R.id.widget_image, open)
                setOnClickPendingIntent(R.id.widget_image_night, open)
            }
            manager.updateAppWidget(id, views)
        }
    }

    private fun tones(saved: SharedPreferences, night: Boolean): StepsColors {
        val all = (saved.getString(if (night) "steps_tones_night" else "steps_tones", null) ?: "").split(',')
            .mapNotNull { runCatching { Color.parseColor(it) }.getOrNull() }
        return if (all.size < 6) {
            StepsColors(Color.WHITE, 0xFF9A9A9A.toInt(), 0xFF666666.toInt(), 0xFF2A2A2A.toInt(), 0xFFD9A184.toInt(), 0xFF8FA377.toInt())
        } else {
            StepsColors(all[0], all[1], all[2], all[3], all[4], all[5])
        }
    }

    private fun data(context: Context, saved: SharedPreferences): StepsData {
        val on = saved.getString("steps_on", null) == "1"
        val today = logicalDay(saved)
        val counts = stepsOnWeek(saved.getString("steps_days", null), today)
        val goal = saved.getString("steps_goal", null)?.toIntOrNull() ?: 0
        val names = saved.getString("steps_names", null)?.split(',') ?: emptyList()
        val locale = Locale.forLanguageTag(saved.getString("steps_locale", null) ?: Locale.getDefault().toLanguageTag())
        val known = on && counts.last() != null
        val now = counts.last() ?: 0
        val at = saved.getString("steps_at", null)?.toLongOrNull() ?: 0L
        val late = known && System.currentTimeMillis() - at > LATE && !stepsInBackground(context)
        return StepsData(
            days = counts.map { it ?: 0 },
            goal = goal,
            known = known,
            count = if (known) NumberFormat.getIntegerInstance(locale).format(now) else "–",
            short = if (known) stepsShort(now, locale) else "–",
            under = saved.getString(if (on) "steps_of" else "steps_off", null).orEmpty(),
            initials = List(7) { i ->
                val day = (today.clone() as Calendar).apply { add(Calendar.DAY_OF_YEAR, i - 6) }
                names.getOrElse(weekdayIndex(day)) { "" }
            },
            rtl = saved.getString("steps_rtl", null) == "1",
            clock = if (late) SimpleDateFormat(if (DateFormat.is24HourFormat(context)) "H:mm" else "h:mm a", locale).format(Date(at)) else ""
        )
    }

    @RequiresApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private fun read(context: Context, saved: SharedPreferences, then: (Boolean) -> Unit) {
        val manager = context.getSystemService(HealthConnectManager::class.java) ?: return then(false)
        val today = logicalDay(saved)
        val days = List(7) { i -> (today.clone() as Calendar).apply { add(Calendar.DAY_OF_YEAR, i - 6) } }
        val counts = LongArray(days.size)
        val left = AtomicInteger(days.size)
        val failed = AtomicBoolean(false)
        fun finish() {
            if (left.decrementAndGet() != 0) return
            if (failed.get()) return then(false)
            val old = stepsOnWeek(saved.getString("steps_days", null), today)
            val value = days.indices.joinToString(",") { i ->
                "${dayStamp(days[i])}=${if (counts[i] > 0) counts[i] else old[i]?.toLong() ?: 0L}"
            }
            saved.edit().putString("steps_days", value).putString("steps_at", "${System.currentTimeMillis()}").commit()
            then(true)
        }
        days.forEachIndexed { i, day ->
            val from = (day.clone() as Calendar).apply {
                set(Calendar.HOUR_OF_DAY, 0)
                set(Calendar.MINUTE, 0)
                set(Calendar.SECOND, 0)
                set(Calendar.MILLISECOND, 0)
            }
            val to = (from.clone() as Calendar).apply { add(Calendar.DAY_OF_YEAR, 1) }
            try {
                manager.aggregate(
                    AggregateRecordsRequest.Builder<Long>(
                        TimeInstantRangeFilter.Builder()
                            .setStartTime(Instant.ofEpochMilli(from.timeInMillis))
                            .setEndTime(Instant.ofEpochMilli(to.timeInMillis))
                            .build(),
                    ).addAggregationType(StepsRecord.STEPS_COUNT_TOTAL).build(),
                    context.mainExecutor,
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

    companion object {
        private const val LATE = 90 * 60_000L
    }
}

fun stepsShort(count: Int, locale: Locale): String {
    if (count < 1000) return NumberFormat.getIntegerInstance(locale).format(count)
    val format = NumberFormat.getNumberInstance(locale).apply {
        maximumFractionDigits = if (count < 10_000) 1 else 0
        roundingMode = java.math.RoundingMode.DOWN
    }
    return "${format.format(count / 1000.0)}k"
}

fun stepsOnWeek(saved: String?, today: Calendar): List<Int?> {
    val counts = saved.orEmpty().split(',').mapNotNull { part ->
        val at = part.indexOf('=')
        if (at < 0) null else part.substring(0, at) to part.substring(at + 1).toIntOrNull()
    }.toMap()
    return List(7) { i -> counts[dayStamp((today.clone() as Calendar).apply { add(Calendar.DAY_OF_YEAR, i - 6) })] }
}
