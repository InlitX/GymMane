package com.gymmane.app

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.content.res.Configuration
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetPlugin
import org.json.JSONObject
import java.util.Locale
import kotlin.math.abs
import kotlin.math.min
import kotlin.math.roundToInt

const val OPEN_EXTRA = "gymmane_open"

fun nutritionIntent(context: Context, code: Int): PendingIntent = PendingIntent.getActivity(
    context,
    code,
    Intent(context, MainActivity::class.java)
        .putExtra(OPEN_EXTRA, "nutrition")
        .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP),
    PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
)

abstract class VesselWidgetProvider(private val prefix: String, private val preview: Int) : DayWidgetProvider() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action == ACTION_ADD) {
            val result = goAsync()
            add(context) { result.finish() }
            return
        }
        super.onReceive(context, intent)
    }

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences
    ) {
        val state = State(widgetData)
        val shown = widgetData.getInt("${prefix}_shown", -1)
        val now = current(widgetData)
        if (anims[prefix] != null && state.ready) {
            animate(context, appWidgetIds, state, now, now) {}
        } else if (shown in 0 until now && state.ready) {
            animate(context, appWidgetIds, state, shown, now) {}
        } else {
            draw(context, appWidgetManager, appWidgetIds, state, level(state, now), now)
        }
        widgetData.edit().putInt("${prefix}_shown", now).apply()
        scheduleNewDay(context)
    }

    private inner class State(val data: SharedPreferences) {
        val on = data.getString("nutri_on", "0") == "1"
        val goal = data.getString("${prefix}_goal", null)?.toIntOrNull() ?: 0
        val step = data.getString("${prefix}_step", null)?.toIntOrNull() ?: 0
        val mode = data.getString("${prefix}_mode", null) ?: "g"
        val dec = data.getString("nutri_dec", null) ?: "."
        val frames = data.getString("${prefix}_frames", null)
        val count = data.getString("${prefix}_frames_n", null)?.toIntOrNull() ?: 0
        val facts = WidgetCanvas.facts(data)
        val card = data.getString("art_facts", null)
            ?.let { runCatching { JSONObject(it).optJSONObject("food")?.optJSONObject("${prefix}Card") }.getOrNull() }
        val tones = WidgetCanvas.tones(data, false)
        val tonesNight = WidgetCanvas.tones(data, true)
        val drawn = facts != null && tones != null && tonesNight != null
        val ready = on && drawn && card != null && frames != null && count > 0
        private val cache = HashMap<Int, Bitmap?>()

        fun frame(i: Int): Bitmap? = cache.getOrPut(i) { decode("$frames$i.png") }
    }

    private fun decode(path: String?): Bitmap? = path?.let { runCatching { BitmapFactory.decodeFile(it) }.getOrNull() }

    private fun current(data: SharedPreferences): Int {
        val today = dayStamp(logicalDay(data))
        val saved = if (data.getString("nutri_day", null) == today) {
            data.getString("${prefix}_value", null)?.toIntOrNull() ?: 0
        } else {
            0
        }
        val step = data.getString("${prefix}_step", null)?.toIntOrNull() ?: 0
        val kind = if (prefix == "water") "w" else "s"
        var extra = 0
        for (item in data.getString(PENDING, null).orEmpty().split(';')) {
            val p = item.split(',')
            if (p.size != 3 || p[0] != kind) continue
            val ms = p[1].toLongOrNull() ?: continue
            if (dayStamp(logicalDay(data, ms)) != today) continue
            extra += if (kind == "w") p[2].toIntOrNull() ?: 0 else step
        }
        return saved + extra
    }

    private fun level(state: State, value: Int): Float =
        if (state.goal <= 0) 0f else (value.toFloat() / state.goal).coerceIn(0f, 1f)

    private fun label(state: State, value: Int): String = when (state.mode) {
        "L" -> {
            val tenths = (value / 100.0).roundToInt()
            if (tenths % 10 == 0) "${tenths / 10}" else String.format(Locale.ROOT, "%.1f", tenths / 10.0).replace(".", state.dec)
        }
        "oz" -> "${(value / 29.5735).roundToInt()}"
        else -> "$value"
    }

    private fun views(context: Context, state: State, options: Bundle?, level: Float, value: Int, quick: Boolean): RemoteViews {
        val views = RemoteViews(context.packageName, R.layout.widget_art)
        val open = nutritionIntent(context, prefix.hashCode())
        if (!state.drawn) {
            views.bindThemedImage(context, state.data, "${prefix}_base", preview)
            views.bindHits(context, 0f, 0f, emptyList())
        } else {
            val (w, h) = WidgetCanvas.size(context, options)
            var hits = emptyList<Hit>()
            fun image(tones: Tones) = WidgetCanvas.paint(context, w, h, if (quick) LIGHT else 1f) { canvas ->
                val art = art(state, Pen(canvas, w, h, tones, WidgetCanvas.font(context), state.facts!!.rtl), level, value)
                art.draw()
                hits = art.hits
            }
            if (quick) {
                val night = context.resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK == Configuration.UI_MODE_NIGHT_YES
                val shown = image(if (night) state.tonesNight!! else state.tones!!)
                views.bindThemedBitmaps(context, shown, shown, preview)
            } else {
                views.bindThemedBitmaps(context, image(state.tones!!), image(state.tonesNight!!), preview)
            }
            val add = if (state.ready && state.step > 0) {
                PendingIntent.getBroadcast(
                    context,
                    prefix.hashCode() + 1,
                    Intent(context, javaClass).setAction(ACTION_ADD),
                    PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
                )
            } else {
                open
            }
            views.bindHits(context, w, h, hits.map { it.area to add })
        }
        views.setOnClickPendingIntent(R.id.widget_image, open)
        views.setOnClickPendingIntent(R.id.widget_image_night, open)
        views.bindCard(state.data)
        return views
    }

    private fun art(state: State, pen: Pen, level: Float, value: Int): VesselArt {
        val facts = state.facts!!
        val card = state.card
        if (!state.ready || card == null) return VesselArt(pen, facts, null, null)
        val water = prefix == "water"
        val done = state.goal in 1..value
        val share = if (state.goal <= 0) 0f else (value.toFloat() / state.goal).coerceIn(0f, 1f)
        return VesselArt(
            pen,
            facts,
            state.frame((level * state.count).roundToInt().coerceIn(0, state.count)),
            VesselState(
                value = label(state, value),
                goal = card.optString("goal"),
                pill = card.optString("pill"),
                title = card.optString("title"),
                icon = if (water) "drop" else "bolt",
                share = share,
                done = done,
                step = if (state.goal > 0) state.step.toFloat() / state.goal else 0f,
                tone = if (water) pen.tones.water else pen.tones.protein,
                week = facts.trail(prefix).dropLast(1) + if (state.goal <= 0) 0f else value.toFloat() / state.goal,
                adds = state.step > 0
            )
        )
    }

    private fun draw(
        context: Context,
        manager: AppWidgetManager,
        ids: IntArray,
        state: State,
        level: Float,
        value: Int,
        quick: Boolean = false
    ) {
        ids.forEach { manager.updateAppWidget(it, views(context, state, manager.getAppWidgetOptions(it), level, value, quick)) }
    }

    override fun onAppWidgetOptionsChanged(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetId: Int,
        newOptions: Bundle?
    ) {
        val data = HomeWidgetPlugin.getData(context)
        val state = State(data)
        val now = current(data)
        draw(context, appWidgetManager, intArrayOf(appWidgetId), state, level(state, now), now)
    }

    private fun add(context: Context, finish: () -> Unit) {
        val data = HomeWidgetPlugin.getData(context)
        val state = State(data)
        if (!state.ready || state.step <= 0) {
            finish()
            return
        }
        val before = current(data)
        val entry = if (prefix == "water") {
            "w,${System.currentTimeMillis()},${state.step}"
        } else {
            "s,${System.currentTimeMillis()},${data.getString("${prefix}_food", null).orEmpty()}"
        }
        val pending = data.getString(PENDING, null).orEmpty()
        data.edit()
            .putString(PENDING, if (pending.isEmpty()) entry else "$pending;$entry")
            .putInt("${prefix}_shown", before + state.step)
            .commit()
        tick(context)
        val ids = AppWidgetManager.getInstance(context).getAppWidgetIds(ComponentName(context, javaClass))
        animate(context, ids, state, before, before + state.step, finish)
    }

    private fun animate(context: Context, ids: IntArray, state: State, from: Int, to: Int, finish: () -> Unit) {
        val manager = AppWidgetManager.getInstance(context.applicationContext)
        val running = anims[prefix]
        if (running != null) {
            running.retarget(level(state, to), to)
            running.finishes += finish
            running.step = { level, value, last -> paint(context, manager, ids, state, level, value, last) }
            return
        }
        if (abs(level(state, to) - level(state, from)) < 0.0005f && from == to) {
            draw(context, manager, ids, state, level(state, to), to)
            finish()
            return
        }
        val anim = Anim(level(state, from), from, level(state, to), to)
        anim.finishes += finish
        anim.step = { level, value, last -> paint(context, manager, ids, state, level, value, last) }
        anims[prefix] = anim
        fun frame() {
            val done = anim.advance()
            if (!done) {
                main.postDelayed({ frame() }, FRAME_MS)
            } else {
                anims.remove(prefix)
                anim.finishes.forEach { it() }
            }
        }
        frame()
    }

    private fun paint(context: Context, manager: AppWidgetManager, ids: IntArray, state: State, level: Float, value: Int, last: Boolean) {
        draw(context, manager, ids, state, level, value, quick = !last)
    }

    private class Anim(var fromLevel: Float, var fromValue: Int, var toLevel: Float, var toValue: Int) {
        var start = SystemClock.uptimeMillis()
        var level = fromLevel
        var value = fromValue
        val finishes = mutableListOf<() -> Unit>()
        var step: (Float, Int, Boolean) -> Unit = { _, _, _ -> }

        fun retarget(level: Float, value: Int) {
            fromLevel = this.level
            fromValue = this.value
            toLevel = level
            toValue = value
            start = SystemClock.uptimeMillis()
        }

        fun advance(): Boolean {
            val t = ((SystemClock.uptimeMillis() - start).toFloat() / DURATION).coerceIn(0f, 1f)
            val ease = 1 + 2.2f * (t - 1) * (t - 1) * (t - 1) + 1.2f * (t - 1) * (t - 1)
            level = (fromLevel + (toLevel - fromLevel) * ease).coerceIn(0f, 1f)
            value = if (t >= 1f) toValue else fromValue + ((toValue - fromValue) * min(1f, t * 1.6f)).roundToInt()
            step(level, value, t >= 1f)
            return t >= 1f
        }
    }

    @Suppress("DEPRECATION")
    private fun tick(context: Context) {
        runCatching {
            val vibrator = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                (context.getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as VibratorManager).defaultVibrator
            } else {
                context.getSystemService(Context.VIBRATOR_SERVICE) as Vibrator
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                vibrator.vibrate(VibrationEffect.createPredefined(VibrationEffect.EFFECT_TICK))
            } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                vibrator.vibrate(VibrationEffect.createOneShot(12, 80))
            } else {
                vibrator.vibrate(12)
            }
        }
    }

    companion object {
        private const val ACTION_ADD = "com.gymmane.app.NUTRI_ADD"
        private const val PENDING = "nutri_pending"
        private const val DURATION = 720L
        private const val FRAME_MS = 40L
        private const val LIGHT = 0.6f
        private val anims = HashMap<String, Anim>()
        private val main = Handler(Looper.getMainLooper())
    }
}

class WaterWidgetProvider : VesselWidgetProvider("water", R.drawable.preview_water)

class ProteinWidgetProvider : VesselWidgetProvider("protein", R.drawable.preview_protein)
