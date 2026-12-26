package com.gymmane.app

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.widget.RemoteViews

open class TodayWidgetProvider : DayWidgetProvider() {
    protected open val mini = false

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val now = logicalDay(widgetData)
        val saved = widgetData.getString("today_stamp", null)
        val week = widgetData.getString("today_week", null).orEmpty()
        val key = when {
            saved == null || saved == dayStamp(now) -> "today_img"
            widgetData.getString("today_next_stamp", null) == dayStamp(now) -> "today_next_img"
            week.getOrNull(weekdayIndex(now)) == '1' -> "today_plan_img"
            else -> "today_rest_img"
        }
        val plain = when (key) {
            "today_img" -> "today_mini_img"
            "today_next_img" -> "today_plan_img"
            else -> key
        }
        val wanted = if (mini) plain else key
        val shown = if (widgetData.getString(wanted, null) == null) "today_img" else wanted
        appWidgetIds.forEach { widgetId ->
            val views = RemoteViews(context.packageName, R.layout.widget_today).apply {
                bindThemedImage(context, widgetData, shown, R.drawable.preview_today)
                bindCard(widgetData)
            }
            appWidgetManager.updateAppWidget(widgetId, views)
        }
        scheduleNewDay(context)
    }
}

class TodayMiniWidgetProvider : TodayWidgetProvider() {
    override val mini = true
}
