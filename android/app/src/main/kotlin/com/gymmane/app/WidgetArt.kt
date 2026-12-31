package com.gymmane.app

import android.graphics.Bitmap
import android.graphics.Rect
import android.graphics.RectF
import java.util.Calendar
import kotlin.math.ceil
import kotlin.math.max
import kotlin.math.min
import kotlin.math.roundToInt

class Hit(val name: String, val area: RectF)

abstract class WidgetArt(protected val pen: Pen, protected val facts: WidgetFacts) {
    protected val w = pen.w
    protected val h = pen.h
    protected val c = pen.tones
    val hits = mutableListOf<Hit>()

    abstract fun draw()

    protected val slim = w < 105f && h >= 105f

    protected fun hit(name: String, l: Float, t: Float, r: Float, b: Float) {
        hits += Hit(name, if (pen.rtl) RectF(w - r, t, w - l, b) else RectF(l, t, r, b))
    }

    protected fun pair(big: String, small: String, x: Float, y: Float, size: Float, room: Float, tint: Int = c.text): Float {
        val part = if (small.startsWith("/") && !small.startsWith("/ ")) 0.54f else 0.46f
        val space = if (part > 0.5f) 0.03f else 0.14f
        val full = pen.wide(big, size) + size * space + pen.wide(small, size * part)
        val fit = size * min(1f, room / full)
        return pen.duo(big, small, x, y, fit, fit * part, fit * space, tint, c.soft)
    }

    protected fun chain(l: Float, t: Float, r: Float, b: Float, weeks: Int, names: Boolean = true) {
        val head = if (names) 14f else 0f
        val slot = (r - l) / 7
        val row = (b - t - head) / weeks
        val size = min(min(slot, row) * 0.82f, 34f)
        for (i in 0 until 7) {
            if (names) pen.text(facts.initial(i), l + slot * (i + 0.5f), t + 9f, 10f, slot, if (i == facts.index) c.text else c.faint, Side.MIDDLE)
        }
        for (k in 0 until weeks) {
            val back = weeks - 1 - k
            val y = t + head + row * (k + 0.5f)
            val on = facts.week(back)
            var from = -1
            for (i in 0..7) {
                val lit = i < 7 && on[i]
                if (lit && from < 0) from = i
                if (!lit && from >= 0) {
                    pen.box(l + slot * (from + 0.5f) - size / 2, y - size / 2, l + slot * (i - 0.5f) + size / 2, y + size / 2, size / 2, c.accent)
                    from = -1
                }
            }
            for (i in 0 until 7) {
                val x = l + slot * (i + 0.5f)
                val far = facts.index - i + back * 7
                when {
                    on[i] -> if (size > 13f) pen.icon("check", x, y, size * 0.5f, c.onEmber.let { if (c.accent == c.ember) it else shade() })
                    far == 0 -> pen.hoop(x, y, size / 2, max(1.6f, size * 0.09f), c.accent)
                    far < 0 -> pen.dot(x, y, max(1.6f, size * 0.12f), c.off)
                    else -> pen.dot(x, y, size / 2, c.off)
                }
            }
        }
    }

    protected fun shade() = if (light(c.text)) 0xFF1C1512.toInt() else 0xFFFFFFFF.toInt()

    private fun light(color: Int) = (color shr 16 and 0xFF) + (color shr 8 and 0xFF) + (color and 0xFF) > 382

    protected fun columns(values: List<Float>, l: Float, t: Float, r: Float, b: Float, tint: Int, met: Int = c.done) {
        val names = 13f
        val floor = b - names
        val slot = (r - l) / 7
        val thick = min(slot * 0.46f, 15f)
        val most = max(1f, values.max())
        val goalY = floor - (floor - t) / most
        var x = l + slot / 2 - thick / 2
        while (x < r - slot / 2 + thick / 2) {
            pen.box(x, goalY - 0.75f, x + 3f, goalY + 0.75f, 0.75f, c.off)
            x += 7f
        }
        values.forEachIndexed { i, share ->
            val at = l + slot * (i + 0.5f)
            val last = i == 6
            val tall = max((floor - t) * share / most, 4f)
            val color = if (share <= 0f) c.off else if (share >= 1f) met else if (last) tint else pen.fade(tint, 0.55f)
            pen.box(at - thick / 2, floor - tall, at + thick / 2, floor, thick / 2, color)
            pen.text(facts.initial((facts.index + i + 1) % 7), at, b, 10f, slot, if (last) c.text else c.faint, Side.MIDDLE)
        }
    }

    protected fun notice(value: String) {
        val size = if (w < 105f) 9f else 12.5f
        val room = w - if (w < 105f) 14f else 32f
        val most = max(1, ((h - 16f) / (size * 1.16f)).toInt()).coerceAtMost(5)
        val rows = pen.split(value, size, room, most)
        val top = h / 2 - (rows.size - 1) * size * 0.58f + size * 0.355f
        rows.forEachIndexed { i, row -> pen.text(row, w / 2, top + i * size * 1.16f, size, room, c.soft, Side.MIDDLE) }
    }
}

class StreakArt(pen: Pen, facts: WidgetFacts) : WidgetArt(pen, facts) {
    private val count = "${facts.streak}"
    private val unit = facts.word("days")
    private val flame = if (facts.streak > 0) c.accent else c.faint

    private fun tower() {
        val size = w * 0.4f
        pen.icon("flame", w / 2, 13f + size / 2, size, flame)
        pen.mid(count, w / 2, size + 27f, w * 0.34f, w - 14f, c.text, Side.MIDDLE)
        val top = size + 27f + w * 0.17f + 9f
        val row = (w - 18f) / 7 * 1.5f
        chain(9f, top, w - 9f, h - 12f, ((h - 12f - top) / row).toInt().coerceIn(1, 14), false)
    }

    override fun draw() {
        if (slim) return tower()
        when (pen.shape) {
            Shape.TINY -> {
                pen.icon("flame", w / 2, h * 0.34f, min(w, h) * 0.42f, flame)
                pen.mid(count, w / 2, h * 0.74f, min(w, h) * 0.31f, w - 14f, c.text, Side.MIDDLE)
            }
            Shape.STRIP -> {
                pen.icon("flame", 32f, h / 2, min(38f, h * 0.5f), flame)
                pair(count, unit, 56f, h / 2 + 11f, 31f, w - 72f)
            }
            Shape.ROW -> {
                pen.icon("flame", 34f, h / 2, min(40f, h * 0.52f), flame)
                val used = pair(count, unit, 60f, h / 2 + 11f, 32f, w * 0.3f)
                chain(60f + used + 18f, h / 2 - 25f, w - 16f, h / 2 + 24f, 1)
            }
            Shape.BOX -> {
                title(20f, 30f)
                pair(count, unit, 20f, h * 0.53f, min(50f, h * 0.31f), w - 36f)
                chain(13f, h * 0.64f, w - 13f, h - 13f, 1)
            }
            Shape.TOWER -> {
                title(20f, 30f)
                pair(count, unit, 20f, 84f, 50f, w - 36f)
                val top = 102f
                chain(13f, top, w - 13f, h - 13f, ((h - 13f - top - 14f) / 22f).toInt().coerceIn(2, 8))
            }
            Shape.WIDE -> {
                val mid = w * 0.4f
                title(22f, 34f)
                pair(count, unit, 22f, h * 0.6f, min(58f, h * 0.38f), mid - 24f)
                foot(22f, h - 22f, mid - 26f)
                chain(mid + 10f, 18f, w - 16f, h - 14f, 4)
            }
            Shape.BIG -> {
                pen.icon("flame", 38f, 44f, 44f, flame)
                pair(count, unit, 66f, 59f, 46f, w * 0.68f - 70f)
                val week = facts.week(0).count { it }
                pen.text("$week/${facts.goal}", w - 24f, 42f, 19f, w * 0.26f, if (week >= facts.goal) c.done else c.text, Side.END)
                pen.text(facts.word("week"), w - 24f, 59f, 12f, w * 0.28f, c.soft, Side.END)
                val top = 80f
                chain(18f, top, w - 18f, h - 14f, ((h - 14f - top - 14f) / 31f).roundToInt().coerceIn(3, 9))
            }
        }
    }

