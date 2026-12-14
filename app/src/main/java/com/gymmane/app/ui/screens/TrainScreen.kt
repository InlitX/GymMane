package com.gymmane.app.ui.screens

import androidx.activity.compose.BackHandler
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyRow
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
import androidx.compose.ui.graphics.luminance
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import com.gymmane.app.data.local.RoutineEntity
import com.gymmane.app.data.model.Equipment
import com.gymmane.app.data.model.MuscleGroup
import com.gymmane.app.data.model.MuscleMapMode
import com.gymmane.app.ui.components.*
import com.gymmane.app.ui.theme.EspressoInk
import com.gymmane.app.ui.theme.PeachAccent
import com.gymmane.app.ui.viewmodel.GymUiState

@Composable
fun TrainScreen(
    state: GymUiState,
    initialTab: Int = 0,
    onBack: () -> Unit,
    onStartFromMuscles: (Set<MuscleGroup>, Boolean) -> Unit,
    onStartRoutine: (RoutineEntity, Boolean) -> Unit,
    onSaveRoutine: (RoutineEntity) -> Unit,
    onDeleteRoutine: (Long) -> Unit
) {
    BackHandler(onBack = onBack)

    var selectedTab by remember(initialTab) { mutableIntStateOf(initialTab.coerceIn(0, 1)) }
    var selectedMuscles by remember { mutableStateOf(setOf<MuscleGroup>()) }
    var isDeload by remember { mutableStateOf(false) }
    var showCreateRoutine by remember { mutableStateOf(false) }

    val isDark = MaterialTheme.colorScheme.background.luminance() < 0.5f

    val allowedEquip = remember(state.activePlace) {
        state.activePlace?.equipmentCsv
            ?.split(",")
            ?.mapNotNull { runCatching { Equipment.valueOf(it) }.getOrNull() }
            ?.toSet()
            ?: Equipment.entries.toSet()
    }

    val matchedExercises = remember(selectedMuscles, state.exercises, allowedEquip) {
        if (selectedMuscles.isEmpty()) emptyList()
        else state.exercises.filter {
            selectedMuscles.contains(it.primaryMuscle) && allowedEquip.contains(it.equipment)
        }.take(12)
    }

    val muscleValues = remember(selectedMuscles) {
        selectedMuscles.associateWith { 1.0f }
    }

    Column(
        modifier = Modifier
            .fillMaxSize()
            .padding(horizontal = 16.dp, vertical = 12.dp)
    ) {
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.SpaceBetween,
            verticalAlignment = Alignment.CenterVertically
        ) {
            Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                CircleBackBtn(onClick = onBack)
                Column {
                    Text(
                        text = if (selectedTab == 0) "Choose a focus" else "Routines",
                        style = MaterialTheme.typography.headlineMedium,
                        fontWeight = FontWeight.ExtraBold
                    )
                    Text(
                        text = if (selectedTab == 0) "Tap muscles on front or back" else "${state.routines.size} routines saved",
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                }
            }
            if (selectedTab == 1) {
                CircleIconBtn(
                    icon = Icons.Rounded.Add,
                    contentDescription = "Create routine",
                    onClick = { showCreateRoutine = true },
                    modifier = Modifier.testTag("create_routine_button")
                )
            }
        }

        Spacer(Modifier.height(14.dp))

        // Segmented Pill Switcher matching Photos 5 / 24
        Surface(
            color = MaterialTheme.colorScheme.surfaceContainer,
            shape = CircleShape,
            modifier = Modifier
                .fillMaxWidth()
                .border(1.dp, MaterialTheme.colorScheme.outline, CircleShape)
        ) {
            Row(modifier = Modifier.padding(4.dp)) {
                listOf("Choose a focus", "Routines (${state.routines.size})").forEachIndexed { idx, label ->
                    val sel = selectedTab == idx
                    Box(
                        modifier = Modifier
                            .weight(1f)
                            .clip(CircleShape)
                            .background(
                                if (sel) (if (isDark) Color.White else EspressoInk) else Color.Transparent
                            )
                            .clickable { selectedTab = idx }
                            .padding(vertical = 10.dp)
                            .testTag(if (idx == 0) "tab_bodymap" else "tab_routines"),
                        contentAlignment = Alignment.Center
                    ) {
                        Text(
                            text = label,
                            style = MaterialTheme.typography.labelLarge,
                            color = if (sel) (if (isDark) Color(0xFF0E0E0E) else Color.White) else MaterialTheme.colorScheme.onSurfaceVariant
                        )
                    }
                }
            }
        }

        Spacer(Modifier.height(14.dp))

        if (selectedTab == 0) {
            LazyColumn(
                modifier = Modifier.fillMaxSize(),
                verticalArrangement = Arrangement.spacedBy(12.dp),
                contentPadding = PaddingValues(bottom = 36.dp)
            ) {
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        Column(
                            modifier = Modifier.padding(16.dp),
                            verticalArrangement = Arrangement.spacedBy(12.dp)
                        ) {
                            Row(
                                modifier = Modifier.fillMaxWidth(),
                                horizontalArrangement = Arrangement.SpaceBetween,
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                Text("Tap muscles to target", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                                if (selectedMuscles.isNotEmpty()) {
                                    SmallPillButton(text = "Clear", onClick = { selectedMuscles = emptySet() })
                                }
                            }

                            DualAnatomicalBodyMap(
                                mode = MuscleMapMode.WEEK,
                                muscleValues = muscleValues,
                                selectedMuscles = selectedMuscles,
                                onMuscleTap = { m ->
                                    selectedMuscles = if (selectedMuscles.contains(m)) {
                                        selectedMuscles - m
                                    } else {
                                        selectedMuscles + m
                                    }
                                },
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .testTag("interactive_body_map")
                            )

                            LazyRow(
                                horizontalArrangement = Arrangement.spacedBy(6.dp),
                                modifier = Modifier.fillMaxWidth()
                            ) {
                                items(MuscleGroup.entries.filter { it != MuscleGroup.CARDIO }) { muscle ->
                                    val sel = selectedMuscles.contains(muscle)
                                    Surface(
                                        color = if (sel) PeachAccent.copy(alpha = 0.2f) else MaterialTheme.colorScheme.surfaceContainerHigh,
                                        shape = CircleShape,
                                        modifier = Modifier
                                            .clip(CircleShape)
                                            .border(
                                                1.dp,
                                                if (sel) PeachAccent else MaterialTheme.colorScheme.outline,
                                                CircleShape
                                            )
                                            .clickable {
                                                selectedMuscles = if (sel) selectedMuscles - muscle else selectedMuscles + muscle
                                            }
                                    ) {
                                        Text(
                                            text = muscle.label,
                                            style = MaterialTheme.typography.labelMedium,
                                            color = if (sel) PeachAccent else MaterialTheme.colorScheme.onSurfaceVariant,
                                            modifier = Modifier.padding(horizontal = 12.dp, vertical = 7.dp)
                                        )
                                    }
                                }
                            }
                        }
                    }
                }

                // Deload toggle
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        Row(
                            modifier = Modifier.padding(horizontal = 16.dp, vertical = 12.dp),
                            horizontalArrangement = Arrangement.SpaceBetween,
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Column(modifier = Modifier.weight(1f)) {
                                Text("Deload / Light Session", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                                Text(
                                    "Reduces target weights to 70% for recovery",
                                    style = MaterialTheme.typography.bodyMedium,
                                    color = MaterialTheme.colorScheme.onSurfaceVariant
                                )
                            }
                            Switch(checked = isDeload, onCheckedChange = { isDeload = it })
                        }
                    }
                }

                item {
                    GymPillButton(
                        text = if (selectedMuscles.isEmpty()) "Start Freestyle Workout"
                        else "Start ${selectedMuscles.joinToString(" + ") { it.label }} Session",
                        icon = Icons.Rounded.PlayArrow,
                        onClick = { onStartFromMuscles(selectedMuscles, isDeload) },
                        modifier = Modifier
                            .fillMaxWidth()
                            .testTag("generate_session_button")
                    )
                }

                if (matchedExercises.isNotEmpty()) {
                    item {
                        Text(
                            text = "SUGGESTED FOR ${state.activePlace?.name?.uppercase() ?: "YOUR KIT"} (${matchedExercises.size})",
                            style = MaterialTheme.typography.labelSmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                    }
                    items(matchedExercises, key = { it.slug }) { ex ->
                        GymCard(modifier = Modifier.fillMaxWidth()) {
                            Row(
                                modifier = Modifier.padding(12.dp),
                                verticalAlignment = Alignment.CenterVertically,
                                horizontalArrangement = Arrangement.spacedBy(12.dp)
                            ) {
                                ExerciseArtView(slug = ex.slug, modifier = Modifier.size(52.dp), animate = false)
                                Column(modifier = Modifier.weight(1f)) {
                                    Text(ex.name, style = MaterialTheme.typography.titleMedium, maxLines = 1, overflow = TextOverflow.Ellipsis)
                                    Text(
                                        "${ex.primaryMuscle.label} · ${ex.equipment.label}",
                                        style = MaterialTheme.typography.bodyMedium,
                                        color = MaterialTheme.colorScheme.onSurfaceVariant
                                    )
                                }
                            }
                        }
                    }
                }
            }
        } else {
            LazyColumn(
                modifier = Modifier.fillMaxSize(),
                verticalArrangement = Arrangement.spacedBy(12.dp),
                contentPadding = PaddingValues(bottom = 36.dp)
            ) {
                if (state.routines.isEmpty()) {
                    item {
                        GymCard(modifier = Modifier.fillMaxWidth()) {
                            Column(modifier = Modifier.padding(22.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
                                Text("No routines yet", style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold)
                                Text(
                                    "Create reusable templates with your favourite splits and scheduled days.",
                                    style = MaterialTheme.typography.bodyMedium,
                                    color = MaterialTheme.colorScheme.onSurfaceVariant
                                )
                                GymPillButton(
                                    text = "Create Routine",
                                    onClick = { showCreateRoutine = true },
                                    modifier = Modifier.fillMaxWidth()
                                )
                            }
                        }
                    }
                }

                items(state.routines, key = { it.id }) { routine ->
                    val slugs = routine.exerciseSlugsCsv.split(",").map { it.trim() }.filter { it.isNotEmpty() }
                    val dayLabels = listOf("M", "T", "W", "T", "F", "S", "S")
                    val activeDays = routine.scheduledDaysCsv.split(",").mapNotNull { it.trim().toIntOrNull() }.toSet()

                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
                            Row(
                                modifier = Modifier.fillMaxWidth(),
                                horizontalArrangement = Arrangement.SpaceBetween,
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                Column(modifier = Modifier.weight(1f)) {
                                    Text(routine.name, style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold)
                                    if (routine.description.isNotBlank()) {
                                        Text(
                                            routine.description,
                                            style = MaterialTheme.typography.bodyMedium,
                                            color = MaterialTheme.colorScheme.onSurfaceVariant
                                        )
                                    }
                                }
                                IconButton(onClick = { onDeleteRoutine(routine.id) }) {
                                    Icon(Icons.Rounded.DeleteOutline, contentDescription = "Delete routine", tint = MaterialTheme.colorScheme.onSurfaceVariant)
                                }
                            }

                            Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                                dayLabels.forEachIndexed { idx, label ->
                                    val dayNum = idx + 1
                                    val scheduled = activeDays.contains(dayNum)
                                    Surface(
                                        color = if (scheduled) PeachAccent else MaterialTheme.colorScheme.surfaceContainerHigh,
                                        shape = RoundedCornerShape(8.dp)
                                    ) {
                                        Text(
                                            text = label,
                                            modifier = Modifier.padding(horizontal = 9.dp, vertical = 4.dp),
                                            style = MaterialTheme.typography.labelSmall,
                                            color = if (scheduled) Color(0xFF0E0E0E) else MaterialTheme.colorScheme.onSurfaceVariant
                                        )
                                    }
                                }
                            }

                            Text(
                                text = "${slugs.size} exercises · ${routine.defaultRestSeconds}s rest",
                                style = MaterialTheme.typography.labelMedium,
                                color = MaterialTheme.colorScheme.onSurfaceVariant
                            )

                            Row(horizontalArrangement = Arrangement.spacedBy(10.dp), verticalAlignment = Alignment.CenterVertically) {
                                GymPillButton(
                                    text = "Start",
                                    icon = Icons.Rounded.PlayArrow,
                                    onClick = { onStartRoutine(routine, false) },
                                    height = 46.dp,
                                    modifier = Modifier.weight(1f)
                                )
                                SmallPillButton(
                                    text = "Deload 70%",
                                    onClick = { onStartRoutine(routine, true) }
                                )
                            }
                        }
                    }
                }
            }
        }
    }

    if (showCreateRoutine) {
        CreateRoutineDialog(
            exercises = state.exercises,
            onDismiss = { showCreateRoutine = false },
            onSave = { routine ->
                onSaveRoutine(routine)
                showCreateRoutine = false
            }
        )
    }
}

