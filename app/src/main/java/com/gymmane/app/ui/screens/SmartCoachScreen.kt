package com.gymmane.app.ui.screens

import androidx.activity.compose.BackHandler
import androidx.compose.animation.AnimatedVisibility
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
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import com.gymmane.app.data.catalog.ExerciseCatalogue
import com.gymmane.app.domain.nutrition.DietaryProtocolId
import com.gymmane.app.domain.science.*
import com.gymmane.app.domain.training.OverloadAction
import com.gymmane.app.domain.training.PlannedWorkoutDay
import com.gymmane.app.domain.training.FitnessTestType
import com.gymmane.app.ui.components.*
import com.gymmane.app.ui.theme.*
import com.gymmane.app.ui.viewmodel.GymUiState
import java.util.Locale
import kotlin.math.roundToInt

@Composable
fun SmartCoachScreen(
    state: GymUiState,
    onBack: () -> Unit,
    onSetLanguage: (AppLanguage) -> Unit,
    onApplyTargets: () -> Unit,
    onStartPlannedDay: (PlannedWorkoutDay) -> Unit,
    onLogAssessment: (FitnessTestType, Double, Double?, String) -> Unit,
    onDeleteAssessment: (Long) -> Unit,
    onActivateProtocol: (DietaryProtocolId) -> Unit,
    onSaveProfile: (
        BiologicalSex, Int, Int, Int, Double?, ActivityTier, TrainingExperience,
        FitnessGoal, BmrFormulaMode, Set<MedicalFlag>, Int, Float?
    ) -> Unit
) {
    BackHandler(onBack = onBack)

    val fa = state.prefs.appLanguage == AppLanguage.FA
    val coach = state.coach
    var activeTab by remember { mutableIntStateOf(0) }

    BilingualScope(language = state.prefs.appLanguage) {
        Column(modifier = Modifier.fillMaxSize()) {
            // Header
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(horizontal = 16.dp, vertical = 12.dp),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    CircleBackBtn(onClick = onBack)
                    Column {
                        Text(
                            tr("Smart Coach", "مربی هوشمند علمی"),
                            style = MaterialTheme.typography.headlineMedium,
                            fontWeight = FontWeight.ExtraBold
                        )
                        Text(
                            tr("Evidence-based training & nutrition", "سیستم علمی تمرین و تغذیه فردی"),
                            style = MaterialTheme.typography.labelMedium,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                    }
                }
                Surface(
                    color = MaterialTheme.colorScheme.surfaceContainer,
                    shape = CircleShape,
                    modifier = Modifier
                        .border(1.dp, MaterialTheme.colorScheme.outline, CircleShape)
                        .clickable {
                            onSetLanguage(if (fa) AppLanguage.EN else AppLanguage.FA)
                        }
                        .testTag("coach_language_toggle")
                ) {
                    Text(
                        text = if (fa) "EN" else "فارسی",
                        style = MaterialTheme.typography.labelLarge,
                        color = PeachAccent,
                        modifier = Modifier.padding(horizontal = 14.dp, vertical = 8.dp)
                    )
                }
            }

            // 4-Tab Segmented Row
            val tabs = listOf(
                tr("Plan & Why", "برنامه و منطق"),
                tr("Assessments", "ارزیابی بدنی"),
                tr("Diets", "رژیم‌ها"),
                tr("Profile", "پروفایل")
            )
            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(horizontal = 16.dp, vertical = 4.dp),
                horizontalArrangement = Arrangement.spacedBy(6.dp)
            ) {
                tabs.forEachIndexed { idx, label ->
                    val sel = activeTab == idx
                    Surface(
                        color = if (sel) PeachAccent else MaterialTheme.colorScheme.surfaceContainer,
                        shape = CircleShape,
                        modifier = Modifier
                            .weight(1f)
                            .border(1.dp, if (sel) PeachAccent else MaterialTheme.colorScheme.outline, CircleShape)
                            .clickable { activeTab = idx }
                            .testTag("coach_tab_$idx")
                    ) {
                        Box(modifier = Modifier.padding(vertical = 10.dp), contentAlignment = Alignment.Center) {
                            Text(
                                text = label,
                                style = MaterialTheme.typography.labelMedium,
                                fontWeight = FontWeight.Bold,
                                color = if (sel) ObsidianBg else MaterialTheme.colorScheme.onSurface,
                                maxLines = 1
                            )
                        }
                    }
                }
            }

            Spacer(Modifier.height(6.dp))

            when (activeTab) {
                0 -> CoachPlanAndTraceTab(
                    state = state,
                    onApplyTargets = onApplyTargets,
                    onStartPlannedDay = onStartPlannedDay,
                    onJumpToAssessments = { activeTab = 1 }
                )
                1 -> CoachAssessmentsTab(
                    coach = coach,
                    onLogAssessment = onLogAssessment,
                    onDeleteAssessment = onDeleteAssessment
                )
                2 -> CoachProtocolsTab(
                    coach = coach,
                    onActivateProtocol = onActivateProtocol
                )
                else -> CoachProfileScreeningTab(
                    coach = coach,
                    onSaveProfile = onSaveProfile
                )
            }
        }
    }
}

