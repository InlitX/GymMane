package com.gymmane.app.ui.screens

import androidx.compose.animation.AnimatedVisibility
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.rounded.ArrowBack
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.unit.dp
import com.gymmane.app.data.local.WorkoutExerciseEntity
import com.gymmane.app.data.local.WorkoutExerciseWithSets
import com.gymmane.app.data.local.WorkoutSessionFull
import com.gymmane.app.data.local.WorkoutSetEntity
import com.gymmane.app.data.model.Equipment
import com.gymmane.app.data.model.ExerciseDefinition
import com.gymmane.app.data.model.SetType
import com.gymmane.app.data.model.WeightUnit
import com.gymmane.app.data.repository.GymRepository
import com.gymmane.app.ui.components.*
import com.gymmane.app.ui.viewmodel.RestTimerState

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun SessionScreen(
    session: WorkoutSessionFull?,
    allExercises: List<ExerciseDefinition>,
    pastSessions: List<WorkoutSessionFull>,
    weightUnit: WeightUnit,
    elapsedSeconds: Long,
    isPaused: Boolean,
    restTimer: RestTimerState,
    onTogglePause: () -> Unit,
    onAddExercise: (ExerciseDefinition) -> Unit,
    onRemoveExercise: (Long) -> Unit,
    onToggleSuperset: (WorkoutExerciseEntity) -> Unit,
    onUpdateRestSeconds: (WorkoutExerciseEntity, Int) -> Unit,
    onAddSet: (Long, List<WorkoutSetEntity>) -> Unit,
    onUpdateSet: (WorkoutSetEntity, Boolean, Int, String) -> Unit,
    onDeleteSet: (Long) -> Unit,
    onAdjustRest: (Int) -> Unit,
    onToggleRestPause: () -> Unit,
    onSkipRest: () -> Unit,
    onFinishWorkout: (String) -> Unit,
    onDiscardWorkout: () -> Unit,
    onBack: () -> Unit
) {
    if (session == null) {
        Box(modifier = Modifier.fillMaxSize(), contentAlignment = Alignment.Center) {
            Column(horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.spacedBy(12.dp)) {
                Text("No active workout", style = MaterialTheme.typography.titleLarge)
                Button(onClick = onBack) { Text("Go Back") }
            }
        }
        return
    }

    var showAddExerciseSheet by remember { mutableStateOf(false) }
    var showFinishDialog by remember { mutableStateOf(false) }
    var showDiscardDialog by remember { mutableStateOf(false) }
    var workoutNotes by remember { mutableStateOf(session.session.notes) }

    val catalogMap = remember(allExercises) { allExercises.associateBy { it.slug } }
    val totalCompletedSets = session.exercises.sumOf { ex -> ex.sets.count { it.isCompleted } }
    val totalVolumeKg = session.exercises.sumOf { ex ->
        ex.sets.filter { it.isCompleted }.sumOf { it.weightKg * it.reps }
    }

    Scaffold(
        topBar = {
            TopAppBar(
                navigationIcon = {
                    IconButton(onClick = onBack) {
                        Icon(Icons.AutoMirrored.Rounded.ArrowBack, contentDescription = "Back")
                    }
                },
                title = {
                    Column {
                        Text(
                            text = session.session.title,
                            style = MaterialTheme.typography.titleMedium,
                            maxLines = 1
                        )
                        Text(
                            text = "${formatClock(elapsedSeconds)} · ${formatVolume(totalVolumeKg, weightUnit)} · $totalCompletedSets sets",
                            style = MaterialTheme.typography.labelMedium,
                            color = MaterialTheme.colorScheme.primary
                        )
                    }
                },
                actions = {
                    IconButton(onClick = onTogglePause) {
                        Icon(
                            imageVector = if (isPaused) Icons.Rounded.PlayArrow else Icons.Rounded.Pause,
                            contentDescription = if (isPaused) "Resume timer" else "Pause timer"
                        )
                    }
                    IconButton(onClick = { showDiscardDialog = true }) {
                        Icon(Icons.Rounded.DeleteOutline, contentDescription = "Discard workout")
                    }
                    Button(
                        onClick = { showFinishDialog = true },
                        modifier = Modifier
                            .padding(end = 8.dp)
                            .testTag("finish_workout_button"),
                        shape = RoundedCornerShape(14.dp)
                    ) {
                        Text("Finish")
                    }
                }
            )
        }
    ) { padding ->
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(padding)
                .background(MaterialTheme.colorScheme.background)
        ) {
            // Sticky Rest Timer Banner
            AnimatedVisibility(visible = restTimer.isActive) {
                Surface(
                    modifier = Modifier
                        .fillMaxWidth()
                        .padding(horizontal = 16.dp, vertical = 6.dp)
                        .testTag("rest_timer_banner"),
                    color = if (restTimer.isPaused) MaterialTheme.colorScheme.tertiaryContainer else MaterialTheme.colorScheme.primaryContainer,
                    shape = RoundedCornerShape(18.dp)
                ) {
                    Column(modifier = Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            horizontalArrangement = Arrangement.SpaceBetween,
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Column {
                                Text(
                                    text = if (restTimer.remainingSeconds == 0) "REST COMPLETE" else "REST TIMER",
                                    style = MaterialTheme.typography.labelSmall,
                                    color = MaterialTheme.colorScheme.primary
                                )
                                Text(
                                    text = restTimer.exerciseName,
                                    style = MaterialTheme.typography.labelLarge
                                )
                            }
                            Text(
                                text = formatClock(restTimer.remainingSeconds.toLong()),
                                style = MaterialTheme.typography.headlineMedium,
                                fontWeight = FontWeight.ExtraBold,
                                color = MaterialTheme.colorScheme.primary
                            )
                        }
                        LinearProgressIndicator(
                            progress = {
                                if (restTimer.totalSeconds > 0) {
                                    restTimer.remainingSeconds.toFloat() / restTimer.totalSeconds.toFloat()
                                } else 0f
                            },
                            modifier = Modifier.fillMaxWidth().height(6.dp)
                        )
                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            horizontalArrangement = Arrangement.spacedBy(8.dp)
                        ) {
                            OutlinedButton(onClick = { onAdjustRest(-15) }, modifier = Modifier.weight(1f)) {
                                Text("-15s")
                            }
                            OutlinedButton(onClick = { onAdjustRest(15) }, modifier = Modifier.weight(1f)) {
                                Text("+15s")
                            }
                            OutlinedButton(onClick = onToggleRestPause) {
                                Icon(if (restTimer.isPaused) Icons.Rounded.PlayArrow else Icons.Rounded.Pause, contentDescription = "Pause rest")
                            }
                            Button(onClick = onSkipRest, modifier = Modifier.weight(1f)) {
                                Text("Skip")
                            }
                        }
                    }
                }
            }

            LazyColumn(
                modifier = Modifier.fillMaxSize(),
                contentPadding = PaddingValues(16.dp),
                verticalArrangement = Arrangement.spacedBy(16.dp)
            ) {
                items(session.exercises.sortedBy { it.exercise.orderIndex }, key = { it.exercise.id }) { item ->
                    val def = catalogMap[item.exercise.exerciseSlug]
                    val prevSets = remember(pastSessions, item.exercise.exerciseSlug) {
                        pastSessions
                            .filter { it.session.finishedAt != null && it.session.id != session.session.id }
                            .flatMap { it.exercises }
                            .firstOrNull { it.exercise.exerciseSlug == item.exercise.exerciseSlug }
                            ?.sets
                            ?.filter { it.isCompleted }
                            .orEmpty()
                    }
                    ExerciseSessionCard(
                        item = item,
                        definition = def,
                        previousSets = prevSets,
                        weightUnit = weightUnit,
                        onToggleSuperset = { onToggleSuperset(item.exercise) },
                        onUpdateRest = { sec -> onUpdateRestSeconds(item.exercise, sec) },
                        onRemoveExercise = { onRemoveExercise(item.exercise.id) },
                        onAddSet = { onAddSet(item.exercise.id, item.sets) },
                        onUpdateSet = { set, triggerRest ->
                            onUpdateSet(set, triggerRest, item.exercise.restSeconds, item.exercise.exerciseName)
                        },
                        onDeleteSet = onDeleteSet
                    )
                }

                item {
                    OutlinedButton(
                        onClick = { showAddExerciseSheet = true },
                        modifier = Modifier
                            .fillMaxWidth()
                            .height(52.dp)
                            .testTag("add_exercise_to_session_button"),
                        shape = RoundedCornerShape(16.dp)
                    ) {
                        Icon(Icons.Rounded.Add, contentDescription = null)
                        Spacer(Modifier.width(6.dp))
                        Text("Add Exercise")
                    }
                }
            }
        }
    }

    if (showAddExerciseSheet) {
        AddExercisePickerDialog(
            exercises = allExercises,
            onDismiss = { showAddExerciseSheet = false },
            onSelect = { ex ->
                onAddExercise(ex)
                showAddExerciseSheet = false
            }
        )
    }

    if (showFinishDialog) {
        AlertDialog(
            onDismissRequest = { showFinishDialog = false },
            title = { Text("Finish Workout?") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    Text("$totalCompletedSets completed sets · ${formatVolume(totalVolumeKg, weightUnit)}")
                    OutlinedTextField(
                        value = workoutNotes,
                        onValueChange = { workoutNotes = it },
                        label = { Text("Session Notes (optional)") },
                        modifier = Modifier.fillMaxWidth()
                    )
                }
            },
            confirmButton = {
                Button(onClick = {
                    showFinishDialog = false
                    onFinishWorkout(workoutNotes)
                }) { Text("Complete & Save") }
            },
            dismissButton = {
                TextButton(onClick = { showFinishDialog = false }) { Text("Keep Training") }
            }
        )
    }

    if (showDiscardDialog) {
        AlertDialog(
            onDismissRequest = { showDiscardDialog = false },
            title = { Text("Discard Workout?") },
            text = { Text("This active workout and its sets will be deleted.") },
            confirmButton = {
                Button(
                    colors = ButtonDefaults.buttonColors(containerColor = MaterialTheme.colorScheme.error),
                    onClick = {
                        showDiscardDialog = false
                        onDiscardWorkout()
                    }
                ) { Text("Discard") }
            },
            dismissButton = {
                TextButton(onClick = { showDiscardDialog = false }) { Text("Cancel") }
            }
        )
    }
}

