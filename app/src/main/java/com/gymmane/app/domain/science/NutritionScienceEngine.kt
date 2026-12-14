package com.gymmane.app.domain.science

import kotlin.math.abs
import kotlin.math.roundToInt

/**
 * Pure Kotlin Nutrition, Energy & Micronutrient Calculation Engine.
 * Zero Android dependencies so every equation and safety guardrail is unit-testable and reproducible.
 */
object NutritionScienceEngine {

    /**
     * Resolves BMR formula according to evidence-based selection rules or user override.
     */
    fun selectFormula(profile: AthleteProfileInput): BmrFormulaMode {
        val p = profile.validated()
        if (p.preferredFormula != BmrFormulaMode.AUTO) {
            return if ((p.preferredFormula == BmrFormulaMode.KATCH_MCARDLE || p.preferredFormula == BmrFormulaMode.CUNNINGHAM) && p.bodyFatPct == null) {
                BmrFormulaMode.MIFFLIN_ST_JEOR
            } else {
                p.preferredFormula
            }
        }
        return when {
            p.bodyFatPct != null && p.experience != TrainingExperience.NOVICE -> BmrFormulaMode.CUNNINGHAM
            p.bodyFatPct != null -> BmrFormulaMode.KATCH_MCARDLE
            else -> BmrFormulaMode.MIFFLIN_ST_JEOR
        }
    }

    fun calculateBmr(profile: AthleteProfileInput): Pair<Double, BmrFormulaMode> {
        val p = profile.validated()
        val formula = selectFormula(p)
        val lbmKg = p.bodyFatPct?.let { bf -> p.weightKg * (1.0 - bf / 100.0) }

        val bmr = when (formula) {
            BmrFormulaMode.MIFFLIN_ST_JEOR -> {
                val sexConst = if (p.sex == BiologicalSex.MALE) 5.0 else -161.0
                (10.0 * p.weightKg) + (6.25 * p.heightCm) - (5.0 * p.ageYears) + sexConst
            }
            BmrFormulaMode.KATCH_MCARDLE -> {
                val ffm = lbmKg ?: p.weightKg * 0.80
                370.0 + (21.6 * ffm)
            }
            BmrFormulaMode.CUNNINGHAM, BmrFormulaMode.AUTO -> {
                val ffm = lbmKg ?: p.weightKg * 0.80
                500.0 + (22.0 * ffm)
            }
        }
        return bmr.coerceAtLeast(800.0) to formula
    }

    /**
     * Compendium of Physical Activities (Ainsworth et al.) energy expenditure:
     * Net/Gross kcal = MET * weight(kg) * duration(hours)
     */
    fun calculateExerciseKcal(met: Double, weightKg: Double, durationMinutes: Int): Int {
        if (met <= 0 || weightKg <= 0 || durationMinutes <= 0) return 0
        return (met * weightKg * (durationMinutes / 60.0)).roundToInt()
    }

