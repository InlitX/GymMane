package com.gymmane.app.domain.science

import kotlinx.serialization.Serializable

@Serializable
enum class AppLanguage(val code: String, val label: String) {
    EN("EN", "English"),
    FA("FA", "فارسی")
}

@Serializable
enum class BiologicalSex(val labelEn: String, val labelFa: String) {
    MALE("Male", "مرد"),
    FEMALE("Female", "زن")
}

@Serializable
enum class ActivityTier(
    val pal: Double,
    val labelEn: String,
    val labelFa: String,
    val descEn: String,
    val descFa: String
) {
    SEDENTARY(1.20, "Sedentary", "کم‌تحرک", "Desk job, minimal daily walking", "کار پشت‌میزی، پیاده‌روی روزانه بسیار کم"),
    LIGHT(1.375, "Lightly Active", "فعالیت سبک", "Light movement or 1-2 sessions/wk", "تحرک روزانه سبک یا ۱ تا ۲ جلسه تمرین"),
    MODERATE(1.55, "Moderately Active", "فعالیت متوسط", "Active lifestyle or 3-4 sessions/wk", "سبک زندگی فعال یا ۳ تا ۴ جلسه تمرین"),
    ACTIVE(1.725, "Very Active", "پرتحرک", "Physical job or 5-6 intense sessions/wk", "شغل پرتحرک یا ۵ تا ۶ جلسه تمرین سنگین"),
    VERY_ACTIVE(1.90, "Athlete / High Output", "ورزشکار حرفه‌ای", "Twice-daily training or heavy labor", "تمرین دو نوبت در روز یا فعالیت بدنی شدید")
}

@Serializable
enum class TrainingExperience(
    val labelEn: String,
    val labelFa: String,
    val recommendedDaysMin: Int,
    val recommendedDaysMax: Int
) {
    NOVICE("Novice (<6 mo)", "مبتدی (کمتر از ۶ ماه)", 2, 3),
    INTERMEDIATE("Intermediate (6-24 mo)", "متوسط (۶ تا ۲۴ ماه)", 3, 4),
    ADVANCED("Advanced (2+ yrs)", "پیشرفته (بیش از ۲ سال)", 4, 6)
}

@Serializable
enum class FitnessGoal(val labelEn: String, val labelFa: String) {
    FAT_LOSS("Fat Loss", "کاهش چربی"),
    MUSCLE_GAIN("Muscle Gain", "افزایش عضله"),
    RECOMPOSITION("Body Recomposition", "بازآرایی ترکیب بدنی"),
    STRENGTH("Maximal Strength", "افزایش قدرت"),
    ENDURANCE("Endurance & Stamina", "استقامت قلبی‌عروقی"),
    MAINTENANCE("Health & Maintenance", "تثبیت و سلامت")
}

@Serializable
enum class BmrFormulaMode(val labelEn: String, val labelFa: String) {
    AUTO("Auto (Evidence-Selected)", "خودکار (انتخاب علمی)"),
    MIFFLIN_ST_JEOR("Mifflin-St Jeor (1990)", "میفلین-سنت جئور (۱۹۹۰)"),
    KATCH_MCARDLE("Katch-McArdle (FFM)", "کچ-مک‌آردل (توده بدون چربی)"),
    CUNNINGHAM("Cunningham (Athletes)", "کانینگهام (ورزشکاران)")
}

@Serializable
enum class MedicalFlag(
    val labelEn: String,
    val labelFa: String,
    val isExerciseRedFlag: Boolean = false
) {
    CARDIAC_SYMPTOMS("Chest pain, syncope, or unexplained dizziness", "درد قفسه سینه، غش یا سرگیجه بی‌دلیل", true),
    HYPERTENSION_UNCONTROLLED("Uncontrolled high blood pressure", "فشار خون بالا و کنترل‌نشده", true),
    PREGNANCY_OR_LACTATION("Pregnancy or breastfeeding", "بارداری یا شیردهی", false),
    EATING_DISORDER_HISTORY("History of disordered eating", "سابقه اختلالات خوردن", false),
    DIABETES_INSULIN_OR_SGLT2("Diabetes on insulin, sulfonylureas, or SGLT-2", "دیابت با مصرف انسولین، سولفونیل‌اوره یا SGLT-2", false),
    RENAL_OR_HEPATIC_DISEASE("Kidney, liver, or pancreatitis history", "سابقه بیماری کلیوی، کبدی یا پانکراتیت", false),
    JOINT_PAIN_BACK_KNEE_SHOULDER("Recurring knee, lower-back, or shoulder pain", "درد مکرر زانو، کمر یا شانه", false),
    UNDER_18("Under 18 years old", "زیر ۱۸ سال", false)
}