    private fun title(x: Float, y: Float) {
        pen.icon("flame", x + 7f, y - 5f, 20f, flame)
        pen.text(facts.word("streak"), x + 21f, y, 14f, (if (w < 210f) w else w * 0.4f) - x - 36f, c.text)
    }

    private fun foot(x: Float, y: Float, room: Float) {
        val week = facts.week(0).count { it }
        val used = pen.text("$week/${facts.goal}", x, y, 14f, room * 0.4f, if (week >= facts.goal) c.done else c.text)
        pen.text(facts.word("week"), x + used + 6f, y, 11.5f, room - used - 6f, c.soft)
    }
}

class WeekArt(pen: Pen, facts: WidgetFacts) : WidgetArt(pen, facts) {
    private val on = facts.week(0)
    private val count = on.count { it }
    private val met = count >= facts.goal
    private val tint = if (met) c.done else c.accent

    override fun draw() {
        if (slim) return tower()
        when (pen.shape) {
            Shape.TINY -> badge(w / 2, h / 2, min(w, h) / 2 - 12f, 5.5f)
            Shape.STRIP -> {
                pair("$count", "/${facts.goal}", 18f, h * 0.5f, 28f, w * 0.4f)
                pen.text(facts.word("week"), w - 18f, h * 0.5f - 2f, 11.5f, w * 0.42f, c.soft, Side.END)
                val slot = (w - 28f) / 7
                for (i in 0 until 7) mark(14f + slot * (i + 0.5f), h * 0.76f, min(slot * 0.38f, 7f), i)
            }
            Shape.ROW -> {
                val r = min(h / 2 - 12f, 26f)
                badge(18f + r, h / 2, r, 5.5f)
                days(18f + r * 2 + 16f, h / 2 - 25f, w - 14f, h / 2 + 24f)
            }
            Shape.BOX -> {
                val r = min(h * 0.29f, w * 0.31f)
                badge(w / 2, 17f + r, r, 8f)
                val slot = (w - 28f) / 7
                for (i in 0 until 7) mark(14f + slot * (i + 0.5f), h - 21f, min(slot * 0.36f, 7f), i)
            }
            Shape.TOWER -> {
                pen.text(facts.word("week"), 18f, 30f, 14f, w * 0.55f, c.text)
                pen.text("$count/${facts.goal}", w - 18f, 30f, 14f, w * 0.3f, tint, Side.END)
                agenda(44f, h - 10f, 18f)
            }
            Shape.WIDE -> {
                pen.text(facts.word("week"), 22f, 32f, 13f, w * 0.6f, c.soft)
                pair("$count", "/${facts.goal}", 22f, 66f, 36f, w * 0.4f)
                pen.parts(w - 44f, 43f, 21f, 6f, count, facts.goal, c.off, tint)
                days(14f, h - 69f, w - 14f, h - 13f)
            }
            Shape.BIG -> {
                pen.text(facts.word("week"), 22f, 36f, 17f, w * 0.5f, c.text)
                pair("$count", "/${facts.goal}", w - 90f, 38f, 25f, 40f)
                pen.parts(w - 34f, 30f, 12f, 4.5f, count, facts.goal, c.off, tint)
                agenda(54f, h - 12f, 22f)
            }
        }
    }

    private fun tower() {
        val r = min(w / 2 - 12f, h * 0.17f)
        badge(w / 2, 13f + r, r, 5.5f)
        val top = 13f + r * 2 + 12f
        val row = (h - 14f - top) / 7
        if (row < 10f) {
            val slot = (w - 16f) / 7
            for (i in 0 until 7) mark(8f + slot * (i + 0.5f), (top + h - 8f) / 2, slot * 0.36f, i)
            return
        }
        val size = min(row * 0.36f, 9f)
        val side = min(11f, w * 0.17f)
        for (i in 0 until 7) {
            val y = top + row * (i + 0.5f)
            pen.mid(facts.initial(i), w / 2 - side, y, min(11.5f, row * 0.8f), 18f, if (i == facts.index) c.text else c.faint, Side.MIDDLE)
            mark(w / 2 + side, y, size, i)
        }
    }

    private fun badge(x: Float, y: Float, r: Float, thick: Float) {
        pen.parts(x, y, r, thick, count, facts.goal, c.off, tint)
        val size = r * 0.92f
        pen.duo("$count", "/${facts.goal}", x, y + size * 0.355f, size, size * 0.52f, 0f, c.text, c.soft, Side.MIDDLE)
    }

    private fun mark(x: Float, y: Float, r: Float, i: Int) {
        when {
            on[i] -> {
                pen.dot(x, y, r, c.ember)
                if (r > 6f) pen.icon("check", x, y, r * 1.05f, c.onEmber)
            }
            i == facts.index -> pen.hoop(x, y, r, max(1.6f, r * 0.13f), c.ember)
            else -> pen.dot(x, y, r, c.off)
        }
    }

    private fun days(l: Float, t: Float, r: Float, b: Float) {
        val slot = (r - l) / 7
        val size = min(slot * 0.4f, (b - t - 14f) / 2)
        for (i in 0 until 7) {
            val x = l + slot * (i + 0.5f)
            pen.text(facts.initial(i), x, t + 9f, 10.5f, slot, if (i == facts.index) c.text else c.faint, Side.MIDDLE)
            mark(x, b - size, size, i)
        }
    }

    private fun agenda(t: Float, b: Float, x: Float) {
        val row = (b - t) / 7
        val r = min(row * 0.36f, 13f)
        for (i in 0 until 7) {
            val y = t + row * (i + 0.5f)
            val now = i == facts.index
            mark(x + r, y, r, i)
            pen.mid(facts.initial(i), x + r * 2 + 16f, y, 12f, 18f, if (now) c.text else c.faint, Side.MIDDLE)
            val plan = facts.plan(i - facts.index)
            val name = plan?.title ?: if (facts.planned && !on[i] && i >= facts.index) facts.word("rest") else ""
            val from = x + r * 2 + 32f
            if (name.isEmpty()) continue
            val side = if (w > 210f && plan != null && row > 20f) pen.mid(plan.detail, w - 22f, y, 11f, w * 0.34f, c.faint, Side.END) + 12f else 0f
            pen.mid(name, from, y, 13f, w - from - 18f - side, if (plan == null) c.faint else if (now) c.text else c.soft)
        }
    }
}

class MonthArt(pen: Pen, facts: WidgetFacts) : WidgetArt(pen, facts) {
    private val year = facts.today.get(Calendar.YEAR)
    private val month = facts.today.get(Calendar.MONTH)
    private val date = facts.today.get(Calendar.DAY_OF_MONTH)
    private val length = facts.today.getActualMaximum(Calendar.DAY_OF_MONTH)
    private val lead = (facts.index - (date - 1) % 7 + 7) % 7
    private val rows = ceil((lead + length) / 7f).toInt()
    private val count = (0 until date).count { facts.done(it) }
    private val name = facts.month(month)

    override fun draw() {
        if (slim) return tower()
        when (pen.shape) {
            Shape.TINY -> grid(11f, 12f, w - 11f, h - 12f, false)
            Shape.STRIP -> {
                pen.text(name, 16f, h / 2 - 3f, 14f, w * 0.54f - 27f, c.text)
                pen.text(facts.days(count), 16f, h / 2 + 15f, 12.5f, w * 0.54f - 27f, c.accent)
                grid(w * 0.54f, 12f, w - 13f, h - 12f, false)
            }
            Shape.ROW -> {
                val room = min(w * 0.3f, 110f)
                pen.text(name, 20f, h / 2 - 3f, 16f, room, c.text)
                pen.text(facts.days(count), 20f, h / 2 + 16f, 13f, room, c.accent)
                stripe(20f + room + 12f, 16f, w - 18f, h - 16f)
            }
            Shape.BOX -> {
                head(18f, 30f, 14f)
                grid(14f, 41f, w - 14f, h - 13f, false)
            }
            Shape.TOWER -> {
                head(18f, 32f, 15f)
                grid(13f, 44f, w - 13f, min(h - 62f, 44f + (w - 26f) / 7 * rows * 1.25f + 16f), true)
                rest(18f, h - 34f, w - 36f)
            }
            Shape.WIDE -> {
                val split = w * 0.36f
                pen.text(name, 22f, 36f, 16f, split - 26f, c.text)
                pair("$count", facts.word("days"), 22f, h * 0.61f, min(50f, h * 0.33f), split - 22f)
                before(22f, h - 22f, split - 24f)
                grid(split + 14f, 14f, w - 16f, h - 12f, true)
            }
            Shape.BIG -> {
                head(22f, 36f, 17f)
                val year = h > 330f
                grid(15f, 48f, w - 15f, if (year) h - 104f else h - 12f, true)
                if (year) history(20f, h - 88f, w - 20f, h - 15f)
            }
        }
    }