    /**
     * Computes individualized energy targets without arbitrary universal deficits (e.g., never fixed -500/-1000).
     * Combines body-mass percentage targets, BF%-aware energy partitioning, safety floors, and 7-14d EMA feedback.
     */
    fun calculateEnergyAndTargets(
        profile: AthleteProfileInput,
        recentDailyExerciseAvgKcal: Int = 0,
        weightHistory: List<WeightTrendPoint> = emptyList()
    ): EnergyCalculationResult {
        val p = profile.validated()
        val (bmrRaw, formulaUsed) = calculateBmr(p)
        val bmr = bmrRaw.roundToInt()
        val baselineTdee = (bmrRaw * p.activityTier.pal).roundToInt()

        // Avoid double-counting exercise: if activityTier already accounts for training, only add surplus exercise
        // above standard tier baseline or use PAL-adjusted expenditure gracefully.
        val additionalExercise = (recentDailyExerciseAvgKcal * 0.35).roundToInt().coerceIn(0, 650)
        val effectiveTdee = baselineTdee + additionalExercise

        val bmi = p.weightKg / ((p.heightCm / 100.0) * (p.heightCm / 100.0))

        // Determine biologically appropriate weekly rate (% body weight / week)
        val defaultWeeklyPct = when (p.goal) {
            FitnessGoal.FAT_LOSS -> {
                val bf = p.bodyFatPct ?: if (bmi >= 30.0) 32.0 else if (bmi >= 25.0) 24.0 else 17.0
                when {
                    bf >= 30.0 -> -0.85
                    bf >= 22.0 -> -0.60
                    else -> -0.40
                }
            }
            FitnessGoal.MUSCLE_GAIN -> when (p.experience) {
                TrainingExperience.NOVICE -> 0.35
                TrainingExperience.INTERMEDIATE -> 0.25
                TrainingExperience.ADVANCED -> 0.15
            }
            FitnessGoal.RECOMPOSITION -> if ((p.bodyFatPct ?: 20.0) > 20.0) -0.15 else 0.0
            FitnessGoal.STRENGTH -> 0.12
            FitnessGoal.ENDURANCE, FitnessGoal.MAINTENANCE -> 0.0
        }

        val clampedWeeklyPct = (p.targetWeeklyChangePct ?: defaultWeeklyPct).coerceIn(-1.0, 0.5)
        val targetWeeklyKg = p.weightKg * (clampedWeeklyPct / 100.0)

        // ~7700 kcal/kg tissue heuristic attenuated for leaner individuals to protect lean mass
        val energyDensityKcalPerKg = if (clampedWeeklyPct < 0 && (p.bodyFatPct ?: 20.0) < 15.0) 6800.0 else 7700.0
        val rawGoalDelta = ((targetWeeklyKg * energyDensityKcalPerKg) / 7.0).roundToInt()
            .coerceIn(-850, 500)

        // Dynamic EMA Weight-Trend Feedback (requires >= 14 days of history & >= 4 measurements)
        val emaAdjustment = computeEmaCalorieAdjustment(
            weightHistory = weightHistory,
            expectedWeeklyKg = targetWeeklyKg
        )

        val minSafeKcal = maxOf(
            (bmr * 0.85).roundToInt(),
            if (p.sex == BiologicalSex.FEMALE) 1200 else 1500
        )

        var targetKcal = effectiveTdee + rawGoalDelta + emaAdjustment
        var safetyApplied = false
        if (p.medicalFlags.contains(MedicalFlag.PREGNANCY_OR_LACTATION) ||
            p.medicalFlags.contains(MedicalFlag.UNDER_18)
        ) {
            // Do not prescribe energy deficits for pregnancy/lactation or minors without clinical supervision
            if (targetKcal < effectiveTdee) {
                targetKcal = effectiveTdee
                safetyApplied = true
            }
        } else if (bmi < 18.5 && targetKcal < effectiveTdee) {
            targetKcal = effectiveTdee
            safetyApplied = true
        } else if (targetKcal < minSafeKcal) {
            targetKcal = minSafeKcal
            safetyApplied = true
        }

        val medicalWarnEn = buildMedicalWarningEn(p, bmi, safetyApplied)
        val medicalWarnFa = buildMedicalWarningFa(p, bmi, safetyApplied)

        val citation = ScientificReferenceRegistry.bmrFormulas[formulaUsed]?.citation ?: ""
        val expEn = buildString {
            append("BMR ($bmr kcal) calculated via ${formulaUsed.labelEn} [$citation]. ")
            append("Multiplied by PAL ${p.activityTier.pal} (${p.activityTier.labelEn}) = $baselineTdee kcal baseline TDEE")
            if (additionalExercise > 0) append(" + $additionalExercise kcal exercise buffer = $effectiveTdee kcal")
            append(". Goal delta ${if (rawGoalDelta >= 0) "+" else ""}$rawGoalDelta kcal/day targets ${String.format("%.2f", targetWeeklyKg)} kg/wk (${String.format("%.2f", clampedWeeklyPct)}% BW/wk).")
            if (emaAdjustment != 0) append(" Trend feedback applied ${if (emaAdjustment > 0) "+" else ""}$emaAdjustment kcal based on 14-day weight trajectory.")
            if (safetyApplied) append(" Safety floor ($minSafeKcal kcal / no deficit under clinical restriction) protected energy adequacy.")
        }
        val expFa = buildString {
            append("متابولیسم پایه ($bmr کالری) با معادله ${formulaUsed.labelFa} محاسبه شد. ")
            append("ضربدر ضریب فعالیت ${p.activityTier.pal} (${p.activityTier.labelFa}) برابر $baselineTdee کالری مصرف روزانه پایه است")
            if (additionalExercise > 0) append(" و با افزودن $additionalExercise کالری تعدیل تمرین، کل مصرف به $effectiveTdee کالری می‌رسد")
            append(". تغییر هدف ${if (rawGoalDelta >= 0) "+" else ""}$rawGoalDelta کالری در روز متناسب با نرخ هفتگی ${String.format("%.2f", clampedWeeklyPct)}٪ وزن بدن تنظیم شده است.")
            if (emaAdjustment != 0) append(" بر اساس روند ۱۴ روزه وزن، تعدیل هوشمند ${if (emaAdjustment > 0) "+" else ""}$emaAdjustment کالری اعمال شد.")
            if (safetyApplied) append(" کف ایمنی انرژی ($minSafeKcal کالری یا منع کاهش وزن در شرایط حساس) برای پیشگیری از کمبود شدید فعال شد.")
        }

        return EnergyCalculationResult(
            bmrKcal = bmr,
            formulaUsed = formulaUsed,
            formulaCitation = citation,
            baselineTdeeKcal = baselineTdee,
            loggedExerciseAvgKcal = additionalExercise,
            effectiveTdeeKcal = effectiveTdee,
            rawGoalDeltaKcal = rawGoalDelta,
            emaFeedbackDeltaKcal = emaAdjustment,
            targetDailyKcal = targetKcal,
            targetWeeklyChangeKg = targetWeeklyKg,
            safetyFloorKcal = minSafeKcal,
            safetyFloorApplied = safetyApplied,
            medicalWarningEn = medicalWarnEn,
            medicalWarningFa = medicalWarnFa,
            explanationEn = expEn,
            explanationFa = expFa
        )
    }

