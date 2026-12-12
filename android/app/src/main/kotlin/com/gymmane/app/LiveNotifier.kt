package com.gymmane.app

import android.app.AlarmManager
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.res.ColorStateList
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.RectF
import android.graphics.Typeface
import android.graphics.drawable.Icon
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import android.view.View
import android.widget.RemoteViews
import androidx.annotation.RequiresApi
import io.flutter.plugin.common.MethodChannel
import org.json.JSONArray
import org.json.JSONObject
import java.io.ByteArrayOutputStream

class LiveNotifier private constructor(
    val key: String,
    val id: Int,
    val dartChannel: String,
    private val channel: String,
    private val legacyChannel: String?,
    private val prefsName: String,
    private val requestBase: Int,
) {
    var dart: MethodChannel? = null

    val active: Boolean get() = last != null

    private var app: Context? = null
    private var last: Map<*, *>? = null
    private var flashId = -1
    private var flashUntil = 0L
    private var endedRest = 0L
    private var armedRest = 0L
    private val tick = Runnable { repost() }

    fun update(ctx: Context, a: Map<*, *>) {
        app = ctx.applicationContext
        val fid = (a["flashId"] as? Number)?.toInt() ?: -1
        if (fid != flashId) {
            if (a["flash"] != null) flashUntil = System.currentTimeMillis() + FLASH_MS
            flashId = fid
        }
        last = a
        save(ctx, a)
        repost()
    }

    fun onAction(ctx: Context, id: String) {
        app = ctx.applicationContext
        val a = last ?: restore(ctx) ?: return
        last = a
        if (id == REST_END) {
            repost()
            return
        }
        val d = dart
        if (d != null) {
            d.invokeMethod("action", id)
            return
        }
        enqueue(ctx, a, id, System.currentTimeMillis())
        val next = HashMap<Any?, Any?>(a)
        val now = System.currentTimeMillis()
        val restEnd = (a["restEnd"] as? Number)?.toLong() ?: 0L
        val resting = a["resting"] as? Boolean ?: false
        when {
            id == "skip" && resting && restEnd > now -> next["restEnd"] = now
            id == "add" && resting && restEnd > now ->
                next["restEnd"] = minOf(restEnd + 15_000L, now + 600_000L)
            else -> {
                val list = (a[if (resting && restEnd <= now) "afterRest" else "actions"] as? List<*>) ?: emptyList<Any>()
                val label = list.mapNotNull { it as? Map<*, *> }.firstOrNull { it["id"] == id }?.get("label") as? String
                next["flash"] = label?.trim()
                next["flashId"] = flashId + 1
            }
        }
        update(ctx, next)
    }

    fun takePending(ctx: Context): Map<String, Any>? {
        val p = prefs(ctx)
        val raw = p.getString("pending", null) ?: return null
        p.edit().remove("pending").apply()
        return runCatching {
            val o = JSONObject(raw)
            val ids = o.getJSONArray("ids")
            val at = o.optJSONArray("at") ?: JSONArray()
            mapOf(
                "index" to o.getInt("index"),
                "progress" to o.getInt("progress"),
                "session" to o.optString("session"),
                "ids" to (0 until ids.length()).map { ids.getString(it) },
                "at" to (0 until at.length()).map { at.getLong(it) },
            )
        }.getOrNull()
    }

    private fun enqueue(ctx: Context, a: Map<*, *>, id: String, now: Long) {
        val p = prefs(ctx)
        val o = p.getString("pending", null)?.let { runCatching { JSONObject(it) }.getOrNull() } ?: JSONObject()
            .put("index", (a["index"] as? Number)?.toInt() ?: 0)
            .put("progress", (a["progress"] as? Number)?.toInt() ?: 0)
            .put("session", a["session"] as? String ?: "")
            .put("ids", JSONArray())
        val ids = o.optJSONArray("ids") ?: JSONArray().also { o.put("ids", it) }
        val at = o.optJSONArray("at") ?: JSONArray().also { o.put("at", it) }
        if (id == "add" || ids.length() == 0 || ids.optString(ids.length() - 1) != id) {
            ids.put(id)
            at.put(now)
        }
        p.edit().putString("pending", o.toString()).apply()
    }

    private fun prefs(ctx: Context) =
        ctx.applicationContext.getSharedPreferences(prefsName, Context.MODE_PRIVATE)

    private fun save(ctx: Context, a: Map<*, *>) {
        runCatching { prefs(ctx).edit().putString("last", JSONObject(a).toString()).apply() }
    }

    private fun restore(ctx: Context): Map<*, *>? {
        val raw = prefs(ctx).getString("last", null) ?: return null
        return runCatching { unwrap(JSONObject(raw)) as? Map<*, *> }.getOrNull()
    }

    private fun unwrap(v: Any?): Any? = when (v) {
        is JSONObject -> v.keys().asSequence().associateWith { unwrap(v.get(it)) }
        is JSONArray -> (0 until v.length()).map { unwrap(v.get(it)) }
        JSONObject.NULL -> null
        else -> v
    }

    private fun armRestEnd(ctx: Context, at: Long) {
        if (at == armedRest) return
        armedRest = at
        val am = ctx.getSystemService(AlarmManager::class.java) ?: return
        val pi = PendingIntent.getBroadcast(
            ctx,
            requestBase,
            intent(ctx, REST_END),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
        if (at <= 0L) {
            am.cancel(pi)
            return
        }
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S && !am.canScheduleExactAlarms()) {
                am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, pi)
            } else {
                am.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, pi)
            }
        } catch (_: SecurityException) {
            am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, pi)
        }
    }

    private fun repost() {
        main.removeCallbacks(tick)
        val ctx = app ?: return
        val a = last ?: return
        val nm = ctx.getSystemService(NotificationManager::class.java) ?: return
        val now = System.currentTimeMillis()

        val name = a["title"] as? String ?: "GymMane"
        val detail = a["detail"] as? String ?: ""
        val restLabel = a["restLabel"] as? String ?: ""
        val next = a["next"] as? String
        val paused = a["paused"] as? Boolean ?: false
        val restEnd = (a["restEnd"] as? Number)?.toLong() ?: 0L
        val restOver = (a["resting"] as? Boolean ?: false) && restEnd <= now
        val resting = (a["resting"] as? Boolean ?: false) && !restOver
        val startedAt = (a["startedAt"] as? Number)?.toLong() ?: 0L
        val index = (a["index"] as? Number)?.toInt() ?: 0
        val total = (a["total"] as? Number)?.toInt() ?: 0
        val segments = (a["segments"] as? List<*>)?.mapNotNull { (it as? Number)?.toInt() } ?: emptyList()
        val done = (a["done"] as? List<*>)?.map { it == true } ?: emptyList()
        val progress = (a["progress"] as? Number)?.toInt() ?: 0
        val chip = a["chip"] as? String
        if (restOver && endedRest != restEnd) {
            endedRest = restEnd
            dart?.invokeMethod("action", "restEnd")
        }
        val flash = if (now < flashUntil) a["flash"] as? String else null
        val actions = (a[if (restOver) "afterRest" else "actions"] as? List<*>)?.mapNotNull { it as? Map<*, *> } ?: emptyList()
        val accent = ctx.getColor(if (paused) R.color.live_pause else R.color.live_accent)
        val green = ctx.getColor(R.color.live_done)
        val left = if (resting) ((restEnd - now + 999) / 1000).coerceAtLeast(0) else 0L
        val frozen = (a["elapsed"] as? Number)?.toLong() ?: 0L

        val open = PendingIntent.getActivity(
            ctx,
            0,
            Intent(ctx, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP),
            PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
        val b = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            ensureChannel(nm, a)
            Notification.Builder(ctx, channel)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(ctx).setPriority(Notification.PRIORITY_LOW)
        }
        b.setSmallIcon(R.drawable.ic_stat_gymmane)
            .setSubText(if (total > 0) "${index + 1}/$total" else null)
            .setColor(accent)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setCategory(Notification.CATEGORY_WORKOUT)
            .setVisibility(Notification.VISIBILITY_PUBLIC)
            .setContentIntent(open)

        for ((i, act) in actions.withIndex()) {
            val id = act["id"] as? String ?: continue
            val label = act["label"] as? String ?: continue
            val pi = PendingIntent.getBroadcast(
                ctx,
                requestBase + 1 + i,
                intent(ctx, id),
                PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
            )
            b.addAction(Notification.Action.Builder(Icon.createWithResource(ctx, R.drawable.ic_stat_gymmane), label, pi).build())
        }

        if (Build.VERSION.SDK_INT >= 36) {
            val countdown = resting && !paused
            val elapsed = if (paused || startedAt <= 0) frozen else ((now - startedAt) / 1000).coerceAtLeast(0)
            b.setContentTitle(name)
            b.setContentText(if (countdown && restLabel.isNotEmpty()) "$restLabel · $detail" else detail)
            b.setShowWhen(false)
            val (fill, ink) = when {
                flash != null -> R.color.live_done to R.color.live_on_done
                paused -> R.color.live_pause to R.color.live_on_pause
                countdown -> R.color.live_accent to R.color.live_on_accent
                else -> R.color.live_idle to R.color.live_ink
            }
            b.setLargeIcon(badge(ctx, flash ?: clock(if (countdown) left else elapsed), ctx.getColor(fill), ctx.getColor(ink)))
            val style = Notification.ProgressStyle()
                .setStyledByProgress(true)
                .setProgressTrackerIcon(Icon.createWithResource(ctx, R.drawable.ic_live_tracker))
            val segs = segments.withIndex().filter { it.value > 0 }
            if (segs.isNotEmpty()) {
                style.setProgressSegments(segs.map {
                    val finished = done.getOrElse(it.index) { false } && !paused
                    Notification.ProgressStyle.Segment(it.value).setColor(if (finished) green else accent)
                })
                style.setProgress(progress.coerceIn(0, segs.sumOf { it.value }))
            }
            b.setStyle(style)
            b.extras.putBoolean("android.requestPromotedOngoing", true)
            val shortText = flash ?: if (countdown) clock(left) else chip
            if (shortText != null) b.setShortCriticalText(shortText)
        } else {
            val clockAt = if (resting) restEnd else startedAt
            val shown = if (flash != null) "$flash · $detail" else detail
            b.setContentTitle(name).setContentText(shown)
            b.setStyle(Notification.DecoratedCustomViewStyle())
            b.setCustomContentView(views(ctx, R.layout.live_small, name, shown, null, resting, paused, clockAt, segments, progress, accent))
            b.setCustomBigContentView(views(ctx, R.layout.live_big, name, shown, next, resting, paused, clockAt, segments, progress, accent))
        }

        val n = b.build()
        nm.notify(id, n)
        LiveService.show(ctx, id, n)
        armRestEnd(ctx, if (resting && !paused) restEnd else 0L)

        var wait = Long.MAX_VALUE
        if (Build.VERSION.SDK_INT >= 36 && !paused) {
            if (resting && left > 0) {
                wait = ((restEnd - now) % 1000L).let { if (it <= 0L) 1000L else it } + 15L
            } else if (!resting && startedAt > 0) {
                wait = 1000L - (now - startedAt).mod(1000L) + 15L
            }
        }
        if (resting && !paused) wait = minOf(wait, restEnd - now + 15)
        if (flashUntil > now) wait = minOf(wait, flashUntil - now + 15)
        if (wait != Long.MAX_VALUE) main.postDelayed(tick, wait)
    }

    @RequiresApi(Build.VERSION_CODES.O)
    private fun badge(ctx: Context, text: String, fill: Int, ink: Int): Icon {
        val w = 320
        val h = 180
        val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
        val c = Canvas(bmp)
        val p = Paint(Paint.ANTI_ALIAS_FLAG)
        val inset = 8f
        val r = (h - inset * 2) / 2f
        p.color = fill
        c.drawRoundRect(RectF(inset, inset, w - inset, h - inset), r, r, p)
        p.color = ink
        p.typeface = font ?: runCatching { ctx.resources.getFont(R.font.nunito_extrabold) }.getOrNull().also { font = it }
        p.textSize = h * 0.56f
        val digit = (0..9).maxOf { p.measureText(it.toString()) }
        fun width(ch: Char) = if (ch.isDigit()) digit else p.measureText(ch.toString())
        var total = text.sumOf { width(it).toDouble() }.toFloat()
        val room = (w - inset * 2) * 0.8f
        if (total > room) {
            val k = room / total
            p.textSize *= k
            total *= k
        }
        val cell = if (text.any { it.isDigit() }) (0..9).maxOf { p.measureText(it.toString()) } else 0f
        val fm = p.fontMetrics
        val y = h / 2f - (fm.ascent + fm.descent) / 2f
        var x = (w - total) / 2f
        p.textAlign = Paint.Align.CENTER
        for (ch in text) {
            val cw = if (ch.isDigit()) cell else p.measureText(ch.toString())
            c.drawText(ch.toString(), x + cw / 2f, y, p)
            x += cw
        }
        val out = ByteArrayOutputStream()
        bmp.compress(Bitmap.CompressFormat.PNG, 100, out)
        bmp.recycle()
        val bytes = out.toByteArray()
        return Icon.createWithData(bytes, 0, bytes.size)
    }

    private fun intent(ctx: Context, action: String) = Intent(ctx, LiveActionReceiver::class.java)
        .setAction("$ACTION.$key.$action")
        .putExtra("live", key)
        .putExtra("id", action)

    private fun clock(seconds: Long): String {
        val m = seconds / 60
        val s = seconds % 60
        return if (m >= 60) "${m / 60}:${(m % 60).toString().padStart(2, '0')}:${s.toString().padStart(2, '0')}"
        else "$m:${s.toString().padStart(2, '0')}"
    }

    private fun views(
        ctx: Context,
        layout: Int,
        title: String,
        detail: String,
        next: String?,
        resting: Boolean,
        paused: Boolean,
        clockAt: Long,
        segments: List<Int>,
        progress: Int,
        accent: Int,
    ): RemoteViews {
        val v = RemoteViews(ctx.packageName, layout)
        v.setTextViewText(R.id.live_title, title)
        v.setTextViewText(R.id.live_detail, detail)
        v.setTextColor(R.id.live_clock, accent)
        if (!paused && clockAt > 0) {
            val base = SystemClock.elapsedRealtime() + (clockAt - System.currentTimeMillis())
            v.setViewVisibility(R.id.live_clock, View.VISIBLE)
            v.setChronometer(R.id.live_clock, base, null, true)
            v.setChronometerCountDown(R.id.live_clock, resting)
        } else {
            v.setViewVisibility(R.id.live_clock, View.GONE)
        }
        if (layout == R.layout.live_big) {
            val max = segments.sum()
            v.setViewVisibility(R.id.live_progress, if (max > 0) View.VISIBLE else View.GONE)
            v.setProgressBar(R.id.live_progress, maxOf(max, 1), progress.coerceIn(0, maxOf(max, 1)), false)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                v.setColorStateList(R.id.live_progress, "setProgressTintList", ColorStateList.valueOf(accent))
            }
            v.setViewVisibility(R.id.live_next, if (next.isNullOrEmpty()) View.GONE else View.VISIBLE)
            v.setTextViewText(R.id.live_next, next ?: "")
        }
        return v
    }

    @RequiresApi(Build.VERSION_CODES.O)
    private fun ensureChannel(nm: NotificationManager, a: Map<*, *>) {
        if (nm.getNotificationChannel(channel) != null) return
        legacyChannel?.let { nm.deleteNotificationChannel(it) }
        val ch = NotificationChannel(
            channel,
            a["channel"] as? String ?: "Workout",
            NotificationManager.IMPORTANCE_DEFAULT,
        ).apply {
            description = a["channelWhy"] as? String
            setSound(null, null)
            enableVibration(false)
            setShowBadge(false)
            lockscreenVisibility = Notification.VISIBILITY_PUBLIC
        }
        nm.createNotificationChannel(ch)
    }

    fun cancel(ctx: Context) {
        main.removeCallbacks(tick)
        last = null
        armedRest = -1L
        armRestEnd(ctx, 0L)
        prefs(ctx).edit().remove("last").remove("pending").apply()
        LiveService.stop(ctx, id)
        ctx.getSystemService(NotificationManager::class.java)?.cancel(id)
    }

    companion object {
        private const val ACTION = "com.gymmane.app.LIVE_ACTION"
        private const val FLASH_MS = 1600L
        private const val REST_END = "restEnd"

        private val main = Handler(Looper.getMainLooper())
        private var font: Typeface? = null

        val workout = LiveNotifier(
            key = "workout",
            id = 1003,
            dartChannel = "gymmane/live",
            channel = "live_workout_v2",
            legacyChannel = "live_workout",
            prefsName = "live_notifier",
            requestBase = 99,
        )
        val recovery = LiveNotifier(
            key = "recovery",
            id = 1200,
            dartChannel = "gymmane/live_recovery",
            channel = "recovery_live_v2",
            legacyChannel = "recovery_live",
            prefsName = "live_recovery",
            requestBase = 199,
        )
        val all = listOf(workout, recovery)

        val anyActive: Boolean get() = all.any { it.active }

        fun of(key: String?): LiveNotifier = all.firstOrNull { it.key == key } ?: workout
    }
}

class LiveActionReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val id = intent.getStringExtra("id") ?: return
        LiveNotifier.of(intent.getStringExtra("live")).onAction(context, id)
    }
}