data class AthleteProfileInput(
    val sex: BiologicalSex = BiologicalSex.MALE,
    val ageYears: Int = 28,
    val weightKg: Double = 75.0,
    val heightCm: Double = 178.0,
    val bodyFatPct: Double? = null,
    val activityTier: ActivityTier = ActivityTier.MODERATE,
    val experience: TrainingExperience = TrainingExperience.INTERMEDIATE,
    val goal: FitnessGoal = FitnessGoal.RECOMPOSITION,
    val targetWeeklyChangePct: Double? = null, // negative for loss, positive for gain
    val preferredFormula: BmrFormulaMode = BmrFormulaMode.AUTO,
    val medicalFlags: Set<MedicalFlag> = emptySet(),
    val targetDaysPerWeek: Int = 4
) {
    fun validated(): AthleteProfileInput = copy(
        ageYears = ageYears.coerceIn(13, 95),
        weightKg = weightKg.coerceIn(32.0, 260.0),
        heightCm = heightCm.coerceIn(120.0, 235.0),
        bodyFatPct = bodyFatPct?.coerceIn(3.5, 60.0),
        targetDaysPerWeek = targetDaysPerWeek.coerceIn(2, 6)
    )
}

@Serializable
data class NutrientProfile(
    val calories: Double = 0.0,
    val proteinG: Double = 0.0,
    val carbsG: Double = 0.0,
    val fiberG: Double = 0.0,
    val totalFatG: Double = 0.0,
    val saturatedFatG: Double = 0.0,
    val unsaturatedFatG: Double = 0.0,
    // Vitamins
    val vitaminAUg: Double = 0.0,
    val vitaminCMg: Double = 0.0,
    val vitaminDUg: Double = 0.0,
    val vitaminEMg: Double = 0.0,
    val vitaminKUg: Double = 0.0,
    val thiaminMg: Double = 0.0,
    val riboflavinMg: Double = 0.0,
    val niacinMg: Double = 0.0,
    val vitaminB6Mg: Double = 0.0,
    val folateUg: Double = 0.0,
    val vitaminB12Ug: Double = 0.0,
    val cholineMg: Double = 0.0,
    // Macrominerals
    val calciumMg: Double = 0.0,
    val magnesiumMg: Double = 0.0,
    val phosphorusMg: Double = 0.0,
    val potassiumMg: Double = 0.0,
    val sodiumMg: Double = 0.0,
    // Trace minerals
    val ironMg: Double = 0.0,
    val zincMg: Double = 0.0,
    val copperUg: Double = 0.0,
    val seleniumUg: Double = 0.0
) {
    operator fun plus(other: NutrientProfile): NutrientProfile = NutrientProfile(
        calories = calories + other.calories,
        proteinG = proteinG + other.proteinG,
        carbsG = carbsG + other.carbsG,
        fiberG = fiberG + other.fiberG,
        totalFatG = totalFatG + other.totalFatG,
        saturatedFatG = saturatedFatG + other.saturatedFatG,
        unsaturatedFatG = unsaturatedFatG + other.unsaturatedFatG,
        vitaminAUg = vitaminAUg + other.vitaminAUg,
        vitaminCMg = vitaminCMg + other.vitaminCMg,
        vitaminDUg = vitaminDUg + other.vitaminDUg,
        vitaminEMg = vitaminEMg + other.vitaminEMg,
        vitaminKUg = vitaminKUg + other.vitaminKUg,
        thiaminMg = thiaminMg + other.thiaminMg,
        riboflavinMg = riboflavinMg + other.riboflavinMg,
        niacinMg = niacinMg + other.niacinMg,
        vitaminB6Mg = vitaminB6Mg + other.vitaminB6Mg,
        folateUg = folateUg + other.folateUg,
        vitaminB12Ug = vitaminB12Ug + other.vitaminB12Ug,
        cholineMg = cholineMg + other.cholineMg,
        calciumMg = calciumMg + other.calciumMg,
        magnesiumMg = magnesiumMg + other.magnesiumMg,
        phosphorusMg = phosphorusMg + other.phosphorusMg,
        potassiumMg = potassiumMg + other.potassiumMg,
        sodiumMg = sodiumMg + other.sodiumMg,
        ironMg = ironMg + other.ironMg,
        zincMg = zincMg + other.zincMg,
        copperUg = copperUg + other.copperUg,
        seleniumUg = seleniumUg + other.seleniumUg
    )

    operator fun times(factor: Double): NutrientProfile = NutrientProfile(
        calories = calories * factor,
        proteinG = proteinG * factor,
        carbsG = carbsG * factor,
        fiberG = fiberG * factor,
        totalFatG = totalFatG * factor,
        saturatedFatG = saturatedFatG * factor,
        unsaturatedFatG = unsaturatedFatG * factor,
        vitaminAUg = vitaminAUg * factor,
        vitaminCMg = vitaminCMg * factor,
        vitaminDUg = vitaminDUg * factor,
        vitaminEMg = vitaminEMg * factor,
        vitaminKUg = vitaminKUg * factor,
        thiaminMg = thiaminMg * factor,
        riboflavinMg = riboflavinMg * factor,
        niacinMg = niacinMg * factor,
        vitaminB6Mg = vitaminB6Mg * factor,
        folateUg = folateUg * factor,
        vitaminB12Ug = vitaminB12Ug * factor,
        cholineMg = cholineMg * factor,
        calciumMg = calciumMg * factor,
        magnesiumMg = magnesiumMg * factor,
        phosphorusMg = phosphorusMg * factor,
        potassiumMg = potassiumMg * factor,
        sodiumMg = sodiumMg * factor,
        ironMg = ironMg * factor,
        zincMg = zincMg * factor,
        copperUg = copperUg * factor,
        seleniumUg = seleniumUg * factor
    )
}