    private fun tower() {
        val size = min(17f, w * 0.26f)
        pen.mid("$count", w / 2, 25f, size, w - 20f, c.accent, Side.MIDDLE)
        val l = 11f
        val t = 42f
        val wide = w - l * 2
        val tall = h - 13f - t
        val cols = (3..7).maxByOrNull { min(wide / it, tall / ceil(length / it.toFloat())) } ?: 4
        val lines = ceil(length / cols.toFloat()).toInt()
        val step = min(wide / cols, tall / lines)
        val half = step * 0.41f
        val left = (w - step * cols) / 2
        val row = min(tall / lines, step * 1.25f)
        val top = t + (tall - row * lines) / 2
        for (d in 1..length) {
            val x = left + step * ((d - 1) % cols + 0.5f)
            val y = top + row * ((d - 1) / cols + 0.5f)
            when {
                d <= date && facts.done(date - d) -> pen.box(x - half, y - half, x + half, y + half, half * 0.64f, c.ember)
                d == date -> pen.frame(x - half, y - half, x + half, y + half, half * 0.64f, 1.4f, c.ember)
                else -> pen.box(x - half, y - half, x + half, y + half, half * 0.64f, if (d > date) pen.fade(c.off, 0.5f) else c.off)
            }
        }
    }

    private fun head(x: Float, y: Float, size: Float) {
        val used = pen.text(facts.days(count), w - x, y, size * 0.88f, w * 0.4f, c.accent, Side.END)
        pen.text(name, x, y, size, w - x * 2 - used - 10f, c.text)
    }

    private fun past(back: Int): Int {
        val from = (facts.today.clone() as Calendar).apply {
            set(Calendar.DAY_OF_MONTH, 1)
            add(Calendar.MONTH, -back)
        }
        val far = WidgetFacts.between(dayStamp(from), facts.today)
        return (0 until from.getActualMaximum(Calendar.DAY_OF_MONTH)).count { far - it >= 0 && facts.done(far - it) }
    }

    private fun before(x: Float, y: Float, room: Float) {
        val used = pen.text(facts.month(month - 1), x, y, 11.5f, room * 0.72f, c.soft)
        pen.text("${past(1)}", x + used + 6f, y, 11.5f, room * 0.25f, c.faint)
    }

    private fun rest(x: Float, y: Float, room: Float) {
        for ((i, back) in listOf(0, 1).withIndex()) {
            val total = past(back)
            val at = y + i * 18f - 3f
            pen.mid(facts.month(month - back), x, at, 11f, room * 0.42f, if (back == 0) c.text else c.soft)
            pen.bar(x + room * 0.46f, at, x + room - 20f, 6f, total / 31f, c.off, if (back == 0) c.accent else c.faint)
            pen.mid("$total", x + room, at, 11f, 18f, if (back == 0) c.text else c.soft, Side.END)
        }
    }

    private fun history(l: Float, t: Float, r: Float, b: Float) {
        val n = if (w > 280f) 12 else 6
        val slot = (r - l) / n
        val totals = List(n) { past(n - 1 - it) }
        val most = max(1, totals.max())
        totals.forEachIndexed { i, total ->
            val x = l + slot * (i + 0.5f)
            val last = i == n - 1
            val thick = min(slot * 0.56f, 17f)
            val floor = b - 14f
            val tall = max(4f, (floor - t - 13f) * total / most)
            pen.box(x - thick / 2, floor - tall, x + thick / 2, floor, 5f, if (total == 0) c.off else if (last) c.accent else c.faint)
            if (total > 0) pen.text("$total", x, floor - tall - 4f, 10f, slot, if (last) c.text else c.soft, Side.MIDDLE)
            pen.text(facts.word("m${((month - (n - 1 - i)) % 12 + 12) % 12}"), x, b, 10f, slot - 2f, if (last) c.text else c.faint, Side.MIDDLE)
        }
    }

    private fun grid(l: Float, t: Float, r: Float, b: Float, numbers: Boolean) {
        val names = numbers && b - t > 120f
        val head = if (names) 15f else 0f
        val col = (r - l) / 7
        val row = (b - t - head) / rows
        val tight = min(col, row)
        val cell = tight - if (tight > 16f) 3f else tight * 0.22f
        val size = min(cell * 0.56f, 14f)
        if (names) for (i in 0 until 7) pen.text(facts.initial(i), l + col * (i + 0.5f), t + 9f, 10f, col, c.faint, Side.MIDDLE)
        for (d in 1..length) {
            val slot = lead + d - 1
            val x = l + col * (slot % 7 + 0.5f)
            val y = t + head + row * (slot / 7 + 0.5f)
            val on = d <= date && facts.done(date - d)
            val half = cell / 2
            when {
                on -> pen.box(x - half, y - half, x + half, y + half, cell * 0.32f, c.ember)
                d == date -> pen.frame(x - half, y - half, x + half, y + half, cell * 0.32f, max(1.4f, cell * 0.07f), c.ember)
                !numbers -> pen.box(x - half, y - half, x + half, y + half, cell * 0.32f, if (d > date) pen.fade(c.off, 0.5f) else c.off)
            }
            if (numbers) pen.mid("$d", x, y, size, cell, if (on) c.onEmber else if (d == date) c.text else if (d > date) c.faint else c.soft, Side.MIDDLE)
        }
    }

    private fun stripe(l: Float, t: Float, r: Float, b: Float) {
        val slot = (r - l) / length
        val thick = slot * 0.62f
        val mid = (t + b) / 2
        for (d in 1..length) {
            val on = d <= date && facts.done(date - d)
            val tall = (b - t) / 2 * if (on) 1f else if (d == date) 0.62f else 0.3f
            val x = l + slot * (d - 0.5f)
            pen.box(x - thick / 2, mid - tall, x + thick / 2, mid + tall, thick / 2, if (on) c.ember else if (d == date) c.accent else c.off)
        }
    }
}

class HeatArt(pen: Pen, facts: WidgetFacts) : WidgetArt(pen, facts) {
    override fun draw() {
        if (slim) return tower()
        when (pen.shape) {
            Shape.TINY -> weave(11f, 11f, w - 11f, h - 11f, 1, false)
            Shape.STRIP -> weave(13f, 12f, w - 13f, h - 12f, 1, false)
            Shape.ROW -> weave(16f, 12f, w - 16f, h - 12f, 1, false)
            Shape.BOX -> {
                head(17f, 30f, 14f)
                weave(16f, 42f, w - 16f, h - 15f, 1, false)
            }
            Shape.WIDE -> {
                head(20f, 32f, 16f)
                weave(18f, 42f, w - 18f, h - 14f, 1, true)
            }
            Shape.TOWER -> {
                head(17f, 32f, 15f)
                fall(17f, 46f, w - 17f, h - 15f)
            }
            Shape.BIG -> {
                head(22f, 36f, 18f)
                val room = h - 48f - 14f
                val rows = (1..5).maxByOrNull { min((room / it - 20f) / 7f, (w - 40f) * it / 53f) } ?: 2
                weave(20f, 48f, w - 20f, h - 14f, rows, true)
            }
        }
    }