@Composable
private fun ExerciseSessionCard(
    item: WorkoutExerciseWithSets,
    definition: ExerciseDefinition?,
    previousSets: List<WorkoutSetEntity>,
    weightUnit: WeightUnit,
    onToggleSuperset: () -> Unit,
    onUpdateRest: (Int) -> Unit,
    onRemoveExercise: () -> Unit,
    onAddSet: () -> Unit,
    onUpdateSet: (WorkoutSetEntity, Boolean) -> Unit,
    onDeleteSet: (Long) -> Unit
) {
    var showPlates by remember { mutableStateOf(false) }
    val showBarbellPlates = definition?.equipment == Equipment.BARBELL
    val topCompletedWeight = item.sets.filter { it.isCompleted }.maxOfOrNull { it.weightKg }
        ?: item.sets.maxOfOrNull { it.weightKg } ?: 20.0

    Card(
        colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surfaceContainer),
        shape = RoundedCornerShape(22.dp),
        modifier = Modifier.fillMaxWidth()
    ) {
        Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            Row(
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.spacedBy(12.dp),
                modifier = Modifier.fillMaxWidth()
            ) {
                ExerciseArtView(slug = item.exercise.exerciseSlug, modifier = Modifier.size(60.dp))
                Column(modifier = Modifier.weight(1f)) {
                    Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                        if (item.exercise.supersetGroup != null) {
                            Surface(color = MaterialTheme.colorScheme.tertiaryContainer, shape = RoundedCornerShape(8.dp)) {
                                Text(
                                    text = "SS ${item.exercise.supersetGroup}",
                                    style = MaterialTheme.typography.labelSmall,
                                    modifier = Modifier.padding(horizontal = 6.dp, vertical = 2.dp)
                                )
                            }
                        }
                        Text(item.exercise.exerciseName, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                    }
                    Text(
                        text = "${definition?.primaryMuscle?.label ?: "Strength"} · Rest ${item.exercise.restSeconds}s",
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                }
                IconButton(onClick = onRemoveExercise) {
                    Icon(Icons.Rounded.Close, contentDescription = "Remove exercise")
                }
            }

            // Action chips: Superset, Rest duration, Plates per side
            Row(
                horizontalArrangement = Arrangement.spacedBy(8.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                FilterChip(
                    selected = item.exercise.supersetGroup != null,
                    onClick = onToggleSuperset,
                    label = { Text("Superset") }
                )
                AssistChip(
                    onClick = {
                        val next = when (item.exercise.restSeconds) {
                            60 -> 90
                            90 -> 120
                            120 -> 180
                            else -> 60
                        }
                        onUpdateRest(next)
                    },
                    label = { Text("${item.exercise.restSeconds}s rest") },
                    leadingIcon = { Icon(Icons.Rounded.Timer, contentDescription = null, modifier = Modifier.size(16.dp)) }
                )
                if (showBarbellPlates) {
                    AssistChip(
                        onClick = { showPlates = !showPlates },
                        label = { Text("Plates") }
                    )
                }
            }

            AnimatedVisibility(visible = showPlates && showBarbellPlates) {
                Surface(
                    color = MaterialTheme.colorScheme.surfaceContainerHigh,
                    shape = RoundedCornerShape(12.dp),
                    modifier = Modifier.fillMaxWidth()
                ) {
                    Text(
                        text = "Barbell load (${formatWeight(topCompletedWeight, weightUnit)}): ${platesPerSide(topCompletedWeight, weightUnit)}",
                        style = MaterialTheme.typography.labelMedium,
                        modifier = Modifier.padding(10.dp)
                    )
                }
            }

            // Column headers
            Row(
                modifier = Modifier.fillMaxWidth().padding(horizontal = 4.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                Text("SET", style = MaterialTheme.typography.labelSmall, modifier = Modifier.width(42.dp), color = MaterialTheme.colorScheme.onSurfaceVariant)
                Text("PREV", style = MaterialTheme.typography.labelSmall, modifier = Modifier.weight(1f), color = MaterialTheme.colorScheme.onSurfaceVariant)
                Text(weightUnit.label.uppercase(), style = MaterialTheme.typography.labelSmall, modifier = Modifier.width(74.dp), color = MaterialTheme.colorScheme.onSurfaceVariant)
                Text("REPS", style = MaterialTheme.typography.labelSmall, modifier = Modifier.width(64.dp), color = MaterialTheme.colorScheme.onSurfaceVariant)
                Spacer(Modifier.width(48.dp))
            }

            item.sets.sortedBy { it.setNumber }.forEachIndexed { idx, set ->
                val prev = previousSets.getOrNull(idx)
                SetRow(
                    set = set,
                    previous = prev,
                    weightUnit = weightUnit,
                    onUpdate = onUpdateSet,
                    onDelete = { onDeleteSet(set.id) }
                )
            }

            TextButton(
                onClick = onAddSet,
                modifier = Modifier.fillMaxWidth()
            ) {
                Icon(Icons.Rounded.Add, contentDescription = null)
                Spacer(Modifier.width(4.dp))
                Text("Add Set")
            }
        }
    }
}

@Composable
private fun SetRow(
    set: WorkoutSetEntity,
    previous: WorkoutSetEntity?,
    weightUnit: WeightUnit,
    onUpdate: (WorkoutSetEntity, Boolean) -> Unit,
    onDelete: () -> Unit
) {
    var weightText by remember(set.id, set.weightKg, weightUnit) {
        mutableStateOf(formatWeightNumber(set.weightKg, weightUnit))
    }
    var repsText by remember(set.id, set.reps) {
        mutableStateOf(if (set.reps == 0) "" else set.reps.toString())
    }
    val setType = runCatching { SetType.valueOf(set.setType) }.getOrDefault(SetType.NORMAL)

    val rowBg = if (set.isCompleted) {
        MaterialTheme.colorScheme.secondaryContainer.copy(alpha = 0.55f)
    } else {
        MaterialTheme.colorScheme.surfaceContainerLow
    }

    Surface(
        color = rowBg,
        shape = RoundedCornerShape(14.dp),
        modifier = Modifier.fillMaxWidth()
    ) {
        Row(
            modifier = Modifier.padding(horizontal = 6.dp, vertical = 4.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(6.dp)
        ) {
            // Set number & type cycler
            Surface(
                modifier = Modifier
                    .size(38.dp)
                    .clickable {
                        val allTypes = SetType.entries
                        val next = allTypes[(allTypes.indexOf(setType) + 1) % allTypes.size]
                        onUpdate(set.copy(setType = next.name), false)
                    },
                color = MaterialTheme.colorScheme.surfaceContainerHigh,
                shape = RoundedCornerShape(10.dp)
            ) {
                Box(contentAlignment = Alignment.Center) {
                    Text(
                        text = if (setType == SetType.NORMAL) "${set.setNumber}" else setType.code,
                        style = MaterialTheme.typography.labelLarge,
                        color = if (setType == SetType.NORMAL) MaterialTheme.colorScheme.onSurface else MaterialTheme.colorScheme.primary
                    )
                }
            }

            // Prev column + quick 1RM hint
            Column(modifier = Modifier.weight(1f)) {
                Text(
                    text = previous?.let { "${formatWeightNumber(it.weightKg, weightUnit)}×${it.reps}" } ?: "—",
                    style = MaterialTheme.typography.bodyMedium,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
                if (set.weightKg > 0 && set.reps > 0) {
                    val est1rm = GymRepository.epley1Rm(set.weightKg, set.reps)
                    Text(
                        text = "1RM ${formatWeightNumber(est1rm, weightUnit)}",
                        style = MaterialTheme.typography.labelSmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.7f)
                    )
                }
            }

            OutlinedTextField(
                value = weightText,
                onValueChange = { txt ->
                    weightText = txt
                    val parsed = txt.toDoubleOrNull()
                    if (parsed != null) {
                        onUpdate(set.copy(weightKg = displayToKg(parsed, weightUnit)), false)
                    }
                },
                singleLine = true,
                keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Decimal),
                modifier = Modifier.width(74.dp),
                textStyle = MaterialTheme.typography.bodyMedium.copy(fontWeight = FontWeight.Bold)
            )

            OutlinedTextField(
                value = repsText,
                onValueChange = { txt ->
                    repsText = txt
                    val parsed = txt.toIntOrNull()
                    if (parsed != null) {
                        onUpdate(set.copy(reps = parsed.coerceAtLeast(0)), false)
                    }
                },
                singleLine = true,
                keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Number),
                modifier = Modifier.width(62.dp),
                textStyle = MaterialTheme.typography.bodyMedium.copy(fontWeight = FontWeight.Bold)
            )

            // 48dp Check button
            IconButton(
                onClick = {
                    val nextDone = !set.isCompleted
                    val updated = set.copy(
                        isCompleted = nextDone,
                        completedAt = if (nextDone) System.currentTimeMillis() else null
                    )
                    onUpdate(updated, nextDone)
                },
                modifier = Modifier.size(48.dp)
            ) {
                Icon(
                    imageVector = if (set.isCompleted) Icons.Rounded.CheckCircle else Icons.Rounded.RadioButtonUnchecked,
                    contentDescription = "Complete set",
                    tint = if (set.isCompleted) MaterialTheme.colorScheme.secondary else MaterialTheme.colorScheme.onSurfaceVariant
                )
            }
        }
    }
}

