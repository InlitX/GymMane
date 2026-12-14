package com.gymmane.app.ui.components

import androidx.compose.animation.core.*
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.rounded.KeyboardArrowLeft
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.luminance
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.gymmane.app.data.local.RoutineEntity
import com.gymmane.app.data.local.WorkoutSessionFull
import com.gymmane.app.data.repository.GymRepository
import com.gymmane.app.ui.theme.*
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Date
import java.util.Locale
import kotlin.random.Random

val LocalChristmasMode = compositionLocalOf { false }

/**
 * Subtle matte dot-matrix canvas matching all 26 GymMane screenshots.
 */
@Composable
fun DotMatrixContainer(
    christmasSnow: Boolean = false,
    modifier: Modifier = Modifier,
    content: @Composable BoxScope.() -> Unit
) {
    val bg = MaterialTheme.colorScheme.background
    val isDark = bg.luminance() < 0.5f
    val dotColor = if (isDark) ObsidianDot else IvoryDot

    CompositionLocalProvider(LocalChristmasMode provides christmasSnow) {
        Box(
            modifier = modifier
                .fillMaxSize()
                .background(bg)
        ) {
            Canvas(modifier = Modifier.fillMaxSize()) {
                val step = 22.dp.toPx()
                val radius = 1.dp.toPx()
                var y = step / 2f
                while (y < size.height) {
                    var x = step / 2f
                    while (x < size.width) {
                        drawCircle(color = dotColor, radius = radius, center = Offset(x, y))
                        x += step
                    }
                    y += step
                }
            }

            content()

            if (christmasSnow) {
                SnowfallOverlay()
            }
        }
    }
}

private data class Snowflake(
    val xFrac: Float,
    val yOffset: Float,
    val radiusDp: Float,
    val speed: Float,
    val alpha: Float,
    val swayAmpDp: Float,
    val swayPhase: Float
)

@Composable
fun SnowfallOverlay() {
    val flakes = remember {
        val rng = Random(42)
        List(75) { idx ->
            Snowflake(
                xFrac = rng.nextFloat(),
                yOffset = rng.nextFloat(),
                radiusDp = if (idx % 5 == 0) 2.2f + rng.nextFloat() * 1.4f else 0.9f + rng.nextFloat() * 1.3f,
                speed = 0.5f + rng.nextFloat() * 0.8f,
                alpha = if (idx % 4 == 0) 0.72f + rng.nextFloat() * 0.25f else 0.35f + rng.nextFloat() * 0.4f,
                swayAmpDp = 4f + rng.nextFloat() * 10f,
                swayPhase = rng.nextFloat() * 6.283f
            )
        }
    }
    val inf = rememberInfiniteTransition(label = "snow")
    val phase by inf.animateFloat(
        initialValue = 0f,
        targetValue = 1f,
        animationSpec = infiniteRepeatable(tween(12000, easing = LinearEasing)),
        label = "snowPhase"
    )

    Canvas(modifier = Modifier.fillMaxSize()) {
        val twoPi = (Math.PI * 2.0).toFloat()
        flakes.forEach { f ->
            val y = ((f.yOffset + phase * f.speed) % 1f) * size.height
            val sway = kotlin.math.sin((phase * twoPi + f.swayPhase).toDouble()).toFloat() * f.swayAmpDp.dp.toPx()
            val x = (f.xFrac * size.width + sway).mod(size.width)
            val r = f.radiusDp.dp.toPx()
            if (f.radiusDp > 2.0f) {
                drawCircle(
                    color = Color.White.copy(alpha = f.alpha * 0.24f),
                    radius = r * 2.0f,
                    center = Offset(x, y)
                )
            }
            drawCircle(
                color = Color.White.copy(alpha = f.alpha),
                radius = r,
                center = Offset(x, y)
            )
        }
    }
}

