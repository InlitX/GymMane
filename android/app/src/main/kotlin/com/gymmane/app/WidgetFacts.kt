package com.gymmane.app

import org.json.JSONArray
import org.json.JSONObject
import java.util.Calendar

class PlanItem(val name: String, val sets: String, val art: String?)

class PlanDay(val title: String, val detail: String, val done: Boolean, val items: List<PlanItem>, val full: Boolean)

class MuscleRow(val name: String, val sets: Float, val target: Float, val label: String, val goal: String, val level: Int) {
    val share get() = if (target <= 0f) 0f else (sets / target).coerceIn(0f, 1f)
    val done get() = target > 0f && sets >= target - 0.01f
}

class FoodDay(val left: String, val over: Boolean, val eaten: String, val goal: String, val share: Float, val macros: List<Macro>, val week: List<Float>)

class Macro(val name: String, val value: String, val goal: String, val share: Float)

class WidgetFacts(private val raw: JSONObject, val today: Calendar) {
    val rtl = raw.optBoolean("rtl")
    val first = raw.optInt("first", 1)
    val streak = raw.optInt("streak")
    val goal = raw.optInt("goal", 4)
    val stamp = dayStamp(today)
    private val levels = raw.optString("levels")
    private val states = raw.optString("states")
    private val names = raw.strings("names")
    private val shorts = raw.strings("shorts")
    private val months = raw.strings("months")
    private val counts = raw.strings("counts")
    private val words = raw.optJSONObject("words") ?: JSONObject()
    private val plan = raw.optJSONObject("plan") ?: JSONObject()
    private val shift = between(raw.optString("end"), today)
    val index = (weekdayIndex(today) - (first - 1) + 7) % 7
    val fresh get() = shift == 0

    fun word(key: String): String = words.optString(key)

    fun initial(slot: Int) = names.getOrElse((first - 1 + slot) % 7) { "" }

    fun month(i: Int) = months.getOrElse((i % 12 + 12) % 12) { "" }

    fun days(n: Int) = counts.getOrElse(n) { "$n" }

    fun level(back: Int): Int = at(levels, back)

    fun done(back: Int): Boolean = at(states, back) == 1

    private fun at(row: String, back: Int): Int {
        val i = row.length - 1 - (back - shift)
        return if (i < 0 || i >= row.length) 0 else row[i].digitToIntOrNull() ?: 0
    }

    fun ago(back: Int): Calendar = (today.clone() as Calendar).apply { add(Calendar.DAY_OF_YEAR, -back) }

    fun week(back: Int): List<Boolean> = List(7) { i ->
        val far = index - i + back * 7
        far >= 0 && done(far)
    }

    fun plan(ahead: Int): PlanDay? {
        val day = plan.optJSONObject(dayStamp(ago(-ahead))) ?: return null
        val rows = day.optJSONArray("items") ?: JSONArray()
        return PlanDay(
            title = day.optString("title"),
            detail = day.optString("detail"),
            done = day.optBoolean("done"),
            items = List(rows.length()) { i ->
                val row = rows.getJSONObject(i)
                PlanItem(row.optString("name"), row.optString("sets"), row.optString("art").ifEmpty { null })
            },
            full = day.optBoolean("full", true)
        )
    }

    fun weekday(ahead: Int): String = shorts.getOrElse(weekdayIndex(ago(-ahead))) { "" }

    val planned get() = plan.length() > 0

    val muscles: List<MuscleRow> by lazy { rows("muscles") }

    val body: List<MuscleRow> by lazy { rows("body") }

    private fun rows(key: String): List<MuscleRow> {
        val list = raw.optJSONArray(key) ?: return emptyList()
        return List(list.length()) { i ->
            val row = list.getJSONObject(i)
            MuscleRow(
                row.optString("name"),
                row.optDouble("sets", 0.0).toFloat(),
                row.optDouble("target", 0.0).toFloat(),
                row.optString("label"),
                row.optString("goal"),
                row.optInt("level")
            )
        }
    }

    val food: FoodDay? by lazy {
        raw.optJSONObject("food")?.let { food ->
            val now = food.optJSONObject(if (fresh) "today" else "empty") ?: return@let null
            val macros = now.optJSONArray("macros") ?: JSONArray()
            FoodDay(
                left = now.optString("left"),
                over = now.optBoolean("over"),
                eaten = now.optString("eaten"),
                goal = now.optString("goal"),
                share = now.optDouble("share", 0.0).toFloat(),
                macros = List(macros.length()) { i ->
                    val m = macros.getJSONObject(i)
                    Macro(m.optString("name"), m.optString("value"), m.optString("goal"), m.optDouble("share", 0.0).toFloat())
                },
                week = trail("kcal")
            )
        }
    }

    val notice: String get() = raw.optJSONObject("food")?.optString("off").orEmpty()

    fun trail(key: String): List<Float> {
        val list = raw.optJSONObject("food")?.optJSONArray(key) ?: return List(7) { 0f }
        return List(7) { i -> list.optDouble(i + shift, 0.0).toFloat() }
    }

    companion object {
        private fun JSONObject.strings(key: String): List<String> {
            val list = optJSONArray(key) ?: return emptyList()
            return List(list.length()) { list.optString(it) }
        }

        fun between(stamp: String, day: Calendar): Int {
            val at = stamp.split('-').mapNotNull { it.toIntOrNull() }
            if (at.size != 3) return 0
            fun noon(y: Int, m: Int, d: Int) = Calendar.getInstance().apply {
                clear()
                set(y, m, d, 12, 0, 0)
            }.timeInMillis
            val from = noon(at[0], at[1] - 1, at[2])
            val to = noon(day.get(Calendar.YEAR), day.get(Calendar.MONTH), day.get(Calendar.DAY_OF_MONTH))
            return Math.round((to - from) / 86_400_000.0).toInt().coerceAtLeast(0)
        }
    }
}