    private fun head(x: Float, y: Float, size: Float) {
        val used = pen.text("${facts.streak}", w - x, y, size * 0.95f, w * 0.25f, c.accent, Side.END)
        pen.icon("flame", w - x - used - size * 0.65f, y - size * 0.34f, size * 1.15f, c.accent)
        pen.text(facts.word(if (w < 210f) "activity" else "yearDays"), x, y, size, w - x * 2 - used - size * 1.6f - 8f, c.text)
    }

    private fun tower() {
        val count = "${facts.streak}"
        val size = min(15f, w * 0.23f)
        val flame = size * 1.15f
        val x = (w - flame - 3f - min(pen.wide(count, size), w - flame - 20f)) / 2
        pen.icon("flame", x + flame / 2, 25f, flame, c.accent)
        pen.mid(count, x + flame + 3f, 25f, size, w - flame - 20f, c.accent)
        val l = 11f
        val t = 42f
        val step = (w - l * 2) / 6.8f
        val cell = step * 0.8f
        val rows = max(1, ((h - 13f - t - cell) / step).toInt() + 1)
        val pace = if (rows > 1) (h - 13f - t - cell) / (rows - 1) else step
        for (k in 0 until rows) {
            val weeks = rows - 1 - k
            for (i in 0 until 7) {
                val far = facts.index - i + weeks * 7
                if (far >= 0) pen.box(l + step * i, t + pace * k, l + step * i + cell, t + pace * k + cell, cell * 0.28f, tone(facts.level(far)))
            }
        }
    }

    private fun tone(level: Int) = if (level <= 0) c.heat[0] else c.heat[level.coerceAtMost(4)]

    private fun weave(l: Float, t: Float, r: Float, b: Float, blocks: Int, names: Boolean) {
        val part = (b - t) / blocks
        val head = if (names) 14f else 0f
        val foot = if (blocks > 1) 8f else 0f
        val step = (part - head - foot + 2.5f) / 7
        val gap = min(3f, step * 0.2f)
        val cell = step - gap
        val cols = max(1, ((r - l + gap) / step).toInt()).coerceAtMost(53 / blocks + 1)
        val pace = if (cols > 1) min((r - l - cell) / (cols - 1), step * 1.35f) else step
        for (k in 0 until blocks) {
            val top = t + part * k + head
            var last = -1
            var free = l
            for (col in 0 until cols) {
                val weeks = (blocks - 1 - k) * cols + cols - 1 - col
                val x = l + pace * col
                val month = facts.ago(facts.index + weeks * 7).get(Calendar.MONTH)
                if (names && month != last) {
                    val word = facts.word("m$month")
                    if ((last != -1 || col == 0) && x >= free && x + pen.wide(word, 10f) <= r) {
                        free = x + pen.text(word, x, top - 5f, 10f, 40f, c.faint) + 8f
                    }
                    last = month
                }
                for (i in 0 until 7) {
                    val far = facts.index - i + weeks * 7
                    if (far >= 0) pen.box(x, top + step * i, x + cell, top + step * i + cell, cell * 0.28f, tone(facts.level(far)))
                }
            }
        }
    }

    private fun fall(l: Float, t: Float, r: Float, b: Float) {
        val side = 26f
        val step = (r - l - side + 3f) / 7
        val cell = step - 3f
        val rows = ((b - t + 3f) / step).toInt()
        val pace = if (rows > 1) (b - t - cell) / (rows - 1) else step
        var last = -1
        for (k in 0 until rows) {
            val weeks = rows - 1 - k
            val y = t + pace * k
            val month = facts.ago(facts.index + weeks * 7).get(Calendar.MONTH)
            if (month != last) pen.mid(facts.word("m$month"), l, y + cell / 2, 10f, side - 4f, c.faint)
            last = month
            for (i in 0 until 7) {
                val far = facts.index - i + weeks * 7
                if (far < 0) continue
                val x = l + side + step * i
                pen.box(x, y, x + cell, y + cell, cell * 0.28f, tone(facts.level(far)))
            }
        }
    }
}

class BodyArtwork(val front: Bitmap, val back: Bitmap)

class BodyArt(pen: Pen, facts: WidgetFacts, private val art: BodyArtwork?) : WidgetArt(pen, facts) {
    override fun draw() {
        if (art == null) return notice(facts.word("body"))
        val both = listOf(art.front, art.back)
        when (pen.shape) {
            Shape.TINY -> figures(listOf(art.front), 9f, 9f, w - 9f, h - 9f, true)
            Shape.STRIP -> figures(both, 14f, 9f, w - 14f, h - 9f, true)
            Shape.ROW -> {
                figures(both, 14f, 9f, 8f + h * 2, h - 9f, true)
                list(h * 2 + 22f, 9f, w - 18f, h - 9f, 3, 12.5f)
            }
            Shape.BOX -> figures(both, 14f, 13f, w - 14f, h - 13f)
            Shape.TOWER -> {
                val low = min(h * 0.62f, w * 1.06f)
                figures(both, 14f, 14f, w - 14f, low)
                list(18f, low + 6f, w - 18f, h - 10f, ((h - low - 16f) / 19f).toInt().coerceIn(1, 6), 12.5f)
            }
            Shape.WIDE -> {
                val split = min(w * 0.5f, h * 1.05f)
                figures(both, 16f, 13f, 14f + split, h - 13f)
                list(split + 32f, 14f, w - 20f, h - 14f, 5, 13f)
            }
            Shape.BIG -> {
                head(22f, 36f)
                val tall = h > w * 1.05f
                val low = if (tall) min(h - 120f, 50f + w * 0.92f) else h - 14f
                val right = if (tall) w - 18f else min(w * 0.56f, 18f + (low - 50f) * 1.05f)
                figures(both, 20f, 50f, if (tall) w - 20f else right, low)
                if (tall) {
                    val rows = ((h - 14f - low - 6f) / 23f).toInt().coerceIn(1, 7)
                    list(22f, low + 6f, w / 2 - 10f, h - 14f, rows, 13f)
                    list(w / 2 + 10f, low + 6f, w - 22f, h - 14f, rows, 13f, rows)
                } else {
                    list(right + 16f, 50f, w - 22f, h - 14f, ((h - 64f) / 25f).toInt().coerceIn(3, 8), 13f)
                }
            }
        }
    }

    private fun head(x: Float, y: Float) {
        val used = pen.text(facts.word("window"), w - x, y - 1f, 12f, 40f, c.soft, Side.END)
        val from = w - x - used - 10f - 4 * 16f
        for (i in 1..4) pen.box(from + (i - 1) * 16f, y - 9f, from + (i - 1) * 16f + 13f, y - 3f, 2.5f, c.heat[i])
        pen.text(facts.word("body"), x, y, 17f, from - x - 12f, c.text)
    }

    private fun figures(images: List<Bitmap>, l: Float, t: Float, r: Float, b: Float, half: Boolean = false) {
        val tall = images.maxOf { it.height }
        val top = if (half) (tall * 0.115f).roundToInt() else 0
        val low = if (half) (tall * 0.575f).roundToInt() else tall
        val gap = if (images.size > 1) (r - l) * 0.04f else 0f
        val wide = images.sumOf { it.width }
        val k = min((r - l - gap) / wide, (b - t) / (low - top))
        val space = if (images.size > 1) min((r - l - wide * k), maxOf(gap, wide * k * 0.1f)) else 0f
        val y = (t + b - (low - top) * k) / 2
        var x = (l + r - wide * k - space) / 2
        images.forEach { image ->
            val end = min(low, image.height)
            pen.picture(image, x, y, x + image.width * k, y + (end - top) * k, Rect(0, top, image.width, end))
            x += image.width * k + space
        }
    }

