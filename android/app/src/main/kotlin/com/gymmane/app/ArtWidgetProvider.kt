package com.gymmane.app

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.content.res.Configuration
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.RectF
import android.graphics.Typeface
import android.os.Build
import android.os.Bundle
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetPlugin
import org.json.JSONObject
import kotlin.math.min
import kotlin.math.roundToInt

object WidgetCanvas {
    private var typeface: Typeface? = null

    fun font(context: Context): Typeface {
        typeface?.let { return it }
        val loaded = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            runCatching { context.resources.getFont(R.font.nunito_extrabold) }.getOrNull()
        } else {
            null
        }
        return (loaded ?: Typeface.create(Typeface.DEFAULT, Typeface.BOLD)).also { typeface = it }
    }

    fun size(context: Context, options: Bundle?, usual: Pair<Float, Float> = 155f to 155f): Pair<Float, Float> {
        val upright = context.resources.configuration.orientation != Configuration.ORIENTATION_LANDSCAPE
        fun side(key: String) = options?.getInt(key, 0) ?: 0
        val w = side(if (upright) AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH else AppWidgetManager.OPTION_APPWIDGET_MAX_WIDTH)
        val h = side(if (upright) AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT else AppWidgetManager.OPTION_APPWIDGET_MIN_HEIGHT)
        return (if (w > 0) w.toFloat() else usual.first) to (if (h > 0) h.toFloat() else usual.second)
    }

    fun paint(context: Context, w: Float, h: Float, part: Float = 1f, draw: (Canvas) -> Unit): Bitmap {
        val scale = min(context.resources.displayMetrics.density, 900f / maxOf(w, h)) * part
        val out = Bitmap.createBitmap(
            (w * scale).roundToInt().coerceAtLeast(1),
            (h * scale).roundToInt().coerceAtLeast(1),
            Bitmap.Config.ARGB_8888
        )
        val canvas = Canvas(out)
        canvas.scale(scale, scale)
        draw(canvas)
        return out
    }

    fun facts(saved: SharedPreferences): WidgetFacts? = saved.getString("art_facts", null)?.let { raw ->
        runCatching { WidgetFacts(JSONObject(raw), logicalDay(saved)) }.getOrNull()
    }

    fun tones(saved: SharedPreferences, night: Boolean): Tones? {
        val all = saved.getString(if (night) "art_tones_night" else "art_tones", null).orEmpty().split(',')
            .mapNotNull { runCatching { Color.parseColor(it) }.getOrNull() }
        if (all.size < 19) return null
        return Tones(
            text = all[0], soft = all[1], faint = all[2], off = all[3], accent = all[4], done = all[5],
            ember = all[6], onEmber = all[7], danger = all[8], water = all[9], protein = all[10],
            carbs = all[11], fat = all[12], warn = all[13], heat = all.subList(14, 19)
        )
    }

    fun picture(path: String?): Bitmap? = path?.let { runCatching { BitmapFactory.decodeFile(it) }.getOrNull() }
}

fun RemoteViews.bindHits(context: Context, w: Float, h: Float, hits: List<Pair<RectF, PendingIntent>>) {
    val density = context.resources.displayMetrics.density
    val spots = listOf(R.id.hit_box_a to R.id.hit_a, R.id.hit_box_b to R.id.hit_b)
    spots.forEachIndexed { i, (box, spot) ->
        val hit = hits.getOrNull(i)
        setViewVisibility(box, if (hit == null) View.GONE else View.VISIBLE)
        if (hit == null) return@forEachIndexed
        val (area, action) = hit
        fun px(v: Float) = (v.coerceAtLeast(0f) * density).roundToInt()
        setViewPadding(box, px(area.left), px(area.top), px(w - area.right), px(h - area.bottom))
        setOnClickPendingIntent(spot, action)
    }
}

fun openRoute(context: Context, code: Int, route: String?): PendingIntent = PendingIntent.getActivity(
    context,
    code,
    Intent(context, MainActivity::class.java).apply {
        if (route != null) putExtra(OPEN_EXTRA, route)
        addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP)
    },
    PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
)

abstract class ArtWidgetProvider(private val preview: Int, private val usual: Pair<Float, Float>, private val old: String?) : DayWidgetProvider() {
    protected open val route: String? = null

