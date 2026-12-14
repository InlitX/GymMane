package com.gymmane.app.ui.screens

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
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.unit.dp
import com.gymmane.app.domain.nutrition.*
import com.gymmane.app.domain.science.*
import com.gymmane.app.domain.training.*
import com.gymmane.app.ui.components.*
import com.gymmane.app.ui.theme.*
import com.gymmane.app.ui.viewmodel.SmartCoachState
import java.util.Locale
import kotlin.math.roundToInt

@Composable
fun CoachAssessmentsTab(
    coach: SmartCoachState,
    onLogAssessment: (FitnessTestType, Double, Double?, String) -> Unit,
    onDeleteAssessment: (Long) -> Unit
) {
    val fa = isPersian()
    var selectedCategory by remember { mutableStateOf<AssessmentCategory?>(null) }
    var selectedTest by remember { mutableStateOf(FitnessTestType.PUSH_UPS_MAX) }
    var primaryInput by remember { mutableStateOf("") }
    var secondaryInput by remember { mutableStateOf("") }
    var notesInput by remember { mutableStateOf("") }

    val tests = remember(selectedCategory) {
        if (selectedCategory == null) FitnessTestType.entries
        else FitnessTestType.entries.filter { it.category == selectedCategory }
    }

    LazyColumn(
        modifier = Modifier.fillMaxSize(),
        contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 8.dp, bottom = 48.dp),
        verticalArrangement = Arrangement.spacedBy(12.dp)
    ) {
        item {
            LazyRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                item {
                    FilterChip(
                        selected = selectedCategory == null,
                        onClick = { selectedCategory = null },
                        label = { Text(tr("All Tests", "همه آزمون‌ها")) }
                    )
                }
                items(AssessmentCategory.entries) { cat ->
                    FilterChip(
                        selected = selectedCategory == cat,
                        onClick = {
                            selectedCategory = cat
                            val firstInCat = FitnessTestType.entries.firstOrNull { it.category == cat }
                            if (firstInCat != null) selectedTest = firstInCat
                        },
                        label = { Text(if (fa) cat.labelFa else cat.labelEn) }
                    )
                }
            }
        }

        // Test Selector Strip
        item {
            LazyRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                items(tests, key = { it.name }) { t ->
                    val sel = t == selectedTest
                    Surface(
                        color = if (sel) PeachAccent.copy(alpha = 0.22f) else MaterialTheme.colorScheme.surfaceContainer,
                        shape = RoundedCornerShape(14.dp),
                        modifier = Modifier
                            .border(
                                1.dp,
                                if (sel) PeachAccent else MaterialTheme.colorScheme.outline,
                                RoundedCornerShape(14.dp)
                            )
                            .clickable {
                                selectedTest = t
                                primaryInput = ""
                                secondaryInput = ""
                            }
                    ) {
                        Column(modifier = Modifier.padding(horizontal = 12.dp, vertical = 10.dp)) {
                            Text(
                                if (fa) t.titleFa else t.titleEn,
                                style = MaterialTheme.typography.labelLarge,
                                color = if (sel) PeachAccent else MaterialTheme.colorScheme.onSurface
                            )
                            Text(
                                if (fa) t.category.labelFa else t.category.labelEn,
                                style = MaterialTheme.typography.labelSmall,
                                color = MaterialTheme.colorScheme.onSurfaceVariant
                            )
                        }
                    }
                }
            }
        }

        // Active Test Logger Card
        item {
            GymCard(modifier = Modifier.fillMaxWidth()) {
                Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                    Text(
                        if (fa) selectedTest.titleFa else selectedTest.titleEn,
                        style = MaterialTheme.typography.titleLarge,
                        fontWeight = FontWeight.Bold
                    )
                    Text(
                        if (fa) selectedTest.protocolFa else selectedTest.protocolEn,
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                    OutlinedTextField(
                        value = primaryInput,
                        onValueChange = { primaryInput = it },
                        label = {
                            val u = if (fa) selectedTest.unitFa else selectedTest.unitEn
                            Text(tr("Result ($u)", "نتیجه ($u)"))
                        },
                        keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Decimal),
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth().testTag("assessment_primary_input")
                    )
                    if (selectedTest == FitnessTestType.ROCKPORT_1MILE_VO2) {
                        OutlinedTextField(
                            value = secondaryInput,
                            onValueChange = { secondaryInput = it },
                            label = { Text(tr("Post-Walk Heart Rate (bpm)", "ضربان قلب پایان تست (bpm)")) },
                            keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Number),
                            singleLine = true,
                            modifier = Modifier.fillMaxWidth()
                        )
                    }
                    OutlinedTextField(
                        value = notesInput,
                        onValueChange = { notesInput = it },
                        label = { Text(tr("Optional form / pain notes", "یادداشت فرم یا محدودیت (اختیاری)")) },
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth()
                    )
                    val parsedPrimary = primaryInput.toDoubleOrNull()
                    Button(
                        enabled = parsedPrimary != null && parsedPrimary > 0,
                        shape = CircleShape,
                        colors = ButtonDefaults.buttonColors(
                            containerColor = PeachAccent,
                            contentColor = ObsidianBg
                        ),
                        onClick = {
                            if (parsedPrimary != null) {
                                onLogAssessment(selectedTest, parsedPrimary, secondaryInput.toDoubleOrNull(), notesInput.trim())
                                primaryInput = ""
                                secondaryInput = ""
                                notesInput = ""
                            }
                        },
                        modifier = Modifier.fillMaxWidth().height(50.dp).testTag("save_assessment_button")
                    ) {
                        Icon(Icons.Rounded.FactCheck, contentDescription = null, modifier = Modifier.size(18.dp))
                        Spacer(Modifier.width(8.dp))
                        Text(tr("Score & Save Assessment", "محاسبه و ثبت آزمون"), fontWeight = FontWeight.Bold)
                    }
                }
            }
        }

        // Latest Evaluated Results
        if (coach.latestAssessments.isNotEmpty()) {
            item {
                Text(
                    tr("ACTIVE BASELINE SCORES", "امتیازهای پایه فعال"),
                    style = MaterialTheme.typography.labelSmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
            }
            items(coach.latestAssessments, key = { it.testType.name }) { res ->
                val tierColor = when (res.tier) {
                    FitnessTier.SUPERIOR, FitnessTier.EXCELLENT -> SageFresh
                    FitnessTier.GOOD -> PeachAccent
                    FitnessTier.FAIR -> AmberWarm
                    FitnessTier.NEEDS_WORK -> CoralFatigued
                }
                GymCard(modifier = Modifier.fillMaxWidth()) {
                    Column(modifier = Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            horizontalArrangement = Arrangement.SpaceBetween,
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Column(modifier = Modifier.weight(1f)) {
                                Text(if (fa) res.testType.titleFa else res.testType.titleEn, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                                Text(if (fa) res.derivedLabelFa else res.derivedLabelEn, style = MaterialTheme.typography.labelLarge, color = PeachAccent)
                            }
                            Surface(color = tierColor.copy(alpha = 0.18f), shape = CircleShape) {
                                Text(
                                    text = "${if (fa) res.tier.labelFa else res.tier.labelEn} (~P${res.percentileApprox})",
                                    color = tierColor,
                                    style = MaterialTheme.typography.labelSmall,
                                    modifier = Modifier.padding(horizontal = 10.dp, vertical = 5.dp)
                                )
                            }
                        }
                        Text(if (fa) res.implicationFa else res.implicationEn, style = MaterialTheme.typography.bodyMedium)
                        Text(res.citation, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                }
            }
        }

        if (coach.assessmentHistory.isNotEmpty()) {
            item {
                Text(
                    tr("LOGGED HISTORY", "تاریخچه ثبت‌شده"),
                    style = MaterialTheme.typography.labelSmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
            }
            items(coach.assessmentHistory.take(12), key = { it.id }) { item ->
                val t = runCatching { FitnessTestType.valueOf(item.testTypeName) }.getOrNull()
                GymCard(modifier = Modifier.fillMaxWidth()) {
                    Row(
                        modifier = Modifier.fillMaxWidth().padding(12.dp),
                        horizontalArrangement = Arrangement.SpaceBetween,
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Column(modifier = Modifier.weight(1f)) {
                            Text(
                                t?.let { if (fa) it.titleFa else it.titleEn } ?: item.testTypeName,
                                style = MaterialTheme.typography.titleSmall,
                                fontWeight = FontWeight.SemiBold
                            )
                            Text(
                                "${item.primaryValue} (${item.tierName})",
                                style = MaterialTheme.typography.labelMedium,
                                color = MaterialTheme.colorScheme.onSurfaceVariant
                            )
                        }
                        IconButton(onClick = { onDeleteAssessment(item.id) }) {
                            Icon(Icons.Rounded.DeleteOutline, contentDescription = "Delete")
                        }
                    }
                }
            }
        }
    }
}

@Composable
fun CoachProtocolsTab(
    coach: SmartCoachState,
    onActivateProtocol: (DietaryProtocolId) -> Unit
) {
    val fa = isPersian()
    var expandedId by remember { mutableStateOf<DietaryProtocolId?>(coach.activeProtocolEval?.spec?.id) }

    LazyColumn(
        modifier = Modifier.fillMaxSize(),
        contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 8.dp, bottom = 48.dp),
        verticalArrangement = Arrangement.spacedBy(12.dp)
    ) {
        if (coach.weightCyclingDetected) {
            item {
                GymCard(containerColor = CoralFatigued.copy(alpha = 0.16f), modifier = Modifier.fillMaxWidth()) {
                    Row(modifier = Modifier.padding(14.dp), horizontalArrangement = Arrangement.spacedBy(10.dp), verticalAlignment = Alignment.CenterVertically) {
                        Icon(Icons.Rounded.WarningAmber, contentDescription = null, tint = CoralFatigued)
                        Text(
                            tr(
                                "Rapid weight cycling detected in recent logs. A 2-week maintenance stabilization phase and Mediterranean/Balanced transition are recommended.",
                                "نوسان سریع وزن در ماه‌های اخیر مشاهده شد. پیشنهاد می‌شود پیش از ادامه رژیم کاهش وزن، ۲ هفته در کالری تثبیت و الگوی مدیترانه‌ای بمانید."
                            ),
                            style = MaterialTheme.typography.bodyMedium
                        )
                    }
                }
            }
        }

        items(coach.protocolEvaluations, key = { it.spec.id.name }) { eval ->
            val spec = eval.spec
            val isActive = coach.activeProtocolEval?.spec?.id == spec.id
            val expanded = expandedId == spec.id
            val statusColor = when (eval.status) {
                EligibilityStatus.RECOMMENDED -> SageFresh
                EligibilityStatus.ELIGIBLE_WITH_CAUTION -> AmberWarm
                EligibilityStatus.CONTRAINDICATED, EligibilityStatus.EDUCATIONAL_WARNING -> CoralFatigued
            }

            GymCard(
                modifier = Modifier
                    .fillMaxWidth()
                    .then(if (isActive) Modifier.border(1.5.dp, PeachAccent, RoundedCornerShape(22.dp)) else Modifier),
                onClick = { expandedId = if (expanded) null else spec.id }
            ) {
                Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    Row(
                        modifier = Modifier.fillMaxWidth(),
                        horizontalArrangement = Arrangement.SpaceBetween,
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Column(modifier = Modifier.weight(1f)) {
                            Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                                Text(if (fa) spec.id.titleFa else spec.id.titleEn, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                                if (isActive) {
                                    Surface(color = PeachAccent.copy(alpha = 0.22f), shape = CircleShape) {
                                        Text(tr("ACTIVE", "فعال"), color = PeachAccent, style = MaterialTheme.typography.labelSmall, modifier = Modifier.padding(horizontal = 8.dp, vertical = 2.dp))
                                    }
                                }
                            }
                            Text(
                                "${if (fa) eval.status.labelFa else eval.status.labelEn}" +
                                    if (spec.id.isSelectableProtocol) " · ${eval.fitScore}/100" else "",
                                style = MaterialTheme.typography.labelMedium,
                                color = statusColor
                            )
                        }
                        Icon(if (expanded) Icons.Rounded.ExpandLess else Icons.Rounded.ExpandMore, contentDescription = null)
                    }

                    Text(
                        (if (fa) eval.reasonsFa else eval.reasonsEn).joinToString(" "),
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )

                    AnimatedVisibility(visible = expanded) {
                        Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                            HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
                            ProtocolLine(tr("Objective", "هدف اصلی"), if (fa) spec.objectiveFa else spec.objectiveEn)
                            ProtocolLine(tr("Target Population", "جمعیت هدف"), if (fa) spec.targetPopulationFa else spec.targetPopulationEn)
                            ProtocolLine(tr("Calorie Distribution", "قانون کالری"), if (fa) spec.calorieRuleFa else spec.calorieRuleEn)
                            ProtocolLine(tr("Macro Structure", "ساختار درشت‌مغذی"), if (fa) spec.macroRuleFa else spec.macroRuleEn)
                            ProtocolLine(tr("Meal Timing", "زمان‌بندی وعده‌ها"), if (fa) spec.mealTimingFa else spec.mealTimingEn)
                            ProtocolLine(tr("Expected Outcomes", "نتایج مورد انتظار"), if (fa) spec.expectedOutcomesFa else spec.expectedOutcomesEn)
                            ProtocolLine(tr("Monitoring", "معیار پایش"), if (fa) spec.monitoringCriteriaFa else spec.monitoringCriteriaEn)
                            ProtocolLine(
                                tr("Contraindications & Safety", "موارد منع مصرف و ایمنی"),
                                (if (fa) spec.contraindicationsFa else spec.contraindicationsEn).joinToString(" • ")
                            )
                            if (spec.id.isSelectableProtocol) {
                                Surface(
                                    color = MaterialTheme.colorScheme.surfaceContainerHigh,
                                    shape = RoundedCornerShape(12.dp),
                                    modifier = Modifier.fillMaxWidth()
                                ) {
                                    Text(
                                        tr(
                                            "Preview at ${coach.energyResult.targetDailyKcal} kcal: P ${eval.macroPreview.proteinG}g · C ${eval.macroPreview.carbsG}g · F ${eval.macroPreview.totalFatG}g",
                                            "پیش‌نمایش در ${coach.energyResult.targetDailyKcal} کالری: پروتئین ${eval.macroPreview.proteinG}گ · کربو ${eval.macroPreview.carbsG}گ · چربی ${eval.macroPreview.totalFatG}گ"
                                        ),
                                        style = MaterialTheme.typography.labelMedium,
                                        color = PeachAccent,
                                        modifier = Modifier.padding(10.dp)
                                    )
                                }
                                if (eval.status != EligibilityStatus.CONTRAINDICATED && !isActive) {
                                    GymPillButton(
                                        text = tr("Activate Protocol", "فعال‌سازی این پروتکل"),
                                        onClick = { onActivateProtocol(spec.id) },
                                        modifier = Modifier.fillMaxWidth().testTag("activate_protocol_${spec.id.name}"),
                                        height = 44.dp
                                    )
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

@Composable
private fun ProtocolLine(label: String, body: String) {
    Column(verticalArrangement = Arrangement.spacedBy(2.dp)) {
        Text(label, style = MaterialTheme.typography.labelSmall, color = PeachAccent)
        Text(body, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurface)
    }
}

@Composable
fun CoachProfileScreeningTab(
    coach: SmartCoachState,
    onSaveProfile: (
        BiologicalSex, Int, Int, Int, Double?, ActivityTier, TrainingExperience,
        FitnessGoal, BmrFormulaMode, Set<MedicalFlag>, Int, Float?
    ) -> Unit
) {
    val fa = isPersian()
    val current = coach.athleteProfile

    var sex by remember(current) { mutableStateOf(current.sex) }
    var ageStr by remember(current) { mutableStateOf(current.ageYears.toString()) }
    var weightStr by remember(current) { mutableStateOf(current.weightKg.roundToInt().toString()) }
    var heightStr by remember(current) { mutableStateOf(current.heightCm.roundToInt().toString()) }
    var bfStr by remember(current) { mutableStateOf(current.bodyFatPct?.toString().orEmpty()) }
    var activity by remember(current) { mutableStateOf(current.activityTier) }
    var experience by remember(current) { mutableStateOf(current.experience) }
    var goal by remember(current) { mutableStateOf(current.goal) }
    var formula by remember(current) { mutableStateOf(current.preferredFormula) }
    var daysPerWeek by remember(current) { mutableIntStateOf(current.targetDaysPerWeek) }
    var customRateEnabled by remember(current) { mutableStateOf(current.targetWeeklyChangePct != null) }
    var customRatePct by remember(current) { mutableFloatStateOf((current.targetWeeklyChangePct ?: -0.5).toFloat()) }
    var flags by remember(current) { mutableStateOf(current.medicalFlags) }

    LazyColumn(
        modifier = Modifier.fillMaxSize(),
        contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 8.dp, bottom = 48.dp),
        verticalArrangement = Arrangement.spacedBy(12.dp)
    ) {
        item {
            GymCard(modifier = Modifier.fillMaxWidth()) {
                Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                    Text(tr("Biological & Body Metrics", "مشخصات زیستی و بدنی"), style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                    SingleChoiceSegmentedButtonRow(modifier = Modifier.fillMaxWidth()) {
                        BiologicalSex.entries.forEachIndexed { idx, s ->
                            SegmentedButton(
                                selected = sex == s,
                                onClick = { sex = s },
                                shape = SegmentedButtonDefaults.itemShape(idx, BiologicalSex.entries.size)
                            ) { Text(if (fa) s.labelFa else s.labelEn) }
                        }
                    }
                    Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        OutlinedTextField(value = ageStr, onValueChange = { ageStr = it }, label = { Text(tr("Age", "سن")) }, keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Number), singleLine = true, modifier = Modifier.weight(1f))
                        OutlinedTextField(value = weightStr, onValueChange = { weightStr = it }, label = { Text(tr("Weight kg", "وزن (ک‌گ)")) }, keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Number), singleLine = true, modifier = Modifier.weight(1f))
                    }
                    Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        OutlinedTextField(value = heightStr, onValueChange = { heightStr = it }, label = { Text(tr("Height cm", "قد (س‌م)")) }, keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Number), singleLine = true, modifier = Modifier.weight(1f))
                        OutlinedTextField(value = bfStr, onValueChange = { bfStr = it }, label = { Text(tr("Body Fat % (opt)", "درصد چربی (اختیاری)")) }, keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Decimal), singleLine = true, modifier = Modifier.weight(1f))
                    }
                }
            }
        }

        item {
            GymCard(modifier = Modifier.fillMaxWidth()) {
                Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                    Text(tr("Goal, Experience & Formula", "هدف، سابقه تمرین و معادله"), style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                    Text(tr("Goal", "هدف"), style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    LazyRow(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                        items(FitnessGoal.entries) { g ->
                            FilterChip(selected = goal == g, onClick = { goal = g }, label = { Text(if (fa) g.labelFa else g.labelEn) })
                        }
                    }
                    Text(tr("Training Experience", "سابقه تمرین"), style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    LazyRow(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                        items(TrainingExperience.entries) { exp ->
                            FilterChip(selected = experience == exp, onClick = { experience = exp }, label = { Text(if (fa) exp.labelFa else exp.labelEn) })
                        }
                    }
                    Text(tr("Activity Level (PAL)", "سطح فعالیت روزانه"), style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    LazyRow(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                        items(ActivityTier.entries) { act ->
                            FilterChip(selected = activity == act, onClick = { activity = act }, label = { Text("${if (fa) act.labelFa else act.labelEn} (${act.pal})") })
                        }
                    }
                    Text(tr("Weekly Training Days: $daysPerWeek", "تعداد جلسات هفتگی: $daysPerWeek"), style = MaterialTheme.typography.labelLarge)
                    Slider(value = daysPerWeek.toFloat(), onValueChange = { daysPerWeek = it.roundToInt() }, valueRange = 2f..6f, steps = 3)

                    Text(tr("BMR Equation", "معادله متابولیسم پایه"), style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    LazyRow(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                        items(BmrFormulaMode.entries) { m ->
                            FilterChip(selected = formula == m, onClick = { formula = m }, label = { Text(if (fa) m.labelFa else m.labelEn) })
                        }
                    }

                    Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                        Text(tr("Custom weekly weight-change rate", "تنظیم دستی نرخ تغییر وزن هفتگی"), style = MaterialTheme.typography.bodyMedium)
                        Switch(checked = customRateEnabled, onCheckedChange = { customRateEnabled = it })
                    }
                    if (customRateEnabled) {
                        Text(
                            tr(
                                "Rate: ${String.format(Locale.ROOT, "%+.2f", customRatePct)}% body weight / week",
                                "نرخ هدف: ${String.format(Locale.ROOT, "%+.2f", customRatePct)}٪ وزن بدن در هفته"
                            ),
                            style = MaterialTheme.typography.labelLarge,
                            color = PeachAccent
                        )
                        Slider(value = customRatePct, onValueChange = { customRatePct = (it * 20).roundToInt() / 20f }, valueRange = -1.0f..0.5f)
                    }
                }
            }
        }

        item {
            GymCard(modifier = Modifier.fillMaxWidth()) {
                Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                    Text(tr("PAR-Q+ & Clinical Safety Screening", "غربالگری ایمنی پزشکی (PAR-Q+)"), style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                    Text(
                        tr("Any checked conditions automatically protect calorie floors and block unsafe diets.", "تیک زدن هر مورد به‌صورت خودکار رژیم‌های پرخطر را مسدود و کف ایمنی انرژی را اعمال می‌کند."),
                        style = MaterialTheme.typography.bodySmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                    MedicalFlag.entries.forEach { flag ->
                        val checked = flags.contains(flag)
                        Row(
                            modifier = Modifier
                                .fillMaxWidth()
                                .clip(RoundedCornerShape(10.dp))
                                .clickable { flags = if (checked) flags - flag else flags + flag }
                                .padding(vertical = 4.dp),
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Checkbox(checked = checked, onCheckedChange = { c -> flags = if (c) flags + flag else flags - flag })
                            Text(if (fa) flag.labelFa else flag.labelEn, style = MaterialTheme.typography.bodyMedium, modifier = Modifier.weight(1f))
                        }
                    }
                }
            }
        }

        item {
            GymPillButton(
                text = tr("Recalculate & Save Science Profile", "ذخیره و بازمحاسبه علمی برنامه"),
                icon = Icons.Rounded.Science,
                onClick = {
                    onSaveProfile(
                        sex,
                        ageStr.toIntOrNull() ?: current.ageYears,
                        weightStr.toIntOrNull() ?: current.weightKg.roundToInt(),
                        heightStr.toIntOrNull() ?: current.heightCm.roundToInt(),
                        bfStr.toDoubleOrNull(),
                        activity,
                        experience,
                        goal,
                        formula,
                        flags,
                        daysPerWeek,
                        if (customRateEnabled) customRatePct else null
                    )
                },
                modifier = Modifier.fillMaxWidth().testTag("save_science_profile_button")
            )
        }
    }
}