    private fun list(l: Float, t: Float, r: Float, b: Float, most: Int, size: Float, skip: Int = 0) {
        val rows = facts.body.drop(skip).take(most)
        if (rows.isEmpty()) {
            if (skip > 0) return
            val room = (if (l < 30f) w - 22f else r) - l
            val tall = pen.split(facts.word("empty"), 12f, room, 6).size
            pen.lines(facts.word("empty"), l, (t + b) / 2 + 4f - (tall - 1) * 7f, 12f, room, 6, c.soft)
            return
        }
        val row = min((b - t) / rows.size, 28f)
        val top = (t + b - row * rows.size) / 2
        rows.forEachIndexed { i, m ->
            val y = top + row * (i + 0.5f)
            pen.box(l, y - 4.5f, l + 9f, y + 4.5f, 3f, c.heat[m.level.coerceIn(0, 4)])
            val used = pen.mid(m.label, r, y, size * 0.94f, 40f, c.soft, Side.END)
            pen.mid(m.name, l + 17f, y, size, r - l - 17f - used - 8f, c.text)
        }
    }
}

class MusclesArt(pen: Pen, facts: WidgetFacts) : WidgetArt(pen, facts) {
    private val rows = facts.muscles
    private val aimed = rows.filter { it.target > 0f }
    private val need = aimed.sumOf { it.target.toDouble() }.toFloat()
    private val have = aimed.sumOf { min(it.sets, it.target).toDouble() }.toFloat()
    private val share = if (need <= 0f) 0f else have / need

    override fun draw() {
        if (rows.isEmpty()) {
            if (w < 105f) return pen.icon("barbell", w / 2, h / 2, min(w, h) * 0.45f, c.faint)
            return notice(facts.word("empty"))
        }
        when (pen.shape) {
            Shape.TINY -> total(w / 2, h / 2, min(w, h) / 2 - 11f, 5.5f)
            Shape.STRIP -> {
                val r = min(h / 2 - 11f, 27f)
                total(16f + r, h / 2, r, 5.5f)
                table(30f + r * 2, 10f, w - 15f, h - 10f, 2, 1)
            }
            Shape.ROW -> {
                val r = min(h / 2 - 11f, 27f)
                total(18f + r, h / 2, r, 5.5f)
                table(36f + r * 2, 9f, w - 18f, h - 9f, 2, if (w > 290f) 2 else 1)
            }
            Shape.BOX -> table(17f, 12f, w - 17f, h - 12f, ((h - 24f) / 28f).toInt().coerceIn(3, 6), 1)
            Shape.TOWER -> {
                head(18f, 32f, 14f)
                table(18f, 42f, w - 18f, h - 12f, ((h - 54f) / 28f).toInt().coerceIn(3, 14), 1)
            }
            Shape.WIDE -> {
                head(20f, 32f, 15f)
                table(20f, 40f, w - 20f, h - 12f, ((h - 52f) / 24f).toInt().coerceIn(2, 7), 2)
            }
            Shape.BIG -> {
                head(22f, 36f, 17f)
                val fit = ((h - 62f) / 30f).toInt().coerceAtLeast(4)
                val one = fit >= rows.size
                table(22f, 48f, w - 22f, h - 14f, min(fit, if (one) rows.size else ceil(rows.size / 2f).toInt()), if (one) 1 else 2)
            }
        }
    }

    private fun head(x: Float, y: Float, size: Float) {
        val used = if (need > 0f) pen.text("${(share * 100).roundToInt()}%", w - x, y, size * 0.9f, 60f, if (share >= 1f) c.done else c.accent, Side.END) else 0f
        pen.text(facts.word(if (w < 210f) "setsShort" else "sets"), x, y, size, w - x * 2 - used - 10f, c.text)
    }

    private fun total(x: Float, y: Float, r: Float, thick: Float) {
        pen.ring(x, y, r, thick, share, c.off, if (share >= 1f) c.done else c.accent)
        pen.mid("${(share * 100).roundToInt()}%", x, y, r * 0.62f, r * 1.45f, c.text, Side.MIDDLE)
    }

    private fun table(l: Float, t: Float, r: Float, b: Float, most: Int, cols: Int) {
        val shown = rows.take(most * cols)
        val tall = min(most, ceil(shown.size / cols.toFloat()).toInt())
        val row = min((b - t) / tall, 52f)
        val top = if (tall < most) t else (t + b - row * tall) / 2
        val gap = 18f
        val wide = (r - l - gap * (cols - 1)) / cols
        shown.forEachIndexed { i, m ->
            val x = l + (i / tall) * (wide + gap)
            val y = top + row * (i % tall)
            val size = (row * 0.42f).coerceIn(10.5f, 13.5f)
            val base = y + row / 2 + size * 0.1f
            val goal = if (m.target > 0f) "/${m.goal}" else ""
            val used = pen.duo(m.label, goal, x + wide, base, size, size * 0.86f, 0f, if (m.done) c.done else c.text, c.faint, Side.END)
            pen.text(m.name, x, base, size, wide - used - 8f, c.text)
            pen.bar(x, base + size * 0.62f, x + wide, (row * 0.13f).coerceIn(3.5f, 5.5f), m.share, c.off, if (m.done) c.done else c.text)
        }
    }
}

class KcalArt(pen: Pen, facts: WidgetFacts) : WidgetArt(pen, facts) {
    private val food = facts.food
    private val tints = listOf(c.protein, c.carbs, c.fat)
    private val icons = listOf("egg", "grains", "drop")

    override fun draw() {
        if (food == null) return notice(facts.notice)
        val state = facts.word(if (food.over) "over" else "left")
        when (pen.shape) {
            Shape.TINY -> {
                val r = min(w, h) / 2 - 10.5f
                ring(w / 2, h / 2, r, 6f)
                pen.mid(food.left, w / 2, h / 2, r * 0.68f, r * 1.4f, paint(), Side.MIDDLE)
            }
            Shape.STRIP -> {
                val r = min(h / 2 - 11f, 26f)
                ring(16f + r, h / 2, r, 6f)
                pen.icon("flame", 16f + r, h / 2, r * 0.9f, c.warn)
                pen.text(food.left, 30f + r * 2, h / 2 + 3f, 24f, w - 46f - r * 2, paint())
                pen.text(state, 30f + r * 2, h / 2 + 18f, 11.5f, w - 46f - r * 2, c.soft)
            }
            Shape.ROW -> {
                val r = min(h / 2 - 10f, 29f)
                ring(17f + r, h / 2, r, 6f)
                pen.mid(food.left, 17f + r, h / 2, r * 0.66f, r * 1.42f, paint(), Side.MIDDLE)
                val from = 34f + r * 2
                val slot = (w - 18f - from + 14f) / 3
                food.macros.forEachIndexed { i, m ->
                    val x = from + slot * i
                    pen.text(m.name, x, h / 2 - 11f, 11f, slot - 14f, c.soft)
                    pair(m.value, "/${m.goal}", x, h / 2 + 8f, 17f, slot - 14f)
                    pen.bar(x, h / 2 + 20f, x + slot - 14f, 5f, m.share, c.off, tints[i])
                }
            }
            Shape.BOX -> {
                val r = min(h * 0.32f, w * 0.34f)
                hero(w / 2, 16f + r, r, 9f, state)
                val slot = (w - 28f) / 3
                food.macros.forEachIndexed { i, m ->
                    pen.icon(icons[i], 14f + slot * i + 9f, h - 18f, 11f, tints[i])
                    pen.bar(14f + slot * i + 19f, h - 18f, 14f + slot * (i + 1) - 5f, 5f, m.share, c.off, tints[i])
                }
            }
            Shape.TOWER -> {
                val r = min(w * 0.35f, h * 0.24f)
                hero(w / 2, 18f + r, r, 10f, state)
                macros(18f, 30f + r * 2, w - 18f, h - 12f)
            }
            Shape.WIDE -> wide(0f, h, state)
            Shape.BIG -> {
                val top = min(h * 0.6f, 205f)
                wide(4f, top, state)
                columns(food.week, 20f, max(top + 12f, h - 170f), w - 20f, h - 14f, c.accent, c.accent)
            }
        }
    }

    private fun paint() = if (food?.over == true) c.danger else c.text

    private fun ring(x: Float, y: Float, r: Float, thick: Float) {
        pen.ring(x, y, r, thick, food!!.share, c.off, if (food.over) c.danger else c.accent)
    }

    private fun hero(x: Float, y: Float, r: Float, thick: Float, state: String) {
        ring(x, y, r, thick)
        pen.text(food!!.left, x, y + r * 0.13f, r * 0.56f, r * 1.42f, paint(), Side.MIDDLE)
        pen.text(state, x, y + r * 0.42f, (r * 0.22f).coerceIn(9.5f, 13f), r * 1.25f, c.soft, Side.MIDDLE)
    }