@Composable
fun SnowCapTopDecoration(modifier: Modifier = Modifier) {
    Canvas(modifier = modifier.fillMaxWidth().height(7.dp)) {
        val bumps = 14
        val seg = size.width / bumps
        for (i in 0 until bumps) {
            val cx = seg * (i + 0.5f)
            val r = (seg * (0.42f + (i % 3) * 0.08f)).coerceAtMost(size.height * 0.85f)
            drawCircle(
                color = Color.White.copy(alpha = 0.88f),
                radius = r,
                center = Offset(cx, 0f)
            )
        }
        drawRect(
            color = Color.White.copy(alpha = 0.92f),
            topLeft = Offset.Zero,
            size = Size(size.width, 1.8.dp.toPx())
        )
    }
}

/**
 * Standard dark/light bordered GymMane card matching the rounded #191919 cards.
 */
@Composable
fun GymCard(
    modifier: Modifier = Modifier,
    containerColor: Color = MaterialTheme.colorScheme.surfaceContainer,
    cornerRadius: Dp = 22.dp,
    showSnowCap: Boolean = true,
    onClick: (() -> Unit)? = null,
    content: @Composable ColumnScope.() -> Unit
) {
    val shape = RoundedCornerShape(cornerRadius)
    val christmas = LocalChristmasMode.current
    val baseModifier = modifier
        .clip(shape)
        .border(1.dp, MaterialTheme.colorScheme.outline, shape)
        .let { if (onClick != null) it.clickable { onClick() } else it }

    Surface(
        modifier = baseModifier,
        color = containerColor,
        shape = shape
    ) {
        Box {
            Column(content = content)
            if (christmas && showSnowCap) {
                SnowCapTopDecoration(modifier = Modifier.align(Alignment.TopCenter))
            }
        }
    }
}

/**
 * High-contrast primary pill button (solid white on dark mode, solid espresso on light mode).
 */
@Composable
fun GymPillButton(
    text: String,
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    icon: ImageVector? = null,
    height: Dp = 52.dp
) {
    val isDark = MaterialTheme.colorScheme.background.luminance() < 0.5f
    val bg = if (isDark) Color.White else EspressoInk
    val fg = if (isDark) Color(0xFF0E0E0E) else Color.White

    Button(
        onClick = onClick,
        modifier = modifier.height(height),
        shape = CircleShape,
        colors = ButtonDefaults.buttonColors(containerColor = bg, contentColor = fg),
        contentPadding = PaddingValues(horizontal = 20.dp)
    ) {
        if (icon != null) {
            Icon(imageVector = icon, contentDescription = null, modifier = Modifier.size(18.dp))
            Spacer(Modifier.width(8.dp))
        }
        Text(text = text, style = MaterialTheme.typography.labelLarge, fontWeight = FontWeight.Bold)
    }
}

/**
 * Small rounded pill badge like "See all", "Share", "Goals", "Adjust".
 */