@Composable
private fun CreateRoutineDialog(
    exercises: List<com.gymmane.app.data.model.ExerciseDefinition>,
    onDismiss: () -> Unit,
    onSave: (RoutineEntity) -> Unit
) {
    var name by remember { mutableStateOf("") }
    var description by remember { mutableStateOf("") }
    var selectedDays by remember { mutableStateOf(setOf<Int>()) }
    var pickedSlugs by remember { mutableStateOf(listOf<String>()) }
    var search by remember { mutableStateOf("") }

    val filtered = remember(search, exercises) {
        if (search.isBlank()) exercises.take(20)
        else exercises.filter { it.name.contains(search, ignoreCase = true) }.take(20)
    }

    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("New Routine") },
        text = {
            Column(
                modifier = Modifier
                    .fillMaxWidth()
                    .heightIn(max = 420.dp),
                verticalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                OutlinedTextField(
                    value = name,
                    onValueChange = { name = it },
                    label = { Text("Routine Name") },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )
                OutlinedTextField(
                    value = description,
                    onValueChange = { description = it },
                    label = { Text("Notes (optional)") },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )
                Text("Schedule Days", style = MaterialTheme.typography.labelMedium)
                Row(horizontalArrangement = Arrangement.spacedBy(4.dp)) {
                    listOf("M", "T", "W", "T", "F", "S", "S").forEachIndexed { i, lbl ->
                        val d = i + 1
                        FilterChip(
                            selected = selectedDays.contains(d),
                            onClick = {
                                selectedDays = if (selectedDays.contains(d)) selectedDays - d else selectedDays + d
                            },
                            label = { Text(lbl) },
                            modifier = Modifier.weight(1f)
                        )
                    }
                }
                OutlinedTextField(
                    value = search,
                    onValueChange = { search = it },
                    label = { Text("Search exercises (${pickedSlugs.size} picked)") },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )
                LazyColumn(modifier = Modifier.weight(1f)) {
                    items(filtered, key = { it.slug }) { ex ->
                        val picked = pickedSlugs.contains(ex.slug)
                        Row(
                            modifier = Modifier
                                .fillMaxWidth()
                                .clickable {
                                    pickedSlugs = if (picked) pickedSlugs - ex.slug else pickedSlugs + ex.slug
                                }
                                .padding(vertical = 6.dp),
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.SpaceBetween
                        ) {
                            Text(ex.name, style = MaterialTheme.typography.bodyMedium, modifier = Modifier.weight(1f))
                            Checkbox(checked = picked, onCheckedChange = null)
                        }
                    }
                }
            }
        },
        confirmButton = {
            Button(
                enabled = name.isNotBlank() && pickedSlugs.isNotEmpty(),
                onClick = {
                    onSave(
                        RoutineEntity(
                            name = name.trim(),
                            description = description.trim(),
                            scheduledDaysCsv = selectedDays.sorted().joinToString(","),
                            exerciseSlugsCsv = pickedSlugs.joinToString(",")
                        )
                    )
                }
            ) { Text("Save") }
        },
        dismissButton = {
            TextButton(onClick = onDismiss) { Text("Cancel") }
        }
    )
}
