package com.gymmane.app.ui.screens

import android.content.Intent
import androidx.activity.compose.BackHandler
import androidx.compose.animation.AnimatedVisibility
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
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.gymmane.app.data.local.ExerciseConfigEntity
import com.gymmane.app.data.local.RoutineEntity
import com.gymmane.app.data.model.Difficulty
import com.gymmane.app.data.model.Equipment
import com.gymmane.app.data.model.ExerciseDefinition
import com.gymmane.app.data.model.MuscleGroup
import com.gymmane.app.ui.components.*
import com.gymmane.app.ui.theme.EspressoInk
import com.gymmane.app.ui.theme.PeachAccent
import com.gymmane.app.ui.viewmodel.GymUiState
import kotlinx.coroutines.delay

@Composable
fun LibraryScreen(
    state: GymUiState,
    initialMuscleFilter: MuscleGroup? = null,
    initialQuery: String = "",
    onAddCustomExercise: (String, MuscleGroup, Equipment, Difficulty, String) -> Unit,
    onToggleFavorite: (String) -> Unit,
    onOpenDetail: (ExerciseDefinition) -> Unit
) {
    var query by remember(initialQuery) { mutableStateOf(initialQuery) }
    var byAreaExpanded by remember { mutableStateOf(initialMuscleFilter != null) }
    var selectedMuscle by remember(initialMuscleFilter) { mutableStateOf(initialMuscleFilter) }
    var selectedEquipment by remember { mutableStateOf<Equipment?>(null) }
    var onlyFavorites by remember { mutableStateOf(false) }
    var showFiltersSheet by remember { mutableStateOf(false) }
    var showCustomDialog by remember { mutableStateOf(false) }

    val filtered = remember(state.exercises, query, selectedMuscle, selectedEquipment, onlyFavorites, state.favoriteSlugs) {
        state.exercises.filter { ex ->
            (query.isBlank() || ex.name.contains(query, ignoreCase = true) ||
                ex.primaryMuscle.label.contains(query, ignoreCase = true) ||
                ex.equipment.label.contains(query, ignoreCase = true)) &&
                (selectedMuscle == null || ex.primaryMuscle == selectedMuscle) &&
                (selectedEquipment == null || ex.equipment == selectedEquipment) &&
                (!onlyFavorites || state.favoriteSlugs.contains(ex.slug))
        }
    }

    val grouped = remember(filtered) {
        filtered.groupBy { it.primaryMuscle }
            .entries
            .sortedBy { it.key.ordinal }
    }

    LazyColumn(
        modifier = Modifier.fillMaxSize(),
        contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 12.dp, bottom = 108.dp),
        verticalArrangement = Arrangement.spacedBy(14.dp)
    ) {
        // Header: Exercises + subtitle + circular + (Photo 7)
        item {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Column {
                    Text("Exercises", style = MaterialTheme.typography.displaySmall)
                    Text(
                        "${state.exercises.size} exercises in your library",
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                }
                CircleIconBtn(
                    icon = Icons.Rounded.Add,
                    contentDescription = "New custom exercise",
                    onClick = { showCustomDialog = true },
                    modifier = Modifier.testTag("new_custom_exercise_button")
                )
            }
        }

        // Pill Search Bar (Photo 7)
        item {
            Surface(
                color = MaterialTheme.colorScheme.surfaceContainer,
                shape = CircleShape,
                modifier = Modifier
                    .fillMaxWidth()
                    .border(1.dp, MaterialTheme.colorScheme.outline, CircleShape)
            ) {
                TextField(
                    value = query,
                    onValueChange = { query = it },
                    placeholder = { Text("Search exercises", color = MaterialTheme.colorScheme.onSurfaceVariant) },
                    leadingIcon = { Icon(Icons.Rounded.Search, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant) },
                    trailingIcon = {
                        if (query.isNotEmpty()) {
                            IconButton(onClick = { query = "" }) {
                                Icon(Icons.Rounded.Close, contentDescription = "Clear")
                            }
                        }
                    },
                    singleLine = true,
                    colors = TextFieldDefaults.colors(
                        focusedContainerColor = Color.Transparent,
                        unfocusedContainerColor = Color.Transparent,
                        focusedIndicatorColor = Color.Transparent,
                        unfocusedIndicatorColor = Color.Transparent
                    ),
                    modifier = Modifier.fillMaxWidth().testTag("library_search_input")
                )
            }
        }

        // Filter Pills: By area | Filters | Favourites (Photo 7)
        item {
            Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    FilterPill("By area", selected = byAreaExpanded || selectedMuscle != null) {
                        byAreaExpanded = !byAreaExpanded
                    }
                    FilterPill("Filters", selected = selectedEquipment != null) {
                        showFiltersSheet = true
                    }
                    FilterPill("Favourites", selected = onlyFavorites) {
                        onlyFavorites = !onlyFavorites
                    }
                }

                AnimatedVisibility(visible = byAreaExpanded) {
                    LazyRow(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                        item {
                            FilterPill("All", selected = selectedMuscle == null) { selectedMuscle = null }
                        }
                        items(MuscleGroup.entries) { m ->
                            FilterPill(m.label, selected = selectedMuscle == m) {
                                selectedMuscle = if (selectedMuscle == m) null else m
                            }
                        }
                    }
                }
            }
        }

        if (grouped.isEmpty()) {
            item {
                GymCard(modifier = Modifier.fillMaxWidth()) {
                    Column(
                        modifier = Modifier.fillMaxWidth().padding(32.dp),
                        horizontalAlignment = Alignment.CenterHorizontally,
                        verticalArrangement = Arrangement.spacedBy(8.dp)
                    ) {
                        Icon(Icons.Rounded.SearchOff, contentDescription = null, modifier = Modifier.size(44.dp), tint = MaterialTheme.colorScheme.onSurfaceVariant)
                        Text("No exercises match", style = MaterialTheme.typography.titleMedium)
                        TextButton(onClick = {
                            query = ""; selectedMuscle = null; selectedEquipment = null; onlyFavorites = false
                        }) { Text("Reset filters") }
                    }
                }
            }
        } else {
            grouped.forEach { (muscle, list) ->
                item(key = "hdr_${muscle.name}") {
                    Row(
                        modifier = Modifier.padding(top = 4.dp),
                        horizontalArrangement = Arrangement.spacedBy(10.dp),
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Text(
                            text = muscle.name.replace("_", " "),
                            style = MaterialTheme.typography.labelSmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                            letterSpacing = 1.sp
                        )
                        Text(
                            text = "${list.size}",
                            style = MaterialTheme.typography.labelSmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                    }
                }
                item(key = "grp_${muscle.name}") {
                    GymCard(modifier = Modifier.fillMaxWidth(), cornerRadius = 22.dp) {
                        list.forEachIndexed { idx, ex ->
                            val isFav = state.favoriteSlugs.contains(ex.slug)
                            Row(
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .clickable { onOpenDetail(ex) }
                                    .padding(horizontal = 14.dp, vertical = 12.dp),
                                verticalAlignment = Alignment.CenterVertically,
                                horizontalArrangement = Arrangement.spacedBy(14.dp)
                            ) {
                                ExerciseArtView(
                                    slug = ex.slug,
                                    animate = false,
                                    modifier = Modifier
                                        .size(56.dp)
                                        .border(1.dp, MaterialTheme.colorScheme.outline, RoundedCornerShape(14.dp))
                                )
                                Column(modifier = Modifier.weight(1f)) {
                                    Text(
                                        text = ex.name,
                                        style = MaterialTheme.typography.titleMedium,
                                        fontWeight = FontWeight.Bold,
                                        maxLines = 1,
                                        overflow = TextOverflow.Ellipsis
                                    )
                                    Text(
                                        text = "${ex.equipment.label} · ${ex.difficulty.label}",
                                        style = MaterialTheme.typography.bodyMedium,
                                        color = MaterialTheme.colorScheme.onSurfaceVariant
                                    )
                                }
                                IconButton(
                                    onClick = { onToggleFavorite(ex.slug) },
                                    modifier = Modifier.size(48.dp)
                                ) {
                                    Icon(
                                        imageVector = if (isFav) Icons.Rounded.Star else Icons.Rounded.StarBorder,
                                        contentDescription = "Favourite",
                                        tint = if (isFav) PeachAccent else MaterialTheme.colorScheme.onSurfaceVariant
                                    )
                                }
                            }
                            if (idx < list.lastIndex) {
                                HorizontalDivider(
                                    modifier = Modifier.padding(start = 84.dp, end = 16.dp),
                                    color = MaterialTheme.colorScheme.outlineVariant
                                )
                            }
                        }
                    }
                }
            }
        }
    }

    if (showFiltersSheet) {
        AlertDialog(
            onDismissRequest = { showFiltersSheet = false },
            title = { Text("Filter by equipment") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    LazyRow(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                        item {
                            FilterPill("All", selected = selectedEquipment == null) { selectedEquipment = null }
                        }
                        items(Equipment.entries) { eq ->
                            FilterPill(eq.label, selected = selectedEquipment == eq) {
                                selectedEquipment = if (selectedEquipment == eq) null else eq
                            }
                        }
                    }
                }
            },
            confirmButton = {
                Button(onClick = { showFiltersSheet = false }) { Text("Done") }
            }
        )
    }

    if (showCustomDialog) {
        CreateCustomExerciseDialog(
            onDismiss = { showCustomDialog = false },
            onCreate = { name, muscle, eq, diff, cue ->
                onAddCustomExercise(name, muscle, eq, diff, cue)
                showCustomDialog = false
            }
        )
    }
}

