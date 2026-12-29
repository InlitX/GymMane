package com.gymmane.app

import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.Path
import android.graphics.PorterDuff
import android.graphics.PorterDuffColorFilter
import android.graphics.Rect
import android.graphics.RectF
import android.graphics.Typeface
import kotlin.math.max
import kotlin.math.min
import kotlin.math.roundToInt

enum class Shape { TINY, STRIP, ROW, BOX, TOWER, WIDE, BIG }

enum class Side { START, MIDDLE, END }

class Tones(
    val text: Int,
    val soft: Int,
    val faint: Int,
    val off: Int,
    val accent: Int,
    val done: Int,
    val ember: Int,
    val onEmber: Int,
    val danger: Int,
    val water: Int,
    val protein: Int,
    val carbs: Int,
    val fat: Int,
    val warn: Int,
    val heat: List<Int>
)

fun shapeOf(w: Float, h: Float): Shape = when {
    h < 105f && w < 105f -> Shape.TINY
    h < 105f && w < 210f -> Shape.STRIP
    h < 105f -> Shape.ROW
    w < 210f && h > w * 1.35f && h > 190f -> Shape.TOWER
    w < 210f -> Shape.BOX
    h < 200f -> Shape.WIDE
    else -> Shape.BIG
}

class Pen(
    private val canvas: Canvas,
    val w: Float,
    val h: Float,
    val tones: Tones,
    private val font: Typeface,
    val rtl: Boolean
) {
    val shape = shapeOf(w, h)
    private val fill = Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG)
    private val line = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        style = Paint.Style.STROKE
        strokeCap = Paint.Cap.ROUND
    }
    private val ink = Paint(Paint.ANTI_ALIAS_FLAG).apply { typeface = font }

    private fun flip(x: Float) = if (rtl) w - x else x

    private fun area(l: Float, t: Float, r: Float, b: Float) = if (rtl) RectF(w - r, t, w - l, b) else RectF(l, t, r, b)

    fun wide(value: String, size: Float): Float {
        ink.textSize = size
        return ink.measureText(value)
    }

    fun text(value: String, x: Float, y: Float, size: Float, room: Float, color: Int, side: Side = Side.START): Float {
        if (value.isEmpty() || room <= 0f) return 0f
        ink.color = color
        ink.textSize = size
        var shown = value
        var used = ink.measureText(shown)
        if (used > room) {
            ink.textSize = max(size * room / used, size * TIGHT)
            used = ink.measureText(shown)
            if (used > room * 1.01f) {
                var end = value.length
                while (end > 1 && used > room) {
                    end = value.offsetByCodePoints(end, -1)
                    shown = value.substring(0, end).trimEnd() + "…"
                    used = ink.measureText(shown)
                }
            }
        }
        val at = when (side) {
            Side.MIDDLE -> flip(x) - used / 2
            Side.START -> if (rtl) flip(x) - used else x
            Side.END -> if (rtl) flip(x) else x - used
        }
        canvas.drawText(shown, at, y, ink)
        return used
    }

    fun duo(big: String, small: String, x: Float, y: Float, size: Float, less: Float, gap: Float, tint: Int, soft: Int, side: Side = Side.START): Float {
        val a = wide(big, size)
        val b = wide(small, less)
        val full = a + gap + b
        val start = when (side) {
            Side.START -> x
            Side.MIDDLE -> x - full / 2
            Side.END -> x - full
        }
        val swap = rtl && small.startsWith("/")
        text(big, if (swap) start + b + gap else start, y, size, a + 1f, tint)
        text(small, if (swap) start else start + a + gap, y, less, b + 1f, soft)
        return full
    }

    fun mid(value: String, x: Float, y: Float, size: Float, room: Float, color: Int, side: Side = Side.START): Float {
        val used = wide(value, size)
        val real = if (used > room && used > 0f) max(size * room / used, size * TIGHT) else size
        return text(value, x, y + real * 0.355f, size, room, color, side)
    }

    fun lines(value: String, x: Float, y: Float, size: Float, room: Float, most: Int, color: Int, side: Side = Side.START): Int {
        val rows = split(value, size, room, most)
        rows.forEachIndexed { i, row -> text(row, x, y + i * size * 1.16f, size, room, color, side) }
        return rows.size
    }

    fun split(value: String, size: Float, room: Float, most: Int): List<String> {
        if (wide(value, size) <= room || most < 2) return listOf(value)
        val out = mutableListOf<String>()
        var row = ""
        for (word in value.split(' ').filter { it.isNotEmpty() }) {
            val next = if (row.isEmpty()) word else "$row $word"
            if (row.isEmpty() || out.size == most - 1 || wide(next, size) <= room) {
                row = next
            } else {
                out += row
                row = word
            }
        }
        if (row.isNotEmpty()) out += row
        return out
    }

    fun box(l: Float, t: Float, r: Float, b: Float, radius: Float, color: Int) {
        fill.color = color
        val round = min(radius, min(r - l, b - t) / 2)
        canvas.drawRoundRect(area(l, t, r, b), round, round, fill)
    }

    fun frame(l: Float, t: Float, r: Float, b: Float, radius: Float, thick: Float, color: Int) {
        line.color = color
        line.strokeWidth = thick
        canvas.drawRoundRect(area(l + thick / 2, t + thick / 2, r - thick / 2, b - thick / 2), radius, radius, line)
    }

    fun dot(x: Float, y: Float, r: Float, color: Int) = box(x - r, y - r, x + r, y + r, r, color)

    fun hoop(x: Float, y: Float, r: Float, thick: Float, color: Int) = frame(x - r, y - r, x + r, y + r, r - thick / 2, thick, color)

    fun arc(x: Float, y: Float, r: Float, thick: Float, from: Float, sweep: Float, color: Int) {
        line.color = color
        line.strokeWidth = thick
        val cx = flip(x)
        val turn = if (rtl) -1 else 1
        canvas.drawArc(RectF(cx - r, y - r, cx + r, y + r), -90f + from * turn, sweep * turn, false, line)
    }

    fun ring(x: Float, y: Float, r: Float, thick: Float, share: Float, off: Int, color: Int) {
        arc(x, y, r, thick, 0f, 360f, off)
        if (share > 0f) arc(x, y, r, thick, 0f, 360f * share.coerceIn(0.02f, 1f), color)
    }

    fun parts(x: Float, y: Float, r: Float, thick: Float, done: Int, total: Int, off: Int, color: Int) {
        if (total !in 2..14) {
            ring(x, y, r, thick, if (total <= 0) 0f else min(1f, done.toFloat() / total), off, color)
            return
        }
        val cap = thick / r * 180f / Math.PI.toFloat()
        val slot = 360f / total
        val gap = cap + max(3f, cap * 0.45f)
        for (i in 0 until total) arc(x, y, r, thick, slot * i + gap / 2, max(0.1f, slot - gap), if (i < done) color else off)
    }

    fun bar(l: Float, y: Float, r: Float, thick: Float, share: Float, off: Int, color: Int) {
        box(l, y - thick / 2, r, y + thick / 2, thick / 2, off)
        if (share > 0f) box(l, y - thick / 2, l + max(thick, (r - l) * min(1f, share)), y + thick / 2, thick / 2, color)
    }

    fun icon(name: String, x: Float, y: Float, size: Float, color: Int) {
        val path = WidgetIcons.of(name) ?: return
        fill.color = color
        canvas.save()
        canvas.translate(flip(x), y)
        canvas.scale(size / 256f, size / 256f)
        canvas.translate(-128f, -128f)
        canvas.drawPath(path, fill)
        canvas.restore()
    }

    fun picture(image: Bitmap, l: Float, t: Float, r: Float, b: Float, from: Rect? = null, tint: Int? = null) {
        fill.color = -0x1
        if (tint != null) fill.colorFilter = PorterDuffColorFilter(tint, PorterDuff.Mode.SRC_IN)
        canvas.drawBitmap(image, from, area(l, t, r, b), fill)
        fill.colorFilter = null
    }

    fun fit(image: Bitmap, l: Float, t: Float, r: Float, b: Float, tint: Int? = null) {
        val k = min((r - l) / image.width, (b - t) / image.height)
        val x = (l + r - image.width * k) / 2
        val y = (t + b - image.height * k) / 2
        picture(image, x, y, x + image.width * k, y + image.height * k, null, tint)
    }

    fun fade(color: Int, by: Float) = (color and 0xFFFFFF) or (((color ushr 24) * by).roundToInt().coerceIn(0, 255) shl 24)

    companion object {
        const val TIGHT = 0.8f
    }
}

