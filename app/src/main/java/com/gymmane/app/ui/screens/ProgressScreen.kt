package com.gymmane.app.ui.screens

import android.content.Intent
import android.net.Uri
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.PickVisualMediaRequest
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.luminance
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.gymmane.app.data.local.WorkoutSessionFull
import com.gymmane.app.data.model.MuscleGroup
import com.gymmane.app.data.model.MuscleMapMode
import com.gymmane.app.data.model.WeightUnit
import com.gymmane.app.data.repository.GymRepository
import com.gymmane.app.ui.components.*
import com.gymmane.app.ui.theme.*
import com.gymmane.app.ui.viewmodel.GymUiState
import java.util.Calendar
import java.util.Locale
import kotlin.math.roundToInt

@Composable
fun ProgressScreen(
    state: GymUiState,
    onStartWorkoutSheet: () -> Unit,
    onRepeatSession: (WorkoutSessionFull) -> Unit,
    onDeleteSession: (Long) -> Unit,
    onLogBodyMetric: (Double?, Double?, Double?, Double?, Int?, Double?, Int?, String) -> Unit,
    onDeleteBodyMetric: (Long) -> Unit,
    onAddProgressPhoto: (String) -> Unit,
    onSetWeeklyGoal: (Int) -> Unit
) {
    val context = LocalContext.current
    var mapMode by remember { mutableStateOf(MuscleMapMode.WEEK) }
    var inspectedMuscle by remember { mutableStateOf<MuscleGroup?>(null) }
    var showWeightDialog by remember { mutableStateOf(false) }
    var showMeasureDialog by remember { mutableStateOf(false) }
    var showGoalDialog by remember { mutableStateOf(false) }
    var showHistoryList by remember { mutableStateOf(false) }

    val photoPicker = rememberLauncherForActivityResult(ActivityResultContracts.PickVisualMedia()) { uri: Uri? ->
        uri?.let { onAddProgressPhoto(it.toString()) }
    }

    val unit = state.prefs.weightUnit
    val completed = remember(state.sessions) { state.sessions.filter { it.session.finishedAt != null } }
    val catalogMap = remember(state.exercises) { state.exercises.associateBy { it.slug } }

    val now = System.currentTimeMillis()
    val thirtyDaysAgo = now - 30L * 24 * 3600 * 1000L
    val weekStart = remember {
        Calendar.getInstance().apply {
            firstDayOfWeek = Calendar.MONDAY
            set(Calendar.DAY_OF_WEEK, Calendar.MONDAY)
            set(Calendar.HOUR_OF_DAY, 0)
            set(Calendar.MINUTE, 0)
        }.timeInMillis
    }

    val volume30dTonnes = remember(completed) {
        completed.filter { it.session.startedAt >= thirtyDaysAgo }
            .sumOf { s -> s.exercises.sumOf { ex -> ex.sets.filter { it.isCompleted }.sumOf { it.weightKg * it.reps } } } / 1000.0
    }
    val totalSets = remember(completed) {
        completed.sumOf { s -> s.exercises.sumOf { ex -> ex.sets.count { it.isCompleted } } }
    }
    val totalMin = remember(completed) {
        (completed.sumOf { it.session.durationSeconds } / 60L)
    }
    val totalLiftedKg = remember(completed) {
        completed.sumOf { s -> s.exercises.sumOf { ex -> ex.sets.filter { it.isCompleted }.sumOf { it.weightKg * it.reps } } }
    }
    val latestWeightKg = state.bodyMetrics.firstOrNull { it.weightKg != null }?.weightKg

    // Compute Muscle Map Values across the 4 modes
    val muscleMapValues = remember(completed, mapMode, catalogMap) {
        val values = mutableMapOf<MuscleGroup, Float>()
        when (mapMode) {
            MuscleMapMode.WEEK, MuscleMapMode.THIRTY_DAYS -> {
                val cutoff = if (mapMode == MuscleMapMode.WEEK) weekStart else thirtyDaysAgo
                val counts = mutableMapOf<MuscleGroup, Int>()
                completed.filter { it.session.startedAt >= cutoff }.forEach { s ->
                    s.exercises.forEach { ex ->
                        val m = catalogMap[ex.exercise.exerciseSlug]?.primaryMuscle ?: MuscleGroup.CHEST
                        val c = ex.sets.count { it.isCompleted }
                        if (c > 0) counts[m] = (counts[m] ?: 0) + c
                    }
                }
                val maxSets = (counts.values.maxOrNull() ?: 12).coerceAtLeast(10)
                MuscleGroup.entries.forEach { m ->
                    values[m] = ((counts[m] ?: 0).toFloat() / maxSets.toFloat()).coerceIn(0f, 1f)
                }
            }
            MuscleMapMode.RECOVERY -> {
                // Recent sessions (last 72h) create fatigue; older = 1.0 (fresh)
                val fatigue = mutableMapOf<MuscleGroup, Float>()
                completed.filter { now - it.session.startedAt <= 72L * 3600 * 1000L }.forEach { s ->
                    val hoursAgo = ((now - s.session.startedAt) / 3600000f).coerceAtLeast(0f)
                    val recencyWeight = (1f - hoursAgo / 72f).coerceIn(0f, 1f)
                    s.exercises.forEach { ex ->
                        val m = catalogMap[ex.exercise.exerciseSlug]?.primaryMuscle ?: MuscleGroup.CHEST
                        val sets = ex.sets.count { it.isCompleted }
                        fatigue[m] = (fatigue[m] ?: 0f) + sets * 0.09f * recencyWeight
                    }
                }
                MuscleGroup.entries.forEach { m ->
                    values[m] = (1f - (fatigue[m] ?: 0f)).coerceIn(0f, 1f)
                }
            }
            MuscleMapMode.UNTRAINED -> {
                val lastTrained = mutableMapOf<MuscleGroup, Long>()
                completed.forEach { s ->
                    s.exercises.forEach { ex ->
                        if (ex.sets.any { it.isCompleted }) {
                            val m = catalogMap[ex.exercise.exerciseSlug]?.primaryMuscle ?: MuscleGroup.CHEST
                            val prev = lastTrained[m] ?: 0L
                            if (s.session.startedAt > prev) lastTrained[m] = s.session.startedAt
                        }
                    }
                }
                MuscleGroup.entries.forEach { m ->
                    val ts = lastTrained[m]
                    values[m] = if (ts == null) 1f else {
                        val days = ((now - ts) / (24f * 3600 * 1000f)).coerceAtLeast(0f)
                        (days / 14f).coerceIn(0f, 1f)
                    }
                }
            }
        }
        values
    }

    val overallRecoveryPct = remember(muscleMapValues, mapMode) {
        val recVals = muscleMapValues.filterKeys { it != MuscleGroup.CARDIO }.values
        if (recVals.isEmpty()) 100 else (recVals.average() * 100.0).roundToInt().coerceIn(0, 100)
    }

    val hasWorkoutDone = completed.isNotEmpty()
    val hasWeightDone = latestWeightKg != null
    val hasMeasureDone = state.bodyMetrics.any { it.waistCm != null || it.armCm != null || it.bodyFatPct != null }
    val hasPhotoDone = state.progressPhotos.isNotEmpty()
    val showChecklist = !(hasWorkoutDone && hasWeightDone && hasMeasureDone && hasPhotoDone)

    LazyColumn(
        modifier = Modifier.fillMaxSize(),
        contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 12.dp, bottom = 108.dp),
        verticalArrangement = Arrangement.spacedBy(14.dp)
    ) {
        // Header: Progress + Share pill (Photo 4)
        item {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Text("Progress", style = MaterialTheme.typography.displaySmall)
                SmallPillButton(
                    text = "Share",
                    icon = Icons.Rounded.IosShare,
                    onClick = {
                        val summaryText = "GymMane Progress: ${completed.size} workouts, $totalSets sets, ${formatVolume(totalLiftedKg, unit)} total lifted."
                        val sendIntent = Intent(Intent.ACTION_SEND).apply {
                            type = "text/plain"
                            putExtra(Intent.EXTRA_TEXT, summaryText)
                        }
                        context.startActivity(Intent.createChooser(sendIntent, "Share progress"))
                    }
                )
            }
        }

        // Onboarding Checklist Card (Photo 4)
        if (showChecklist) {
            item {
                GymCard(modifier = Modifier.fillMaxWidth()) {
                    Column(modifier = Modifier.padding(18.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
                        Text(
                            text = "Fill these in and the rest of the page fills itself",
                            style = MaterialTheme.typography.titleLarge,
                            fontWeight = FontWeight.Bold
                        )
                        Text(
                            text = "Every number here comes from what you log. Nothing is sent anywhere.",
                            style = MaterialTheme.typography.bodyMedium,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                        ChecklistRow("Log your first workout", hasWorkoutDone, onStartWorkoutSheet)
                        ChecklistRow("Write down your body weight", hasWeightDone) { showWeightDialog = true }
                        ChecklistRow("Take your measurements", hasMeasureDone) { showMeasureDialog = true }
                        ChecklistRow("Take your first progress photo", hasPhotoDone) {
                            photoPicker.launch(PickVisualMediaRequest(ActivityResultContracts.PickVisualMedia.ImageOnly))
                        }
                    }
                }
            }
        }

        // 2-Column KPI: VOLUME · 30D | WEIGHT (Photo 4)
        item {
            Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                GymCard(modifier = Modifier.weight(1f)) {
                    Column(modifier = Modifier.padding(18.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                        Text("VOLUME · 30D", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        Row(verticalAlignment = Alignment.Bottom) {
                            Text(
                                text = if (volume30dTonnes == 0.0) "0" else String.format(Locale.ROOT, "%.1f", volume30dTonnes),
                                style = MaterialTheme.typography.displaySmall
                            )
                            Text(" t", style = MaterialTheme.typography.titleMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                    }
                }
                GymCard(modifier = Modifier.weight(1f), onClick = { showWeightDialog = true }) {
                    Column(modifier = Modifier.padding(18.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                        Text("WEIGHT", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        Text(
                            text = latestWeightKg?.let { formatWeight(it, unit) } ?: "—",
                            style = MaterialTheme.typography.displaySmall
                        )
                        Text(
                            text = if (latestWeightKg == null) "Add yours" else "Tap to update",
                            style = MaterialTheme.typography.labelMedium,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                    }
                }
            }
        }

        // CONSISTENCY Heatmap Card (Photo 4)
        item {
            GymCard(modifier = Modifier.fillMaxWidth(), onClick = { showHistoryList = !showHistoryList }) {
                Column(modifier = Modifier.padding(18.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = Arrangement.SpaceBetween,
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Text("CONSISTENCY", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, letterSpacing = 1.sp)
                        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(4.dp)) {
                            Box(Modifier.size(9.dp).clip(CircleShape).background(Color(0xFFB06635)))
                            Box(Modifier.size(9.dp).clip(CircleShape).background(Color(0xFFDE8E35)))
                            Box(Modifier.size(9.dp).clip(CircleShape).background(Color(0xFFF0BE59)))
                            Icon(Icons.Rounded.KeyboardArrowDown, contentDescription = null, modifier = Modifier.size(16.dp), tint = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                    }
                    ActivityHeatmapGrid(sessions = completed)
                }
            }
        }

        // 2x2 Summary Grid: SESSIONS | SETS | TIME | LIFTED (Photo 5)
        item {
            Column(verticalArrangement = Arrangement.spacedBy(12.dp)) {
                Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    MetricBox("SESSIONS", "${completed.size}", null, Modifier.weight(1f))
                    MetricBox("SETS", "$totalSets", null, Modifier.weight(1f))
                }
                Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    MetricBox("TIME", "$totalMin", "min", Modifier.weight(1f))
                    MetricBox(
                        "LIFTED",
                        "${kgToDisplay(totalLiftedKg, unit).roundToInt()}",
                        unit.label,
                        Modifier.weight(1f)
                    )
                }
            }
        }

        // MUSCLE MAP Card (Photos 5, 13, 14, 15)
        item {
            GymCard(modifier = Modifier.fillMaxWidth()) {
                Column(modifier = Modifier.padding(18.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = Arrangement.SpaceBetween,
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Text("MUSCLE MAP", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, letterSpacing = 1.sp)
                        SmallPillButton(
                            text = if (mapMode == MuscleMapMode.RECOVERY) "Adjust" else "Goals",
                            icon = if (mapMode == MuscleMapMode.RECOVERY) Icons.Rounded.Tune else Icons.Rounded.TrackChanges,
                            onClick = { showGoalDialog = true }
                        )
                    }

                    // 4-Segment Mode Pill Switcher
                    val isDark = MaterialTheme.colorScheme.background.luminance() < 0.5f
                    Surface(
                        color = MaterialTheme.colorScheme.surfaceContainerHigh,
                        shape = CircleShape,
                        modifier = Modifier.fillMaxWidth()
                    ) {
                        Row(modifier = Modifier.padding(4.dp)) {
                            MuscleMapMode.entries.forEach { m ->
                                val selected = mapMode == m
                                val pillBg = if (selected) (if (isDark) Color.White else EspressoInk) else Color.Transparent
                                val pillInk = if (selected) (if (isDark) Color(0xFF0E0E0E) else Color.White) else MaterialTheme.colorScheme.onSurfaceVariant
                                Box(
                                    modifier = Modifier
                                        .weight(1f)
                                        .clip(CircleShape)
                                        .background(pillBg)
                                        .clickable { mapMode = m }
                                        .padding(vertical = 8.dp),
                                    contentAlignment = Alignment.Center
                                ) {
                                    Text(m.label, style = MaterialTheme.typography.labelMedium, color = pillInk, maxLines = 1)
                                }
                            }
                        }
                    }

                    // Recovery Header Ring (Photo 13)
                    if (mapMode == MuscleMapMode.RECOVERY) {
                        Row(
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.spacedBy(14.dp)
                        ) {
                            Box(modifier = Modifier.size(56.dp), contentAlignment = Alignment.Center) {
                                val track = MaterialTheme.colorScheme.surfaceContainerHigh
                                Canvas(modifier = Modifier.fillMaxSize()) {
                                    drawArc(track, 0f, 360f, false, style = Stroke(5.dp.toPx(), cap = StrokeCap.Round))
                                    drawArc(SageFresh, -90f, 360f * (overallRecoveryPct / 100f), false, style = Stroke(5.dp.toPx(), cap = StrokeCap.Round))
                                }
                                Text("$overallRecoveryPct", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.ExtraBold)
                            }
                            Column(modifier = Modifier.weight(1f)) {
                                Text("Body $overallRecoveryPct% recovered", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                                Text(
                                    text = if (overallRecoveryPct >= 90) "Everything is recovered. Good day to train anything."
                                    else "Focus on fresh muscles and let fatigued ones recover.",
                                    style = MaterialTheme.typography.bodyMedium,
                                    color = MaterialTheme.colorScheme.onSurfaceVariant
                                )
                            }
                        }
                    }

                    // Side-by-Side Front + Back Anatomical Muscle Map
                    DualAnatomicalBodyMap(
                        mode = mapMode,
                        muscleValues = muscleMapValues,
                        selectedMuscles = inspectedMuscle?.let { setOf(it) } ?: emptySet(),
                        onMuscleTap = { m -> inspectedMuscle = if (inspectedMuscle == m) null else m }
                    )

                    // Color Legend Bar (matches Photos 13, 14, 15)
                    when (mapMode) {
                        MuscleMapMode.WEEK, MuscleMapMode.THIRTY_DAYS -> {
                            MuscleLegendBar(
                                leftLabel = "Untouched",
                                rightLabel = "Full volume",
                                colors = listOf(Color(0xFF474747), Color(0xFF7B4B34), Color(0xFFB06635), Color(0xFFDE8E35), Color(0xFFF0BE59)),
                                caption = if (completed.isEmpty()) "Log a session and your body starts lighting up here."
                                else "Tap any muscle to see weekly volume and sets."
                            )
                        }
                        MuscleMapMode.RECOVERY -> {
                            MuscleLegendBar(
                                leftLabel = "Fatigued",
                                rightLabel = "Fresh",
                                colors = listOf(Color(0xFFD95C4A), Color(0xFFDE8B4C), Color(0xFFDFB95A), Color(0xFFABA968), SageFresh),
                                caption = "Tap a muscle to see how recovered it is. Recent sets weigh more, and harder ones (by RPE) more still."
                            )
                        }
                        MuscleMapMode.UNTRAINED -> {
                            MuscleLegendBar(
                                leftLabel = "Recent",
                                rightLabel = "Long ago",
                                colors = listOf(Color(0xFF7D9468), Color(0xFFB69A58), Color(0xFFDE8E3E), Color(0xFFD45A38)),
                                caption = if (completed.isEmpty()) "Log a session and your body starts lighting up here."
                                else "Orange highlights show muscles waiting longest for attention."
                            )
                        }
                    }

                    // Tapped muscle callout
                    inspectedMuscle?.let { m ->
                        val valPct = ((muscleMapValues[m] ?: 0f) * 100f).roundToInt()
                        Surface(
                            color = MaterialTheme.colorScheme.surfaceContainerHigh,
                            shape = RoundedCornerShape(14.dp),
                            modifier = Modifier.fillMaxWidth()
                        ) {
                            Row(
                                modifier = Modifier.padding(12.dp),
                                horizontalArrangement = Arrangement.SpaceBetween,
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                Text(m.label, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                                Text(
                                    text = when (mapMode) {
                                        MuscleMapMode.RECOVERY -> "$valPct% fresh"
                                        MuscleMapMode.UNTRAINED -> if (valPct >= 95) "Needs training" else "Recently hit"
                                        else -> "$valPct% of volume target"
                                    },
                                    style = MaterialTheme.typography.labelLarge,
                                    color = PeachAccent
                                )
                            }
                        }
                    }
                }
            }
        }

        // Logged Sessions / History Section
        if (completed.isNotEmpty() || showHistoryList) {
            item {
                Text("RECENT SESSIONS", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, letterSpacing = 1.sp)
            }
            if (completed.isEmpty()) {
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        Text(
                            "No workouts logged yet. Tap the play button below to start.",
                            style = MaterialTheme.typography.bodyMedium,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                            modifier = Modifier.padding(16.dp)
                        )
                    }
                }
            } else {
                items(completed.take(10), key = { it.session.id }) { item ->
                    val vol = item.exercises.sumOf { ex -> ex.sets.filter { it.isCompleted }.sumOf { it.weightKg * it.reps } }
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        Row(
                            modifier = Modifier.padding(16.dp),
                            horizontalArrangement = Arrangement.SpaceBetween,
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Column(modifier = Modifier.weight(1f)) {
                                Text(item.session.title, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                                Text(
                                    "${formatShortDate(item.session.startedAt)} · ${formatClock(item.session.durationSeconds)} · ${formatVolume(vol, unit)}",
                                    style = MaterialTheme.typography.labelMedium,
                                    color = MaterialTheme.colorScheme.onSurfaceVariant
                                )
                            }
                            IconButton(onClick = { onRepeatSession(item) }) {
                                Icon(Icons.Rounded.Replay, contentDescription = "Repeat workout")
                            }
                            IconButton(onClick = { onDeleteSession(item.session.id) }) {
                                Icon(Icons.Rounded.DeleteOutline, contentDescription = "Delete session")
                            }
                        }
                    }
                }
            }
        }
    }

    if (showWeightDialog) {
        var wt by remember { mutableStateOf("") }
        AlertDialog(
            onDismissRequest = { showWeightDialog = false },
            title = { Text("Bodyweight (${unit.label})") },
            text = {
                OutlinedTextField(value = wt, onValueChange = { wt = it }, label = { Text("Weight (${unit.label})") }, singleLine = true)
            },
            confirmButton = {
                Button(onClick = {
                    val v = wt.toDoubleOrNull()
                    if (v != null && v > 0) {
                        onLogBodyMetric(displayToKg(v, unit), null, null, null, null, null, null, "")
                        showWeightDialog = false
                    }
                }) { Text("Save") }
            },
            dismissButton = { TextButton(onClick = { showWeightDialog = false }) { Text("Cancel") } }
        )
    }

    if (showMeasureDialog) {
        var bf by remember { mutableStateOf("") }
        var waist by remember { mutableStateOf("") }
        var arm by remember { mutableStateOf("") }
        AlertDialog(
            onDismissRequest = { showMeasureDialog = false },
            title = { Text("Body Measurements") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    OutlinedTextField(value = bf, onValueChange = { bf = it }, label = { Text("Body Fat %") }, singleLine = true)
                    OutlinedTextField(value = waist, onValueChange = { waist = it }, label = { Text("Waist (cm)") }, singleLine = true)
                    OutlinedTextField(value = arm, onValueChange = { arm = it }, label = { Text("Arm (cm)") }, singleLine = true)
                }
            },
            confirmButton = {
                Button(onClick = {
                    onLogBodyMetric(null, bf.toDoubleOrNull(), waist.toDoubleOrNull(), arm.toDoubleOrNull(), null, null, null, "Measurements")
                    showMeasureDialog = false
                }) { Text("Save") }
            },
            dismissButton = { TextButton(onClick = { showMeasureDialog = false }) { Text("Cancel") } }
        )
    }

    if (showGoalDialog) {
        var goal by remember { mutableIntStateOf(state.prefs.weeklyGoal) }
        AlertDialog(
            onDismissRequest = { showGoalDialog = false },
            title = { Text("Weekly Training Goal") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                    Text("$goal workouts per week", style = MaterialTheme.typography.titleMedium)
                    Slider(value = goal.toFloat(), onValueChange = { goal = it.roundToInt() }, valueRange = 1f..7f, steps = 5)
                }
            },
            confirmButton = {
                Button(onClick = { onSetWeeklyGoal(goal); showGoalDialog = false }) { Text("Save") }
            },
            dismissButton = { TextButton(onClick = { showGoalDialog = false }) { Text("Cancel") } }
        )
    }
}

@Composable
private fun ChecklistRow(title: String, done: Boolean, onClick: () -> Unit) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .clickable { onClick() }
            .padding(vertical = 4.dp),
        verticalAlignment = Alignment.CenterVertically,
        horizontalArrangement = Arrangement.spacedBy(12.dp)
    ) {
        Icon(
            imageVector = if (done) Icons.Rounded.CheckCircle else Icons.Rounded.RadioButtonUnchecked,
            contentDescription = null,
            tint = if (done) SageFresh else MaterialTheme.colorScheme.onSurfaceVariant,
            modifier = Modifier.size(20.dp)
        )
        Text(
            text = title,
            style = MaterialTheme.typography.bodyLarge,
            modifier = Modifier.weight(1f),
            color = if (done) MaterialTheme.colorScheme.onSurfaceVariant else MaterialTheme.colorScheme.onSurface
        )
        Icon(Icons.Rounded.ChevronRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.size(18.dp))
    }
}

@Composable
private fun MetricBox(label: String, value: String, unitSuffix: String?, modifier: Modifier = Modifier) {
    GymCard(modifier = modifier) {
        Column(modifier = Modifier.padding(18.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            Text(label, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, letterSpacing = 0.8.sp)
            Row(verticalAlignment = Alignment.Bottom) {
                Text(value, style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.ExtraBold)
                if (unitSuffix != null) {
                    Text(" $unitSuffix", style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                }
            }
        }
    }
}

@Composable
private fun MuscleLegendBar(
    leftLabel: String,
    rightLabel: String,
    colors: List<Color>,
    caption: String
) {
    Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
        Row(
            modifier = Modifier.fillMaxWidth(),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(8.dp)
        ) {
            Text(leftLabel, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            Row(modifier = Modifier.weight(1f), horizontalArrangement = Arrangement.spacedBy(4.dp)) {
                colors.forEach { c ->
                    Box(
                        modifier = Modifier
                            .weight(1f)
                            .height(7.dp)
                            .clip(CircleShape)
                            .background(c)
                    )
                }
            }
            Text(rightLabel, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
        Text(caption, style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
    }
}