@Composable
private fun FilterPill(label: String, selected: Boolean, onClick: () -> Unit) {
    val isDark = MaterialTheme.colorScheme.background.luminance() < 0.5f
    val bg = if (selected) (if (isDark) Color.White else EspressoInk) else MaterialTheme.colorScheme.surfaceContainer
    val ink = if (selected) (if (isDark) Color(0xFF0E0E0E) else Color.White) else MaterialTheme.colorScheme.onSurface
    Surface(
        modifier = Modifier
            .clip(CircleShape)
            .border(1.dp, MaterialTheme.colorScheme.outline, CircleShape)
            .clickable { onClick() },
        color = bg,
        shape = CircleShape
    ) {
        Text(
            text = label,
            style = MaterialTheme.typography.labelLarge,
            color = ink,
            modifier = Modifier.padding(horizontal = 16.dp, vertical = 9.dp)
        )
    }
}

/**
 * Full-screen Exercise Detail View matching Photos 8 & 9:
 * - Top icons: Back, Variant, Archive, Favourite ★
 * - Large centered art hero card with Share button
 * - Title + PRIMARY / SECONDARY / EQUIPMENT columns
 * - Add to routine card
 * - Settings for this exercise (REST TIMER 1:30, LOG BY Reps/Time)
 * - Numbered How to steps
 * - History + Notes + live Stopwatch + Similar accordion
 */