@Composable
private fun CoachPlanAndTraceTab(
    state: GymUiState,
    onApplyTargets: () -> Unit,
    onStartPlannedDay: (PlannedWorkoutDay) -> Unit,
    onJumpToAssessments: () -> Unit
) {
    val fa = isPersian()
    val coach = state.coach
    val energy = coach.energyResult
    val macros = coach.macroTargets
    val plan = coach.trainingPlan
    var expandedTraceId by remember { mutableStateOf<String?>("audit_energy") }

    LazyColumn(
        modifier = Modifier.fillMaxSize(),
        contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 8.dp, bottom = 48.dp),
        verticalArrangement = Arrangement.spacedBy(12.dp)
    ) {
        // Clinical / Safety warning banner if triggered
        val warn = if (fa) energy.medicalWarningFa else energy.medicalWarningEn
        if (warn != null) {
            item {
                GymCard(containerColor = CoralFatigued.copy(alpha = 0.16f), modifier = Modifier.fillMaxWidth()) {
                    Row(modifier = Modifier.padding(14.dp), horizontalArrangement = Arrangement.spacedBy(10.dp), verticalAlignment = Alignment.CenterVertically) {
                        Icon(Icons.Rounded.HealthAndSafety, contentDescription = null, tint = CoralFatigued)
                        Text(warn, style = MaterialTheme.typography.bodyMedium)
                    }
                }
            }
        }

        // Energy & Macro Prescription Card
        item {
            GymCard(modifier = Modifier.fillMaxWidth()) {
                Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = Arrangement.SpaceBetween,
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Column(modifier = Modifier.weight(1f)) {
                            Text(tr("DAILY ENERGY PRESCRIPTION", "تجویز انرژی روزانه"), style = MaterialTheme.typography.labelSmall, color = PeachAccent)
                            Text(
                                "${energy.targetDailyKcal} kcal / ${tr("day", "روز")}",
                                style = MaterialTheme.typography.headlineMedium,
                                fontWeight = FontWeight.ExtraBold
                            )
                        }
                        Surface(color = MaterialTheme.colorScheme.surfaceContainerHigh, shape = CircleShape) {
                            Text(
                                text = "BMR ${energy.bmrKcal} · TDEE ${energy.effectiveTdeeKcal}",
                                style = MaterialTheme.typography.labelSmall,
                                modifier = Modifier.padding(horizontal = 10.dp, vertical = 6.dp)
                            )
                        }
                    }

                    Text(
                        if (fa) energy.explanationFa else energy.explanationEn,
                        style = MaterialTheme.typography.bodySmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )

                    Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        CoachMiniStat(tr("Protein", "پروتئین"), "${macros.proteinG}g", PeachAccent, Modifier.weight(1f))
                        CoachMiniStat(tr("Carbs", "کربوهیدرات"), "${macros.carbsG}g", AmberWarm, Modifier.weight(1f))
                        CoachMiniStat(tr("Fat", "چربی"), "${macros.totalFatG}g", SageFresh, Modifier.weight(1f))
                        CoachMiniStat(tr("Fiber", "فیبر"), "${macros.fiberG}g", WaterBlue, Modifier.weight(1f))
                    }
                    Text(
                        tr(
                            "WHO Sat Fat Cap <= ${macros.maxSaturatedFatG}g · Unsat >= ${macros.minUnsaturatedFatG}g · Water ${macros.waterMl} ml",
                            "سقف چربی اشباع <= ${macros.maxSaturatedFatG}گ · غیراشباع >= ${macros.minUnsaturatedFatG}گ · آب ${macros.waterMl} میلی‌لیتر"
                        ),
                        style = MaterialTheme.typography.labelSmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )

                    GymPillButton(
                        text = tr("Apply Targets to Nutrition Log", "اعمال این اهداف در صفحه تغذیه"),
                        icon = Icons.Rounded.Sync,
                        onClick = onApplyTargets,
                        height = 44.dp,
                        modifier = Modifier.fillMaxWidth().testTag("apply_coach_targets_button")
                    )
                }
            }
        }

        // Personalized Training Plan
        if (plan != null) {
            item {
                GymCard(modifier = Modifier.fillMaxWidth()) {
                    Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                        Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                            Column(modifier = Modifier.weight(1f)) {
                                Text(tr("TRAINING PERIODIZATION", "برنامه دوره‌بندی تمرین"), style = MaterialTheme.typography.labelSmall, color = PeachAccent)
                                Text(
                                    if (fa) plan.periodization.labelFa else plan.periodization.labelEn,
                                    style = MaterialTheme.typography.titleLarge,
                                    fontWeight = FontWeight.Bold
                                )
                                Text(
                                    tr(
                                        "${plan.daysPerWeek} days/wk · ${plan.weeklySetsPerMuscle.first}-${plan.weeklySetsPerMuscle.last} sets/muscle · ${plan.cardioMinutesPerWeek} min cardio/wk",
                                        "${plan.daysPerWeek} روز/هفته · ${plan.weeklySetsPerMuscle.first} تا ${plan.weeklySetsPerMuscle.last} ست/عضله · ${plan.cardioMinutesPerWeek} دقیقه هوازی"
                                    ),
                                    style = MaterialTheme.typography.labelMedium,
                                    color = MaterialTheme.colorScheme.onSurfaceVariant
                                )
                            }
                        }

                        if (plan.reassessmentRecommended) {
                            Surface(
                                color = AmberWarm.copy(alpha = 0.16f),
                                shape = RoundedCornerShape(12.dp),
                                modifier = Modifier.fillMaxWidth().clickable { onJumpToAssessments() }
                            ) {
                                Row(modifier = Modifier.padding(10.dp), horizontalArrangement = Arrangement.spacedBy(8.dp), verticalAlignment = Alignment.CenterVertically) {
                                    Icon(Icons.Rounded.AssignmentLate, contentDescription = null, tint = AmberWarm)
                                    Text(if (fa) plan.reassessmentReasonFa else plan.reassessmentReasonEn, style = MaterialTheme.typography.labelMedium)
                                }
                            }
                        }

                        val adapts = if (fa) plan.adaptationsAppliedFa else plan.adaptationsAppliedEn
                        if (adapts.isNotEmpty()) {
                            adapts.forEach { note ->
                                Text("• $note", style = MaterialTheme.typography.bodySmall, color = SageFresh)
                            }
                        }

                        plan.schedule.forEach { day ->
                            Surface(
                                color = MaterialTheme.colorScheme.surfaceContainerHigh,
                                shape = RoundedCornerShape(14.dp),
                                modifier = Modifier.fillMaxWidth()
                            ) {
                                Row(
                                    modifier = Modifier.fillMaxWidth().padding(12.dp),
                                    horizontalArrangement = Arrangement.SpaceBetween,
                                    verticalAlignment = Alignment.CenterVertically
                                ) {
                                    Column(modifier = Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(2.dp)) {
                                        Text(
                                            tr("Day ${day.dayNumber}: ${day.focusNameEn}", "روز ${day.dayNumber}: ${day.focusNameFa}"),
                                            style = MaterialTheme.typography.titleSmall,
                                            fontWeight = FontWeight.Bold
                                        )
                                        Text(
                                            "${day.setsPerExercise}×${day.targetRepRange} · RPE ${day.targetRpe} · ${day.restSeconds}s",
                                            style = MaterialTheme.typography.labelSmall,
                                            color = MaterialTheme.colorScheme.onSurfaceVariant
                                        )
                                        val names = (day.warmupMobilitySlugs + day.exerciseSlugs).map { slug ->
                                            state.exercises.firstOrNull { it.slug == slug }?.name ?: ExerciseCatalogue.slugToTitle(slug)
                                        }
                                        Text(
                                            names.joinToString(" · "),
                                            style = MaterialTheme.typography.bodySmall,
                                            color = MaterialTheme.colorScheme.onSurfaceVariant
                                        )
                                    }
                                    IconButton(onClick = { onStartPlannedDay(day) }) {
                                        Icon(Icons.Rounded.PlayCircleFilled, contentDescription = "Start day", tint = PeachAccent, modifier = Modifier.size(34.dp))
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }

        // ACSM Progressive Overload & Fatigue Evaluator
        if (coach.overloadDecisions.isNotEmpty()) {
            item {
                GymCard(modifier = Modifier.fillMaxWidth()) {
                    Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                        Text(tr("AUTO-PROGRESSION & DELOAD", "اضافه‌بار خودکار و دیلود"), style = MaterialTheme.typography.labelSmall, color = PeachAccent)
                        coach.overloadDecisions.forEach { d ->
                            val badgeColor = when (d.action) {
                                OverloadAction.INCREASE_LOAD -> SageFresh
                                OverloadAction.HOLD_AND_CONSOLIDATE -> AmberWarm
                                OverloadAction.DELOAD_FATIGUE -> CoralFatigued
                            }
                            Surface(color = MaterialTheme.colorScheme.surfaceContainerHigh, shape = RoundedCornerShape(12.dp), modifier = Modifier.fillMaxWidth()) {
                                Column(modifier = Modifier.padding(10.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                                    Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                                        Text(d.exerciseName, style = MaterialTheme.typography.labelLarge, fontWeight = FontWeight.Bold, modifier = Modifier.weight(1f))
                                        Text(
                                            (if (fa) d.action.labelFa else d.action.labelEn) +
                                                (d.suggestedWeightKg?.let { " · ${String.format(Locale.ROOT, "%.1f", it)}kg" } ?: ""),
                                            style = MaterialTheme.typography.labelSmall,
                                            color = badgeColor
                                        )
                                    }
                                    Text(if (fa) d.reasonFa else d.reasonEn, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                                }
                            }
                        }
                    }
                }
            }
        }

        // Decision Audit Trail ("Why this recommendation?")
        item {
            Text(
                tr("DECISION AUDIT TRAIL (TRANSPARENCY)", "شفافیت علمی تصمیم‌گیری (چرا این برنامه؟)"),
                style = MaterialTheme.typography.labelSmall,
                color = MaterialTheme.colorScheme.onSurfaceVariant
            )
        }
        items(coach.auditTrail, key = { it.id }) { trace ->
            val open = expandedTraceId == trace.id
            GymCard(modifier = Modifier.fillMaxWidth(), onClick = { expandedTraceId = if (open) null else trace.id }) {
                Column(modifier = Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                    Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                        Text(if (fa) trace.titleFa else trace.titleEn, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                        Icon(if (open) Icons.Rounded.ExpandLess else Icons.Rounded.ExpandMore, contentDescription = null)
                    }
                    Text(if (fa) trace.indicatorsFa else trace.indicatorsEn, style = MaterialTheme.typography.labelMedium, color = PeachAccent)
                    AnimatedVisibility(visible = open) {
                        Column(verticalArrangement = Arrangement.spacedBy(6.dp)) {
                            HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                            Text("${tr("Collected Inputs", "داده‌های ورودی")}: ${if (fa) trace.inputsUsedFa else trace.inputsUsedEn}", style = MaterialTheme.typography.bodySmall)
                            Text("${tr("Scientific Reference", "فرمول و منبع علمی")}: ${trace.formulaAndCitation}", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            Text("${tr("Auto-Adjustment Trigger", "قاعده تغییر خودکار")}: ${if (fa) trace.triggerRuleFa else trace.triggerRuleEn}", style = MaterialTheme.typography.bodySmall, color = SageFresh)
                        }
                    }
                }
            }
        }
    }
}

@Composable
private fun CoachMiniStat(label: String, value: String, color: Color, modifier: Modifier = Modifier) {
    Surface(color = MaterialTheme.colorScheme.surfaceContainerHigh, shape = RoundedCornerShape(12.dp), modifier = modifier) {
        Column(modifier = Modifier.padding(vertical = 8.dp, horizontal = 6.dp), horizontalAlignment = Alignment.CenterHorizontally) {
            Text(value, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.ExtraBold, color = color)
            Text(label, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
    }
}