    /**
     * Compares observed 7-day vs prior 7-day EMA weight change against expected weekly change.
     * Adjusts ±50 to ±150 kcal only when trend spans >=14 days and deviates >30% (and >=0.15 kg/wk).
     */
    fun computeEmaCalorieAdjustment(
        weightHistory: List<WeightTrendPoint>,
        expectedWeeklyKg: Double
    ): Int {
        if (weightHistory.size < 4) return 0
        val sorted = weightHistory.sortedBy { it.timestampMs }
        val spanDays = (sorted.last().timestampMs - sorted.first().timestampMs) / (1000.0 * 60 * 60 * 24)
        if (spanDays < 13.0) return 0

        val recentCutoff = sorted.last().timestampMs - (7L * 24 * 60 * 60 * 1000)
        val prevCutoff = recentCutoff - (7L * 24 * 60 * 60 * 1000)

        val recentAvg = sorted.filter { it.timestampMs >= recentCutoff }.map { it.weightKg }.average()
        val prevAvg = sorted.filter { it.timestampMs in prevCutoff until recentCutoff }.map { it.weightKg }.average()
        if (recentAvg.isNaN() || prevAvg.isNaN()) return 0

        val observedWeeklyKg = recentAvg - prevAvg
        val divergenceKg = observedWeeklyKg - expectedWeeklyKg
        val threshold = maxOf(0.15, abs(expectedWeeklyKg) * 0.30)

        return when {
            divergenceKg > threshold -> -((divergenceKg * 150.0).roundToInt().coerceIn(50, 150))
            divergenceKg < -threshold -> ((abs(divergenceKg) * 150.0).roundToInt().coerceIn(50, 150))
            else -> 0
        }
    }

