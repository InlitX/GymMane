package com.gymmane.app.ui.components

import com.gymmane.app.data.model.WeightUnit
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import kotlin.math.roundToInt

private const val KG_TO_LB = 2.2046226

fun kgToDisplay(weightKg: Double, unit: WeightUnit): Double {
    return if (unit == WeightUnit.KG) weightKg else weightKg * KG_TO_LB
}

fun displayToKg(displayVal: Double, unit: WeightUnit): Double {
    return if (unit == WeightUnit.KG) displayVal else displayVal / KG_TO_LB
}

fun formatWeightNumber(weightKg: Double, unit: WeightUnit): String {
    val v = kgToDisplay(weightKg, unit)
    val rounded = (v * 10.0).roundToInt() / 10.0
    return if (rounded % 1.0 == 0.0) rounded.toInt().toString() else String.format(Locale.ROOT, "%.1f", rounded)
}

fun formatWeight(weightKg: Double, unit: WeightUnit): String {
    return "${formatWeightNumber(weightKg, unit)} ${unit.label}"
}

fun formatVolume(volumeKg: Double, unit: WeightUnit): String {
    val v = kgToDisplay(volumeKg, unit)
    return if (v >= 1000.0) {
        String.format(Locale.ROOT, "%.2f t", v / 1000.0)
    } else {
        "${v.roundToInt()} ${unit.label}"
    }
}

fun formatClock(seconds: Long): String {
    val s = seconds.coerceAtLeast(0L)
    val h = s / 3600L
    val m = (s % 3600L) / 60L
    val sec = s % 60L
    return if (h > 0) {
        String.format(Locale.ROOT, "%d:%02d:%02d", h, m, sec)
    } else {
        String.format(Locale.ROOT, "%02d:%02d", m, sec)
    }
}

fun formatShortDate(ms: Long): String {
    return SimpleDateFormat("MMM d, HH:mm", Locale.getDefault()).format(Date(ms))
}

fun formatDayOnly(ms: Long): String {
    return SimpleDateFormat("EEE, MMM d", Locale.getDefault()).format(Date(ms))
}

fun platesPerSide(totalWeightKg: Double, unit: WeightUnit): String {
    if (unit == WeightUnit.KG) {
        val bar = 20.0
        if (totalWeightKg <= bar) return "Bar only (20 kg)"
        var rem = (totalWeightKg - bar) / 2.0
        val available = listOf(25.0, 20.0, 15.0, 10.0, 5.0, 2.5, 1.25)
        val used = mutableListOf<String>()
        for (plate in available) {
            while (rem + 0.01 >= plate) {
                used.add(if (plate % 1.0 == 0.0) plate.toInt().toString() else plate.toString())
                rem -= plate
            }
        }
        return if (used.isEmpty()) "Bar only" else "${used.joinToString(" + ")} kg / side"
    } else {
        val totalLb = kgToDisplay(totalWeightKg, WeightUnit.LB)
        val bar = 45.0
        if (totalLb <= bar) return "Bar only (45 lb)"
        var rem = (totalLb - bar) / 2.0
        val available = listOf(45.0, 35.0, 25.0, 10.0, 5.0, 2.5)
        val used = mutableListOf<String>()
        for (plate in available) {
            while (rem + 0.1 >= plate) {
                used.add(if (plate % 1.0 == 0.0) plate.toInt().toString() else plate.toString())
                rem -= plate
            }
        }
        return if (used.isEmpty()) "Bar only" else "${used.joinToString(" + ")} lb / side"
    }
}
