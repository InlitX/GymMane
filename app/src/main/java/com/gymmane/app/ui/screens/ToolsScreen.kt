package com.gymmane.app.ui.screens

import androidx.activity.compose.BackHandler
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.grid.GridCells
import androidx.compose.foundation.lazy.grid.LazyVerticalGrid
import androidx.compose.foundation.lazy.grid.items
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Add
import androidx.compose.material.icons.rounded.Remove
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.luminance
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.gymmane.app.data.model.WeightUnit
import com.gymmane.app.data.repository.GymRepository
import com.gymmane.app.ui.components.CircleBackBtn
import com.gymmane.app.ui.components.GymCard
import com.gymmane.app.ui.components.ToolTileArtwork
import com.gymmane.app.ui.components.platesPerSide
import com.gymmane.app.ui.theme.EspressoInk
import com.gymmane.app.ui.theme.PeachAccent
import java.util.Locale
import kotlin.math.pow
import kotlin.math.roundToInt

private data class ToolItem(
    val id: String,
    val title: String,
    val subtitle: String
)

private val allTools = listOf(
    ToolItem("1rm", "1RM", "Estimated one-rep max"),
    ToolItem("bmi", "BMI", "Body mass index"),
    ToolItem("calories", "Calories", "Calories & macros"),
    ToolItem("bodyfat", "Body Fat", "Body fat percentage"),
    ToolItem("ffmi", "FFMI", "How much muscle for your height"),
    ToolItem("plates", "Plates", "Barbell plate calculator"),
    ToolItem("warmup", "Warm-up", "Ramp-up sets"),
    ToolItem("rpe", "RPE load", "Weight for the effort you want"),
    ToolItem("protein", "Daily protein", "Daily intake for your goal"),
    ToolItem("dots", "Strength score", "Relative bodyweight score"),
    ToolItem("ideal", "Ideal weight", "Target frame weight range"),
    ToolItem("pace", "Pace", "Running pace & race splits")
)