    private fun wide(t: Float, b: Float, state: String) {
        val r = min((b - t) / 2 - 18f, w * 0.2f)
        hero(20f + r, (t + b) / 2, r, 10f, state)
        val x = 20f + r * 2 + 24f
        val tall = min(b - t - 24f, 140f)
        val top = (t + b - tall) / 2
        pen.icon("flame", x + 7f, top + 13f, 17f, c.warn)
        pair(food!!.eaten, "/ ${food.goal}", x + 20f, top + 20f, 20f, w - x - 42f)
        macros(x, top + 28f, w - 22f, top + tall)
    }

    private fun macros(l: Float, t: Float, r: Float, b: Float) {
        val row = min((b - t) / 3, 42f)
        val top = (t + b - row * 3) / 2
        food!!.macros.forEachIndexed { i, m ->
            val y = top + row * i + row * 0.46f
            pen.icon(icons[i], l + 5.5f, y - 4f, 13f, tints[i])
            val tight = r - l < 125f
            val goal = if (tight) "/${m.goal}" else "/ ${m.goal} g"
            val used = pen.duo(m.value, goal, r, y, if (tight) 11.5f else 12.5f, if (tight) 10f else 11f, if (tight) 1f else 3f, c.text, c.faint, Side.END)
            pen.text(m.name, l + 16f, y, if (tight) 11f else 12f, r - l - used - 22f, c.soft)
            pen.bar(l, y + min(9f, row * 0.27f), r, 5.5f, m.share, c.off, tints[i])
        }
    }
}

class TodayArt(pen: Pen, facts: WidgetFacts, private val mini: Boolean) : WidgetArt(pen, facts) {
    private val plan = facts.plan(0)
    private val done = if (plan == null) facts.done(0) else plan.done
    private val rest = plan == null && !done
    private val name = plan?.title ?: facts.word(if (done) "ready" else "rest")

    override fun draw() {
        if (slim) return tower()
        val alone = coming(1).isEmpty()
        when (if (alone && pen.shape in setOf(Shape.TOWER, Shape.WIDE, Shape.BIG)) Shape.BOX else pen.shape) {
            Shape.TINY -> {
                val side = min(w, h)
                if (mini || plan == null) return mark(w / 2, h / 2, side * 0.32f)
                mark(w / 2, h * 0.39f, side * 0.24f)
                pen.text(name, w / 2, h * 0.83f, side * 0.15f, w - 12f, c.text, Side.MIDDLE)
            }
            Shape.STRIP -> {
                val r = min(h * 0.29f, 23f)
                mark(17f + r, h / 2, r)
                named(28f + r * 2, h / 2, w - 42f - r * 2, 15f)
            }
            Shape.ROW -> {
                val r = min(h * 0.31f, 25f)
                mark(20f + r, h / 2, r)
                val split = w * 0.58f
                named(34f + r * 2, h / 2, split - 40f - r * 2, 17f)
                val next = coming(1).firstOrNull()
                if (next != null) {
                    pen.text(next.first, split + 14f, h / 2 - 5f, 11.5f, w - split - 32f, c.faint)
                    pen.text(next.second, split + 14f, h / 2 + 13f, 14f, w - split - 32f, c.soft)
                }
            }
            Shape.BOX -> {
                val r = min(min(w, h) * 0.22f, 46f)
                val rows = pen.split(name, 16f, w - 30f, 2)
                val top = h / 2 - (r * 2 + 14f + rows.size * 18.5f) / 2
                mark(w / 2, top + r, r)
                rows.forEachIndexed { i, row -> pen.text(row, w / 2, top + r * 2 + 27f + i * 18.5f, 16f, w - 30f, c.text, Side.MIDDLE) }
            }
            Shape.TOWER -> {
                val r = min(w * 0.2f, 34f)
                mark(w / 2, 20f + r, r)
                val used = pen.lines(name, w / 2, r * 2 + 44f, 16f, w - 30f, 2, c.text, Side.MIDDLE)
                next(18f, r * 2 + 44f + used * 18.5f, w - 18f, h - 12f, 13f)
            }
            Shape.WIDE -> {
                val split = w * 0.44f
                val r = min(h * 0.22f, 36f)
                val rows = pen.split(name, 16f, split - 30f, 2)
                val top = h / 2 - (r * 2 + 14f + rows.size * 18.5f) / 2
                mark(split / 2 + 4f, top + r, r)
                rows.forEachIndexed { i, row -> pen.text(row, split / 2 + 4f, top + r * 2 + 27f + i * 18.5f, 16f, split - 30f, c.text, Side.MIDDLE) }
                next(split + 14f, 16f, w - 20f, h - 16f, 14f)
            }
            Shape.BIG -> {
                val r = 26f
                mark(22f + r, 22f + r, r)
                named(38f + r * 2, 22f + r, w - 60f - r * 2, 21f)
                next(24f, 88f, w - 24f, h - 14f, 14.5f)
            }
        }
    }

    private fun tower() {
        val r = w * 0.31f
        val room = w - 12f
        val fits = name.split(' ').all { pen.wide(it, 12f) * Pen.TIGHT <= room }
        val rows = if (mini || !fits) emptyList() else pen.split(name, 12f, room, 4)
        val top = h / 2 - (r * 2 + if (rows.isEmpty()) 0f else 10f + rows.size * 14f) / 2
        mark(w / 2, top + r, r)
        rows.forEachIndexed { i, row -> pen.text(row, w / 2, top + r * 2 + 20f + i * 14f, 12f, room, c.text, Side.MIDDLE) }
    }

    private fun mark(x: Float, y: Float, r: Float) {
        when {
            done -> {
                pen.dot(x, y, r, c.accent)
                pen.icon("check", x, y, r * 1.1f, shade())
            }
            rest -> {
                pen.dot(x, y, r, pen.fade(c.done, 0.2f))
                pen.icon("cup", x, y, r * 0.98f, c.done)
            }
            else -> {
                pen.hoop(x, y, r, max(2f, r * 0.11f), c.accent)
                pen.icon("barbell", x, y, r * 1.05f, c.accent)
            }
        }
    }

    private fun named(x: Float, y: Float, room: Float, size: Float) {
        pen.text(facts.word("today"), x, y - size * 0.32f, size * 0.74f, room, c.faint)
        pen.text(name, x, y + size * 0.84f, size, room, c.text)
    }

    private fun coming(most: Int): List<Triple<String, String, String>> = (1..13).mapNotNull { i ->
        facts.plan(i)?.let { Triple(if (i == 1) facts.word("tomorrow") else facts.weekday(i), it.title, it.detail) }
    }.take(most)

    private fun next(l: Float, t: Float, r: Float, b: Float, size: Float) {
        val rows = coming(((b - t) / (size * 1.75f)).toInt().coerceIn(1, 7))
        val row = min((b - t) / max(1, rows.size), size * 2.9f)
        val top = (t + b - row * rows.size) / 2
        val side = min((r - l) * 0.42f, rows.maxOfOrNull { pen.wide(it.first, size * 0.84f) } ?: 0f)
        rows.forEachIndexed { i, (day, title, detail) ->
            val y = top + row * (i + 0.5f)
            pen.mid(day, l, y, size * 0.84f, side, c.faint)
            val more = if (r - l > 215f) pen.mid(detail, r, y, size * 0.82f, (r - l) * 0.34f, c.faint, Side.END) + 10f else 0f
            pen.mid(title, l + side + 12f, y, size, r - l - side - 12f - more, if (i == 0) c.text else c.soft)
        }
    }
}

