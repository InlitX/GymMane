package com.gymmane.app.ui.screens

import androidx.compose.foundation.Canvas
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
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.gymmane.app.data.local.RoutineEntity
import com.gymmane.app.data.model.ExerciseDefinition
import com.gymmane.app.data.repository.GymRepository
import com.gymmane.app.ui.components.*
import com.gymmane.app.ui.theme.*
import com.gymmane.app.ui.viewmodel.GymUiState
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Date
import java.util.Locale
import kotlin.math.roundToInt

@Composable
fun TodayScreen(
    state: GymUiState,
    elapsedSeconds: Long,
    onStartWorkoutSheet: () -> Unit,
    onStartRoutine: (RoutineEntity) -> Unit,
    onResumeActive: () -> Unit,
    onOpenProgress: () -> Unit,
    onOpenExercises: () -> Unit,
    onOpenExerciseDetail: (ExerciseDefinition) -> Unit,
    onOpenRoutines: () -> Unit,
    onOpenTools: () -> Unit,
    onOpenJournal: () -> Unit,
    onOpenNutrition: () -> Unit,
    onOpenRecovery: () -> Unit,
    onOpenRoutes: () -> Unit,
    onOpenCoach: () -> Unit
) {
    val todayLabel = remember {
        SimpleDateFormat("EEEE, MMM d", Locale.ENGLISH).format(Date())
    }
    val todayDow = ((Calendar.getInstance().get(Calendar.DAY_OF_WEEK) + 5) % 7) + 1 // 1=Mon..7=Sun
    val plannedRoutine = state.routines.firstOrNull { r ->
        r.scheduledDaysCsv.split(",").mapNotNull { it.trim().toIntOrNull() }.contains(todayDow)
    } ?: state.routines.firstOrNull()

    val completedSessions = remember(state.sessions) {
        state.sessions.filter { it.session.finishedAt != null }
    }

    val weekStart = remember {
        Calendar.getInstance().apply {
            firstDayOfWeek = Calendar.MONDAY
            set(Calendar.DAY_OF_WEEK, Calendar.MONDAY)
            set(Calendar.HOUR_OF_DAY, 0)
            set(Calendar.MINUTE, 0)
            set(Calendar.SECOND, 0)
            set(Calendar.MILLISECOND, 0)
        }.timeInMillis
    }
    val weekSessions = remember(completedSessions, weekStart) {
        completedSessions.filter { it.session.startedAt >= weekStart }
    }
    val weekVolumeTonnes = remember(weekSessions) {
        weekSessions.sumOf { s ->
            s.exercises.sumOf { ex -> ex.sets.filter { it.isCompleted }.sumOf { it.weightKg * it.reps } }
        } / 1000.0
    }
    val weekSets = remember(weekSessions) {
        weekSessions.sumOf { s -> s.exercises.sumOf { ex -> ex.sets.count { it.isCompleted } } }
    }
    val weekPrs = remember(weekSessions) {
        if (weekSessions.isEmpty()) 0 else weekSessions.flatMap { it.exercises }.map { it.exercise.exerciseSlug }.distinct().size
    }

    val trainedStamps = remember(completedSessions) {
        completedSessions.map { GymRepository.todayStamp(it.session.startedAt) }.toSet()
    }

    val recommended = remember(state.exercises) {
        val preferredSlugs = listOf("barbell-bent-over-row", "barbell-curl", "dumbbell-bench-press", "squat", "pull-up", "lateral-raise")
        val bySlug = state.exercises.associateBy { it.slug }
        val picks = preferredSlugs.mapNotNull { bySlug[it] }
        if (picks.size >= 4) picks else state.exercises.take(6)
    }

    val weeklyRecoveryMin = remember(state.recoveryLogs, weekStart) {
        state.recoveryLogs.filter { it.timestamp >= weekStart }.sumOf { it.durationSeconds } / 60
    }

    LazyColumn(
        modifier = Modifier.fillMaxSize(),
        contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 12.dp, bottom = 108.dp),
        verticalArrangement = Arrangement.spacedBy(16.dp)
    ) {
        // Top Header: TODAY / Monday, Dec 14 + Flame Streak Pill
        item {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Column {
                    Text(
                        text = "TODAY",
                        style = MaterialTheme.typography.labelSmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                        letterSpacing = 1.2.sp
                    )
                    Text(
                        text = todayLabel,
                        style = MaterialTheme.typography.headlineMedium,
                        color = MaterialTheme.colorScheme.onBackground
                    )
                }

                Surface(
                    shape = CircleShape,
                    color = MaterialTheme.colorScheme.surfaceContainer,
                    modifier = Modifier
                        .border(1.dp, MaterialTheme.colorScheme.outline, CircleShape)
                        .clickable { onOpenProgress() }
                ) {
                    Row(
                        modifier = Modifier.padding(horizontal = 14.dp, vertical = 9.dp),
                        verticalAlignment = Alignment.CenterVertically,
                        horizontalArrangement = Arrangement.spacedBy(6.dp)
                    ) {
                        Icon(
                            imageVector = Icons.Rounded.LocalFireDepartment,
                            contentDescription = "Streak",
                            tint = PeachAccent,
                            modifier = Modifier.size(18.dp)
                        )
                        Text(
                            text = "${state.streakDays}",
                            style = MaterialTheme.typography.labelLarge,
                            color = MaterialTheme.colorScheme.onSurface
                        )
                    }
                }
            }
        }

        // Active Workout Resume Banner (if running)
        if (state.activeSession != null) {
            item {
                GymCard(
                    containerColor = PeachAccent.copy(alpha = 0.16f),
                    onClick = onResumeActive,
                    modifier = Modifier.fillMaxWidth().testTag("resume_session_banner")
                ) {
                    Row(
                        modifier = Modifier.fillMaxWidth().padding(16.dp),
                        horizontalArrangement = Arrangement.SpaceBetween,
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Column(modifier = Modifier.weight(1f)) {
                            Text("WORKOUT IN PROGRESS", style = MaterialTheme.typography.labelSmall, color = PeachAccent)
                            Text(state.activeSession.session.title, style = MaterialTheme.typography.titleLarge)
                            Text(
                                "${formatClock(elapsedSeconds)} · ${state.activeSession.exercises.sumOf { ex -> ex.sets.count { it.isCompleted } }} sets done",
                                style = MaterialTheme.typography.bodyMedium,
                                color = MaterialTheme.colorScheme.onSurfaceVariant
                            )
                        }
                        GymPillButton(text = "Resume", icon = Icons.Rounded.PlayArrow, onClick = onResumeActive, height = 42.dp)
                    }
                }
            }
        }

        // Hero TODAY'S FOCUS Card (Photo 2)
        item {
            Box(
                modifier = Modifier
                    .fillMaxWidth()
                    .clip(RoundedCornerShape(24.dp))
                    .border(1.dp, MaterialTheme.colorScheme.outline, RoundedCornerShape(24.dp))
                    .background(MaterialTheme.colorScheme.surfaceContainer)
            ) {
                // Warm radial glow background blobs + subtle runner line silhouette
                Canvas(modifier = Modifier.matchParentSize()) {
                    drawCircle(
                        brush = Brush.radialGradient(
                            colors = listOf(Color(0xFF3E3028).copy(alpha = 0.72f), Color.Transparent),
                            center = Offset(size.width * 0.20f, size.height * 0.55f),
                            radius = size.width * 0.52f
                        ),
                        center = Offset(size.width * 0.20f, size.height * 0.55f),
                        radius = size.width * 0.52f
                    )
                    drawCircle(
                        brush = Brush.radialGradient(
                            colors = listOf(Color(0xFF2D3338).copy(alpha = 0.65f), Color.Transparent),
                            center = Offset(size.width * 0.65f, size.height * 0.12f),
                            radius = size.width * 0.34f
                        ),
                        center = Offset(size.width * 0.65f, size.height * 0.12f),
                        radius = size.width * 0.34f
                    )
                }

                Icon(
                    imageVector = Icons.Rounded.DirectionsRun,
                    contentDescription = null,
                    tint = MaterialTheme.colorScheme.onSurface.copy(alpha = 0.12f),
                    modifier = Modifier
                        .align(Alignment.TopEnd)
                        .padding(top = 12.dp, end = 14.dp)
                        .size(110.dp)
                )

                if (LocalChristmasMode.current) {
                    SnowCapTopDecoration(modifier = Modifier.align(Alignment.TopCenter))
                }

                Column(
                    modifier = Modifier.padding(20.dp),
                    verticalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    Text(
                        text = "TODAY'S FOCUS",
                        style = MaterialTheme.typography.labelSmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                        letterSpacing = 1.sp
                    )
                    Text(
                        text = (plannedRoutine?.name ?: "PULL DAY").uppercase(),
                        style = MaterialTheme.typography.headlineMedium,
                        fontWeight = FontWeight.ExtraBold,
                        color = MaterialTheme.colorScheme.onSurface
                    )
                    Text(
                        text = if (completedSessions.isEmpty()) {
                            "Pick your muscles and log your first session"
                        } else {
                            plannedRoutine?.description?.ifBlank { "Scheduled split ready to train" }
                                ?: "Tap to start today's session"
                        },
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                    Spacer(Modifier.height(6.dp))
                    GymPillButton(
                        text = "Start workout",
                        icon = Icons.Rounded.PlayArrow,
                        onClick = onStartWorkoutSheet,
                        modifier = Modifier
                            .fillMaxWidth()
                            .testTag("start_today_workout_button")
                    )
                }
            }
        }

        // 7-Day M T W T F S S Week Strip (Photo 2)
        item {
            val dayLetters = listOf("M", "T", "W", "T", "F", "S", "S")
            val weekStamps = remember {
                val cal = Calendar.getInstance().apply {
                    firstDayOfWeek = Calendar.MONDAY
                    set(Calendar.DAY_OF_WEEK, Calendar.MONDAY)
                }
                List(7) { idx ->
                    val s = GymRepository.todayStamp(cal.timeInMillis)
                    cal.add(Calendar.DAY_OF_YEAR, 1)
                    s
                }
            }
            GymCard(modifier = Modifier.fillMaxWidth()) {
                Row(
                    modifier = Modifier
                        .fillMaxWidth()
                        .padding(horizontal = 16.dp, vertical = 14.dp),
                    horizontalArrangement = Arrangement.SpaceBetween
                ) {
                    dayLetters.forEachIndexed { idx, letter ->
                        val isToday = (idx + 1) == todayDow
                        val trained = trainedStamps.contains(weekStamps[idx])
                        Column(
                            horizontalAlignment = Alignment.CenterHorizontally,
                            verticalArrangement = Arrangement.spacedBy(8.dp)
                        ) {
                            Text(
                                text = letter,
                                style = MaterialTheme.typography.labelSmall,
                                color = if (isToday) MaterialTheme.colorScheme.onSurface else MaterialTheme.colorScheme.onSurfaceVariant
                            )
                            Box(
                                modifier = Modifier
                                    .size(34.dp)
                                    .clip(CircleShape)
                                    .background(
                                        when {
                                            trained -> SageFresh
                                            else -> MaterialTheme.colorScheme.surfaceContainerHigh
                                        }
                                    )
                                    .then(
                                        if (isToday) Modifier.border(2.dp, MaterialTheme.colorScheme.onSurface, CircleShape)
                                        else Modifier
                                    ),
                                contentAlignment = Alignment.Center
                            ) {
                                if (trained) {
                                    Icon(Icons.Rounded.Check, contentDescription = null, tint = Color.White, modifier = Modifier.size(16.dp))
                                }
                            }
                        }
                    }
                }
            }
        }

        // "This week" Card (Photo 2)
        item {
            Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                Text("This week", style = MaterialTheme.typography.titleMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                GymCard(modifier = Modifier.fillMaxWidth(), onClick = onOpenProgress) {
                    Row(
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(horizontal = 18.dp, vertical = 18.dp),
                        verticalAlignment = Alignment.CenterVertically,
                        horizontalArrangement = Arrangement.SpaceBetween
                    ) {
                        Column {
                            Text("VOLUME", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            Spacer(Modifier.height(4.dp))
                            Row(verticalAlignment = Alignment.Bottom) {
                                Text(
                                    text = if (weekVolumeTonnes == 0.0) "0" else String.format(Locale.ROOT, "%.1f", weekVolumeTonnes),
                                    style = MaterialTheme.typography.headlineMedium,
                                    fontWeight = FontWeight.ExtraBold
                                )
                                Text(" t", style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                        }
                        Column {
                            Text("SETS", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            Spacer(Modifier.height(4.dp))
                            Text("$weekSets", style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.ExtraBold)
                        }
                        Column {
                            Text("PRS", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            Spacer(Modifier.height(4.dp))
                            Text("$weekPrs", style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.ExtraBold)
                        }
                        Column(horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.spacedBy(6.dp)) {
                            val ringProg = (state.weeklyWorkoutsCompleted.toFloat() / state.prefs.weeklyGoal.coerceAtLeast(1)).coerceIn(0f, 1f)
                            val ringTrack = MaterialTheme.colorScheme.surfaceContainerHigh
                            Canvas(modifier = Modifier.size(46.dp)) {
                                drawArc(
                                    color = ringTrack,
                                    startAngle = 0f,
                                    sweepAngle = 360f,
                                    useCenter = false,
                                    style = Stroke(width = 6.dp.toPx(), cap = StrokeCap.Round)
                                )
                                if (ringProg > 0f) {
                                    drawArc(
                                        color = PeachAccent,
                                        startAngle = -90f,
                                        sweepAngle = 360f * ringProg,
                                        useCenter = false,
                                        style = Stroke(width = 6.dp.toPx(), cap = StrokeCap.Round)
                                    )
                                }
                            }
                            Text(
                                text = "${state.weeklyWorkoutsCompleted}/${state.prefs.weeklyGoal} days",
                                style = MaterialTheme.typography.labelSmall,
                                color = MaterialTheme.colorScheme.onSurfaceVariant
                            )
                        }
                    }
                }
            }
        }

        // "Activity" Heatmap Section (Photo 1)
        item {
            Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text("Activity", style = MaterialTheme.typography.titleMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    SmallPillButton(text = "See all", onClick = onOpenProgress)
                }
                GymCard(modifier = Modifier.fillMaxWidth(), onClick = onOpenProgress) {
                    Box(modifier = Modifier.padding(16.dp)) {
                        ActivityHeatmapGrid(sessions = completedSessions)
                    }
                }
            }
        }

        // "Recommended" Horizontal Carousel (Photo 1)
        item {
            Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text("Recommended", style = MaterialTheme.typography.titleMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    SmallPillButton(text = "See all", onClick = onOpenExercises)
                }
                LazyRow(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    items(recommended, key = { it.slug }) { ex ->
                        GymCard(
                            modifier = Modifier.width(152.dp),
                            cornerRadius = 20.dp,
                            onClick = { onOpenExerciseDetail(ex) }
                        ) {
                            Column(modifier = Modifier.padding(10.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                                ExerciseArtView(
                                    slug = ex.slug,
                                    animate = false,
                                    modifier = Modifier
                                        .fillMaxWidth()
                                        .height(112.dp)
                                        .border(1.dp, MaterialTheme.colorScheme.outline, RoundedCornerShape(14.dp))
                                )
                                Text(
                                    text = ex.name,
                                    style = MaterialTheme.typography.bodyMedium,
                                    fontWeight = FontWeight.SemiBold,
                                    maxLines = 2,
                                    overflow = TextOverflow.Ellipsis,
                                    modifier = Modifier.heightIn(min = 38.dp)
                                )
                            }
                        }
                    }
                }
            }
        }

        // Bento Row 1: Routines | Tools | Journal (Photo 3)
        item {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.spacedBy(10.dp)
            ) {
                BentoFolderCard(
                    title = "Routines",
                    subtitle = "${state.routines.size} routines",
                    onClick = onOpenRoutines,
                    header = { BentoFolderHeaderRoutines() },
                    modifier = Modifier.weight(1f).testTag("bento_routines")
                )
                BentoFolderCard(
                    title = "Tools",
                    subtitle = "12 calculators",
                    onClick = onOpenTools,
                    header = { BentoFolderHeaderTools() },
                    modifier = Modifier.weight(1f).testTag("bento_tools")
                )
                BentoFolderCard(
                    title = "Journal",
                    subtitle = if (state.journalEntries.isEmpty()) "No notes" else "${state.journalEntries.size} notes",
                    onClick = onOpenJournal,
                    header = { BentoFolderHeaderJournal() },
                    modifier = Modifier.weight(1f).testTag("bento_journal")
                )
            }
        }

        // Smart Coach Bento Card (Science Engine Hub)
        item {
            val isFa = state.prefs.appLanguage == com.gymmane.app.domain.science.AppLanguage.FA
            val coach = state.coach
            val protoName = coach.activeProtocolEval?.spec?.id?.let { if (isFa) it.titleFa else it.titleEn }
                ?: if (isFa) "تغذیه متعادل" else "Balanced Athletic"
            GymCard(
                modifier = Modifier.fillMaxWidth().testTag("bento_smart_coach"),
                cornerRadius = 22.dp,
                onClick = onOpenCoach
            ) {
                Row(
                    modifier = Modifier.fillMaxWidth().padding(horizontal = 18.dp, vertical = 16.dp),
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Row(
                        verticalAlignment = Alignment.CenterVertically,
                        horizontalArrangement = Arrangement.spacedBy(12.dp),
                        modifier = Modifier.weight(1f)
                    ) {
                        Surface(
                            color = PeachAccent.copy(alpha = 0.18f),
                            shape = CircleShape,
                            modifier = Modifier.size(44.dp)
                        ) {
                            Box(contentAlignment = Alignment.Center) {
                                Icon(Icons.Rounded.Psychology, contentDescription = null, tint = PeachAccent)
                            }
                        }
                        Column(verticalArrangement = Arrangement.spacedBy(2.dp)) {
                            Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                                Text(
                                    if (isFa) "مربی هوشمند علمی" else "Smart Science Coach",
                                    style = MaterialTheme.typography.titleMedium,
                                    fontWeight = FontWeight.Bold
                                )
                                if (coach.trainingPlan?.reassessmentRecommended == true) {
                                    Surface(color = AmberWarm.copy(alpha = 0.20f), shape = CircleShape) {
                                        Text(
                                            if (isFa) "ارزیابی" else "TEST DUE",
                                            color = AmberWarm,
                                            style = MaterialTheme.typography.labelSmall,
                                            modifier = Modifier.padding(horizontal = 7.dp, vertical = 2.dp)
                                        )
                                    }
                                }
                            }
                            Text(
                                "${coach.energyResult.targetDailyKcal} kcal · P${coach.macroTargets.proteinG}g · $protoName",
                                style = MaterialTheme.typography.bodySmall,
                                color = MaterialTheme.colorScheme.onSurfaceVariant,
                                maxLines = 1,
                                overflow = TextOverflow.Ellipsis
                            )
                        }
                    }
                    Icon(Icons.Rounded.ChevronRight, contentDescription = "Open Smart Coach", tint = PeachAccent)
                }
            }
        }

        // Nutrition Full-Width Bento Card (Photo 3)
        if (state.prefs.nutritionEnabled) {
            item {
                Box(modifier = Modifier.fillMaxWidth().clickable { onOpenNutrition() }.testTag("today_nutrition_card")) {
                    Column {
                        NutritionBannerArt(modifier = Modifier.padding(horizontal = 16.dp))
                        GymCard(modifier = Modifier.fillMaxWidth(), cornerRadius = 22.dp) {
                            Column(modifier = Modifier.padding(horizontal = 18.dp, vertical = 18.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                                Text("Nutrition", style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold)
                                Text("Water, protein and calories", style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                        }
                    }
                }
            }
        }

        // Bento Row 2: Recovery (BETA) | Routes (BETA) (Photo 3)
        item {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.spacedBy(10.dp)
            ) {
                GymCard(
                    modifier = Modifier.weight(1f).testTag("bento_recovery"),
                    cornerRadius = 22.dp,
                    onClick = onOpenRecovery
                ) {
                    Column(modifier = Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            horizontalArrangement = Arrangement.SpaceEvenly,
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            RecoveryCardArtwork(com.gymmane.app.data.model.RecoveryKind.SAUNA, modifier = Modifier.size(30.dp))
                            RecoveryCardArtwork(com.gymmane.app.data.model.RecoveryKind.COLD_PLUNGE, modifier = Modifier.size(30.dp))
                        }
                        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                            Text("Recovery", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                            BetaBadge()
                        }
                        Text("$weeklyRecoveryMin min this week", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                }

                GymCard(
                    modifier = Modifier.weight(1f).testTag("bento_routes"),
                    cornerRadius = 22.dp,
                    onClick = onOpenRoutes
                ) {
                    Column(modifier = Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            horizontalArrangement = Arrangement.SpaceEvenly,
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Surface(
                                color = MaterialTheme.colorScheme.surfaceContainerHigh,
                                shape = RoundedCornerShape(8.dp)
                            ) {
                                Text("5.2", style = MaterialTheme.typography.labelLarge, modifier = Modifier.padding(horizontal = 8.dp, vertical = 4.dp))
                            }
                            Icon(Icons.Rounded.Route, contentDescription = null, tint = MaterialTheme.colorScheme.onSurface, modifier = Modifier.size(26.dp))
                        }
                        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                            Text("Routes", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                            BetaBadge()
                        }
                        Text(
                            if (state.routes.isEmpty()) "GPX or FIT · Strava, Garmin, Komoot" else "${state.routes.size} saved routes",
                            style = MaterialTheme.typography.labelSmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant,
                            maxLines = 1,
                            overflow = TextOverflow.Ellipsis
                        )
                    }
                }
            }
        }
    }
}

@Composable
private fun BentoFolderCard(
    title: String,
    subtitle: String,
    onClick: () -> Unit,
    header: @Composable () -> Unit,
    modifier: Modifier = Modifier
) {
    Box(modifier = modifier.clickable { onClick() }) {
        Column {
            header()
            GymCard(modifier = Modifier.fillMaxWidth(), cornerRadius = 20.dp) {
                Column(modifier = Modifier.padding(horizontal = 12.dp, vertical = 14.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                    Text(title, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold, maxLines = 1)
                    Text(subtitle, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, maxLines = 1)
                }
            }
        }
    }
}
