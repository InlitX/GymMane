package com.gymmane.app

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.widget.RemoteViews
import java.util.Calendar

class MonthWidgetProvider : DayWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val now = logicalDay(widgetData)
        val month = dayStamp(now).take(7)
        val current = widgetData.getString("month_stamp", null)
        val next = current != null && current < month && widgetData.getString("month_next_img", null) != null
        val key = if (next) "month_next_img" else "month_img"
        val shown = widgetData.getString(if (next) "month_next_stamp" else "month_stamp", null)
        val geo = widgetData.getString(if (next) "month_next_geo" else "month_geo", null)
            ?.split(',')?.mapNotNull { it.toFloatOrNull() }
        val date = now.get(Calendar.DAY_OF_MONTH)
        val doneToday = !next && widgetData.getString("month_done", null)?.getOrNull(date - 1) == '1'

        fun image(suffix: String, ring: String?): Bitmap? {
            val base = widgetData.getString("$key$suffix", null)?.let { BitmapFactory.decodeFile(it) } ?: return null
            if (doneToday || shown != month || geo == null || geo.size < 8) return base
            val out = base.copy(Bitmap.Config.ARGB_8888, true)
            val w = out.width.toFloat()
            val h = out.height.toFloat()
            val slot = geo[7].toInt() + date - 1
            val x = (geo[0] + geo[1] * (slot % 7)) * w
            val y = (geo[2] + geo[3] * (slot / 7)) * h
            val half = geo[4] * w
            val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
                style = Paint.Style.STROKE
                strokeWidth = geo[6] * w
                color = runCatching { Color.parseColor(ring) }.getOrDefault(Color.WHITE)
            }
            Canvas(out).drawRoundRect(x - half, y - half, x + half, y + half, geo[5] * w, geo[5] * w, paint)
            return out
        }

        val day = image("", widgetData.getString("month_ring", null))
        val night = image("_night", widgetData.getString("month_ring_night", null))
        appWidgetIds.forEach { widgetId ->
            val views = RemoteViews(context.packageName, R.layout.widget_month).apply {
                bindThemedBitmaps(context, day, night, R.drawable.preview_month)
                bindCard(widgetData)
            }
            appWidgetManager.updateAppWidget(widgetId, views)
        }
        scheduleNewDay(context)
    }
}
