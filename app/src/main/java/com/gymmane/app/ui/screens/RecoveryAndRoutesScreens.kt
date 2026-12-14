package com.gymmane.app.ui.screens

import android.net.Uri
import androidx.activity.compose.BackHandler
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.animation.core.*
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectHorizontalDragGestures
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
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.luminance
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.gymmane.app.data.model.RecoveryKind
import com.gymmane.app.ui.components.*
import com.gymmane.app.ui.theme.*
import com.gymmane.app.ui.viewmodel.GymUiState
import kotlinx.coroutines.delay
import java.util.Calendar
import java.util.Locale
import kotlin.math.roundToInt

/**
 * Recovery Screen (Photos 22, 23, 24, 25):
 * Heat/Cold weekly ring summary + 2x2 Log grid + Sauna/Cold/Contrast tick ruler sheets + Breathing circle.
 */
@Composable
fun RecoveryScreen(
    state: GymUiState,
    onBack: () -> Unit,
    onLogRecovery: (RecoveryKind, Int, Int, Int?, Int, String) -> Unit,
    onDeleteRecovery: (Long) -> Unit,
    onOpenStretches: () -> Unit
) {
    BackHandler(onBack = onBack)

    var activeSheet by remember { mutableStateOf<RecoveryKind?>(null) }

    val weekStart = remember {
        Calendar.getInstance().apply {
            firstDayOfWeek = Calendar.MONDAY
            set(Calendar.DAY_OF_WEEK, Calendar.MONDAY)
            set(Calendar.HOUR_OF_DAY, 0)
            set(Calendar.MINUTE, 0)
        }.timeInMillis
    }
    val weekLogs = remember(state.recoveryLogs, weekStart) {
        state.recoveryLogs.filter { it.timestamp >= weekStart }
    }
    val heatMin = weekLogs.filter { it.kind == RecoveryKind.SAUNA.name || it.kind == RecoveryKind.CONTRAST.name }.sumOf { it.durationSeconds } / 60
    val coldMin = weekLogs.filter { it.kind == RecoveryKind.COLD_PLUNGE.name || it.kind == RecoveryKind.CONTRAST.name }.sumOf { it.durationSeconds } / 60

    LazyColumn(
        modifier = Modifier.fillMaxSize(),
        contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 12.dp, bottom = 40.dp),
        verticalArrangement = Arrangement.spacedBy(16.dp)
    ) {
        item {
            Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                CircleBackBtn(onClick = onBack)
                Text("Recovery", style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.ExtraBold)
            }
        }

        // HEAT & COLD Weekly Progress Card (Photo 22)
        item {
            GymCard(modifier = Modifier.fillMaxWidth()) {
                Column(modifier = Modifier.padding(18.dp), verticalArrangement = Arrangement.spacedBy(16.dp)) {
                    Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(16.dp)) {
                        Column(modifier = Modifier.weight(1.3f), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                            Text("HEAT", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            Row(verticalAlignment = Alignment.Bottom) {
                                Text("$heatMin", style = MaterialTheme.typography.displaySmall)
                                Text(" min", style = MaterialTheme.typography.titleMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                            LinearProgressIndicator(
                                progress = { (heatMin / 60f).coerceIn(0f, 1f) },
                                color = CoralFatigued,
                                trackColor = MaterialTheme.colorScheme.surfaceContainerHigh,
                                modifier = Modifier.fillMaxWidth().height(5.dp).clip(CircleShape)
                            )
                            Text("of 60 min this week", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                        Column(modifier = Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                            Text("COLD", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            Row(verticalAlignment = Alignment.Bottom) {
                                Text("$coldMin", style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.ExtraBold)
                                Text(" min", style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                            LinearProgressIndicator(
                                progress = { (coldMin / 11f).coerceIn(0f, 1f) },
                                color = WaterBlue,
                                trackColor = MaterialTheme.colorScheme.surfaceContainerHigh,
                                modifier = Modifier.fillMaxWidth().height(5.dp).clip(CircleShape)
                            )
                            Text("of 11 min this week", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                    }

                    Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) {
                        val todayIdx = ((Calendar.getInstance().get(Calendar.DAY_OF_WEEK) + 5) % 7)
                        listOf("M", "T", "W", "T", "F", "S", "S").forEachIndexed { idx, d ->
                            Column(horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.spacedBy(4.dp)) {
                                Box(Modifier.width(12.dp).height(3.dp).clip(CircleShape).background(MaterialTheme.colorScheme.surfaceContainerHigh))
                                Text(d, style = MaterialTheme.typography.labelMedium, color = if (idx == todayIdx) MaterialTheme.colorScheme.onSurface else MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                        }
                    }
                }
            }
        }

        // LOG 2x2 Cards (Photo 22)
        item {
            Text("LOG", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, letterSpacing = 1.sp)
        }
        item {
            Column(verticalArrangement = Arrangement.spacedBy(12.dp)) {
                Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    RecoveryTile(RecoveryKind.SAUNA, Modifier.weight(1f)) { activeSheet = RecoveryKind.SAUNA }
                    RecoveryTile(RecoveryKind.COLD_PLUNGE, Modifier.weight(1f)) { activeSheet = RecoveryKind.COLD_PLUNGE }
                }
                Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    RecoveryTile(RecoveryKind.CONTRAST, Modifier.weight(1f)) { activeSheet = RecoveryKind.CONTRAST }
                    RecoveryTile(RecoveryKind.BREATHING, Modifier.weight(1f)) { activeSheet = RecoveryKind.BREATHING }
                }
            }
        }

        // Mobility and stretching link (Photo 22)
        item {
            GymCard(modifier = Modifier.fillMaxWidth(), onClick = onOpenStretches) {
                Row(
                    modifier = Modifier.fillMaxWidth().padding(16.dp),
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                        Surface(color = MaterialTheme.colorScheme.surfaceContainerHigh, shape = CircleShape, modifier = Modifier.size(44.dp)) {
                            Box(contentAlignment = Alignment.Center) {
                                Icon(Icons.Rounded.SelfImprovement, contentDescription = null)
                            }
                        }
                        Column {
                            Text("Mobility and stretching", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                            Text("Open the stretches in the library", style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                    }
                    Icon(Icons.Rounded.ChevronRight, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant)
                }
            }
        }

        // LATEST logs
        item { Text("LATEST", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, letterSpacing = 1.sp) }
        if (state.recoveryLogs.isEmpty()) {
            item {
                Text("No recovery sessions logged yet.", style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
        } else {
            items(state.recoveryLogs, key = { it.id }) { log ->
                GymCard(modifier = Modifier.fillMaxWidth()) {
                    Row(modifier = Modifier.padding(14.dp), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                        Column(modifier = Modifier.weight(1f)) {
                            val title = runCatching { RecoveryKind.valueOf(log.kind).title }.getOrDefault(log.kind)
                            Text("$title · ${formatClock(log.durationSeconds.toLong())}", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                            Text(
                                buildString {
                                    append(formatShortDate(log.timestamp))
                                    if (log.rounds > 1) append(" · ${log.rounds} rounds")
                                    if (log.temperatureC != null) append(" · ${log.temperatureC}°C")
                                    if (log.feelingNote.isNotBlank()) append(" · ${log.feelingNote}")
                                },
                                style = MaterialTheme.typography.labelMedium,
                                color = MaterialTheme.colorScheme.onSurfaceVariant
                            )
                        }
                        IconButton(onClick = { onDeleteRecovery(log.id) }) {
                            Icon(Icons.Rounded.DeleteOutline, contentDescription = "Delete")
                        }
                    }
                }
            }
        }
    }

    activeSheet?.let { kind ->
        if (kind == RecoveryKind.BREATHING) {
            BreathingBottomSheet(
                onDismiss = { activeSheet = null },
                onComplete = { durSec, patternName ->
                    onLogRecovery(RecoveryKind.BREATHING, durSec, 0, null, 1, patternName)
                    activeSheet = null
                }
            )
        } else {
            ThermalRecoverySheet(
                kind = kind,
                onDismiss = { activeSheet = null },
                onLog = { durSec, restSec, temp, rounds, note ->
                    onLogRecovery(kind, durSec, restSec, temp, rounds, note)
                    activeSheet = null
                }
            )
        }
    }
}

@Composable
private fun RecoveryTile(kind: RecoveryKind, modifier: Modifier = Modifier, onClick: () -> Unit) {
    GymCard(modifier = modifier.height(152.dp), onClick = onClick) {
        Column(modifier = Modifier.fillMaxSize().padding(16.dp), verticalArrangement = Arrangement.SpaceBetween) {
            RecoveryCardArtwork(kind)
            Column(verticalArrangement = Arrangement.spacedBy(2.dp)) {
                Text(kind.title, style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold)
                Text(kind.subtitle, style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant, maxLines = 2)
            }
        }
    }
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
private fun ThermalRecoverySheet(
    kind: RecoveryKind,
    onDismiss: () -> Unit,
    onLog: (Int, Int, Int?, Int, String) -> Unit
) {
    val isSauna = kind != RecoveryKind.COLD_PLUNGE
    var minutes by remember { mutableIntStateOf(if (isSauna) 15 else 2) }
    var restMin by remember { mutableIntStateOf(if (kind == RecoveryKind.SAUNA) 5 else 0) }
    var rounds by remember { mutableIntStateOf(if (kind == RecoveryKind.SAUNA) 2 else 1) }
    var tempText by remember { mutableStateOf("") }
    var feeling by remember { mutableStateOf("") }
    var showSafety by remember { mutableStateOf(true) }
    var timerRunning by remember { mutableStateOf(false) }
    var remainingSec by remember { mutableIntStateOf(minutes * 60) }

    LaunchedEffect(timerRunning) {
        if (timerRunning) {
            remainingSec = minutes * 60
            while (remainingSec > 0 && timerRunning) {
                delay(1000L)
                remainingSec -= 1
            }
            if (remainingSec == 0 && timerRunning) {
                timerRunning = false
                onLog(minutes * 60, restMin * 60, tempText.toIntOrNull(), rounds, feeling.trim())
            }
        }
    }

    ModalBottomSheet(
        onDismissRequest = onDismiss,
        containerColor = MaterialTheme.colorScheme.surfaceContainer,
        contentColor = MaterialTheme.colorScheme.onSurface
    ) {
        Column(
            modifier = Modifier.fillMaxWidth().padding(horizontal = 20.dp).padding(bottom = 28.dp),
            verticalArrangement = Arrangement.spacedBy(14.dp)
        ) {
            Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                RecoveryCardArtwork(kind, modifier = Modifier.size(38.dp))
                Column {
                    Text(kind.title, style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.ExtraBold)
                    Text(kind.subtitle, style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                }
            }

            if (showSafety) {
                Surface(
                    color = MaterialTheme.colorScheme.surfaceContainerLow,
                    shape = RoundedCornerShape(16.dp),
                    modifier = Modifier.fillMaxWidth().border(1.dp, AmberWarm.copy(alpha = 0.5f), RoundedCornerShape(16.dp))
                ) {
                    Column(modifier = Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                            Icon(Icons.Rounded.Info, contentDescription = null, tint = AmberWarm, modifier = Modifier.size(16.dp))
                            Text("Before you start", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                        }
                        Text(
                            "Drink water, get out if you feel dizzy and never push extreme temperatures alone. If you have a heart or blood pressure condition, ask your doctor first.",
                            style = MaterialTheme.typography.bodyMedium,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                        Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.End) {
                            Text(
                                "Got it",
                                style = MaterialTheme.typography.labelLarge,
                                color = MaterialTheme.colorScheme.onSurface,
                                modifier = Modifier.clickable { showSafety = false }.padding(4.dp)
                            )
                        }
                    }
                }
            }

            if (timerRunning) {
                Column(modifier = Modifier.fillMaxWidth().padding(vertical = 20.dp), horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.spacedBy(10.dp)) {
                    Text("ACTIVE SESSION", style = MaterialTheme.typography.labelSmall, color = PeachAccent)
                    Text(formatClock(remainingSec.toLong()), style = MaterialTheme.typography.displaySmall, fontWeight = FontWeight.ExtraBold)
                    GymPillButton(text = "Finish & Save", onClick = {
                        timerRunning = false
                        val elapsed = (minutes * 60 - remainingSec).coerceAtLeast(30)
                        onLog(elapsed, restMin * 60, tempText.toIntOrNull(), rounds, feeling.trim())
                    }, modifier = Modifier.fillMaxWidth())
                }
            } else {
                // Parameter boxes matching Photos 23 & 25
                Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    ParamBox(
                        label = if (isSauna) "MINUTES" else "GOAL",
                        value = if (isSauna) "$minutes min" else "$minutes:00",
                        highlighted = true,
                        modifier = Modifier.weight(1f)
                    )
                    if (isSauna) {
                        ParamBox(
                            label = "REST",
                            value = "$restMin min",
                            modifier = Modifier.weight(1f),
                            onClick = { restMin = if (restMin >= 10) 2 else restMin + 1 }
                        )
                    }
                    ParamBox(
                        label = "TEMPERATURE",
                        value = if (tempText.isBlank()) "Add" else "$tempText°C",
                        valueColor = if (tempText.isBlank()) PeachAccent else MaterialTheme.colorScheme.onSurface,
                        modifier = Modifier.weight(1f),
                        onClick = { tempText = if (isSauna) "85" else "8" }
                    )
                    if (isSauna) {
                        ParamBox(
                            label = "ROUNDS",
                            value = "$rounds",
                            modifier = Modifier.weight(0.8f),
                            onClick = { rounds = if (rounds >= 5) 1 else rounds + 1 }
                        )
                    }
                }

                // Interactive Tick-Mark Ruler Scrubber (Photos 23 & 25)
                val maxMin = if (isSauna) 30 else 10
                TickRulerSlider(
                    value = minutes,
                    max = maxMin,
                    onValueChange = { minutes = it }
                )

                OutlinedTextField(
                    value = feeling,
                    onValueChange = { feeling = it },
                    placeholder = { Text("How did it feel? (optional)") },
                    singleLine = true,
                    shape = RoundedCornerShape(16.dp),
                    modifier = Modifier.fillMaxWidth()
                )

                GymPillButton(
                    text = "Start timer",
                    onClick = { timerRunning = true },
                    modifier = Modifier.fillMaxWidth()
                )
                Box(modifier = Modifier.fillMaxWidth(), contentAlignment = Alignment.Center) {
                    Text(
                        "Log without the timer",
                        style = MaterialTheme.typography.labelLarge,
                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                        modifier = Modifier.clickable {
                            onLog(minutes * 60, restMin * 60, tempText.toIntOrNull(), rounds, feeling.trim())
                        }.padding(8.dp)
                    )
                }
            }
        }
    }
}

@Composable
private fun ParamBox(
    label: String,
    value: String,
    highlighted: Boolean = false,
    valueColor: Color = MaterialTheme.colorScheme.onSurface,
    modifier: Modifier = Modifier,
    onClick: (() -> Unit)? = null
) {
    Surface(
        color = MaterialTheme.colorScheme.surfaceContainerLow,
        shape = RoundedCornerShape(16.dp),
        modifier = modifier
            .border(1.dp, if (highlighted) PeachAccent.copy(alpha = 0.65f) else MaterialTheme.colorScheme.outline, RoundedCornerShape(16.dp))
            .let { if (onClick != null) it.clickable { onClick() } else it }
    ) {
        Column(modifier = Modifier.padding(vertical = 12.dp, horizontal = 8.dp), horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.spacedBy(4.dp)) {
            Text(label, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, maxLines = 1)
            Text(value, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.ExtraBold, color = valueColor)
        }
    }
}

@Composable
private fun TickRulerSlider(value: Int, max: Int, onValueChange: (Int) -> Unit) {
    val mutedColor = MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.45f)
    Column(verticalArrangement = Arrangement.spacedBy(4.dp)) {
        Canvas(
            modifier = Modifier
                .fillMaxWidth()
                .height(48.dp)
                .pointerInput(max) {
                    detectHorizontalDragGestures { change, _ ->
                        change.consume()
                        val frac = (change.position.x / size.width).coerceIn(0f, 1f)
                        onValueChange((1 + frac * (max - 1)).roundToInt().coerceIn(1, max))
                    }
                }
        ) {
            val count = max
            val step = size.width / count
            for (i in 0..count) {
                val x = i * step
                val isSelected = i == value
                val isMajor = i % 5 == 0
                val h = if (isSelected) size.height * 0.9f else if (isMajor) size.height * 0.72f else size.height * 0.42f
                val color = when {
                    isSelected -> PeachAccent
                    isMajor -> Color.White.copy(alpha = 0.75f)
                    else -> mutedColor
                }
                drawLine(
                    color = color,
                    start = Offset(x, (size.height - h) / 2f),
                    end = Offset(x, (size.height + h) / 2f),
                    strokeWidth = if (isSelected) 3.dp.toPx() else 1.5.dp.toPx(),
                    cap = StrokeCap.Round
                )
            }
        }
        Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) {
            val step = if (max >= 20) 5 else 1
            for (i in (if (max >= 20) 0 else 1)..max step step) {
                Text("$i", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
        }
    }
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
private fun BreathingBottomSheet(
    onDismiss: () -> Unit,
    onComplete: (Int, String) -> Unit
) {
    val modes = listOf("Box" to "4-4-4-4", "Relax" to "4-7-8", "Even" to "5-5", "Retention" to "4-4-8")
    var selectedMode by remember { mutableIntStateOf(0) }
    var minutes by remember { mutableIntStateOf(5) }
    var running by remember { mutableStateOf(false) }
    var remainingSec by remember { mutableIntStateOf(minutes * 60) }
    val isDark = MaterialTheme.colorScheme.background.luminance() < 0.5f

    LaunchedEffect(running) {
        if (running) {
            remainingSec = minutes * 60
            while (remainingSec > 0 && running) {
                delay(1000L)
                remainingSec -= 1
            }
            if (remainingSec == 0 && running) {
                running = false
                onComplete(minutes * 60, modes[selectedMode].first)
            }
        }
    }

    val inf = rememberInfiniteTransition(label = "breath")
    val pulse by inf.animateFloat(
        initialValue = 0.72f,
        targetValue = 1.0f,
        animationSpec = infiniteRepeatable(tween(4000), RepeatMode.Reverse),
        label = "pulse"
    )

    ModalBottomSheet(
        onDismissRequest = onDismiss,
        containerColor = MaterialTheme.colorScheme.surfaceContainer,
        contentColor = MaterialTheme.colorScheme.onSurface
    ) {
        Column(
            modifier = Modifier.fillMaxWidth().padding(horizontal = 20.dp).padding(bottom = 28.dp),
            horizontalAlignment = Alignment.CenterHorizontally,
            verticalArrangement = Arrangement.spacedBy(16.dp)
        ) {
            Column(horizontalAlignment = Alignment.CenterHorizontally) {
                Text("Breathing", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.ExtraBold)
                Text("Guided, to slow everything down", style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }

            // Mode switcher (Photo 24)
            Surface(color = MaterialTheme.colorScheme.surfaceContainerHigh, shape = CircleShape, modifier = Modifier.fillMaxWidth()) {
                Row(modifier = Modifier.padding(4.dp)) {
                    modes.forEachIndexed { idx, (name, _) ->
                        val sel = selectedMode == idx
                        Box(
                            modifier = Modifier
                                .weight(1f)
                                .clip(CircleShape)
                                .background(if (sel) (if (isDark) Color.White else EspressoInk) else Color.Transparent)
                                .clickable { selectedMode = idx }
                                .padding(vertical = 8.dp),
                            contentAlignment = Alignment.Center
                        ) {
                            Text(name, style = MaterialTheme.typography.labelMedium, color = if (sel) (if (isDark) Color(0xFF0E0E0E) else Color.White) else MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                    }
                }
            }

            // Duration switcher
            Surface(color = MaterialTheme.colorScheme.surfaceContainerHigh, shape = CircleShape) {
                Row(modifier = Modifier.padding(4.dp)) {
                    listOf(2, 5, 10).forEach { m ->
                        val sel = minutes == m
                        Box(
                            modifier = Modifier
                                .clip(CircleShape)
                                .background(if (sel) (if (isDark) Color.White else EspressoInk) else Color.Transparent)
                                .clickable { minutes = m }
                                .padding(horizontal = 16.dp, vertical = 7.dp)
                        ) {
                            Text("$m min", style = MaterialTheme.typography.labelMedium, color = if (sel) (if (isDark) Color(0xFF0E0E0E) else Color.White) else MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                    }
                }
            }

            // Concentric Breathing Circle (Photo 24)
            Box(modifier = Modifier.size(180.dp), contentAlignment = Alignment.Center) {
                val scale = if (running) pulse else 0.85f
                val ringBorder = MaterialTheme.colorScheme.outline
                val fillCircle = MaterialTheme.colorScheme.surfaceContainerHigh
                Canvas(modifier = Modifier.fillMaxSize()) {
                    drawCircle(color = ringBorder, radius = size.minDimension * 0.48f, style = Stroke(1.5.dp.toPx()))
                    drawCircle(color = fillCircle, radius = size.minDimension * 0.34f * scale)
                    drawCircle(color = Color.White.copy(alpha = 0.65f), radius = size.minDimension * 0.34f * scale, style = Stroke(1.5.dp.toPx()))
                }
                Text(
                    text = if (running) formatClock(remainingSec.toLong()) else modes[selectedMode].second,
                    style = MaterialTheme.typography.titleLarge,
                    fontWeight = FontWeight.ExtraBold
                )
            }

            GymPillButton(
                text = if (running) "Finish & Save" else "Start",
                onClick = {
                    if (running) {
                        running = false
                        onComplete((minutes * 60 - remainingSec).coerceAtLeast(30), modes[selectedMode].first)
                    } else {
                        running = true
                    }
                },
                modifier = Modifier.fillMaxWidth()
            )
        }
    }
}

/**
 * Routes BETA Screen (Photo 26) with real GPX import and polyline rendering.
 */
@Composable
fun RoutesScreen(
    state: GymUiState,
    onBack: () -> Unit,
    onImportGpx: (String, String) -> Unit,
    onDeleteRoute: (Long) -> Unit
) {
    BackHandler(onBack = onBack)
    val context = LocalContext.current

    val gpxPicker = rememberLauncherForActivityResult(ActivityResultContracts.OpenDocument()) { uri: Uri? ->
        if (uri != null) {
            val text = context.contentResolver.openInputStream(uri)?.bufferedReader()?.readText()
            if (!text.isNullOrBlank()) {
                onImportGpx(uri.lastPathSegment ?: "route.gpx", text)
            }
        }
    }

    LazyColumn(
        modifier = Modifier.fillMaxSize(),
        contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 12.dp, bottom = 40.dp),
        verticalArrangement = Arrangement.spacedBy(16.dp)
    ) {
        item {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    CircleBackBtn(onClick = onBack)
                    Text("Routes", style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.ExtraBold)
                    BetaBadge()
                }
                CircleIconBtn(
                    icon = Icons.Rounded.Add,
                    contentDescription = "Import route",
                    onClick = { gpxPicker.launch(arrayOf("*/*")) }
                )
            }
        }

        if (state.routes.isEmpty()) {
            item {
                GymCard(modifier = Modifier.fillMaxWidth()) {
                    Column(modifier = Modifier.padding(20.dp), verticalArrangement = Arrangement.spacedBy(16.dp)) {
                        Text(
                            "Import a run, ride or hike from Strava, Garmin, Komoot or your watch (GPX or FIT) and it shows up here with its map, splits and bests.",
                            style = MaterialTheme.typography.bodyLarge,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                        GymPillButton(
                            text = "Import a route",
                            onClick = { gpxPicker.launch(arrayOf("*/*")) },
                            modifier = Modifier.fillMaxWidth()
                        )
                    }
                }
            }
        } else {
            items(state.routes, key = { it.id }) { route ->
                GymCard(modifier = Modifier.fillMaxWidth()) {
                    Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                        Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                            Column(modifier = Modifier.weight(1f)) {
                                Text(route.name, style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold)
                                Text(
                                    "${route.activityType} · ${String.format(Locale.ROOT, "%.2f", route.distanceKm)} km · ${formatClock(route.durationSeconds)} · +${route.elevationGainM}m",
                                    style = MaterialTheme.typography.labelMedium,
                                    color = PeachAccent
                                )
                            }
                            IconButton(onClick = { onDeleteRoute(route.id) }) {
                                Icon(Icons.Rounded.DeleteOutline, contentDescription = "Delete route")
                            }
                        }
                        if (route.polylineEncoded.isNotBlank()) {
                            RouteMiniMap(route.polylineEncoded)
                        }
                    }
                }
            }
        }
    }
}

@Composable
private fun RouteMiniMap(encoded: String) {
    val pts = remember(encoded) {
        encoded.split(";").mapNotNull { pair ->
            val sp = pair.split(",")
            if (sp.size == 2) {
                val lat = sp[0].toDoubleOrNull()
                val lon = sp[1].toDoubleOrNull()
                if (lat != null && lon != null) lat to lon else null
            } else null
        }
    }
    if (pts.size < 2) return
    Canvas(
        modifier = Modifier
            .fillMaxWidth()
            .height(90.dp)
            .clip(RoundedCornerShape(14.dp))
            .background(Color(0xFF141414))
            .padding(12.dp)
    ) {
        val minLat = pts.minOf { it.first }; val maxLat = pts.maxOf { it.first }
        val minLon = pts.minOf { it.second }; val maxLon = pts.maxOf { it.second }
        val latSpan = (maxLat - minLat).takeIf { it > 1e-6 } ?: 1.0
        val lonSpan = (maxLon - minLon).takeIf { it > 1e-6 } ?: 1.0
        val path = Path()
        pts.forEachIndexed { idx, (lat, lon) ->
            val x = ((lon - minLon) / lonSpan).toFloat() * size.width
            val y = size.height - ((lat - minLat) / latSpan).toFloat() * size.height
            if (idx == 0) path.moveTo(x, y) else path.lineTo(x, y)
        }
        drawPath(path, color = PeachAccent, style = Stroke(width = 3.dp.toPx(), cap = StrokeCap.Round))
    }
}
