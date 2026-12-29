package com.gymmane.app

import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.Path
import android.graphics.RectF
import android.graphics.Typeface
import kotlin.math.PI
import kotlin.math.atan2
import kotlin.math.cos
import kotlin.math.max
import kotlin.math.min
import kotlin.math.roundToInt
import kotlin.math.sin

class StepsColors(val text: Int, val soft: Int, val faint: Int, val off: Int, val on: Int, val done: Int)

class StepsData(
    val days: List<Int>,
    val goal: Int,
    val known: Boolean,
    val count: String,
    val short: String,
    val under: String,
    val initials: List<String>,
    val rtl: Boolean,
    val clock: String = ""
) {
    val line get() = if (clock.isEmpty()) under else "$under · $clock"
    val today get() = days.lastOrNull() ?: 0
    val share get() = if (goal <= 0) 0f else (today.toFloat() / goal).coerceIn(0f, 1f)
    val done get() = goal in 1..today
}

class StepsArt(
    private val canvas: Canvas,
    private val w: Float,
    private val h: Float,
    private val data: StepsData,
    private val tones: StepsColors,
    private val font: Typeface
) {
    private val fill = Paint(Paint.ANTI_ALIAS_FLAG)
    private val ink = Paint(Paint.ANTI_ALIAS_FLAG).apply { typeface = font }
    private val sole = Path().apply {
        moveTo(-0.03f, -0.5f)
        cubicTo(0.12f, -0.52f, 0.24f, -0.38f, 0.24f, -0.2f)
        cubicTo(0.24f, -0.07f, 0.17f, 0f, 0.15f, 0.1f)
        cubicTo(0.06f, 0.13f, -0.05f, 0.13f, -0.13f, 0.1f)
        cubicTo(-0.14f, 0f, -0.22f, -0.1f, -0.22f, -0.24f)
        cubicTo(-0.22f, -0.4f, -0.14f, -0.49f, -0.03f, -0.5f)
        close()
        moveTo(-0.12f, 0.19f)
        cubicTo(-0.04f, 0.22f, 0.06f, 0.22f, 0.15f, 0.19f)
        cubicTo(0.18f, 0.36f, 0.14f, 0.5f, 0.02f, 0.5f)
        cubicTo(-0.11f, 0.5f, -0.15f, 0.36f, -0.12f, 0.19f)
        close()
    }

    fun draw() {
        when {
            h < 105f && w < 105f -> tiny()
            h < 105f && w < 210f -> strip()
            h < 105f -> walk()
            w < 210f -> tower()
            h < 200f -> wide()
            else -> big()
        }
    }

    private fun tiny() {
        val r = min(w, h) / 2 - 11.5f
        ring(w / 2, h / 2, r, 14, 12f)
        label(data.short, w / 2, h / 2, 16f, r * 1.2f, tones.text, middle = true)
    }

    private fun strip() {
        val x = 16f
        val room = w - x * 2
        val under = room * 0.42f
        val used = label(data.count, start(x), h * 0.47f, 23f, room - under - 6f, tones.text, side = true)
        label(data.line, start(x + used + 6f), h * 0.47f, 11.5f, under, tones.soft, side = true)
        trail(x + 4f, w - x - 4f, h * 0.73f, 0f, (room / 11f).roundToInt().coerceIn(7, 18), 14.5f)
    }

    private fun walk() {
        val x = 20f
        val most = min(w * 0.32f, 104f)
        val left = max(
            label(data.count, start(x), h * 0.53f, 27f, most, tones.text, side = true),
            label(data.line, start(x), h * 0.75f, 12f, most, tones.soft, side = true)
        )
        val from = x + left + 20f
        val room = w - x - from
        trail(from, w - x, h / 2, h * 0.11f, (room / 13f).roundToInt().coerceIn(8, 24), 18f)
    }

    private fun tower() {
        val week = h > w * 1.35f && h > 190f
        val foot = if (week) min(h * 0.32f, 86f) else 0f
        val side = min(w, h - foot)
        val r = side / 2 - 20f
        val cy = (h - foot) / 2 + if (week) 4f else 0f
        badge(w / 2, cy, r)
        if (week) bars(20f, w - 20f, h - foot + 2f, h - 16f)
    }

    private fun wide() {
        val r = min(h / 2 - 17f, w * 0.21f)
        val cx = 17f + r
        badge(mirror(cx), h / 2, r)
        bars(cx + r + 32f, w - 22f, 24f, h - 18f)
    }

    private fun big() {
        val x = 22f
        val used = label(data.count, start(x), 52f, 38f, w * 0.55f, tones.text, side = true)
        label(data.line, start(x + used + 9f), 52f, 14f, w - x * 2 - used - 9f, tones.soft, side = true)
        val foot = min(h * 0.4f, 120f)
        val top = 70f
        val low = h - foot - 12f
        trail(x + 8f, w - x - 8f, (top + low) / 2, (low - top) * 0.3f, (w / 12.5f).roundToInt().coerceIn(18, 36), 21f, 1.5f)
        bars(x, w - x, h - foot + 4f, h - 18f)
    }

    private fun badge(cx: Float, cy: Float, r: Float) {
        val size = (r * 0.33f).coerceIn(13f, 24f)
        ring(cx, cy, r, (2 * PI.toFloat() * r / (size * 0.86f) / 2).roundToInt() * 2, size)
        val inner = r * 1.3f
        label(data.count, cx, cy + r * 0.08f, r * 0.5f, inner, tones.text)
        label(data.under, cx, cy + r * 0.36f, (r * 0.21f).coerceIn(10f, 16f), inner * 0.86f, tones.soft)
        if (data.clock.isNotEmpty()) label(data.clock, cx, cy + r * 0.6f, (r * 0.17f).coerceIn(9f, 13f), inner * 0.6f, tones.faint)
    }

    private fun ring(cx: Float, cy: Float, r: Float, n: Int, size: Float) {
        for (i in 0 until n) {
            val turn = 360f * (i + 0.5f) / n * if (data.rtl) -1 else 1
            val a = (turn - 90f) * PI.toFloat() / 180f
            val off = r + size * 0.19f * if (i % 2 == 0) 1 else -1
            print(cx + cos(a) * off, cy + sin(a) * off, turn + if (data.rtl) -90f else 90f, size, i, n)
        }
    }

    private fun trail(from: Float, to: Float, y: Float, lift: Float, n: Int, size: Float, waves: Float = 1f) {
        val span = to - from
        for (i in 0 until n) {
            val p = (i + 0.5f) / n
            val phase = p * waves * 2 * PI.toFloat()
            val dx = span
            val dy = -cos(phase) * lift * waves * 2 * PI.toFloat()
            val angle = atan2(dy, dx)
            val off = size * 0.24f * if (i % 2 == 0) -1 else 1
            val px = from + span * p - sin(angle) * off
            val py = y - sin(phase) * lift + cos(angle) * off
            val turn = angle * 180f / PI.toFloat()
            print(mirror(px), py, if (data.rtl) -turn - 90f else turn + 90f, size, i, n)
        }
    }

    private fun print(x: Float, y: Float, turn: Float, size: Float, i: Int, n: Int) {
        val lit = data.share * n
        val now = if (data.known && data.today > 0) max(lit, 0.6f) else 0f
        val part = (now - i).coerceIn(0f, 1f)
        val left = i % 2 == 0
        fun stamp(color: Int, strength: Float) {
            fill.color = color
            fill.alpha = ((color ushr 24) * strength).roundToInt().coerceIn(0, 255)
            canvas.save()
            canvas.translate(x, y)
            canvas.rotate(turn)
            canvas.scale(if (left != data.rtl) -size else size, size)
            canvas.drawPath(sole, fill)
            canvas.restore()
        }
        if (part < 1f) stamp(tones.off, 1f)
        if (part <= 0f) return
        val fade = if (data.done) 1f else 0.5f + 0.5f * ((i + 1) / max(now, 1f)).coerceIn(0f, 1f)
        stamp(if (data.done) tones.done else tones.on, fade * part)
    }

    private fun bars(from: Float, to: Float, top: Float, bottom: Float) {
        val n = data.days.size
        if (n == 0) return
        val names = 12f
        val floor = bottom - names - 6f
        val tall = floor - top
        val most = max(data.goal, data.days.max()).coerceAtLeast(1)
        val slot = (to - from) / n
        val thick = min(slot * 0.46f, 15f)
        val goalY = floor - tall * data.goal / most
        fill.color = tones.off
        var x = from + slot / 2 - thick / 2
        while (x < to - slot / 2 + thick / 2) {
            val dot = if (data.rtl) w - x - 3f else x
            canvas.drawRoundRect(RectF(dot, goalY - 0.75f, dot + 3f, goalY + 0.75f), 0.75f, 0.75f, fill)
            x += 7f
        }
        data.days.forEachIndexed { i, count ->
            val last = i == n - 1
            val cx = mirror(from + slot * (i + 0.5f))
            val size = max(tall * count / most, min(thick, 4f))
            fill.color = when {
                data.goal in 1..count -> tones.done
                last -> tones.on
                else -> tones.faint
            }
            if (count <= 0) fill.color = tones.off
            canvas.drawRoundRect(RectF(cx - thick / 2, floor - size, cx + thick / 2, floor), min(thick, size) / 2, min(thick, size) / 2, fill)
            label(data.initials.getOrElse(i) { "" }, cx, bottom, 11f, slot, if (last) tones.text else tones.soft)
        }
    }

    private fun mirror(x: Float) = if (data.rtl) w - x else x

    private fun start(x: Float) = mirror(x)

    private fun label(
        value: String,
        x: Float,
        y: Float,
        size: Float,
        room: Float,
        color: Int,
        side: Boolean = false,
        middle: Boolean = false
    ): Float {
        ink.color = color
        ink.textSize = size
        val wide = ink.measureText(value)
        if (wide > room && wide > 0f) ink.textSize = size * room / wide
        val shown = min(wide, room)
        val at = if (!side) x - shown / 2 else if (data.rtl) x - shown else x
        canvas.drawText(value, at, if (middle) y + ink.textSize * 0.355f else y, ink)
        return shown
    }
}