class SessionArt(pen: Pen, facts: WidgetFacts, private val load: (String) -> Bitmap?) : WidgetArt(pen, facts) {
    private val plan = facts.plan(0)
    private val done = if (plan == null) facts.done(0) else plan.done
    private val open = !done && (plan != null || !facts.planned)
    private val name = plan?.title ?: facts.word(if (done) "ready" else if (open) "choose" else "rest")
    private val blank = plan == null && (1..13).none { facts.plan(it) != null }
    private val soon = (1..13).firstNotNullOfOrNull { i ->
        facts.plan(i)?.let { "${if (i == 1) facts.word("tomorrow") else facts.weekday(i)} · ${it.title}" }
    }.orEmpty()
    private val detail = when {
        open -> plan?.detail.orEmpty()
        pen.shape in setOf(Shape.BOX, Shape.TOWER, Shape.WIDE) -> soon
        done && plan != null -> facts.word("ready")
        pen.shape == Shape.BIG -> facts.word("recover")
        else -> soon
    }

    override fun draw() {
        if (blank && pen.shape in setOf(Shape.BOX, Shape.TOWER, Shape.WIDE, Shape.BIG)) return alone()
        when (pen.shape) {
            Shape.TINY -> knob(w / 2, h / 2, min(w, h) * 0.33f, true)
            Shape.STRIP -> {
                val r = min(h * 0.29f, 23f)
                knob(w - 15f - r, h / 2, r, false)
                label(17f, h / 2, w - 42f - r * 2, 15.5f)
            }
            Shape.ROW -> {
                val wide = if (open && !blank) min(w * 0.34f, pen.wide(facts.word("start"), 14f) + 50f) else 46f
                if (open && !blank) button(w - 16f - wide, h / 2 - 21f, w - 16f, h / 2 + 21f) else knob(w - 39f, h / 2, 23f, false)
                label(20f, h / 2, w - wide - 50f, 18f)
            }
            Shape.BOX -> {
                heading(18f, 31f, w - 34f, if (h > 145f) 2 else 1)
                foot(14f, w - 14f)
            }
            Shape.TOWER -> {
                val y = heading(18f, 32f, w - 34f, 2)
                if (plan == null) later(18f, y + 10f, w - 16f, h - 62f) else list(18f, y + 10f, w - 16f, h - 62f, 1, false)
                foot(14f, w - 14f)
            }
            Shape.WIDE -> {
                val split = w * 0.45f
                heading(22f, 34f, split - 26f, if (h > 145f) 2 else 1)
                foot(18f, split)
                if (plan == null) later(split + 18f, 14f, w - 20f, h - 14f) else list(split + 18f, 12f, w - 18f, h - 12f, 1, true)
            }
            Shape.BIG -> {
                val wide = if (open) min(w * 0.4f, pen.wide(facts.word("start"), 14.5f) + 54f) else 46f
                if (open) button(w - 18f - wide, 20f, w - 18f, 62f) else knob(w - 43f, 41f, 23f, false)
                val room = w - wide - 52f
                pen.text(facts.word("today"), 22f, 28f, 12f, room, c.faint)
                pen.text(name, 22f, 51f, 22f, room, c.text)
                pen.text(detail, 22f, 68f, 12.5f, room, c.soft)
                val fit = ((h - 94f) / 34f).toInt()
                if (plan?.items.isNullOrEmpty()) {
                    later(22f, 84f, w - 22f, h - 16f)
                } else {
                    list(20f, 80f, w - 18f, h - 13f, if ((plan?.items?.size ?: 0) > fit && w > 280f) 2 else 1, true)
                }
            }
        }
    }

    private fun alone() {
        val r = min(min(w, h) * 0.24f, 50f)
        val rows = pen.split(name, 16f, w - 30f, 2)
        val top = h / 2 - (r * 2 + 14f + rows.size * 18.5f) / 2
        knob(w / 2, top + r, r, true)
        rows.forEachIndexed { i, row -> pen.text(row, w / 2, top + r * 2 + 27f + i * 18.5f, 16f, w - 30f, c.text, Side.MIDDLE) }
    }

    private fun heading(x: Float, y: Float, room: Float, most: Int): Float {
        pen.text(facts.word("today"), x, y, 12f, room, c.faint)
        val size = if (pen.wide(name, 20f) <= room * 1.1f) 20f else 16f
        val used = pen.lines(name, x, y + 4f + size, size, room, most, c.text)
        val low = y + 4f + size + used * size * 1.16f - if (size > 16f) 4f else 2f
        if (low < h - 58f) pen.text(detail, x, low, 12f, room, c.soft)
        return low
    }

    private fun later(l: Float, t: Float, r: Float, b: Float) {
        val rows = (1..13).mapNotNull { i -> facts.plan(i)?.let { (if (i == 1) facts.word("tomorrow") else facts.weekday(i)) to it } }
            .take(((b - t) / 26f).toInt().coerceIn(1, 7))
        val row = min((b - t) / max(1, rows.size), 42f)
        rows.forEachIndexed { i, (day, plan) ->
            val y = t + row * (i + 0.5f)
            val side = if (r - l < 180f) 46f else 58f
            pen.mid(day, l, y, 12f, side, c.faint)
            val used = if (r - l < 215f) 0f else pen.mid(plan.detail, r, y, 11.5f, (r - l) * 0.32f, c.faint, Side.END) + 10f
            pen.mid(plan.title, l + side + 9f, y, if (r - l < 180f) 13f else 14.5f, r - l - side - 9f - used, if (i == 0) c.text else c.soft)
        }
    }

    private fun label(x: Float, y: Float, room: Float, size: Float) {
        if (detail.isEmpty()) {
            val rows = pen.split(name, size, room, 2)
            pen.lines(name, x, y + size * 0.355f - (rows.size - 1) * size * 0.58f, size, room, 2, c.text)
            return
        }
        pen.text(name, x, y - 1f, size, room, c.text)
        pen.text(detail, x, y + size * 0.95f, size * 0.74f, room, c.soft)
    }

    private fun knob(x: Float, y: Float, r: Float, all: Boolean) {
        when {
            done -> {
                pen.dot(x, y, r, c.done)
                pen.icon("check", x, y, r * 1.05f, shade())
            }
            !open -> {
                pen.dot(x, y, r, pen.fade(c.done, 0.2f))
                pen.icon("cup", x, y, r * 0.98f, c.done)
            }
            else -> {
                pen.dot(x, y, r, c.ember)
                pen.icon("play", x + r * 0.07f, y, r * 0.86f, c.onEmber)
                if (all) hit("play", 0f, 0f, w, h) else hit("play", x - r - 12f, 0f, w, h)
            }
        }
    }

    private fun button(l: Float, t: Float, r: Float, b: Float) {
        val word = facts.word("start")
        val size = 14.5f
        pen.box(l, t, r, b, (b - t) / 2, c.ember)
        val room = r - l - 44f
        val used = min(room, pen.wide(word, size))
        val from = (l + r - used - 18f) / 2
        pen.icon("play", from + 5f, (t + b) / 2, 14f, c.onEmber)
        pen.mid(word, from + 18f, (t + b) / 2, size, room, c.onEmber)
        hit("play", l - 6f, t - 6f, r + 6f, b + 8f)
    }

    private fun foot(l: Float, r: Float) {
        val tall = if (h < 145f) 34f else 40f
        val t = h - 14f - tall
        if (open) return button(l, t, r, h - 14f)
        val y = t + tall / 2
        val x = l + 8f
        pen.icon(if (done) "check" else "cup", x + 8f, y, 18f, c.done)
        pen.mid(if (done && plan == null) soon else if (done) facts.word("ready") else facts.word("recover"), x + 25f, y, 13f, r - x - 30f, c.done)
    }