@Composable
fun ExerciseDetailScreen(
    exercise: ExerciseDefinition,
    state: GymUiState,
    onBack: () -> Unit,
    onToggleFavorite: (String) -> Unit,
    onSaveConfig: (String, Int, Boolean, String) -> Unit,
    onAddToRoutine: (RoutineEntity, String) -> Unit,
    onAddToActiveSession: (ExerciseDefinition) -> Unit,
    onSelectExercise: (ExerciseDefinition) -> Unit
) {
    BackHandler(onBack = onBack)
    val context = LocalContext.current
    val isFav = state.favoriteSlugs.contains(exercise.slug)
    val config = state.exerciseConfigs[exercise.slug] ?: ExerciseConfigEntity(exercise.slug, state.prefs.defaultRestSeconds, exercise.primaryMuscle == MuscleGroup.CARDIO, "")

    var howToExpanded by remember { mutableStateOf(true) }
    var similarExpanded by remember { mutableStateOf(false) }
    var showRoutinePicker by remember { mutableStateOf(false) }
    var showSettingsDialog by remember { mutableStateOf(false) }
    var showNoteDialog by remember { mutableStateOf(false) }

    // Stopwatch state (Photo 9)
    var swRunning by remember { mutableStateOf(false) }
    var swSeconds by remember { mutableIntStateOf(0) }
    LaunchedEffect(swRunning) {
        if (swRunning) {
            while (true) {
                delay(1000L)
                swSeconds += 1
            }
        }
    }

    val historyEntries = remember(state.sessions, exercise.slug) {
        state.sessions.filter { it.session.finishedAt != null }.mapNotNull { s ->
            val matched = s.exercises.firstOrNull { it.exercise.exerciseSlug == exercise.slug }
            val doneSets = matched?.sets?.filter { it.isCompleted }.orEmpty()
            if (doneSets.isEmpty()) null else s.session to doneSets
        }
    }

    val similarExercises = remember(state.exercises, exercise) {
        state.exercises.filter { it.primaryMuscle == exercise.primaryMuscle && it.slug != exercise.slug }.take(6)
    }

    LazyColumn(
        modifier = Modifier.fillMaxSize(),
        contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 12.dp, bottom = 48.dp),
        verticalArrangement = Arrangement.spacedBy(18.dp)
    ) {
        // Top Action Bar (Photo 8)
        item {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                CircleBackBtn(onClick = onBack)
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    if (state.activeSession != null) {
                        SmallPillButton(text = "+ Session", onClick = { onAddToActiveSession(exercise) })
                    }
                    CircleIconBtn(
                        icon = Icons.Rounded.ContentCopy,
                        contentDescription = "Similar exercises",
                        onClick = { similarExpanded = !similarExpanded }
                    )
                    CircleIconBtn(
                        icon = if (isFav) Icons.Rounded.Star else Icons.Rounded.StarBorder,
                        contentDescription = "Favourite",
                        tint = if (isFav) PeachAccent else MaterialTheme.colorScheme.onSurface,
                        onClick = { onToggleFavorite(exercise.slug) }
                    )
                }
            }
        }

        // Hero Artwork Card (Photo 8)
        item {
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .height(235.dp)
                    .clip(RoundedCornerShape(24.dp))
                    .border(1.dp, MaterialTheme.colorScheme.outline, RoundedCornerShape(24.dp))
                    .background(MaterialTheme.colorScheme.surfaceContainer)
            ) {
                ExerciseArtView(
                    slug = exercise.slug,
                    animate = true,
                    containerColor = Color.Transparent,
                    modifier = Modifier
                        .fillMaxSize()
                        .padding(18.dp)
                )
                CircleIconBtn(
                    icon = Icons.Rounded.IosShare,
                    contentDescription = "Share exercise",
                    onClick = {
                        val intent = Intent(Intent.ACTION_SEND).apply {
                            type = "text/plain"
                            putExtra(Intent.EXTRA_TEXT, "${exercise.name} (${exercise.primaryMuscle.label} · ${exercise.equipment.label})\n${exercise.instructions}")
                        }
                        context.startActivity(Intent.createChooser(intent, "Share exercise"))
                    },
                    modifier = Modifier
                        .align(Alignment.BottomEnd)
                        .padding(12.dp)
                )
            }
        }

        // Exercise Title + 3-Col Metadata (Photo 8)
        item {
            Column(verticalArrangement = Arrangement.spacedBy(14.dp)) {
                Text(exercise.name, style = MaterialTheme.typography.displaySmall)
                Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    Column(modifier = Modifier.weight(1f)) {
                        Text("PRIMARY", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        Spacer(Modifier.height(4.dp))
                        Text(exercise.primaryMuscle.label, style = MaterialTheme.typography.titleMedium)
                    }
                    Column(modifier = Modifier.weight(1f)) {
                        Text("SECONDARY", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        Spacer(Modifier.height(4.dp))
                        Text(
                            exercise.secondaryMuscles.joinToString(", ") { it.label }.ifBlank { "None" },
                            style = MaterialTheme.typography.titleMedium,
                            maxLines = 1,
                            overflow = TextOverflow.Ellipsis
                        )
                    }
                    Column(modifier = Modifier.weight(1f)) {
                        Text("EQUIPMENT", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        Spacer(Modifier.height(4.dp))
                        Text(exercise.equipment.label, style = MaterialTheme.typography.titleMedium)
                    }
                }
            }
        }

        // Add to routine card (Photo 8)
        item {
            GymCard(modifier = Modifier.fillMaxWidth(), onClick = { showRoutinePicker = true }) {
                Row(
                    modifier = Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 14.dp),
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                        Icon(Icons.Rounded.PlaylistAdd, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant)
                        Column {
                            Text("Add to routine", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                            val routineMatches = state.routines.count {
                                it.exerciseSlugsCsv.split(",").contains(exercise.slug)
                            }
                            Text(
                                if (routineMatches == 0) "Not in any routine yet" else "In $routineMatches routine(s)",
                                style = MaterialTheme.typography.bodyMedium,
                                color = MaterialTheme.colorScheme.onSurfaceVariant
                            )
                        }
                    }
                    Surface(color = Color.White, shape = CircleShape, modifier = Modifier.size(36.dp)) {
                        Box(contentAlignment = Alignment.Center) {
                            Icon(Icons.Rounded.Add, contentDescription = "Add", tint = Color(0xFF0E0E0E), modifier = Modifier.size(20.dp))
                        }
                    }
                }
            }
        }

        // Settings for this exercise (Photo 8)
        item {
            GymCard(modifier = Modifier.fillMaxWidth(), onClick = { showSettingsDialog = true }) {
                Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = Arrangement.SpaceBetween,
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                            Icon(Icons.Rounded.Tune, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.size(18.dp))
                            Text("Settings for this exercise", style = MaterialTheme.typography.titleMedium)
                        }
                        Icon(Icons.Rounded.ChevronRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                    Row(horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                        Surface(
                            color = MaterialTheme.colorScheme.surfaceContainerHigh,
                            shape = RoundedCornerShape(14.dp),
                            modifier = Modifier.weight(1f)
                        ) {
                            Column(modifier = Modifier.padding(12.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                                Text("REST TIMER", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                                Text(
                                    "${config.restSeconds / 60}:${(config.restSeconds % 60).toString().padStart(2, '0')}",
                                    style = MaterialTheme.typography.titleMedium,
                                    fontWeight = FontWeight.Bold
                                )
                            }
                        }
                        Surface(
                            color = MaterialTheme.colorScheme.surfaceContainerHigh,
                            shape = RoundedCornerShape(14.dp),
                            modifier = Modifier.weight(1f)
                        ) {
                            Column(modifier = Modifier.padding(12.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                                Text("LOG BY", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                                Text(if (config.logByTime) "Time" else "Reps & Weight", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                            }
                        }
                    }
                }
            }
        }

        // How to numbered steps (Photos 8 & 9)
        item {
            Column(verticalArrangement = Arrangement.spacedBy(12.dp)) {
                Row(
                    modifier = Modifier.fillMaxWidth().clickable { howToExpanded = !howToExpanded },
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text("How to", style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold)
                    Icon(
                        if (howToExpanded) Icons.Rounded.KeyboardArrowUp else Icons.Rounded.KeyboardArrowDown,
                        contentDescription = null,
                        tint = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                }
                AnimatedVisibility(visible = howToExpanded) {
                    Column(verticalArrangement = Arrangement.spacedBy(12.dp)) {
                        val steps = exercise.steps.ifEmpty { listOf(exercise.instructions) }
                        steps.forEachIndexed { idx, step ->
                            Row(
                                verticalAlignment = Alignment.Top,
                                horizontalArrangement = Arrangement.spacedBy(12.dp)
                            ) {
                                Surface(
                                    color = MaterialTheme.colorScheme.surfaceContainerHigh,
                                    shape = CircleShape,
                                    modifier = Modifier.size(28.dp)
                                ) {
                                    Box(contentAlignment = Alignment.Center) {
                                        Text("${idx + 1}", style = MaterialTheme.typography.labelMedium)
                                    }
                                }
                                Text(step, style = MaterialTheme.typography.bodyLarge, color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.weight(1f))
                            }
                        }
                    }
                }
            }
        }

        // History (Photo 9)
        item {
            Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                Text("History", style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold)
                if (historyEntries.isEmpty()) {
                    Text(
                        "No sessions logged yet. Train this exercise to build history.",
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                } else {
                    historyEntries.take(5).forEach { (sess, sets) ->
                        GymCard(modifier = Modifier.fillMaxWidth()) {
                            Column(modifier = Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                                Text(formatShortDate(sess.startedAt), style = MaterialTheme.typography.labelMedium, color = PeachAccent)
                                Text(
                                    sets.joinToString(" · ") { "${formatWeightNumber(it.weightKg, state.prefs.weightUnit)}×${it.reps}" },
                                    style = MaterialTheme.typography.bodyMedium
                                )
                            }
                        }
                    }
                }
            }
        }

        // Notes Card (Photo 9)
        item {
            GymCard(modifier = Modifier.fillMaxWidth(), onClick = { showNoteDialog = true }) {
                Row(
                    modifier = Modifier.fillMaxWidth().padding(16.dp),
                    verticalAlignment = Alignment.CenterVertically,
                    horizontalArrangement = Arrangement.SpaceBetween
                ) {
                    Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp), modifier = Modifier.weight(1f)) {
                        Icon(Icons.Rounded.StickyNote2, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant)
                        Column {
                            Text("Notes", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                            Text(
                                config.notes.ifBlank { "No notes on this exercise yet." },
                                style = MaterialTheme.typography.bodyMedium,
                                color = MaterialTheme.colorScheme.onSurfaceVariant
                            )
                        }
                    }
                    Icon(Icons.Rounded.ChevronRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant)
                }
            }
        }

        // Stopwatch Card (Photo 9)
        item {
            Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                Text("Stopwatch", style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold)
                GymCard(modifier = Modifier.fillMaxWidth()) {
                    Row(
                        modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp, vertical = 16.dp),
                        horizontalArrangement = Arrangement.SpaceBetween,
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Row(
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.spacedBy(12.dp),
                            modifier = Modifier.clickable { swRunning = false; swSeconds = 0 }
                        ) {
                            Icon(Icons.Rounded.Timer, contentDescription = "Reset", tint = MaterialTheme.colorScheme.onSurfaceVariant)
                            Text(
                                text = formatClock(swSeconds.toLong()),
                                style = MaterialTheme.typography.headlineMedium,
                                fontWeight = FontWeight.ExtraBold
                            )
                        }
                        Surface(
                            color = Color.White,
                            shape = CircleShape,
                            modifier = Modifier.size(48.dp).clickable { swRunning = !swRunning }
                        ) {
                            Box(contentAlignment = Alignment.Center) {
                                Icon(
                                    if (swRunning) Icons.Rounded.Pause else Icons.Rounded.PlayArrow,
                                    contentDescription = if (swRunning) "Pause" else "Start",
                                    tint = Color(0xFF0E0E0E)
                                )
                            }
                        }
                    }
                }
            }
        }

        // Similar Exercises Accordion (Photo 9)
        item {
            Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                Row(
                    modifier = Modifier.fillMaxWidth().clickable { similarExpanded = !similarExpanded },
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text("Similar", style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold)
                    Icon(
                        if (similarExpanded) Icons.Rounded.KeyboardArrowUp else Icons.Rounded.KeyboardArrowDown,
                        contentDescription = null,
                        tint = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                }
                AnimatedVisibility(visible = similarExpanded) {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        similarExercises.forEachIndexed { idx, sim ->
                            Row(
                                modifier = Modifier.fillMaxWidth().clickable { onSelectExercise(sim) }.padding(12.dp),
                                verticalAlignment = Alignment.CenterVertically,
                                horizontalArrangement = Arrangement.spacedBy(12.dp)
                            ) {
                                ExerciseArtView(slug = sim.slug, animate = false, modifier = Modifier.size(46.dp))
                                Column(modifier = Modifier.weight(1f)) {
                                    Text(sim.name, style = MaterialTheme.typography.titleMedium)
                                    Text(sim.equipment.label, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                                }
                                Icon(Icons.Rounded.ChevronRight, contentDescription = null)
                            }
                            if (idx < similarExercises.lastIndex) HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                        }
                    }
                }
            }
        }
    }

    if (showRoutinePicker) {
        AlertDialog(
            onDismissRequest = { showRoutinePicker = false },
            title = { Text("Add to routine") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    state.routines.forEach { r ->
                        Surface(
                            color = MaterialTheme.colorScheme.surfaceContainerHigh,
                            shape = RoundedCornerShape(14.dp),
                            modifier = Modifier.fillMaxWidth().clickable {
                                onAddToRoutine(r, exercise.slug)
                                showRoutinePicker = false
                            }
                        ) {
                            Text(r.name, style = MaterialTheme.typography.titleMedium, modifier = Modifier.padding(14.dp))
                        }
                    }
                }
            },
            confirmButton = { TextButton(onClick = { showRoutinePicker = false }) { Text("Close") } }
        )
    }

    if (showSettingsDialog) {
        var rest by remember { mutableIntStateOf(config.restSeconds) }
        var byTime by remember { mutableStateOf(config.logByTime) }
        AlertDialog(
            onDismissRequest = { showSettingsDialog = false },
            title = { Text("Exercise settings") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(12.dp)) {
                    Text("Rest timer: ${rest}s", style = MaterialTheme.typography.titleMedium)
                    Slider(value = rest.toFloat(), onValueChange = { rest = ((it.toInt() / 15) * 15).coerceAtLeast(30) }, valueRange = 30f..240f)
                    Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                        Text("Log by Time instead of Reps", style = MaterialTheme.typography.bodyMedium)
                        Switch(checked = byTime, onCheckedChange = { byTime = it })
                    }
                }
            },
            confirmButton = {
                Button(onClick = {
                    onSaveConfig(exercise.slug, rest, byTime, config.notes)
                    showSettingsDialog = false
                }) { Text("Save") }
            },
            dismissButton = { TextButton(onClick = { showSettingsDialog = false }) { Text("Cancel") } }
        )
    }

    if (showNoteDialog) {
        var note by remember { mutableStateOf(config.notes) }
        AlertDialog(
            onDismissRequest = { showNoteDialog = false },
            title = { Text("Exercise notes") },
            text = {
                OutlinedTextField(value = note, onValueChange = { note = it }, label = { Text("Cues, seat height, grip width...") }, minLines = 3, modifier = Modifier.fillMaxWidth())
            },
            confirmButton = {
                Button(onClick = {
                    onSaveConfig(exercise.slug, config.restSeconds, config.logByTime, note.trim())
                    showNoteDialog = false
                }) { Text("Save") }
            },
            dismissButton = { TextButton(onClick = { showNoteDialog = false }) { Text("Cancel") } }
        )
    }
}