@Composable
fun ToolsScreen(
    unit: WeightUnit,
    defaultWeightKg: Int,
    defaultHeightCm: Int,
    onBack: () -> Unit
) {
    var activeTool by remember { mutableStateOf<ToolItem?>(null) }

    if (activeTool != null) {
        CalculatorDetailScreen(
            tool = activeTool!!,
            unit = unit,
            defaultWeightKg = defaultWeightKg,
            defaultHeightCm = defaultHeightCm,
            onBack = { activeTool = null }
        )
        return
    }

    BackHandler(onBack = onBack)

    Column(
        modifier = Modifier
            .fillMaxSize()
            .padding(horizontal = 16.dp, vertical = 12.dp)
    ) {
        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
            CircleBackBtn(onClick = onBack)
            Column {
                Text("Tools", style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.ExtraBold)
                Text("12 calculators for your training", style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
        }

        Spacer(Modifier.height(16.dp))

        LazyVerticalGrid(
            columns = GridCells.Fixed(2),
            horizontalArrangement = Arrangement.spacedBy(12.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp),
            contentPadding = PaddingValues(bottom = 32.dp)
        ) {
            items(allTools, key = { it.id }) { tool ->
                GymCard(
                    modifier = Modifier.fillMaxWidth().height(152.dp),
                    onClick = { activeTool = tool }
                ) {
                    Column(
                        modifier = Modifier.fillMaxSize().padding(16.dp),
                        verticalArrangement = Arrangement.SpaceBetween
                    ) {
                        ToolTileArtwork(tool.id)
                        Column(verticalArrangement = Arrangement.spacedBy(2.dp)) {
                            Text(tool.title, style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold)
                            Text(tool.subtitle, style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant, maxLines = 2)
                        }
                    }
                }
            }
        }
    }
}

@Composable
private fun CalculatorDetailScreen(
    tool: ToolItem,
    unit: WeightUnit,
    defaultWeightKg: Int,
    defaultHeightCm: Int,
    onBack: () -> Unit
) {
    BackHandler(onBack = onBack)

    // Shared stepper states
    var weightKg by remember { mutableDoubleStateOf(100.0) }
    var reps by remember { mutableIntStateOf(5) }
    var pct by remember { mutableIntStateOf(75) }
    var bodyWeightKg by remember { mutableIntStateOf(defaultWeightKg) }
    var heightCm by remember { mutableIntStateOf(defaultHeightCm) }
    var age by remember { mutableIntStateOf(27) }
    var waistCm by remember { mutableIntStateOf(82) }
    var neckCm by remember { mutableIntStateOf(38) }
    var bodyFatPct by remember { mutableIntStateOf(15) }
    var rpe by remember { mutableDoubleStateOf(8.0) }
    var goalIdx by remember { mutableIntStateOf(1) } // 0=Lose, 1=Hold, 2=Gain
    var runKm by remember { mutableDoubleStateOf(5.0) }
    var runMinutes by remember { mutableIntStateOf(25) }

    val screenTitle = when (tool.id) {
        "1rm" -> "1RM Calculator"
        "protein" -> "Daily protein"
        else -> "${tool.title} Calculator"
    }

    LazyColumn(
        modifier = Modifier.fillMaxSize(),
        contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 12.dp, bottom = 36.dp),
        verticalArrangement = Arrangement.spacedBy(16.dp)
    ) {
        item {
            Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                CircleBackBtn(onClick = onBack)
                Text(screenTitle, style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.ExtraBold)
            }
        }

        when (tool.id) {
            "1rm" -> {
                val est1rm = GymRepository.epley1Rm(weightKg, reps)
                val targetLoad = (est1rm * pct / 100.0 * 2.0).roundToInt() / 2.0
                item {
                    ResultHeroCard(
                        value = "${String.format(Locale.ROOT, "%.1f", est1rm)} ${unit.label}",
                        subtitle = "Estimated 1-rep max (Epley formula)"
                    )
                }
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        StepperRow("Weight lifted", "${weightKg.toInt()} ${unit.label}", onDec = { weightKg = (weightKg - 2.5).coerceAtLeast(2.5) }, onInc = { weightKg += 2.5 })
                        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                        StepperRow("Reps performed", "$reps", onDec = { reps = (reps - 1).coerceAtLeast(1) }, onInc = { reps = (reps + 1).coerceAtMost(20) })
                        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                        StepperRow("Percentage", "$pct%", onDec = { pct = (pct - 5).coerceAtLeast(40) }, onInc = { pct = (pct + 5).coerceAtMost(100) })
                    }
                }
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        Row(
                            modifier = Modifier.fillMaxWidth().padding(18.dp),
                            horizontalArrangement = Arrangement.SpaceBetween,
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Column {
                                Text("$pct% of your max", style = MaterialTheme.typography.titleMedium)
                                Text(platesPerSide(targetLoad, unit), style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                            Text("${String.format(Locale.ROOT, "%.1f", targetLoad)} ${unit.label}", style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.ExtraBold)
                        }
                    }
                }
            }

            "protein" -> {
                val (lowMult, highMult) = when (goalIdx) {
                    0 -> 1.8 to 2.2
                    1 -> 1.4 to 1.8
                    else -> 1.6 to 2.0
                }
                val low = (bodyWeightKg * lowMult).roundToInt()
                val high = (bodyWeightKg * highMult).roundToInt()
                item {
                    ResultHeroCard(
                        value = "$low-$high g",
                        subtitle = "Grams a day, spread over your meals"
                    )
                }
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        GoalSelectorRow(goalIdx = goalIdx, onSelect = { goalIdx = it })
                        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                        StepperRow("Weight", "$bodyWeightKg kg", onDec = { bodyWeightKg = (bodyWeightKg - 1).coerceAtLeast(35) }, onInc = { bodyWeightKg += 1 })
                    }
                }
                item {
                    Text(
                        "Based on the range most studies agree on for people who train: more when you are losing weight, to keep your muscle. Going over it is safe, it just adds little.",
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                }
            }

            "bmi" -> {
                val hM = heightCm / 100.0
                val bmi = bodyWeightKg / (hM * hM)
                val cat = when {
                    bmi < 18.5 -> "Underweight"
                    bmi < 25.0 -> "Normal range"
                    bmi < 30.0 -> "Overweight"
                    else -> "High"
                }
                item { ResultHeroCard(String.format(Locale.ROOT, "%.1f", bmi), cat) }
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        StepperRow("Weight", "$bodyWeightKg kg", onDec = { bodyWeightKg = (bodyWeightKg - 1).coerceAtLeast(35) }, onInc = { bodyWeightKg += 1 })
                        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                        StepperRow("Height", "$heightCm cm", onDec = { heightCm = (heightCm - 1).coerceAtLeast(120) }, onInc = { heightCm += 1 })
                    }
                }
            }

            "calories" -> {
                val bmr = 10 * bodyWeightKg + 6.25 * heightCm - 5 * age + 5
                val tdee = (bmr * 1.55).roundToInt()
                val target = when (goalIdx) {
                    0 -> tdee - 400
                    1 -> tdee
                    else -> tdee + 300
                }
                item { ResultHeroCard("$target kcal", "Daily energy target (moderate training)") }
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        GoalSelectorRow(goalIdx = goalIdx, onSelect = { goalIdx = it })
                        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                        StepperRow("Weight", "$bodyWeightKg kg", onDec = { bodyWeightKg = (bodyWeightKg - 1).coerceAtLeast(35) }, onInc = { bodyWeightKg += 1 })
                        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                        StepperRow("Height", "$heightCm cm", onDec = { heightCm = (heightCm - 1).coerceAtLeast(120) }, onInc = { heightCm += 1 })
                        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                        StepperRow("Age", "$age", onDec = { age = (age - 1).coerceAtLeast(14) }, onInc = { age += 1 })
                    }
                }
            }

            "bodyfat" -> {
                val bf = (495.0 / (1.0324 - 0.19077 * kotlin.math.log10((waistCm - neckCm).coerceAtLeast(10).toDouble()) + 0.15456 * kotlin.math.log10(heightCm.toDouble())) - 450.0).coerceIn(4.0, 50.0)
                item { ResultHeroCard(String.format(Locale.ROOT, "%.1f%%", bf), "US Navy circumference estimate") }
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        StepperRow("Waist", "$waistCm cm", onDec = { waistCm = (waistCm - 1).coerceAtLeast(50) }, onInc = { waistCm += 1 })
                        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                        StepperRow("Neck", "$neckCm cm", onDec = { neckCm = (neckCm - 1).coerceAtLeast(25) }, onInc = { neckCm += 1 })
                        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                        StepperRow("Height", "$heightCm cm", onDec = { heightCm = (heightCm - 1).coerceAtLeast(120) }, onInc = { heightCm += 1 })
                    }
                }
            }

            "ffmi" -> {
                val leanKg = bodyWeightKg * (1.0 - bodyFatPct / 100.0)
                val hM = heightCm / 100.0
                val ffmi = leanKg / (hM * hM) + 6.1 * (1.8 - hM)
                item { ResultHeroCard(String.format(Locale.ROOT, "%.1f", ffmi), "Normalized Fat-Free Mass Index") }
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        StepperRow("Weight", "$bodyWeightKg kg", onDec = { bodyWeightKg = (bodyWeightKg - 1).coerceAtLeast(35) }, onInc = { bodyWeightKg += 1 })
                        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                        StepperRow("Height", "$heightCm cm", onDec = { heightCm = (heightCm - 1).coerceAtLeast(120) }, onInc = { heightCm += 1 })
                        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                        StepperRow("Body fat", "$bodyFatPct%", onDec = { bodyFatPct = (bodyFatPct - 1).coerceAtLeast(4) }, onInc = { bodyFatPct = (bodyFatPct + 1).coerceAtMost(45) })
                    }
                }
            }

            "plates" -> {
                item { ResultHeroCard(platesPerSide(weightKg, unit), "Per side on standard 20 kg bar") }
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        StepperRow("Target weight", "${weightKg.toInt()} ${unit.label}", onDec = { weightKg = (weightKg - 2.5).coerceAtLeast(20.0) }, onInc = { weightKg += 2.5 })
                    }
                }
            }

            "warmup" -> {
                val sets = listOf(40, 60, 75, 85)
                item { ResultHeroCard("${weightKg.toInt()} ${unit.label}", "Working weight ramp-up plan") }
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        StepperRow("Working weight", "${weightKg.toInt()} ${unit.label}", onDec = { weightKg = (weightKg - 2.5).coerceAtLeast(20.0) }, onInc = { weightKg += 2.5 })
                    }
                }
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                            sets.forEachIndexed { i, p ->
                                val w = ((weightKg * p / 100.0) / 2.5).roundToInt() * 2.5
                                Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) {
                                    Text("Set ${i + 1} ($p%)", style = MaterialTheme.typography.titleMedium)
                                    Text("${w.toInt()} ${unit.label} × ${8 - i * 2}", style = MaterialTheme.typography.titleMedium, color = PeachAccent)
                                }
                            }
                        }
                    }
                }
            }

            "rpe" -> {
                val rpeMult = (1.0 - (10.0 - rpe + reps - 1) * 0.028).coerceIn(0.45, 1.0)
                val load = ((weightKg * rpeMult) / 2.5).roundToInt() * 2.5
                item { ResultHeroCard("${String.format(Locale.ROOT, "%.1f", load)} ${unit.label}", "Recommended working load at RPE $rpe") }
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        StepperRow("Estimated 1RM", "${weightKg.toInt()} ${unit.label}", onDec = { weightKg = (weightKg - 2.5).coerceAtLeast(20.0) }, onInc = { weightKg += 2.5 })
                        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                        StepperRow("Target reps", "$reps", onDec = { reps = (reps - 1).coerceAtLeast(1) }, onInc = { reps = (reps + 1).coerceAtMost(15) })
                        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                        StepperRow("Target RPE", "$rpe", onDec = { rpe = (rpe - 0.5).coerceAtLeast(6.0) }, onInc = { rpe = (rpe + 0.5).coerceAtMost(10.0) })
                    }
                }
            }

            "dots" -> {
                val denom = -307.75 + 24.09 * bodyWeightKg - 0.1918 * bodyWeightKg.toDouble().pow(2) + 0.000739 * bodyWeightKg.toDouble().pow(3)
                val score = ((weightKg * 500.0) / denom.coerceAtLeast(250.0)).roundToInt()
                item { ResultHeroCard("$score pts", "Relative DOTS strength score") }
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        StepperRow("Total / Lift", "${weightKg.toInt()} ${unit.label}", onDec = { weightKg = (weightKg - 5.0).coerceAtLeast(20.0) }, onInc = { weightKg += 5.0 })
                        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                        StepperRow("Bodyweight", "$bodyWeightKg kg", onDec = { bodyWeightKg = (bodyWeightKg - 1).coerceAtLeast(40) }, onInc = { bodyWeightKg += 1 })
                    }
                }
            }

            "ideal" -> {
                val low = (50 + 0.9 * (heightCm - 152) - 4).roundToInt()
                val high = (50 + 0.9 * (heightCm - 152) + 8).roundToInt()
                item { ResultHeroCard("$low-$high kg", "Athletic frame weight range") }
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        StepperRow("Height", "$heightCm cm", onDec = { heightCm = (heightCm - 1).coerceAtLeast(130) }, onInc = { heightCm += 1 })
                    }
                }
            }

            else -> {
                val paceMin = runMinutes / runKm.coerceAtLeast(0.5)
                val pM = paceMin.toInt()
                val pS = ((paceMin - pM) * 60).roundToInt()
                item { ResultHeroCard("$pM:${pS.toString().padStart(2, '0')} /km", "Average running pace") }
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        StepperRow("Distance", "${String.format(Locale.ROOT, "%.1f", runKm)} km", onDec = { runKm = (runKm - 0.5).coerceAtLeast(1.0) }, onInc = { runKm += 0.5 })
                        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                        StepperRow("Time", "$runMinutes min", onDec = { runMinutes = (runMinutes - 1).coerceAtLeast(5) }, onInc = { runMinutes += 1 })
                    }
                }
            }
        }
    }
}