    private fun list(l: Float, t: Float, r: Float, b: Float, cols: Int, art: Boolean) {
        val all = plan?.items ?: return
        val most = ((b - t) / if (art) 30f else 21f).toInt()
        if (most < 1 || all.isEmpty()) return
        val gap = 16f
        val wide = (r - l - gap * (cols - 1)) / cols
        val shown = all.take(most * cols)
        val tall = ceil(shown.size / cols.toFloat()).toInt()
        val row = min((b - t) / tall, if (art) (if (cols == 1 && wide > 200f) 72f else 46f) else 27f)
        val top = if (cols == 1 && tall < most) t + min(6f, (b - t - row * tall) / 2) else (t + b - row * tall) / 2
        shown.forEachIndexed { i, item ->
            val x = l + (i / tall) * (wide + gap)
            val y = top + row * (i % tall + 0.5f)
            var from = x
            if (art) {
                val side = min(row - if (row > 50f) 12f else 4f, 56f)
                pen.box(x, y - side / 2, x + side, y + side / 2, side * 0.3f, pen.fade(c.off, 0.6f))
                val image = item.art?.let(load)
                if (image != null) {
                    pen.fit(image, x + 3f, y - side / 2 + 3f, x + side - 3f, y + side / 2 - 3f, c.text)
                } else {
                    pen.icon("barbell", x + side / 2, y, side * 0.5f, c.soft)
                }
                from += side + if (side > 44f) 13f else 9f
            }
            if (art && row >= 28f && wide < 200f) {
                pen.text(item.name, from, y - 1f, 12.5f, x + wide - from, c.text)
                pen.text(item.sets, from, y + 12f, 10.5f, x + wide - from, c.soft)
            } else {
                val used = if (wide < 130f) 0f else pen.mid(item.sets, x + wide, y, 11.5f, wide * 0.34f, c.soft, Side.END)
                pen.mid(item.name, from, y, 13f, x + wide - from - if (used > 0f) used + 8f else 0f, if (art) c.text else c.soft)
            }
        }
    }
}

class VesselState(
    val value: String,
    val goal: String,
    val pill: String,
    val title: String,
    val icon: String,
    val share: Float,
    val done: Boolean,
    val step: Float,
    val tone: Int,
    val week: List<Float>,
    val adds: Boolean
)

class VesselArt(pen: Pen, facts: WidgetFacts, private val frame: Bitmap?, private val state: VesselState?) : WidgetArt(pen, facts) {
    private val tint = state?.tone ?: c.accent
    private val number = if (state?.done == true) c.done else c.text

    override fun draw() {
        if (state == null || frame == null) return notice(facts.notice)
        when (pen.shape) {
            Shape.TINY -> {
                val used = bottle(9f, 8f, h - 8f)
                pen.mid(state.value, 9f + used + (w - 13f - used) / 2, h / 2, 17f, w - used - 20f, number, Side.MIDDLE)
                hit("add", 0f, 0f, w, h)
            }
            Shape.STRIP -> {
                val used = bottle(12f, 7f, h - 7f)
                val x = 12f + used + 10f
                val r = min(h * 0.25f, 19f)
                pen.text(state.value, x, h / 2 + 4f, 25f, w - x - r * 2 - 22f, number)
                pen.text(state.goal, x, h / 2 + 19f, 11.5f, w - x - r * 2 - 22f, c.soft)
                plus(w - 13f - r, h / 2, r)
                hit("add", 0f, 0f, x - 4f, h)
                hit("add", w - r * 2 - 22f, 0f, w, h)
            }
            Shape.ROW -> {
                val used = bottle(16f, 7f, h - 7f)
                val x = 16f + used + 14f
                val wide = min(w * 0.3f, pen.wide(state.pill, 13.5f) + 28f)
                pair(state.value, state.goal, x, h / 2 + 5f, 28f, w - x - wide - 34f, number)
                pips(x, h / 2 + 19f, w - wide - 34f, 7f)
                pill(w - 16f - wide, h / 2 - 20f, w - 16f, h / 2 + 20f)
                hit("add", 0f, 0f, x - 4f, h)
            }
            Shape.BOX -> {
                val used = bottle(12f, 11f, h - 11f)
                side(12f + used + 8f, 0f, w - 15f, h)
                hit("add", 0f, 0f, 12f + used + 4f, h)
            }
            Shape.TOWER -> {
                val low = h - 112f
                val used = size(14f, low)
                bottle((w - used) / 2, 14f, low)
                hit("add", 0f, 0f, w, low)
                pair(state.value, state.goal, 20f, low + 36f, 32f, w - 40f, number)
                pips(20f, low + 51f, w - 20f, 7f)
                pill(16f, h - 50f, w - 16f, h - 14f)
            }
            Shape.WIDE -> {
                val used = bottle(18f, 11f, h - 11f)
                val x = 18f + used + 14f
                val mid = if (w > 270f) w * 0.6f else w - 20f
                side(x, 0f, mid, h)
                if (w > 270f) columns(state.week, mid + 22f, 24f, w - 18f, h - 17f, tint)
                hit("add", 0f, 0f, x - 6f, h)
            }
            Shape.BIG -> {
                val low = if (h > 330f) h * 0.6f else h - 16f
                val used = bottle(20f, 16f, low)
                val x = 20f + used + 20f
                pen.icon(state.icon, x + 6f, 36f, 16f, tint)
                pen.text(state.title, x + 18f, 41f, 14f, w - x - 40f, c.soft)
                pair(state.value, state.goal, x, 86f, 42f, w - x - 22f, number)
                pips(x, 105f, w - 22f, 8f)
                pill(x, 120f, w - 22f, 156f)
                if (h > 330f) {
                    columns(state.week, 20f, low + 16f, w - 20f, h - 16f, tint)
                } else if (h > 205f) {
                    columns(state.week, x - 4f, 172f, w - 18f, h - 15f, tint)
                }
                hit("add", 0f, 0f, x - 8f, low)
            }
        }
    }

    private fun size(t: Float, b: Float) = (b - t) * frame!!.width / frame.height

    private fun bottle(x: Float, t: Float, b: Float): Float {
        val wide = size(t, b)
        pen.fit(frame!!, x, t, x + wide, b)
        return wide
    }

    private fun side(l: Float, t: Float, r: Float, b: Float) {
        val low = b - 14f
        pen.icon(state!!.icon, l + 5.5f, t + 24f, 14f, tint)
        pen.text(state.title, l + 15f, t + 28.5f, 12f, r - l - 15f, c.soft)
        val big = min(37f, (b - t) * 0.225f)
        val tall = min(30f, (b - t) * 0.2f)
        val line = low - tall - 13f
        if (r - l > 100f) {
            pair(state.value, state.goal, l, line - 17f, big, r - l, number)
        } else {
            pen.text(state.value, l, line - 28f, big, r - l, number)
            pen.text(state.goal, l, line - 10f, 12f, r - l, c.soft)
        }
        pips(l, line, r, 6.5f)
        pill(l, low - tall, r, low)
    }

    private fun pips(l: Float, y: Float, r: Float, thick: Float) {
        val color = if (state!!.done) c.done else tint
        val n = if (state.step > 0f) ceil(1f / state.step - 0.05f).toInt() else 0
        val gap = 3f
        val slot = if (n > 0) (r - l + gap) / n else 0f
        if (n !in 2..16 || slot - gap < thick) return pen.bar(l, y, r, thick, state.share, c.off, color)
        for (i in 0 until n) {
            val x = l + slot * i
            pen.bar(x, y, x + slot - gap, thick, 0f, c.off, color)
            val part = (state.share / state.step - i).coerceIn(0f, 1f)
            if (state.share >= 1f || part > 0.05f) {
                pen.box(x, y - thick / 2, x + (slot - gap) * if (state.share >= 1f) 1f else max(part, thick / (slot - gap)), y + thick / 2, thick / 2, color)
            }
        }
    }

    private fun plus(x: Float, y: Float, r: Float) {
        pen.dot(x, y, r, pen.fade(tint, 0.18f))
        pen.icon(if (state!!.adds) "plus" else state.icon, x, y, r * 0.95f, tint)
    }

    private fun pill(l: Float, t: Float, r: Float, b: Float) {
        pen.box(l, t, r, b, (b - t) / 2, pen.fade(tint, 0.18f))
        val size = min(14f, (b - t) * 0.46f)
        val room = r - l - 16f
        if (pen.wide(state!!.pill, size * Pen.TIGHT) > room) pen.icon(if (state.adds) "plus" else state.icon, (l + r) / 2, (t + b) / 2, size * 1.3f, tint)
        else pen.mid(state.pill, (l + r) / 2, (t + b) / 2, size, room, tint, Side.MIDDLE)
        hit("add", l - 5f, t - 5f, r + 5f, b + 14f)
    }
}