@Composable
private fun CreateCustomExerciseDialog(
    onDismiss: () -> Unit,
    onCreate: (String, MuscleGroup, Equipment, Difficulty, String) -> Unit
) {
    var name by remember { mutableStateOf("") }
    var muscle by remember { mutableStateOf(MuscleGroup.CHEST) }
    var equipment by remember { mutableStateOf(Equipment.DUMBBELL) }
    var instructions by remember { mutableStateOf("") }

    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("Custom exercise") },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                OutlinedTextField(value = name, onValueChange = { name = it }, label = { Text("Exercise name") }, singleLine = true, modifier = Modifier.fillMaxWidth())
                Text("Primary muscle", style = MaterialTheme.typography.labelMedium)
                LazyRow(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                    items(MuscleGroup.entries) { m ->
                        FilterChip(selected = muscle == m, onClick = { muscle = m }, label = { Text(m.label) })
                    }
                }
                Text("Equipment", style = MaterialTheme.typography.labelMedium)
                LazyRow(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                    items(Equipment.entries) { eq ->
                        FilterChip(selected = equipment == eq, onClick = { equipment = eq }, label = { Text(eq.label) })
                    }
                }
                OutlinedTextField(value = instructions, onValueChange = { instructions = it }, label = { Text("How-to notes (optional)") }, modifier = Modifier.fillMaxWidth())
            }
        },
        confirmButton = {
            Button(enabled = name.isNotBlank(), onClick = { onCreate(name.trim(), muscle, equipment, Difficulty.INTERMEDIATE, instructions.trim()) }) { Text("Create") }
        },
        dismissButton = { TextButton(onClick = onDismiss) { Text("Cancel") } }
    )
}