object WidgetIcons {
    private val made = HashMap<String, Path>()

    fun of(name: String): Path? = made[name] ?: shapes[name]?.let { trace(it) }?.also { made[name] = it }

    private fun trace(raw: String): Path {
        val path = Path()
        val at = raw.split(' ')
        var i = 0
        fun n() = at[i++].toFloat()
        while (i < at.size) {
            when (at[i++]) {
                "M" -> path.moveTo(n(), n())
                "L" -> path.lineTo(n(), n())
                "Q" -> path.quadTo(n(), n(), n(), n())
                "C" -> path.cubicTo(n(), n(), n(), n(), n(), n())
                "Z" -> path.close()
            }
        }
        return path
    }

    private val shapes = mapOf(
        "flame" to "M 143.5 21.8 Q 142.3 21 141 20.5 Q 139.8 20 138.3 20 Q 135.8 20 133.6 21.5 Q 131.5 23 130.8 25.3 L 130.8 25.3 L 108.8 85.8 L 84.5 62.3 Q 83.5 61.3 82.1 60.6 Q 80.8 60 79 60 Q 77 60 75.4 60.9 Q 73.8 61.8 72.8 63.3 L 72.8 63.3 Q 64.5 73.8 58.5 84.5 Q 52.3 95 48.1 105.8 Q 44 116.5 42 127 Q 40 137.5 40 148 Q 40 166.3 47 182.3 Q 53.8 198.3 65.8 210.3 Q 77.8 222.3 93.8 229 Q 109.8 236 128 236 Q 146.3 236 162.3 229 Q 178.3 222.3 190.3 210.3 Q 202.3 198.3 209 182.3 Q 216 166.3 216 148 L 216 148 Q 216 125.8 207.8 105.8 Q 199.5 85.8 187.9 69.4 Q 176.3 53 164 40.8 Q 151.5 28.8 143.5 21.8 L 143.5 21.8 Z M 184 157.3 Q 180.5 175.3 167.9 187.9 Q 155.3 200.5 137.8 203.8 L 137.3 204 Q 137 204 136.8 204 Q 136.5 204 136 204 Q 136 204 136 204 Q 136 204 136 204 L 136 204 Q 132.8 204 130.4 201.6 Q 128 199.3 128 196 Q 128 193 129.9 190.8 Q 131.8 188.5 134.8 188 L 134.8 188 Q 147 186 156.5 176.5 Q 166 167 168 154.8 Q 168.5 151.8 170.8 149.9 Q 173 148 176 148 Q 179.3 148 181.6 150.4 Q 184 152.8 184 156 Q 184 156.3 184 156.6 Q 184 157 184 157.5 L 184 157.3 L 184 157.3 Z",
        "drop" to "M 174 55.8 Q 164.8 45 154.5 35.6 Q 144.3 26.3 133.3 18 L 132.5 17.5 Q 131.5 16.8 130.4 16.4 Q 129.3 16 128 16 Q 126.8 16 125.5 16.4 Q 124.3 16.8 123.3 17.5 L 123.3 17.5 Q 111.8 26 101.5 35.5 Q 91.3 45 82.3 55.5 L 82 55.8 Q 71.8 67.5 63.8 79.8 Q 56 91.8 50.8 103.9 Q 45.5 116 42.8 128.3 Q 40 140.3 40 152 Q 40 170.3 47 186.3 Q 53.8 202.3 65.8 214.3 Q 77.8 226.3 93.8 233 Q 109.8 240 128 240 Q 146.3 240 162.3 233 Q 178.3 226.3 190.3 214.3 Q 202.3 202.3 209 186.3 Q 216 170.3 216 152 L 216 152 Q 216 140.3 213.3 128.3 Q 210.5 116 205.3 103.9 Q 200 91.8 192.3 79.8 Q 184.3 67.5 174 55.8 L 174 55.8 Z M 183.8 161.3 Q 180.5 179.3 167.9 191.9 Q 155.3 204.5 137.8 207.8 L 137.3 208 Q 137 208 136.6 208 Q 136.3 208 136 208 L 136 208 Q 132.8 208 130.4 205.6 Q 128 203.3 128 200 Q 128 197 129.9 194.8 Q 131.8 192.5 134.8 192 L 134.8 192 Q 147 190 156.5 180.5 Q 166 171 168 158.8 Q 168.5 155.8 170.8 153.9 Q 173 152 176 152 Q 179.3 152 181.6 154.4 Q 184 156.8 184 160 Q 184 160.3 184 160.6 Q 184 161 184 161.5 L 184 161.3 L 183.8 161.3 Z",
        "egg" to "M 216 152 Q 216 170.3 209 186.3 Q 202.3 202.3 190.3 214.3 Q 178.3 226.3 162.3 233 Q 146.3 240 128 240 Q 109.8 240 93.8 233 Q 77.8 226.3 65.8 214.3 Q 53.8 202.3 47 186.3 Q 40 170.3 40 152 L 40 152 Q 40 140.5 42 128.5 Q 44 116.5 47.8 104.8 Q 51.5 93 57 81.5 Q 62.3 70 69.3 59.5 Q 83 39 98.5 27.5 Q 114 16 128 16 Q 142 16 157.5 27.5 Q 173 39 186.8 59.5 Q 193.8 70 199 81.5 Q 204.5 93 208.3 104.8 Q 212 116.5 214 128.5 Q 216 140.5 216 152 Z",
        "grains" to "M 208 60.4 Q 199.5 60.4 191.3 62 Q 183 63.6 175.5 66.6 L 176.3 66.4 Q 165.5 44.1 149 32.9 Q 132.5 21.6 131.5 21.1 Q 130.8 20.9 129.9 20.6 Q 129 20.4 128 20.4 Q 127 20.4 126.1 20.6 Q 125.3 20.9 124.5 21.4 L 124.5 21.1 Q 123.5 21.6 107 32.9 Q 90.5 44.1 79.8 66.4 Q 72.8 63.6 64.6 62 Q 56.5 60.4 48 60.4 Q 48 60.4 48 60.4 Q 48 60.4 48 60.4 L 48 60.4 Q 44.8 60.4 42.4 62.8 Q 40 65.1 40 68.4 L 40 68.4 L 40 148.4 Q 40 164.9 45.8 179.6 Q 51.5 194.4 61.6 206 Q 71.8 217.6 85.5 225.4 Q 99 233.1 115 235.4 L 115.5 235.4 Q 115.5 235.4 115.6 235.5 Q 115.8 235.6 116 235.6 Q 117.8 235.6 118.9 234.4 Q 120 233.1 120 231.6 Q 120 231.4 120 231.4 Q 120 231.4 120 231.4 L 120 231.4 L 120 180.6 Q 120 180.6 120 180.6 Q 120 180.6 120 180.6 Q 120 177.4 122.1 175 Q 124.3 172.6 127.5 172.4 L 127.5 172.4 Q 127.5 172.4 127.6 172.4 Q 127.8 172.4 128 172.4 Q 131.3 172.4 133.6 174.8 Q 136 177.1 136 180.4 Q 136 180.4 136 180.4 Q 136 180.4 136 180.4 L 136 180.4 L 136 231.6 Q 136 231.6 136 231.6 Q 136 231.6 136 231.6 Q 136 233.1 137.1 234.4 Q 138.3 235.6 140 235.6 Q 140.3 235.6 140.4 235.6 Q 140.5 235.6 140.5 235.6 L 140.5 235.6 Q 156.5 233.1 170.5 225.4 Q 184.3 217.6 194.4 206.1 Q 204.5 194.6 210.3 179.6 Q 216 164.9 216 148.4 L 216 68.4 Q 216 65.1 213.6 62.8 Q 211.3 60.4 208 60.4 L 208 60.4 L 208 60.4 Z M 120 153.9 Q 109 138.4 92.5 128.5 Q 76 118.6 56.3 116.9 L 56 116.6 L 56 76.9 Q 69.5 78.4 81.3 84.6 Q 93 90.9 101.6 100.4 Q 110.3 109.9 115 122.1 Q 120 134.6 120 148.4 L 120 148.4 L 120 153.9 Z M 128 111.6 Q 122.5 99.6 113.9 90 Q 105.3 80.4 94.5 73.6 L 94.3 73.4 Q 101 59.1 111.8 50.1 Q 122.5 41.1 128 37.6 Q 133.5 41.1 144.3 50.1 Q 155 59.1 161.8 73.4 Q 150.8 80.4 142.3 90 Q 133.8 99.6 128.3 111.1 L 128 111.6 L 128 111.6 Z M 200 116.6 Q 180 118.6 163.5 128.5 Q 147 138.4 136.3 153.6 L 136 153.9 L 136 148.4 Q 136 134.6 141 122.1 Q 145.8 109.9 154.4 100.4 Q 163 90.9 174.5 84.6 Q 186.3 78.4 199.8 76.9 L 200 76.9 L 200 116.6 Z",
        "bolt" to "M 213.8 125.5 L 101.8 245.5 Q 100.8 246.8 99.3 247.4 Q 97.8 248 96 248 Q 92.8 248 90.4 245.6 Q 88 243.3 88 240 Q 88 239.5 88 239.1 Q 88 238.8 88.3 238.5 L 88.3 238.5 L 102.8 165.3 L 45.3 143.5 Q 43 142.5 41.5 140.5 Q 40 138.5 40 136 Q 40 134.5 40.6 133 Q 41.3 131.5 42.3 130.5 L 42.3 130.5 L 154.3 10.5 Q 155.3 9.3 156.8 8.6 Q 158.3 8 160 8 Q 163.3 8 165.6 10.4 Q 168 12.8 168 16 Q 168 16.3 168 16.8 Q 168 17.3 167.8 17.5 L 168 17.5 L 153.3 91 L 210.8 112.5 Q 213 113.5 214.5 115.5 Q 216 117.5 216 120 Q 216 121.5 215.4 123 Q 214.8 124.5 213.8 125.5 L 213.8 125.5 L 213.8 125.5 Z",
        "play" to "M 216 128 Q 216 128 216 128 Q 216 128 216 128 Q 216 132.3 213.9 135.9 Q 211.8 139.5 208.5 141.5 L 208.5 141.5 L 64.3 229.8 Q 62.5 230.8 60.4 231.4 Q 58.3 232 56 232 Q 53.8 232 51.8 231.5 Q 49.8 231 48 230 L 48 230 Q 44.5 228 42.3 224.3 Q 40 220.5 40 216.3 L 40 39.8 Q 40 35.5 42.3 31.9 Q 44.5 28.3 48 26 L 48 26 Q 49.8 25 51.8 24.5 Q 53.8 24 56 24 Q 58.3 24 60.4 24.6 Q 62.5 25.3 64.5 26.5 L 64.3 26.3 L 208.5 114.5 Q 211.8 116.5 213.9 120.1 Q 216 123.8 216 128 Q 216 128 216 128 Q 216 128 216 128 L 216 128 L 216 128 Z",
        "cup" to "M 200 88 L 24 88 Q 20.8 88 18.4 90.4 Q 16 92.8 16 96 L 16 96 L 16 144 Q 16 154.8 18.3 164.8 Q 20.5 175 24.8 184.1 Q 29 193.3 35 201.3 Q 41 209.3 48.5 216 L 48.5 216 L 24 216 Q 20.8 216 18.4 218.4 Q 16 220.8 16 224 Q 16 227.3 18.4 229.6 Q 20.8 232 24 232 L 24 232 L 200 232 Q 203.3 232 205.6 229.6 Q 208 227.3 208 224 Q 208 220.8 205.6 218.4 Q 203.3 216 200 216 L 200 216 L 175.5 216 Q 184.5 208 191.3 198 Q 198 188 202.3 176.5 L 202.5 176 Q 218.3 175 229.1 163.5 Q 240 152 240 136 L 240 128 Q 240 111.5 228.3 99.8 Q 216.5 88 200 88 L 200 88 L 200 88 Z M 224 136 Q 224 144 219.1 150.4 Q 214.3 156.8 207 159 L 206.8 159 Q 207.3 155.5 207.6 151.8 Q 208 148 208 144 L 208 105.5 Q 215 108 219.5 114.1 Q 224 120.3 224 128 L 224 128 L 224 136 Z M 104 64 L 104 32 Q 104 28.8 106.4 26.4 Q 108.8 24 112 24 Q 115.3 24 117.6 26.4 Q 120 28.8 120 32 L 120 32 L 120 64 Q 120 67.3 117.6 69.6 Q 115.3 72 112 72 Q 108.8 72 106.4 69.6 Q 104 67.3 104 64 L 104 64 Z M 136 64 L 136 32 Q 136 28.8 138.4 26.4 Q 140.8 24 144 24 Q 147.3 24 149.6 26.4 Q 152 28.8 152 32 L 152 32 L 152 64 Q 152 67.3 149.6 69.6 Q 147.3 72 144 72 Q 140.8 72 138.4 69.6 Q 136 67.3 136 64 L 136 64 Z M 72 64 L 72 32 Q 72 28.8 74.4 26.4 Q 76.8 24 80 24 Q 83.3 24 85.6 26.4 Q 88 28.8 88 32 L 88 32 L 88 64 Q 88 67.3 85.6 69.6 Q 83.3 72 80 72 Q 76.8 72 74.4 69.6 Q 72 67.3 72 64 L 72 64 Z",
        "barbell" to "M 200 64 L 200 192 Q 200 198.8 195.4 203.4 Q 190.8 208 184 208 L 184 208 L 168 208 Q 161.3 208 156.6 203.4 Q 152 198.8 152 192 L 152 192 L 152 136 L 104 136 L 104 192 Q 104 198.8 99.4 203.4 Q 94.8 208 88 208 L 88 208 L 72 208 Q 65.3 208 60.6 203.4 Q 56 198.8 56 192 L 56 192 L 56 64 Q 56 57.3 60.6 52.6 Q 65.3 48 72 48 L 72 48 L 88 48 Q 94.8 48 99.4 52.6 Q 104 57.3 104 64 L 104 64 L 104 120 L 152 120 L 152 64 Q 152 57.3 156.6 52.6 Q 161.3 48 168 48 L 168 48 L 184 48 Q 190.8 48 195.4 52.6 Q 200 57.3 200 64 L 200 64 Z M 36 72 L 32 72 Q 25.3 72 20.6 76.6 Q 16 81.3 16 88 L 16 88 L 16 120 L 8.3 120 Q 8.3 120 8.3 120 Q 8.3 120 8.3 120 Q 5 120 2.6 122.1 Q 0.3 124.3 0 127.5 L 0 127.5 Q 0 127.5 0 127.6 Q 0 127.8 0 128 Q 0 131.3 2.4 133.6 Q 4.8 136 8 136 Q 8 136 8 136 Q 8 136 8 136 L 16 136 L 16 168 Q 16 174.8 20.6 179.4 Q 25.3 184 32 184 L 32 184 L 36 184 Q 37.8 184 38.9 182.9 Q 40 181.8 40 180 L 40 180 L 40 76 Q 40 74.3 38.9 73.1 Q 37.8 72 36 72 L 36 72 Z M 256 127.5 Q 255.8 124.3 253.4 122.1 Q 251 120 247.8 120 Q 247.8 120 247.8 120 Q 247.8 120 247.8 120 L 240 120 L 240 88 Q 240 81.3 235.4 76.6 Q 230.8 72 224 72 L 224 72 L 220 72 Q 218.3 72 217.1 73.1 Q 216 74.3 216 76 L 216 76 L 216 180 Q 216 181.8 217.1 182.9 Q 218.3 184 220 184 L 220 184 L 224 184 Q 230.8 184 235.4 179.4 Q 240 174.8 240 168 L 240 168 L 240 136 L 248 136 Q 248 136 248 136 Q 248 136 248 136 Q 251.3 136 253.6 133.6 Q 256 131.3 256 128 Q 256 127.8 256 127.6 Q 256 127.5 256 127.5 L 256 127.5 L 256 127.5 Z",
        "check" to "M 228.5 72.5 L 100.5 200.5 Q 98.8 202.3 96.6 203.1 Q 94.5 204 92 204 Q 89.5 204 87.3 203.1 Q 85 202.3 83.5 200.5 L 27.5 144.5 Q 25.8 142.8 24.9 140.6 Q 24 138.5 24 136 Q 24 131 27.5 127.5 Q 31 124 36 124 Q 38.5 124 40.6 124.9 Q 42.8 125.8 44.5 127.5 L 92 175 L 211.5 55.5 Q 213.3 54 215.4 53 Q 217.5 52 220 52 Q 225 52 228.5 55.5 Q 232 59 232 64 Q 232 66.5 231.1 68.8 Q 230.3 71 228.5 72.5 L 228.5 72.5 L 228.5 72.5 Z",
        "plus" to "M 228 128 Q 228 133 224.5 136.5 Q 221 140 216 140 L 216 140 L 140 140 L 140 216 Q 140 221 136.5 224.5 Q 133 228 128 228 Q 123 228 119.5 224.5 Q 116 221 116 216 L 116 216 L 116 140 L 40 140 Q 35 140 31.5 136.5 Q 28 133 28 128 Q 28 123 31.5 119.5 Q 35 116 40 116 L 40 116 L 116 116 L 116 40 Q 116 35 119.5 31.5 Q 123 28 128 28 Q 133 28 136.5 31.5 Q 140 35 140 40 L 140 40 L 140 116 L 216 116 Q 221 116 224.5 119.5 Q 228 123 228 128 L 228 128 Z"
    )
}