@Composable
private fun ResultHeroCard(value: String, subtitle: String) {
    GymCard(modifier = Modifier.fillMaxWidth()) {
        Column(
            modifier = Modifier.fillMaxWidth().padding(24.dp),
            horizontalAlignment = Alignment.CenterHorizontally,
            verticalArrangement = Arrangement.spacedBy(8.dp)
        ) {
            Text("RESULT", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, letterSpacing = 1.2.sp)
            Text(value, style = MaterialTheme.typography.displaySmall, fontWeight = FontWeight.ExtraBold)
            Text(subtitle, style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
    }
}

@Composable
private fun StepperRow(label: String, valueText: String, onDec: () -> Unit, onInc: () -> Unit) {
    Row(
        modifier = Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 14.dp),
        horizontalArrangement = Arrangement.SpaceBetween,
        verticalAlignment = Alignment.CenterVertically
    ) {
        Text(label, style = MaterialTheme.typography.titleMedium)
        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
            Surface(
                color = MaterialTheme.colorScheme.surfaceContainerHigh,
                shape = RoundedCornerShape(10.dp),
                modifier = Modifier.size(38.dp).clickable { onDec() }
            ) {
                Box(contentAlignment = Alignment.Center) { Icon(Icons.Rounded.Remove, contentDescription = "Decrease", modifier = Modifier.size(18.dp)) }
            }
            Text(valueText, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
            Surface(
                color = MaterialTheme.colorScheme.surfaceContainerHigh,
                shape = RoundedCornerShape(10.dp),
                modifier = Modifier.size(38.dp).clickable { onInc() }
            ) {
                Box(contentAlignment = Alignment.Center) { Icon(Icons.Rounded.Add, contentDescription = "Increase", modifier = Modifier.size(18.dp)) }
            }
        }
    }
}

@Composable
private fun GoalSelectorRow(goalIdx: Int, onSelect: (Int) -> Unit) {
    val isDark = MaterialTheme.colorScheme.background.luminance() < 0.5f
    Row(
        modifier = Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 14.dp),
        horizontalArrangement = Arrangement.SpaceBetween,
        verticalAlignment = Alignment.CenterVertically
    ) {
        Text("Goal", style = MaterialTheme.typography.titleMedium)
        Surface(color = MaterialTheme.colorScheme.surfaceContainerHigh, shape = CircleShape) {
            Row(modifier = Modifier.padding(4.dp)) {
                listOf("Lose", "Hold", "Gain").forEachIndexed { idx, lbl ->
                    val sel = goalIdx == idx
                    val bg = if (sel) (if (isDark) Color.White else EspressoInk) else Color.Transparent
                    val ink = if (sel) (if (isDark) Color(0xFF0E0E0E) else Color.White) else MaterialTheme.colorScheme.onSurfaceVariant
                    Box(
                        modifier = Modifier
                            .clip(CircleShape)
                            .background(bg)
                            .clickable { onSelect(idx) }
                            .padding(horizontal = 14.dp, vertical = 7.dp)
                    ) {
                        Text(lbl, style = MaterialTheme.typography.labelMedium, color = ink)
                    }
                }
            }
        }
    }
}