enum class MicroCategory(val labelEn: String, val labelFa: String) {
    VITAMIN("Vitamins", "ویتامین‌ها"),
    MACROMINERAL("Major Minerals", "مواد معدنی اصلی"),
    TRACE_MINERAL("Trace Minerals", "مواد معدنی کمیاب")
}

enum class MicroStatus(val labelEn: String, val labelFa: String) {
    LOW_RISK("Low Intake (<70% DRI)", "کمبود احتمالی (کمتر از ۷۰٪)"),
    ADEQUATE("Adequate", "مناسب"),
    HIGH_NEAR_UL("High (Near UL)", "نزدیک حد مجاز بالا"),
    EXCEEDS_UL("Exceeds Upper Limit (UL)", "بیش از حد مجاز ایمن (UL)")
}

data class MicronutrientEvaluation(
    val key: String,
    val nameEn: String,
    val nameFa: String,
    val category: MicroCategory,
    val unit: String,
    val intake: Double,
    val targetRdaOrAi: Double,
    val upperLimit: Double?,
    val percentOfTarget: Int,
    val status: MicroStatus,
    val citation: String
)

data class WeightTrendPoint(
    val timestampMs: Long,
    val weightKg: Double
)

data class EnergyCalculationResult(
    val bmrKcal: Int,
    val formulaUsed: BmrFormulaMode,
    val formulaCitation: String,
    val baselineTdeeKcal: Int,
    val loggedExerciseAvgKcal: Int,
    val effectiveTdeeKcal: Int,
    val rawGoalDeltaKcal: Int,
    val emaFeedbackDeltaKcal: Int,
    val targetDailyKcal: Int,
    val targetWeeklyChangeKg: Double,
    val safetyFloorKcal: Int,
    val safetyFloorApplied: Boolean,
    val uncertaintyPct: Int = 10,
    val medicalWarningEn: String? = null,
    val medicalWarningFa: String? = null,
    val explanationEn: String,
    val explanationFa: String
)

data class MacroTargets(
    val proteinG: Int,
    val carbsG: Int,
    val totalFatG: Int,
    val maxSaturatedFatG: Int,
    val minUnsaturatedFatG: Int,
    val fiberG: Int,
    val waterMl: Int,
    val rationaleEn: String,
    val rationaleFa: String
)