@Composable
private fun AddExercisePickerDialog(
    exercises: List<ExerciseDefinition>,
    onDismiss: () -> Unit,
    onSelect: (ExerciseDefinition) -> Unit
) {
    var query by remember { mutableStateOf("") }
    val list = remember(query, exercises) {
        if (query.isBlank()) exercises.take(40)
        else exercises.filter {
            it.name.contains(query, ignoreCase = true) ||
                it.primaryMuscle.label.contains(query, ignoreCase = true) ||
                it.equipment.label.contains(query, ignoreCase = true)
        }.take(40)
    }

    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("Add Exercise") },
        text = {
            Column(modifier = Modifier.heightIn(max = 420.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                OutlinedTextField(
                    value = query,
                    onValueChange = { query = it },
                    label = { Text("Search 470+ exercises") },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )
                LazyColumn(verticalArrangement = Arrangement.spacedBy(6.dp)) {
                    items(list, key = { it.slug }) { ex ->
                        Surface(
                            modifier = Modifier
                                .fillMaxWidth()
                                .clickable { onSelect(ex) },
                            color = MaterialTheme.colorScheme.surfaceContainerHigh,
                            shape = RoundedCornerShape(12.dp)
                        ) {
                            Row(
                                modifier = Modifier.padding(10.dp),
                                verticalAlignment = Alignment.CenterVertically,
                                horizontalArrangement = Arrangement.spacedBy(10.dp)
                            ) {
                                ExerciseArtView(slug = ex.slug, modifier = Modifier.size(44.dp), animate = false)
                                Column {
                                    Text(ex.name, style = MaterialTheme.typography.titleMedium)
                                    Text("${ex.primaryMuscle.label} · ${ex.equipment.label}", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                                }
                            }
                        }
                    }
                }
            }
        },
        confirmButton = {
            TextButton(onClick = onDismiss) { Text("Close") }
        }
    )
}