    fun calculateMacroTargets(
        profile: AthleteProfileInput,
        targetKcal: Int,
        protocolProteinPerKg: Double? = null,
        protocolCarbRatio: Double? = null,
        protocolFatRatio: Double? = null,
        protocolMaxCarbG: Int? = null
    ): MacroTargets {
        val p = profile.validated()
        val lbmKg = p.bodyFatPct?.let { p.weightKg * (1.0 - it / 100.0) } ?: (p.weightKg * 0.80)

        val proteinPerKg = protocolProteinPerKg ?: when (p.goal) {
            FitnessGoal.FAT_LOSS -> 2.1 // ISSN 1.8-2.4 g/kg / 2.3-3.1 g/kg FFM protection
            FitnessGoal.MUSCLE_GAIN, FitnessGoal.RECOMPOSITION, FitnessGoal.STRENGTH -> 1.85
            FitnessGoal.ENDURANCE -> 1.6
            FitnessGoal.MAINTENANCE -> 1.4
        }
        val minProteinFloor = (p.weightKg * 1.2).roundToInt()
        val proteinFromFfm = if (p.goal == FitnessGoal.FAT_LOSS) (lbmKg * 2.4).roundToInt() else 0
        val proteinG = maxOf(minProteinFloor, maxOf((p.weightKg * proteinPerKg).roundToInt(), proteinFromFfm))
            .coerceAtMost((targetKcal * 0.40 / 4.0).roundToInt())

        val minFatG = maxOf((p.weightKg * 0.6).roundToInt(), (targetKcal * 0.20 / 9.0).roundToInt())
        val proteinKcal = proteinG * 4

        val (carbsG, fatG) = if (protocolMaxCarbG != null) {
            val cappedC = protocolMaxCarbG.coerceAtMost(((targetKcal - proteinKcal - minFatG * 9) / 4).coerceAtLeast(15))
            val remFat = ((targetKcal - proteinKcal - cappedC * 4) / 9.0).roundToInt().coerceAtLeast(minFatG)
            cappedC to remFat
        } else if (protocolCarbRatio != null && protocolFatRatio != null) {
            val cFromRatio = ((targetKcal * protocolCarbRatio) / 4.0).roundToInt()
            val fFromRatio = ((targetKcal * protocolFatRatio) / 9.0).roundToInt().coerceAtLeast(minFatG)
            val adjustedC = ((targetKcal - proteinKcal - fFromRatio * 9) / 4.0).roundToInt().coerceAtLeast(minOf(130, cFromRatio))
            adjustedC to fFromRatio
        } else {
            val fatKcal = (targetKcal * 0.27).roundToInt().coerceAtLeast(minFatG * 9)
            val f = (fatKcal / 9.0).roundToInt()
            val c = ((targetKcal - proteinKcal - f * 9) / 4.0).roundToInt().coerceAtLeast(80)
            c to f
        }

        // WHO saturated fat < 10% of daily calories; National Academies fiber 14 g per 1,000 kcal
        val maxSatFatG = ((targetKcal * 0.095) / 9.0).roundToInt().coerceAtLeast(8)
        val minUnsatFatG = (fatG - maxSatFatG).coerceAtLeast(0)
        val fiberG = ((targetKcal / 1000.0) * 14.0).roundToInt().coerceIn(22, 55)
        val waterMl = ((p.weightKg * 35.0) + if (p.activityTier.pal >= 1.55) 500.0 else 250.0).roundToInt()

        return MacroTargets(
            proteinG = proteinG,
            carbsG = carbsG,
            totalFatG = fatG,
            maxSaturatedFatG = maxSatFatG,
            minUnsaturatedFatG = minUnsatFatG,
            fiberG = fiberG,
            waterMl = waterMl,
            rationaleEn = "Protein set at ${String.format("%.1f", proteinG / p.weightKg)} g/kg (ISSN); fat preserves hormonal floor (>=0.6 g/kg) with saturated fat <10% kcal (WHO); fiber = 14 g/1000 kcal (DRI).",
            rationaleFa = "پروتئین معادل ${String.format("%.1f", proteinG / p.weightKg)} گرم به ازای هر کیلوگرم (استاندارد ISSN)، چربی با کف ایمنی هورمونی و چربی اشباع کمتر از ۱۰٪ کالری (WHO) و فیبر ۱۴ گرم به ازای هر ۱۰۰۰ کالری (DRI) محاسبه شد."
        )
    }

