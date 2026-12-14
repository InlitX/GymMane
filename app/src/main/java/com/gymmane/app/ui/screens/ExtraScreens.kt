package com.gymmane.app.ui.screens

import androidx.activity.compose.BackHandler
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import com.gymmane.app.data.local.RoutineEntity
import com.gymmane.app.data.model.ExerciseDefinition
import com.gymmane.app.ui.components.*
import com.gymmane.app.ui.theme.PeachAccent
import com.gymmane.app.ui.viewmodel.GymUiState

/**
 * Journal Screen reached from the Home Bento "Journal" card (Photo 3).
 */
@Composable
fun JournalScreen(
    state: GymUiState,
    onBack: () -> Unit,
    onSaveJournal: (String, String, String) -> Unit,
    onDeleteJournal: (Long) -> Unit
) {
    BackHandler(onBack = onBack)
    var showAdd by remember { mutableStateOf(false) }

    LazyColumn(
        modifier = Modifier.fillMaxSize(),
        contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 12.dp, bottom = 40.dp),
        verticalArrangement = Arrangement.spacedBy(14.dp)
    ) {
        item {
            Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    CircleBackBtn(onClick = onBack)
                    Column {
                        Text("Journal", style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.ExtraBold)
                        Text("${state.journalEntries.size} notes", style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                }
                CircleIconBtn(icon = Icons.Rounded.Add, contentDescription = "New note", onClick = { showAdd = true })
            }
        }

        if (state.journalEntries.isEmpty()) {
            item {
                GymCard(modifier = Modifier.fillMaxWidth()) {
                    Column(modifier = Modifier.padding(24.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
                        Text("No training notes yet", style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold)
                        Text("Write down how sessions felt, technique cues, sleep quality, or PR reflections.", style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        GymPillButton(text = "Write a note", onClick = { showAdd = true }, modifier = Modifier.fillMaxWidth())
                    }
                }
            }
        } else {
            items(state.journalEntries, key = { it.id }) { j ->
                GymCard(modifier = Modifier.fillMaxWidth()) {
                    Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                        Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                            Text("${j.title} · ${j.mood}", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                            IconButton(onClick = { onDeleteJournal(j.id) }, modifier = Modifier.size(32.dp)) {
                                Icon(Icons.Rounded.DeleteOutline, contentDescription = "Delete", modifier = Modifier.size(18.dp))
                            }
                        }
                        Text(formatShortDate(j.timestamp), style = MaterialTheme.typography.labelSmall, color = PeachAccent)
                        Text(j.content, style = MaterialTheme.typography.bodyMedium)
                    }
                }
            }
        }
    }

    if (showAdd) {
        var title by remember { mutableStateOf("") }
        var content by remember { mutableStateOf("") }
        var mood by remember { mutableStateOf("Strong") }
        AlertDialog(
            onDismissRequest = { showAdd = false },
            title = { Text("New training note") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    OutlinedTextField(value = title, onValueChange = { title = it }, label = { Text("Title") }, singleLine = true, modifier = Modifier.fillMaxWidth())
                    Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                        listOf("Strong", "Dialed", "Tired", "Sore").forEach { m ->
                            FilterChip(selected = mood == m, onClick = { mood = m }, label = { Text(m) })
                        }
                    }
                    OutlinedTextField(value = content, onValueChange = { content = it }, label = { Text("Notes") }, minLines = 3, modifier = Modifier.fillMaxWidth())
                }
            },
            confirmButton = {
                Button(enabled = title.isNotBlank() || content.isNotBlank(), onClick = {
                    onSaveJournal(title.ifBlank { "Training Note" }, content, mood)
                    showAdd = false
                }) { Text("Save") }
            },
            dismissButton = { TextButton(onClick = { showAdd = false }) { Text("Cancel") } }
        )
    }
}

/**
 * Multi-Pick Exercises Screen launched from Start Workout -> "Pick exercises" (Photo 6).
 */
@Composable
fun PickExercisesForWorkoutScreen(
    exercises: List<ExerciseDefinition>,
    onBack: () -> Unit,
    onStartWithSlugs: (List<String>) -> Unit
) {
    BackHandler(onBack = onBack)
    var query by remember { mutableStateOf("") }
    var selected by remember { mutableStateOf<List<String>>(emptyList()) }

    val filtered = remember(exercises, query) {
        if (query.isBlank()) exercises.take(60)
        else exercises.filter { it.name.contains(query, ignoreCase = true) || it.primaryMuscle.label.contains(query, ignoreCase = true) }.take(60)
    }

    Column(modifier = Modifier.fillMaxSize().padding(horizontal = 16.dp, vertical = 12.dp)) {
        Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
            Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                CircleBackBtn(onClick = onBack)
                Column {
                    Text("Pick exercises", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.ExtraBold)
                    Text("${selected.size} selected", style = MaterialTheme.typography.labelMedium, color = PeachAccent)
                }
            }
            if (selected.isNotEmpty()) {
                GymPillButton(text = "Start (${selected.size})", onClick = { onStartWithSlugs(selected) }, height = 42.dp)
            }
        }
        Spacer(Modifier.height(10.dp))
        OutlinedTextField(
            value = query,
            onValueChange = { query = it },
            placeholder = { Text("Search exercises...") },
            singleLine = true,
            shape = RoundedCornerShape(24.dp),
            modifier = Modifier.fillMaxWidth()
        )
        Spacer(Modifier.height(10.dp))
        LazyColumn(verticalArrangement = Arrangement.spacedBy(8.dp), contentPadding = PaddingValues(bottom = 24.dp)) {
            items(filtered, key = { it.slug }) { ex ->
                val isSel = selected.contains(ex.slug)
                GymCard(
                    containerColor = if (isSel) PeachAccent.copy(alpha = 0.16f) else MaterialTheme.colorScheme.surfaceContainer,
                    onClick = { selected = if (isSel) selected - ex.slug else selected + ex.slug },
                    modifier = Modifier.fillMaxWidth()
                ) {
                    Row(modifier = Modifier.padding(12.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                        ExerciseArtView(slug = ex.slug, animate = false, modifier = Modifier.size(48.dp))
                        Column(modifier = Modifier.weight(1f)) {
                            Text(ex.name, style = MaterialTheme.typography.titleMedium)
                            Text("${ex.primaryMuscle.label} · ${ex.equipment.label}", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                        Icon(if (isSel) Icons.Rounded.CheckCircle else Icons.Rounded.RadioButtonUnchecked, contentDescription = null, tint = if (isSel) PeachAccent else MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                }
            }
        }
    }
}