@Composable
fun SmallPillButton(
    text: String,
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    icon: ImageVector? = null
) {
    Surface(
        modifier = modifier
            .clip(CircleShape)
            .border(1.dp, MaterialTheme.colorScheme.outline, CircleShape)
            .clickable { onClick() },
        color = MaterialTheme.colorScheme.surfaceContainerHigh,
        shape = CircleShape
    ) {
        Row(
            modifier = Modifier.padding(horizontal = 14.dp, vertical = 8.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(6.dp)
        ) {
            if (icon != null) {
                Icon(icon, contentDescription = null, modifier = Modifier.size(15.dp), tint = MaterialTheme.colorScheme.onSurface)
            }
            Text(text, style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurface)
        }
    }
}

@Composable
fun CircleIconBtn(
    icon: ImageVector,
    contentDescription: String,
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    tint: Color = MaterialTheme.colorScheme.onSurface
) {
    Surface(
        modifier = modifier
            .size(44.dp)
            .clip(CircleShape)
            .border(1.dp, MaterialTheme.colorScheme.outline, CircleShape)
            .clickable { onClick() },
        color = MaterialTheme.colorScheme.surfaceContainerHigh,
        shape = CircleShape
    ) {
        Box(contentAlignment = Alignment.Center) {
            Icon(imageVector = icon, contentDescription = contentDescription, tint = tint, modifier = Modifier.size(20.dp))
        }
    }
}

@Composable
fun CircleBackBtn(onClick: () -> Unit, modifier: Modifier = Modifier) {
    CircleIconBtn(
        icon = Icons.AutoMirrored.Rounded.KeyboardArrowLeft,
        contentDescription = "Back",
        onClick = onClick,
        modifier = modifier
    )
}

@Composable
fun BetaBadge(modifier: Modifier = Modifier) {
    Surface(
        modifier = modifier.border(1.dp, BetaPurpleText.copy(alpha = 0.35f), CircleShape),
        color = BetaPurpleBg,
        shape = CircleShape
    ) {
        Row(
            modifier = Modifier.padding(horizontal = 8.dp, vertical = 3.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(3.dp)
        ) {
            Icon(Icons.Rounded.Science, contentDescription = null, tint = BetaPurpleText, modifier = Modifier.size(11.dp))
            Text("BETA", fontSize = 9.sp, fontWeight = FontWeight.ExtraBold, color = BetaPurpleText, letterSpacing = 0.6.sp)
        }
    }
}

/**
 * Floating 5-slot Pill Navigation Bar matching Photos 1-15:
 * [Home] [Progress] [▶ Terracotta FAB] [Exercises] [Profile]
 */
@Composable
fun FloatingPillNavBar(
    selectedIndex: Int,
    onSelectTab: (Int) -> Unit,
    onStartWorkoutClick: () -> Unit,
    modifier: Modifier = Modifier
) {
    Box(
        modifier = modifier
            .fillMaxWidth()
            .navigationBarsPadding()
            .padding(horizontal = 20.dp, vertical = 10.dp),
        contentAlignment = Alignment.Center
    ) {
        Surface(
            modifier = Modifier
                .fillMaxWidth()
                .widthIn(max = 460.dp)
                .height(68.dp)
                .border(1.dp, MaterialTheme.colorScheme.outline.copy(alpha = 0.9f), RoundedCornerShape(36.dp)),
            shape = RoundedCornerShape(36.dp),
            color = MaterialTheme.colorScheme.surfaceContainerLow.copy(alpha = 0.96f),
            tonalElevation = 8.dp
        ) {
            Row(
                modifier = Modifier
                    .fillMaxSize()
                    .padding(horizontal = 10.dp),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                NavIconSlot(
                    selected = selectedIndex == 0,
                    icon = Icons.Rounded.Home,
                    contentDescription = "Home",
                    testTag = "nav_home",
                    onClick = { onSelectTab(0) }
                )
                NavIconSlot(
                    selected = selectedIndex == 1,
                    icon = Icons.Rounded.ShowChart,
                    contentDescription = "Progress",
                    testTag = "nav_progress",
                    onClick = { onSelectTab(1) }
                )

                // Center Terracotta Start Workout Play FAB
                Surface(
                    modifier = Modifier
                        .size(54.dp)
                        .clip(CircleShape)
                        .clickable { onStartWorkoutClick() }
                        .testTag("nav_start_fab"),
                    shape = CircleShape,
                    color = PeachAccent,
                    shadowElevation = 6.dp
                ) {
                    Box(contentAlignment = Alignment.Center) {
                        Icon(
                            imageVector = Icons.Rounded.PlayArrow,
                            contentDescription = "Start workout",
                            tint = Color(0xFF0E0E0E),
                            modifier = Modifier.size(30.dp)
                        )
                    }
                }

                NavIconSlot(
                    selected = selectedIndex == 2,
                    icon = Icons.Rounded.FitnessCenter,
                    contentDescription = "Exercises",
                    testTag = "nav_exercises",
                    onClick = { onSelectTab(2) }
                )
                NavIconSlot(
                    selected = selectedIndex == 3,
                    icon = Icons.Rounded.AccountCircle,
                    contentDescription = "Profile",
                    testTag = "nav_profile",
                    onClick = { onSelectTab(3) }
                )
            }
        }
    }
}

@Composable
private fun NavIconSlot(
    selected: Boolean,
    icon: ImageVector,
    contentDescription: String,
    testTag: String,
    onClick: () -> Unit
) {
    Surface(
        modifier = Modifier
            .size(width = 56.dp, height = 48.dp)
            .clip(CircleShape)
            .clickable { onClick() }
            .testTag(testTag),
        shape = CircleShape,
        color = if (selected) MaterialTheme.colorScheme.surfaceContainerHigh else Color.Transparent
    ) {
        Box(contentAlignment = Alignment.Center) {
            Icon(
                imageVector = icon,
                contentDescription = contentDescription,
                tint = if (selected) MaterialTheme.colorScheme.onSurface else MaterialTheme.colorScheme.onSurfaceVariant,
                modifier = Modifier.size(23.dp)
            )
        }
    }
}

/**
 * 16-week M-S Activity Heatmap matching Photos 1 & 4 with Oct / Nov / Dec month headers.
 */
@Composable
fun ActivityHeatmapGrid(
    sessions: List<WorkoutSessionFull>,
    modifier: Modifier = Modifier,
    showMonthHeaders: Boolean = true
) {
    val activeStamps = remember(sessions) {
        sessions.filter { it.session.finishedAt != null }
            .groupBy { GymRepository.todayStamp(it.session.startedAt) }
            .mapValues { it.value.size }
    }
    val emptyCell = MaterialTheme.colorScheme.surfaceContainerHigh
    val level1 = PeachAccent.copy(alpha = 0.55f)
    val level2 = PeachAccent
    val level3 = AmberWarm
    val mutedText = MaterialTheme.colorScheme.onSurfaceVariant

    val cols = 16
    val monthLabels = remember {
        val fmt = SimpleDateFormat("MMM", Locale.ENGLISH)
        val cal = Calendar.getInstance()
        val labels = mutableMapOf<Int, String>()
        var lastMonth = -1
        for (c in 0 until cols) {
            val cCal = Calendar.getInstance().apply {
                add(Calendar.WEEK_OF_YEAR, -(cols - 1 - c))
            }
            val m = cCal.get(Calendar.MONTH)
            if (m != lastMonth) {
                labels[c] = fmt.format(cCal.time)
                lastMonth = m
            }
        }
        labels
    }

    Column(modifier = modifier.fillMaxWidth(), verticalArrangement = Arrangement.spacedBy(6.dp)) {
        if (showMonthHeaders) {
            Row(modifier = Modifier.fillMaxWidth().padding(start = 18.dp)) {
                for (c in 0 until cols) {
                    Box(modifier = Modifier.weight(1f)) {
                        monthLabels[c]?.let { lbl ->
                            Text(lbl, style = MaterialTheme.typography.labelSmall, color = mutedText, maxLines = 1)
                        }
                    }
                }
            }
        }

        Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(6.dp)) {
            Column(
                modifier = Modifier.width(12.dp),
                verticalArrangement = Arrangement.SpaceBetween
            ) {
                listOf("M", "T", "W", "T", "F", "S", "S").forEach { d ->
                    Text(d, style = MaterialTheme.typography.labelSmall, color = mutedText, fontSize = 9.sp)
                }
            }
            Canvas(
                modifier = Modifier
                    .weight(1f)
                    .height(104.dp)
            ) {
                val rows = 7
                val gap = 4.dp.toPx()
                val cellW = (size.width - gap * (cols - 1)) / cols
                val cellH = (size.height - gap * (rows - 1)) / rows
                val cellSize = minOf(cellW, cellH)
                val startCal = Calendar.getInstance().apply {
                    firstDayOfWeek = Calendar.MONDAY
                    set(Calendar.DAY_OF_WEEK, Calendar.MONDAY)
                    add(Calendar.WEEK_OF_YEAR, -(cols - 1))
                }
                for (c in 0 until cols) {
                    for (r in 0 until rows) {
                        val stamp = GymRepository.todayStamp(startCal.timeInMillis)
                        val count = activeStamps[stamp] ?: 0
                        val color = when {
                            count >= 2 -> level3
                            count == 1 -> level2
                            else -> emptyCell
                        }
                        drawRoundRect(
                            color = color,
                            topLeft = Offset(c * (cellSize + gap), r * (cellSize + gap)),
                            size = Size(cellSize, cellSize),
                            cornerRadius = CornerRadius(3.dp.toPx(), 3.dp.toPx())
                        )
                        startCal.add(Calendar.DAY_OF_YEAR, 1)
                    }
                }
            }
        }
    }
}

/**
 * Start Workout Modal Bottom Sheet matching Photo 6:
 * "Start workout", "Monday, Dec 14", "OR START FROM": "Pick exercises", "Choose a focus", plus saved routines.
 */
@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun StartWorkoutModalSheet(
    routines: List<RoutineEntity>,
    onDismiss: () -> Unit,
    onPickExercises: () -> Unit,
    onChooseFocus: () -> Unit,
    onStartRoutine: (RoutineEntity) -> Unit,
    onStartFreestyle: () -> Unit
) {
    val todayLabel = remember {
        SimpleDateFormat("EEEE, MMM d", Locale.ENGLISH).format(Date())
    }
    ModalBottomSheet(
        onDismissRequest = onDismiss,
        containerColor = MaterialTheme.colorScheme.surfaceContainer,
        contentColor = MaterialTheme.colorScheme.onSurface
    ) {
        Column(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 20.dp)
                .padding(bottom = 28.dp),
            verticalArrangement = Arrangement.spacedBy(12.dp)
        ) {
            Column {
                Text("Start workout", style = MaterialTheme.typography.headlineMedium)
                Text(todayLabel, style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }

            Spacer(Modifier.height(4.dp))
            Text("OR START FROM", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, letterSpacing = 1.sp)

            SheetOptionRow(
                icon = Icons.Rounded.PlaylistAdd,
                title = "Pick exercises",
                onClick = onPickExercises,
                testTag = "sheet_pick_exercises"
            )
            SheetOptionRow(
                icon = Icons.Rounded.AccessibilityNew,
                title = "Choose a focus",
                onClick = onChooseFocus,
                testTag = "sheet_choose_focus"
            )
            SheetOptionRow(
                icon = Icons.Rounded.FlashOn,
                title = "Quick freestyle session",
                onClick = onStartFreestyle,
                testTag = "sheet_freestyle"
            )

            if (routines.isNotEmpty()) {
                Spacer(Modifier.height(4.dp))
                Text("YOUR ROUTINES", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, letterSpacing = 1.sp)
                routines.take(3).forEach { r ->
                    SheetOptionRow(
                        icon = Icons.Rounded.PlayArrow,
                        title = r.name,
                        subtitle = "${r.exerciseSlugsCsv.split(",").count { it.isNotBlank() }} exercises",
                        onClick = { onStartRoutine(r) }
                    )
                }
            }
        }
    }
}

@Composable
private fun SheetOptionRow(
    icon: ImageVector,
    title: String,
    subtitle: String? = null,
    testTag: String? = null,
    onClick: () -> Unit
) {
    Surface(
        modifier = Modifier
            .fillMaxWidth()
            .then(if (testTag != null) Modifier.testTag(testTag) else Modifier)
            .clip(RoundedCornerShape(18.dp))
            .border(1.dp, MaterialTheme.colorScheme.outline, RoundedCornerShape(18.dp))
            .clickable { onClick() },
        color = MaterialTheme.colorScheme.surfaceContainerLow,
        shape = RoundedCornerShape(18.dp)
    ) {
        Row(
            modifier = Modifier.padding(horizontal = 16.dp, vertical = 16.dp),
            verticalAlignment = Alignment.CenterVertically,
            horizontalArrangement = Arrangement.spacedBy(14.dp)
        ) {
            Icon(icon, contentDescription = null, tint = MaterialTheme.colorScheme.onSurface)
            Column(modifier = Modifier.weight(1f)) {
                Text(title, style = MaterialTheme.typography.titleMedium)
                if (!subtitle.isNullOrBlank()) {
                    Text(subtitle, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                }
            }
        }
    }
}