    /**
     * Evaluates a NutrientProfile (daily, meal, or single food) against National Academies DRI + UL values.
     */
    fun evaluateMicronutrients(
        intake: NutrientProfile,
        sex: BiologicalSex,
        ageYears: Int,
        scaleFactor: Double = 1.0 // e.g., 1.0 for daily, 0.33 for single meal comparison
    ): List<MicronutrientEvaluation> {
        val is51Plus = ageYears >= 51
        return ScientificReferenceRegistry.micronutrientReferences.map { ref ->
            val dailyTarget = when {
                sex == BiologicalSex.MALE && !is51Plus -> ref.male19to50
                sex == BiologicalSex.MALE && is51Plus -> ref.male51Plus
                sex == BiologicalSex.FEMALE && !is51Plus -> ref.female19to50
                else -> ref.female51Plus
            }
            val scaledTarget = (dailyTarget * scaleFactor).coerceAtLeast(0.01)
            val actual = ref.extractor(intake)
            val pct = ((actual / scaledTarget) * 100.0).roundToInt()
            val scaledUl = ref.upperLimit?.let { it * scaleFactor }

            val status = when {
                scaledUl != null && actual > scaledUl -> MicroStatus.EXCEEDS_UL
                scaledUl != null && actual >= scaledUl * 0.85 -> MicroStatus.HIGH_NEAR_UL
                actual < scaledTarget * 0.70 -> MicroStatus.LOW_RISK
                else -> MicroStatus.ADEQUATE
            }

            MicronutrientEvaluation(
                key = ref.key,
                nameEn = ref.nameEn,
                nameFa = ref.nameFa,
                category = ref.category,
                unit = ref.unit,
                intake = actual,
                targetRdaOrAi = scaledTarget,
                upperLimit = scaledUl,
                percentOfTarget = pct,
                status = status,
                citation = ref.citation
            )
        }
    }

    private fun buildMedicalWarningEn(p: AthleteProfileInput, bmi: Double, safetyApplied: Boolean): String? {
        val notes = mutableListOf<String>()
        if (p.medicalFlags.contains(MedicalFlag.CARDIAC_SYMPTOMS) || p.medicalFlags.contains(MedicalFlag.HYPERTENSION_UNCONTROLLED)) {
            notes.add("PAR-Q+ clinical clearance with a physician is advised before strenuous exercise or dietary restriction.")
        }
        if (p.medicalFlags.contains(MedicalFlag.PREGNANCY_OR_LACTATION)) {
            notes.add("Calorie deficits are disabled during pregnancy/lactation; consult an OB/RD for individualized prenatal targets.")
        }
        if (p.medicalFlags.contains(MedicalFlag.EATING_DISORDER_HISTORY)) {
            notes.add("Restrictive dieting and fasting protocols are disabled; consider working with a sports dietitian.")
        }
        if (bmi < 18.5) {
            notes.add("BMI is below 18.5 (underweight); calorie deficits are blocked to protect health.")
        }
        if (safetyApplied && notes.isEmpty()) {
            notes.add("Target calories were raised to the minimum safe energy floor to protect lean mass and micronutrient adequacy.")
        }
        return if (notes.isEmpty()) null else notes.joinToString(" ")
    }

    private fun buildMedicalWarningFa(p: AthleteProfileInput, bmi: Double, safetyApplied: Boolean): String? {
        val notes = mutableListOf<String>()
        if (p.medicalFlags.contains(MedicalFlag.CARDIAC_SYMPTOMS) || p.medicalFlags.contains(MedicalFlag.HYPERTENSION_UNCONTROLLED)) {
            notes.add("پیش از شروع تمرین شدید یا رژیم، دریافت تاییدیه پزشکی (غربالگری PAR-Q+) ضروری است.")
        }
        if (p.medicalFlags.contains(MedicalFlag.PREGNANCY_OR_LACTATION)) {
            notes.add("در دوران بارداری یا شیردهی کسری کالری غیرفعال شده است؛ تنظیم برنامه با متخصص تغذیه توصیه می‌شود.")
        }
        if (p.medicalFlags.contains(MedicalFlag.EATING_DISORDER_HISTORY)) {
            notes.add("رژیم‌های محدودکننده و روزه‌داری متناوب به دلیل سابقه اختلال خوردن غیرفعال شدند.")
        }
        if (bmi < 18.5) {
            notes.add("شاخص توده بدنی کمتر از ۱۸.۵ است؛ کسری کالری برای حفظ سلامت مسدود شد.")
        }
        if (safetyApplied && notes.isEmpty()) {
            notes.add("کف ایمنی کالری برای حفظ توده عضلانی و کفایت ریزمغذی‌ها اعمال شد.")
        }
        return if (notes.isEmpty()) null else notes.joinToString(" ")
    }
}
