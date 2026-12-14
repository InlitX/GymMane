package com.gymmane.app.ui.screens

import android.net.Uri
import androidx.activity.compose.BackHandler
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.animation.AnimatedVisibility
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
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.gymmane.app.data.model.Equipment
import com.gymmane.app.data.model.ThemeMode
import com.gymmane.app.data.model.WeightUnit
import com.gymmane.app.domain.science.AppLanguage
import com.gymmane.app.ui.components.CircleBackBtn
import com.gymmane.app.ui.components.GymCard
import com.gymmane.app.ui.theme.PeachAccent
import com.gymmane.app.ui.viewmodel.GymUiState
import kotlinx.coroutines.launch

@Composable
fun SettingsScreen(
    state: GymUiState,
    onBack: () -> Unit,
    onSetTheme: (ThemeMode) -> Unit,
    onSetUnit: (WeightUnit) -> Unit,
    onSetWeeklyGoal: (Int) -> Unit,
    onSetDefaultRest: (Int) -> Unit,
    onSetSound: (Boolean) -> Unit,
    onSetVibration: (Boolean) -> Unit,
    onSetNutritionEnabled: (Boolean) -> Unit,
    onSetCalorieGoal: (Int) -> Unit,
    onSetProteinGoal: (Int) -> Unit,
    onSetChristmasMode: (Boolean) -> Unit,
    onSelectPlace: (Long) -> Unit,
    onCreatePlace: (String, Set<Equipment>) -> Unit,
    onDeletePlace: (Long) -> Unit,
    onGenerateJsonBackup: suspend () -> String,
    onGenerateCsvExport: suspend () -> String,
    onImportJsonBackup: (String) -> Unit,
    onWipeAllData: () -> Unit,
    onSetLanguage: (AppLanguage) -> Unit
) {
    BackHandler(onBack = onBack)

    val context = LocalContext.current
    val scope = rememberCoroutineScope()
    var search by remember { mutableStateOf("") }
    var expandedSection by remember { mutableStateOf<String?>(null) }
    var showCreatePlace by remember { mutableStateOf(false) }
    var showWipeConfirm by remember { mutableStateOf(false) }
    var exportMessage by remember { mutableStateOf<String?>(null) }

    val jsonExportLauncher = rememberLauncherForActivityResult(ActivityResultContracts.CreateDocument("application/json")) { uri: Uri? ->
        if (uri != null) {
            scope.launch {
                val data = onGenerateJsonBackup()
                context.contentResolver.openOutputStream(uri)?.use { it.write(data.toByteArray()) }
                exportMessage = "JSON backup saved"
            }
        }
    }
    val csvExportLauncher = rememberLauncherForActivityResult(ActivityResultContracts.CreateDocument("text/csv")) { uri: Uri? ->
        if (uri != null) {
            scope.launch {
                val data = onGenerateCsvExport()
                context.contentResolver.openOutputStream(uri)?.use { it.write(data.toByteArray()) }
                exportMessage = "CSV workout log exported"
            }
        }
    }
    val jsonImportLauncher = rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()) { uri: Uri? ->
        if (uri != null) {
            val text = context.contentResolver.openInputStream(uri)?.bufferedReader()?.readText()
            if (text != null) onImportJsonBackup(text)
        }
    }

    fun matches(vararg terms: String): Boolean =
        search.isBlank() || terms.any { it.contains(search, ignoreCase = true) }

    LazyColumn(
        modifier = Modifier.fillMaxSize(),
        contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 12.dp, bottom = 40.dp),
        verticalArrangement = Arrangement.spacedBy(14.dp)
    ) {
        item {
            Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                CircleBackBtn(onClick = onBack)
                Text("Settings", style = MaterialTheme.typography.displaySmall)
            }
        }

        // Search pill (Photo 12)
        item {
            Surface(
                color = MaterialTheme.colorScheme.surfaceContainer,
                shape = CircleShape,
                modifier = Modifier
                    .fillMaxWidth()
                    .border(1.dp, MaterialTheme.colorScheme.outline, CircleShape)
            ) {
                TextField(
                    value = search,
                    onValueChange = { search = it },
                    placeholder = { Text("Search settings or ask", color = MaterialTheme.colorScheme.onSurfaceVariant) },
                    leadingIcon = { Icon(Icons.Rounded.Search, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant) },
                    singleLine = true,
                    colors = TextFieldDefaults.colors(
                        focusedContainerColor = Color.Transparent,
                        unfocusedContainerColor = Color.Transparent,
                        focusedIndicatorColor = Color.Transparent,
                        unfocusedIndicatorColor = Color.Transparent
                    ),
                    modifier = Modifier.fillMaxWidth()
                )
            }
        }

        exportMessage?.let { msg ->
            item {
                GymCard(modifier = Modifier.fillMaxWidth()) {
                    Text(msg, modifier = Modifier.padding(14.dp), style = MaterialTheme.typography.labelLarge, color = PeachAccent)
                }
            }
        }

        // Christmas Seasonal Card (Photo 12)
        if (matches("christmas", "snow", "hat", "lights")) {
            item {
                GymCard(modifier = Modifier.fillMaxWidth()) {
                    Row(
                        modifier = Modifier.fillMaxWidth().padding(16.dp),
                        horizontalArrangement = Arrangement.SpaceBetween,
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(14.dp), modifier = Modifier.weight(1f)) {
                            Surface(color = MaterialTheme.colorScheme.surfaceContainerHigh, shape = CircleShape, modifier = Modifier.size(44.dp)) {
                                Box(contentAlignment = Alignment.Center) { Icon(Icons.Rounded.AcUnit, contentDescription = null) }
                            }
                            Column {
                                Text("Christmas", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                                Text("Snow, a hat and lights on profile", style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                        }
                        Switch(checked = state.prefs.christmasMode, onCheckedChange = onSetChristmasMode)
                    }
                }
            }
        }

        item { Text("YOUR APP", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, letterSpacing = 1.sp) }

        if (matches("general", "theme", "unit", "kg", "lb", "dark", "light", "language", "persian", "english", "farsi")) {
            item {
                SettingsRowCard(
                    icon = Icons.Rounded.Tune,
                    title = "General",
                    expanded = expandedSection == "general" || search.isNotBlank(),
                    onToggle = { expandedSection = if (expandedSection == "general") null else "general" }
                ) {
                    Text("Language (Coach & Nutrition)", style = MaterialTheme.typography.labelLarge)
                    SingleChoiceSegmentedButtonRow(modifier = Modifier.fillMaxWidth()) {
                        AppLanguage.entries.forEachIndexed { idx, lang ->
                            SegmentedButton(
                                selected = state.prefs.appLanguage == lang,
                                onClick = { onSetLanguage(lang) },
                                shape = SegmentedButtonDefaults.itemShape(idx, AppLanguage.entries.size),
                                modifier = Modifier.testTag("lang_${lang.code}")
                            ) { Text(lang.label) }
                        }
                    }
                    Text("Theme", style = MaterialTheme.typography.labelLarge)
                    SingleChoiceSegmentedButtonRow(modifier = Modifier.fillMaxWidth()) {
                        ThemeMode.entries.forEachIndexed { idx, mode ->
                            SegmentedButton(
                                selected = state.prefs.themeMode == mode,
                                onClick = { onSetTheme(mode) },
                                shape = SegmentedButtonDefaults.itemShape(idx, ThemeMode.entries.size)
                            ) { Text(mode.label) }
                        }
                    }
                    Text("Weight Unit", style = MaterialTheme.typography.labelLarge)
                    SingleChoiceSegmentedButtonRow(modifier = Modifier.fillMaxWidth()) {
                        WeightUnit.entries.forEachIndexed { idx, unit ->
                            SegmentedButton(
                                selected = state.prefs.weightUnit == unit,
                                onClick = { onSetUnit(unit) },
                                shape = SegmentedButtonDefaults.itemShape(idx, WeightUnit.entries.size)
                            ) { Text(unit.label.uppercase()) }
                        }
                    }
                }
            }
        }

        if (matches("training", "goal", "rest", "place", "equipment", "gym")) {
            item {
                SettingsRowCard(
                    icon = Icons.Rounded.FitnessCenter,
                    title = "Training",
                    expanded = expandedSection == "training" || search.isNotBlank(),
                    onToggle = { expandedSection = if (expandedSection == "training") null else "training" }
                ) {
                    Text("Weekly Workout Goal: ${state.prefs.weeklyGoal} days", style = MaterialTheme.typography.labelLarge)
                    Slider(value = state.prefs.weeklyGoal.toFloat(), onValueChange = { onSetWeeklyGoal(it.toInt()) }, valueRange = 1f..7f, steps = 5)
                    Text("Default Rest Timer: ${state.prefs.defaultRestSeconds}s", style = MaterialTheme.typography.labelLarge)
                    Slider(value = state.prefs.defaultRestSeconds.toFloat(), onValueChange = { onSetDefaultRest((it.toInt() / 15) * 15) }, valueRange = 30f..240f)
                    HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                    Text("Places (Equipment Kits)", style = MaterialTheme.typography.labelLarge)
                    state.places.forEach { place ->
                        Row(
                            modifier = Modifier.fillMaxWidth().clickable { onSelectPlace(place.id) }.padding(vertical = 6.dp),
                            horizontalArrangement = Arrangement.SpaceBetween,
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Text(place.name, style = MaterialTheme.typography.bodyLarge)
                            if (place.isActive) Icon(Icons.Rounded.CheckCircle, contentDescription = "Active", tint = PeachAccent)
                            else if (state.places.size > 1) IconButton(onClick = { onDeletePlace(place.id) }) {
                                Icon(Icons.Rounded.DeleteOutline, contentDescription = "Delete")
                            }
                        }
                    }
                    OutlinedButton(onClick = { showCreatePlace = true }, modifier = Modifier.fillMaxWidth()) { Text("+ Add Place") }
                }
            }
        }

        if (matches("reminders", "alarm", "sound", "vibration", "haptic")) {
            item {
                SettingsRowCard(
                    icon = Icons.Rounded.NotificationsNone,
                    title = "Reminders & alarm",
                    expanded = expandedSection == "reminders" || search.isNotBlank(),
                    onToggle = { expandedSection = if (expandedSection == "reminders") null else "reminders" }
                ) {
                    Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                        Text("Rest timer end sound", style = MaterialTheme.typography.bodyLarge)
                        Switch(checked = state.prefs.soundEnabled, onCheckedChange = onSetSound)
                    }
                    Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                        Text("Haptic vibration", style = MaterialTheme.typography.bodyLarge)
                        Switch(checked = state.prefs.vibrationEnabled, onCheckedChange = onSetVibration)
                    }
                }
            }
        }

        item { Text("HOME AND EXTRAS", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, letterSpacing = 1.sp) }

        if (matches("home", "nutrition", "calories", "protein")) {
            item {
                SettingsRowCard(
                    icon = Icons.Rounded.Home,
                    title = "Home",
                    expanded = expandedSection == "home" || search.isNotBlank(),
                    onToggle = { expandedSection = if (expandedSection == "home") null else "home" }
                ) {
                    Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                        Text("Show Nutrition card", style = MaterialTheme.typography.bodyLarge)
                        Switch(checked = state.prefs.nutritionEnabled, onCheckedChange = onSetNutritionEnabled)
                    }
                    if (state.prefs.nutritionEnabled) {
                        Text("Calorie goal: ${state.prefs.calorieGoal} kcal", style = MaterialTheme.typography.labelLarge)
                        Slider(value = state.prefs.calorieGoal.toFloat(), onValueChange = { onSetCalorieGoal((it.toInt() / 50) * 50) }, valueRange = 1200f..4500f)
                        Text("Protein goal: ${state.prefs.proteinGoalG}g", style = MaterialTheme.typography.labelLarge)
                        Slider(value = state.prefs.proteinGoalG.toFloat(), onValueChange = { onSetProteinGoal((it.toInt() / 5) * 5) }, valueRange = 60f..300f)
                    }
                }
            }
        }

        if (matches("beta", "recovery", "routes", "backup", "export", "csv", "json", "delete")) {
            item {
                SettingsRowCard(
                    icon = Icons.Rounded.Science,
                    title = "Beta & Backup",
                    expanded = expandedSection == "beta" || search.isNotBlank(),
                    onToggle = { expandedSection = if (expandedSection == "beta") null else "beta" }
                ) {
                    Text("Recovery & Routes are included on your Home dashboard. All workout logs and nutrition stay strictly offline.", style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        OutlinedButton(onClick = { jsonExportLauncher.launch("gymmane_backup.json") }, modifier = Modifier.weight(1f).testTag("export_json_button")) { Text("Export JSON") }
                        OutlinedButton(onClick = { csvExportLauncher.launch("gymmane_workouts.csv") }, modifier = Modifier.weight(1f).testTag("export_csv_button")) { Text("Export CSV") }
                    }
                    OutlinedButton(onClick = { jsonImportLauncher.launch(arrayOf("application/json")) }, modifier = Modifier.fillMaxWidth()) { Text("Import JSON Backup") }
                    Button(
                        onClick = { showWipeConfirm = true },
                        colors = ButtonDefaults.buttonColors(containerColor = MaterialTheme.colorScheme.error),
                        modifier = Modifier.fillMaxWidth().testTag("wipe_data_button")
                    ) { Text("Delete all local data") }
                }
            }
        }
    }

    if (showCreatePlace) {
        var name by remember { mutableStateOf("") }
        var selectedEq by remember { mutableStateOf(setOf(Equipment.DUMBBELL, Equipment.BODYWEIGHT)) }
        AlertDialog(
            onDismissRequest = { showCreatePlace = false },
            title = { Text("New Gym Place") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    OutlinedTextField(value = name, onValueChange = { name = it }, label = { Text("Place Name") }, singleLine = true, modifier = Modifier.fillMaxWidth())
                    LazyRow(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                        items(Equipment.entries) { eq ->
                            FilterChip(
                                selected = selectedEq.contains(eq),
                                onClick = { selectedEq = if (selectedEq.contains(eq)) selectedEq - eq else selectedEq + eq },
                                label = { Text(eq.label) }
                            )
                        }
                    }
                }
            },
            confirmButton = {
                Button(enabled = name.isNotBlank() && selectedEq.isNotEmpty(), onClick = {
                    onCreatePlace(name.trim(), selectedEq)
                    showCreatePlace = false
                }) { Text("Save") }
            },
            dismissButton = { TextButton(onClick = { showCreatePlace = false }) { Text("Cancel") } }
        )
    }

    if (showWipeConfirm) {
        AlertDialog(
            onDismissRequest = { showWipeConfirm = false },
            title = { Text("Delete Everything?") },
            text = { Text("All workouts, routines, metrics, nutrition, and recovery logs will be permanently erased.") },
            confirmButton = {
                Button(colors = ButtonDefaults.buttonColors(containerColor = MaterialTheme.colorScheme.error), onClick = {
                    onWipeAllData()
                    showWipeConfirm = false
                }) { Text("Delete All") }
            },
            dismissButton = { TextButton(onClick = { showWipeConfirm = false }) { Text("Cancel") } }
        )
    }
}

@Composable
private fun SettingsRowCard(
    icon: ImageVector,
    title: String,
    expanded: Boolean,
    onToggle: () -> Unit,
    content: @Composable ColumnScope.() -> Unit
) {
    GymCard(modifier = Modifier.fillMaxWidth()) {
        Row(
            modifier = Modifier.fillMaxWidth().clickable { onToggle() }.padding(16.dp),
            horizontalArrangement = Arrangement.SpaceBetween,
            verticalAlignment = Alignment.CenterVertically
        ) {
            Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(14.dp)) {
                Surface(color = MaterialTheme.colorScheme.surfaceContainerHigh, shape = CircleShape, modifier = Modifier.size(44.dp)) {
                    Box(contentAlignment = Alignment.Center) { Icon(icon, contentDescription = null, modifier = Modifier.size(20.dp)) }
                }
                Text(title, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
            }
            Icon(if (expanded) Icons.Rounded.KeyboardArrowDown else Icons.Rounded.ChevronRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant)
        }
        AnimatedVisibility(visible = expanded) {
            Column(modifier = Modifier.padding(start = 16.dp, end = 16.dp, bottom = 16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                content()
            }
        }
    }
}
