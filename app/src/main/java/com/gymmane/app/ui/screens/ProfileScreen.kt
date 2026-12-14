package com.gymmane.app.ui.screens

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
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.grid.GridCells
import androidx.compose.foundation.lazy.grid.LazyVerticalGrid
import androidx.compose.foundation.lazy.grid.items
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
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.PathEffect
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.gymmane.app.data.model.BadgeDefinition
import com.gymmane.app.ui.components.*
import com.gymmane.app.ui.theme.AmberWarm
import com.gymmane.app.ui.theme.PeachAccent
import com.gymmane.app.ui.theme.SageFresh
import com.gymmane.app.ui.theme.WaterBlue
import com.gymmane.app.ui.viewmodel.GymUiState
import java.util.Calendar
import kotlin.math.roundToInt

@Composable
fun ProfileScreen(
    state: GymUiState,
    onOpenSettings: () -> Unit,
    onUpdateProfile: (String, String, Int, Int) -> Unit,
    onAddProgressPhoto: (String) -> Unit,
    onAddGymPass: (String, String) -> Unit,
    onDeleteGymPass: (Long) -> Unit
) {
    var showEditProfile by remember { mutableStateOf(false) }
    var showAllMedals by remember { mutableStateOf(false) }
    var showPassDialog by remember { mutableStateOf(false) }
    var selectedBadge by remember { mutableStateOf<BadgeDefinition?>(state.badges.firstOrNull()) }

    val photoPicker = rememberLauncherForActivityResult(ActivityResultContracts.PickVisualMedia()) { uri: Uri? ->
        uri?.let { onAddProgressPhoto(it.toString()) }
    }

    val completed = remember(state.sessions) { state.sessions.filter { it.session.finishedAt != null } }
    val totalHours = (completed.sumOf { it.session.durationSeconds } / 3600.0).roundToInt()
    val totalKg = completed.sumOf { s ->
        s.exercises.sumOf { ex -> ex.sets.filter { it.isCompleted }.sumOf { it.weightKg * it.reps } }
    }.roundToInt()
    val level = (completed.size / 5) + 1
    val unlockedMedals = state.badges.filter { it.isUnlocked }

    // Monthly workout counts for current year (Photo 11)
    val currentMonth = Calendar.getInstance().get(Calendar.MONTH)
    val currentYear = Calendar.getInstance().get(Calendar.YEAR)
    val monthlyCounts = remember(completed) {
        val arr = IntArray(12)
        val c = Calendar.getInstance()
        completed.forEach { s ->
            c.timeInMillis = s.session.startedAt
            if (c.get(Calendar.YEAR) == currentYear) {
                arr[c.get(Calendar.MONTH)]++
            }
        }
        arr
    }
    val activeMonthsCount = monthlyCounts.count { it > 0 }

    LazyColumn(
        modifier = Modifier.fillMaxSize(),
        contentPadding = PaddingValues(bottom = 108.dp),
        verticalArrangement = Arrangement.spacedBy(16.dp)
    ) {
        // Banner + Avatar + Edit Profile + Name + Stat Pills (Photo 10)
        item {
            Column {
                Box(
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(170.dp)
                        .background(
                            Brush.verticalGradient(
                                listOf(Color(0xFF282624), Color(0xFF161514), MaterialTheme.colorScheme.background)
                            )
                        )
                ) {
                    // Subtle gym equipment silhouette in banner
                    Icon(
                        imageVector = Icons.Rounded.FitnessCenter,
                        contentDescription = null,
                        tint = Color.White.copy(alpha = 0.06f),
                        modifier = Modifier.align(Alignment.CenterEnd).padding(end = 28.dp).size(110.dp)
                    )
                    CircleIconBtn(
                        icon = Icons.Rounded.Settings,
                        contentDescription = "Settings",
                        onClick = onOpenSettings,
                        modifier = Modifier
                            .align(Alignment.TopEnd)
                            .padding(16.dp)
                            .testTag("settings_button")
                    )

                    Row(
                        modifier = Modifier
                            .align(Alignment.BottomStart)
                            .fillMaxWidth()
                            .padding(horizontal = 16.dp),
                        horizontalArrangement = Arrangement.SpaceBetween,
                        verticalAlignment = Alignment.Bottom
                    ) {
                        Box(modifier = Modifier.size(86.dp)) {
                            Surface(
                                shape = CircleShape,
                                color = MaterialTheme.colorScheme.surfaceContainerHigh,
                                modifier = Modifier
                                    .fillMaxSize()
                                    .border(2.dp, MaterialTheme.colorScheme.outline, CircleShape)
                            ) {
                                Box(contentAlignment = Alignment.Center) {
                                    Icon(Icons.Rounded.Person, contentDescription = "Avatar", modifier = Modifier.size(42.dp), tint = PeachAccent)
                                }
                            }
                            if (state.prefs.christmasMode) {
                                // Festive Santa hat overlay
                                Canvas(modifier = Modifier.size(44.dp).align(Alignment.TopEnd).offset(x = 6.dp, y = (-10).dp)) {
                                    val hat = Path().apply {
                                        moveTo(4f, size.height * 0.72f)
                                        lineTo(size.width * 0.55f, 4f)
                                        lineTo(size.width * 0.90f, size.height * 0.76f)
                                        close()
                                    }
                                    drawPath(hat, Color(0xFFD93B3B))
                                    drawCircle(Color.White, radius = 6.dp.toPx(), center = Offset(size.width * 0.55f, 6f))
                                    drawRoundRect(
                                        Color.White,
                                        topLeft = Offset(0f, size.height * 0.68f),
                                        size = Size(size.width * 0.92f, 10.dp.toPx()),
                                        cornerRadius = CornerRadius(5.dp.toPx())
                                    )
                                }
                            }
                        }

                        SmallPillButton(
                            text = "Edit profile",
                            icon = Icons.Rounded.Edit,
                            onClick = { showEditProfile = true }
                        )
                    }
                }

                Column(
                    modifier = Modifier.padding(horizontal = 16.dp, vertical = 10.dp),
                    verticalArrangement = Arrangement.spacedBy(4.dp)
                ) {
                    Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                        Text(state.prefs.displayName, style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.ExtraBold)
                        Icon(Icons.Rounded.Verified, contentDescription = null, tint = WaterBlue, modifier = Modifier.size(20.dp))
                    }
                    Text("@${state.prefs.username}", style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                }

                LazyRow(
                    contentPadding = PaddingValues(horizontal = 16.dp),
                    horizontalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    item { ProfileStatPill(Icons.Rounded.FitnessCenter, "${completed.size} Workouts") }
                    item { ProfileStatPill(Icons.Rounded.Schedule, "$totalHours h") }
                    item { ProfileStatPill(Icons.Rounded.TrendingUp, "$totalKg kg") }
                    item { ProfileStatPill(Icons.Rounded.WorkspacePremium, "Level $level") }
                }
            }
        }

        // Medals Showcase Card (Photo 10)
        item {
            GymCard(modifier = Modifier.fillMaxWidth().padding(horizontal = 16.dp)) {
                Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
                    Box(modifier = Modifier.fillMaxWidth()) {
                        Row(
                            modifier = Modifier.fillMaxWidth().padding(top = 8.dp),
                            horizontalArrangement = Arrangement.SpaceEvenly
                        ) {
                            state.badges.take(4).forEach { badge ->
                                BadgeArtwork(
                                    assetKey = badge.assetKey,
                                    unlocked = badge.isUnlocked,
                                    contentDescription = badge.title,
                                    modifier = Modifier
                                        .size(64.dp)
                                        .clickable { selectedBadge = badge }
                                )
                            }
                        }
                        if (state.prefs.christmasMode) {
                            // Festive string lights across top of medals
                            Canvas(modifier = Modifier.fillMaxWidth().height(26.dp)) {
                                val wireY = 6.dp.toPx()
                                drawLine(Color(0xFF314D36), Offset(0f, wireY), Offset(size.width, wireY), strokeWidth = 2.dp.toPx())
                                val bulbColors = listOf(Color(0xFFFF595E), Color(0xFFFFCA3A), Color(0xFF8AC926), Color(0xFF1982C4))
                                for (i in 0 until 7) {
                                    val bx = size.width * (0.08f + i * 0.14f)
                                    val c = bulbColors[i % bulbColors.size]
                                    drawCircle(c.copy(alpha = 0.25f), radius = 9.dp.toPx(), center = Offset(bx, wireY + 10.dp.toPx()))
                                    drawCircle(c, radius = 4.dp.toPx(), center = Offset(bx, wireY + 10.dp.toPx()))
                                }
                            }
                        }
                    }

                    Text(
                        text = selectedBadge?.title ?: "First step",
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )

                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = Arrangement.SpaceBetween,
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Row(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalAlignment = Alignment.CenterVertically) {
                            Text("Medals", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                            Text("${unlockedMedals.size}", style = MaterialTheme.typography.titleMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                        SmallPillButton(text = "See all", onClick = { showAllMedals = true })
                    }
                }
            }
        }

        // PHOTOS Section (Photo 10)
        item {
            Column(modifier = Modifier.padding(horizontal = 16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                Text("PHOTOS", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, letterSpacing = 1.sp)
                Box(
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(146.dp)
                        .clip(RoundedCornerShape(22.dp))
                        .border(1.dp, MaterialTheme.colorScheme.outline, RoundedCornerShape(22.dp))
                        .background(MaterialTheme.colorScheme.surfaceContainer),
                    contentAlignment = Alignment.Center
                ) {
                    Row(
                        modifier = Modifier.fillMaxWidth().padding(horizontal = 14.dp),
                        horizontalArrangement = Arrangement.spacedBy(8.dp)
                    ) {
                        repeat(4) {
                            Box(
                                modifier = Modifier
                                    .weight(1f)
                                    .height(110.dp)
                                    .clip(RoundedCornerShape(14.dp))
                                    .border(1.dp, MaterialTheme.colorScheme.outline.copy(alpha = 0.6f), RoundedCornerShape(14.dp))
                                    .background(MaterialTheme.colorScheme.surfaceContainerLow)
                            )
                        }
                    }
                    Column(horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.spacedBy(6.dp)) {
                        GymPillButton(
                            text = if (state.progressPhotos.isEmpty()) "Add a photo" else "Add photo (${state.progressPhotos.size})",
                            icon = Icons.Rounded.PhotoCamera,
                            height = 46.dp,
                            onClick = {
                                photoPicker.launch(PickVisualMediaRequest(ActivityResultContracts.PickVisualMedia.ImageOnly))
                            }
                        )
                    }
                }
            }
        }

        // Gym Pass Card with Dashed Border (Photo 11)
        item {
            GymCard(
                modifier = Modifier.fillMaxWidth().padding(horizontal = 16.dp),
                onClick = { showPassDialog = true }
            ) {
                Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
                    val borderCol = MaterialTheme.colorScheme.outline
                    Box(
                        modifier = Modifier
                            .fillMaxWidth()
                            .height(185.dp),
                        contentAlignment = Alignment.Center
                    ) {
                        Canvas(modifier = Modifier.fillMaxSize()) {
                            drawRoundRect(
                                color = borderCol,
                                cornerRadius = CornerRadius(18.dp.toPx(), 18.dp.toPx()),
                                style = Stroke(
                                    width = 1.5.dp.toPx(),
                                    pathEffect = PathEffect.dashPathEffect(floatArrayOf(18f, 14f), 0f)
                                )
                            )
                        }
                        Column(
                            horizontalAlignment = Alignment.CenterHorizontally,
                            verticalArrangement = Arrangement.spacedBy(8.dp),
                            modifier = Modifier.padding(20.dp)
                        ) {
                            Surface(color = MaterialTheme.colorScheme.surfaceContainerHigh, shape = CircleShape, modifier = Modifier.size(48.dp)) {
                                Box(contentAlignment = Alignment.Center) {
                                    Icon(Icons.Rounded.QrCode2, contentDescription = null, modifier = Modifier.size(24.dp))
                                }
                            }
                            if (state.gymPasses.isEmpty()) {
                                Text("Add pass", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                                Text(
                                    "Keep your gym's code here and get in without the card",
                                    style = MaterialTheme.typography.bodyMedium,
                                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                                    textAlign = TextAlign.Center
                                )
                            } else {
                                val firstPass = state.gymPasses.first()
                                Text(firstPass.gymName, style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold)
                                Surface(color = Color.White, shape = RoundedCornerShape(10.dp)) {
                                    Text(
                                        firstPass.memberCode,
                                        style = MaterialTheme.typography.titleMedium,
                                        fontWeight = FontWeight.ExtraBold,
                                        color = Color(0xFF0E0E0E),
                                        modifier = Modifier.padding(horizontal = 16.dp, vertical = 6.dp)
                                    )
                                }
                            }
                        }
                    }

                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = Arrangement.SpaceBetween,
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Text("Gym pass", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                        SmallPillButton(text = "See all", onClick = { showPassDialog = true })
                    }
                }
            }
        }

        // Annual History Card (Photo 11)
        item {
            GymCard(modifier = Modifier.fillMaxWidth().padding(horizontal = 16.dp)) {
                Column(modifier = Modifier.padding(18.dp), verticalArrangement = Arrangement.spacedBy(16.dp)) {
                    Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) {
                        Column {
                            Text("${completed.size}", style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.ExtraBold)
                            Text("WORKOUTS", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                        Column {
                            Row(verticalAlignment = Alignment.Bottom) {
                                Text("$totalKg", style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.ExtraBold)
                                Text(" kg", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                            Text("LIFTED", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                        Column {
                            Row(verticalAlignment = Alignment.Bottom) {
                                Text("$activeMonthsCount", style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.ExtraBold)
                                Text(" /12", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                            Text("MONTHS", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                    }

                    val monthChars = listOf("J", "F", "M", "A", "M", "J", "J", "A", "S", "O", "N", "D")
                    val maxMonthCount = (monthlyCounts.maxOrNull() ?: 1).coerceAtLeast(1)
                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = Arrangement.SpaceBetween,
                        verticalAlignment = Alignment.Bottom
                    ) {
                        monthChars.forEachIndexed { idx, ch ->
                            val cnt = monthlyCounts[idx]
                            val barH = if (cnt == 0) 6.dp else (10 + (cnt.toFloat() / maxMonthCount) * 32).dp
                            val isCurrent = idx == currentMonth
                            Column(
                                horizontalAlignment = Alignment.CenterHorizontally,
                                verticalArrangement = Arrangement.spacedBy(6.dp),
                                modifier = Modifier.weight(1f)
                            ) {
                                Box(
                                    modifier = Modifier
                                        .width(18.dp)
                                        .height(barH)
                                        .clip(CircleShape)
                                        .background(
                                            when {
                                                isCurrent -> Color.White
                                                cnt > 0 -> PeachAccent
                                                else -> MaterialTheme.colorScheme.surfaceContainerHigh
                                            }
                                        )
                                )
                                Text(
                                    ch,
                                    style = MaterialTheme.typography.labelSmall,
                                    color = if (isCurrent) MaterialTheme.colorScheme.onSurface else MaterialTheme.colorScheme.onSurfaceVariant
                                )
                            }
                        }
                    }

                    Text("History", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                }
            }
        }
    }

    if (showEditProfile) {
        var name by remember { mutableStateOf(state.prefs.displayName) }
        var user by remember { mutableStateOf(state.prefs.username) }
        var wt by remember { mutableStateOf(state.prefs.bodyWeightKg.toString()) }
        var ht by remember { mutableStateOf(state.prefs.heightCm.toString()) }
        AlertDialog(
            onDismissRequest = { showEditProfile = false },
            title = { Text("Edit profile") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    OutlinedTextField(value = name, onValueChange = { name = it }, label = { Text("Display name") }, singleLine = true, modifier = Modifier.fillMaxWidth())
                    OutlinedTextField(value = user, onValueChange = { user = it }, label = { Text("Username") }, singleLine = true, modifier = Modifier.fillMaxWidth())
                    Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        OutlinedTextField(value = wt, onValueChange = { wt = it }, label = { Text("Weight (kg)") }, singleLine = true, modifier = Modifier.weight(1f))
                        OutlinedTextField(value = ht, onValueChange = { ht = it }, label = { Text("Height (cm)") }, singleLine = true, modifier = Modifier.weight(1f))
                    }
                }
            },
            confirmButton = {
                Button(onClick = {
                    onUpdateProfile(name.trim(), user.trim(), wt.toIntOrNull() ?: 75, ht.toIntOrNull() ?: 178)
                    showEditProfile = false
                }) { Text("Save") }
            },
            dismissButton = { TextButton(onClick = { showEditProfile = false }) { Text("Cancel") } }
        )
    }

    if (showAllMedals) {
        AlertDialog(
            onDismissRequest = { showAllMedals = false },
            title = { Text("Medals (${unlockedMedals.size}/${state.badges.size})") },
            text = {
                Box(modifier = Modifier.height(380.dp)) {
                    LazyVerticalGrid(
                        columns = GridCells.Fixed(2),
                        horizontalArrangement = Arrangement.spacedBy(8.dp),
                        verticalArrangement = Arrangement.spacedBy(8.dp)
                    ) {
                        items(state.badges, key = { it.id }) { b ->
                            Surface(
                                color = MaterialTheme.colorScheme.surfaceContainerHigh,
                                shape = RoundedCornerShape(16.dp)
                            ) {
                                Column(
                                    modifier = Modifier.padding(10.dp),
                                    horizontalAlignment = Alignment.CenterHorizontally,
                                    verticalArrangement = Arrangement.spacedBy(4.dp)
                                ) {
                                    BadgeArtwork(b.assetKey, b.isUnlocked, b.title, modifier = Modifier.size(56.dp))
                                    Text(b.title, style = MaterialTheme.typography.labelLarge, maxLines = 1, overflow = TextOverflow.Ellipsis)
                                    Text(b.progressText, style = MaterialTheme.typography.labelSmall, color = PeachAccent)
                                }
                            }
                        }
                    }
                }
            },
            confirmButton = { TextButton(onClick = { showAllMedals = false }) { Text("Close") } }
        )
    }

    if (showPassDialog) {
        var gym by remember { mutableStateOf("") }
        var code by remember { mutableStateOf("") }
        AlertDialog(
            onDismissRequest = { showPassDialog = false },
            title = { Text("Gym Passes") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                    state.gymPasses.forEach { p ->
                        Surface(color = MaterialTheme.colorScheme.surfaceContainerHigh, shape = RoundedCornerShape(12.dp), modifier = Modifier.fillMaxWidth()) {
                            Row(modifier = Modifier.padding(12.dp), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                                Column {
                                    Text(p.gymName, style = MaterialTheme.typography.titleMedium)
                                    Text(p.memberCode, style = MaterialTheme.typography.labelMedium, color = PeachAccent)
                                }
                                IconButton(onClick = { onDeleteGymPass(p.id) }) {
                                    Icon(Icons.Rounded.DeleteOutline, contentDescription = "Delete")
                                }
                            }
                        }
                    }
                    OutlinedTextField(value = gym, onValueChange = { gym = it }, label = { Text("Gym name") }, singleLine = true, modifier = Modifier.fillMaxWidth())
                    OutlinedTextField(value = code, onValueChange = { code = it }, label = { Text("Barcode / Member ID") }, singleLine = true, modifier = Modifier.fillMaxWidth())
                }
            },
            confirmButton = {
                Button(enabled = gym.isNotBlank() && code.isNotBlank(), onClick = {
                    onAddGymPass(gym.trim(), code.trim())
                    gym = ""; code = ""
                }) { Text("Add") }
            },
            dismissButton = { TextButton(onClick = { showPassDialog = false }) { Text("Close") } }
        )
    }
}

@Composable
private fun ProfileStatPill(icon: androidx.compose.ui.graphics.vector.ImageVector, text: String) {
    Surface(
        color = MaterialTheme.colorScheme.surfaceContainer,
        shape = CircleShape,
        modifier = Modifier.border(1.dp, MaterialTheme.colorScheme.outline, CircleShape)
    ) {
        Row(
            modifier = Modifier.padding(horizontal = 14.dp, vertical = 9.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(6.dp)
        ) {
            Icon(icon, contentDescription = null, modifier = Modifier.size(16.dp), tint = MaterialTheme.colorScheme.onSurfaceVariant)
            Text(text, style = MaterialTheme.typography.labelLarge)
        }
    }
}