    protected abstract fun art(context: Context, saved: SharedPreferences, pen: Pen, facts: WidgetFacts, night: Boolean): WidgetArt

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        draw(context, appWidgetManager, appWidgetIds, widgetData)
        scheduleNewDay(context)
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
        val facts = WidgetCanvas.facts(saved)
        val day = WidgetCanvas.tones(saved, false)
        val night = WidgetCanvas.tones(saved, true)
        ids.forEach { id ->
            val views = RemoteViews(context.packageName, R.layout.widget_art)
            if (facts == null || day == null || night == null) {
                views.bindOld(context, saved)
            } else {
                val (w, h) = WidgetCanvas.size(context, manager.getAppWidgetOptions(id), usual)
                var hits = emptyList<Hit>()
                fun image(tones: Tones, dark: Boolean) = WidgetCanvas.paint(context, w, h) { canvas ->
                    val art = art(context, saved, Pen(canvas, w, h, tones, WidgetCanvas.font(context), facts.rtl), facts, dark)
                    art.draw()
                    hits = art.hits
                }
                views.bindThemedBitmaps(context, image(day, false), image(night, true), preview)
                val open = openRoute(context, javaClass.name.hashCode(), route)
                views.setOnClickPendingIntent(R.id.widget_image, open)
                views.setOnClickPendingIntent(R.id.widget_image_night, open)
                views.bindHits(context, w, h, hits.map { it.area to openRoute(context, javaClass.name.hashCode() + 1, it.name) })
            }
            views.bindCard(saved)
            manager.updateAppWidget(id, views)
        }
    }

    private fun RemoteViews.bindOld(context: Context, saved: SharedPreferences) {
        if (old == null) bindThemedBitmaps(context, null, null, preview) else bindThemedImage(context, saved, old, preview)
        bindHits(context, 0f, 0f, emptyList())
    }
}

class StatsWidgetProvider : ArtWidgetProvider(R.drawable.preview_stats, 155f to 155f, "stats_img") {
    override fun art(context: Context, saved: SharedPreferences, pen: Pen, facts: WidgetFacts, night: Boolean) = StreakArt(pen, facts)
}

class WeekWidgetProvider : ArtWidgetProvider(R.drawable.preview_week, 320f to 155f, "week_img") {
    override fun art(context: Context, saved: SharedPreferences, pen: Pen, facts: WidgetFacts, night: Boolean) = WeekArt(pen, facts)
}

class MonthWidgetProvider : ArtWidgetProvider(R.drawable.preview_month, 240f to 240f, "month_img") {
    override fun art(context: Context, saved: SharedPreferences, pen: Pen, facts: WidgetFacts, night: Boolean) = MonthArt(pen, facts)
}

class HeatmapWidgetProvider : ArtWidgetProvider(R.drawable.preview_heatmap, 320f to 155f, "heatmap_img") {
    override fun art(context: Context, saved: SharedPreferences, pen: Pen, facts: WidgetFacts, night: Boolean) = HeatArt(pen, facts)
}

class BodyWidgetProvider : ArtWidgetProvider(R.drawable.preview_body, 320f to 240f, "body_img") {
    override fun art(context: Context, saved: SharedPreferences, pen: Pen, facts: WidgetFacts, night: Boolean): WidgetArt {
        val base = saved.getString("art_body", null)
        val tail = if (night) "_night.png" else ".png"
        val front = WidgetCanvas.picture(base?.let { "${it}front$tail" })
        val back = WidgetCanvas.picture(base?.let { "${it}back$tail" })
        return BodyArt(pen, facts, if (front == null || back == null) null else BodyArtwork(front, back))
    }
}

class MusclesWidgetProvider : ArtWidgetProvider(R.drawable.preview_muscles, 320f to 240f, "muscles_img") {
    override fun art(context: Context, saved: SharedPreferences, pen: Pen, facts: WidgetFacts, night: Boolean) = MusclesArt(pen, facts)
}

class KcalWidgetProvider : ArtWidgetProvider(R.drawable.preview_kcal, 320f to 155f, "kcal_img") {
    override val route = "nutrition"

    override fun art(context: Context, saved: SharedPreferences, pen: Pen, facts: WidgetFacts, night: Boolean) = KcalArt(pen, facts)
}

open class TodayWidgetProvider : ArtWidgetProvider(R.drawable.preview_today, 155f to 155f, "today_img") {
    protected open val mini = false

    override fun art(context: Context, saved: SharedPreferences, pen: Pen, facts: WidgetFacts, night: Boolean) = TodayArt(pen, facts, mini)
}

class TodayMiniWidgetProvider : TodayWidgetProvider() {
    override val mini = true
}

class SessionWidgetProvider : ArtWidgetProvider(R.drawable.preview_session, 320f to 155f, null) {
    override fun art(context: Context, saved: SharedPreferences, pen: Pen, facts: WidgetFacts, night: Boolean) =
        SessionArt(pen, facts) { WidgetCanvas.picture(it) }
}
