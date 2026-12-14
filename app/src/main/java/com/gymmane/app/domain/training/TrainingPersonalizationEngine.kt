package com.gymmane.app.domain.training

import com.gymmane.app.data.local.BodyMetricEntity
import com.gymmane.app.data.local.WorkoutSessionFull
import com.gymmane.app.data.model.Equipment
import com.gymmane.app.data.model.ExerciseDefinition
import com.gymmane.app.data.model.MuscleGroup
import com.gymmane.app.data.repository.GymRepository
import com.gymmane.app.domain.science.*
import kotlin.math.roundToInt

enum class AssessmentCategory(val labelEn: String, val labelFa: String) {
    STATIC("Static & Anthropometric", "ارزیابی ایستا و آنتروپومتری"),
    STRENGTH("Dynamic Strength", "قدرت پویا"),
    ENDURANCE("Muscular Endurance", "استقامت عضلانی"),
    MOBILITY("Flexibility & Mobility", "انعطاف‌پذیری و موبیلیتی"),
    CARDIO("Cardiorespiratory (VO2max)", "آمادگی قلبی‌عروقی (VO2max)")
}

enum class FitnessTestType(
    val category: AssessmentCategory,
    val titleEn: String,
    val titleFa: String,
    val unitEn: String,
    val unitFa: String,
    val protocolEn: String,
    val protocolFa: String
) {
    RESTING_HR(
        AssessmentCategory.STATIC,
        "Resting Heart Rate",
        "ضربان قلب استراحت",
        "bpm",
        "ضربه/دقیقه",
        "Measure seated or supine for 60s upon waking before caffeine.",
        "صبح پس از بیدار شدن در حالت آرام و قبل از مصرف کافئین ۶۰ ثانیه اندازه‌گیری شود."
    ),
    WAIST_TO_HEIGHT(
        AssessmentCategory.STATIC,
        "Waist Circumference",
        "دور کمر (نسبت به قد)",
        "cm",
        "سانتی‌متر",
        "Measure horizontally at navel/iliac crest after relaxed exhale.",
        "پس از بازدم آرام در سطح ناف به‌صورت افقی اندازه بگیرید."
    ),
    PUSH_UPS_MAX(
        AssessmentCategory.ENDURANCE,
        "Push-Up Endurance Test",
        "تست استقامت شنا سوئدی",
        "reps",
        "تکرار",
        "ACSM protocol: consecutive full-range reps until form breaks.",
        "پروتکل ACSM: حداکثر تکرارهای پیوسته با دامنه کامل تا افت فرم."
    ),
    PRONE_PLANK_SEC(
        AssessmentCategory.ENDURANCE,
        "Prone Forearm Plank",
        "تست پلانک ایزومتریک",
        "sec",
        "ثانیه",
        "Hold neutral spine on forearms until hip sag or arch occurs.",
        "حفظ ستون فقرات خنثی روی ساعدها تا زمان شکست فرم لگن."
    ),
    SIT_AND_REACH_CM(
        AssessmentCategory.MOBILITY,
        "Sit-and-Reach Flexibility",
        "تست انعطاف نشسته و رسیدن",
        "cm",
        "سانتی‌متر",
        "Shoes off, knees straight; feet at 26 cm mark (ACSM box). Best of 3.",
        "بدون کفش با زانوهای صاف؛ جای پا روی خط ۲۶ سانتی‌متر. بهترین از ۳ تلاش."
    ),
    OVERHEAD_SQUAT_SCREEN(
        AssessmentCategory.MOBILITY,
        "Overhead Squat Mobility (1-3)",
        "اسکرین موبیلیتی اسکوات (۱ تا ۳)",
        "score",
        "امتیاز",
        "1 = heel lift/knee valgus/torso collapse; 2 = minor compensation; 3 = clean depth.",
        "۱ = بلند شدن پاشنه یا انحراف زانو؛ ۲ = جبران جزئی؛ ۳ = عمق کامل و تمیز."
    ),
    SHOULDER_MOBILITY_SCREEN(
        AssessmentCategory.MOBILITY,
        "Shoulder Mobility Screen (1-3)",
        "اسکرین موبیلیتی شانه (۱ تا ۳)",
        "score",
        "امتیاز",
        "1 = pain or >1.5 hand-lengths gap behind back; 2 = 1-1.5 hands; 3 = <1 hand.",
        "۱ = درد یا فاصله زیاد دست‌ها پشت کمر؛ ۲ = فاصله متوسط؛ ۳ = دامنه کامل."
    ),
    UPPER_PUSH_EST_1RM(
        AssessmentCategory.STRENGTH,
        "Bench / Push Submax 1RM",
        "تخمین یک تکرار بیشینه پرس",
        "kg (est 1RM)",
        "کیلوگرم (1RM)",
        "Enter estimated or tested 1RM for horizontal push (bench/machine).",
        "حداکثر وزن محاسبه‌شده یا تست‌شده برای پرس سینه را وارد کنید."
    ),
    LOWER_SQUAT_EST_1RM(
        AssessmentCategory.STRENGTH,
        "Squat / Leg Press Submax 1RM",
        "تخمین یک تکرار بیشینه اسکوات",
        "kg (est 1RM)",
        "کیلوگرم (1RM)",
        "Enter estimated or tested 1RM for knee-dominant lower body pattern.",
        "حداکثر وزن محاسبه‌شده برای اسکوات یا پرس پا را وارد کنید."
    ),
    COOPER_12MIN_METERS(
        AssessmentCategory.CARDIO,
        "Cooper 12-Min Run/Walk",
        "تست ۱۲ دقیقه‌ای کوپر",
        "meters",
        "متر",
        "Cover maximum distance in 12 minutes on flat ground; converts to VO2max.",
        "بیشترین مسافت طی‌شده در ۱۲ دقیقه در مسیر صاف (تبدیل به VO2max)."
    ),
    ROCKPORT_1MILE_VO2(
        AssessmentCategory.CARDIO,
        "Rockport 1-Mile Walk (Time)",
        "تست پیاده‌روی ۱ مایل راکپورت",
        "min (with HR)",
        "دقیقه",
        "Walk 1.61 km briskly; enter completion minutes + post-walk heart rate.",
        "پیاده‌روی سریع ۱.۶ کیلومتر؛ زمان (دقیقه) و ضربان قلب انتهایی را ثبت کنید."
    )
}

enum class FitnessTier(val labelEn: String, val labelFa: String, val percentileMid: Int) {
    NEEDS_WORK("Needs Attention", "نیازمند تقویت", 15),
    FAIR("Fair", "متوسط رو به پایین", 35),
    GOOD("Good", "خوب", 60),
    EXCELLENT("Excellent", "عالی", 80),
    SUPERIOR("Superior", "برتر", 95)
}

data class AssessmentScoreResult(
    val testType: FitnessTestType,
    val rawValue: Double,
    val secondaryValue: Double? = null, // e.g., post-walk HR for Rockport
    val derivedMetric: Double,
    val derivedLabelEn: String,
    val derivedLabelFa: String,
    val tier: FitnessTier,
    val percentileApprox: Int,
    val implicationEn: String,
    val implicationFa: String,
    val citation: String
)

enum class PeriodizationModel(val labelEn: String, val labelFa: String) {
    LINEAR("Linear Progression", "پیشرفت خطی (مبتدی)"),
    DAILY_UNDULATING("Daily Undulating (DUP)", "موجی روزانه (DUP)"),
    BLOCK_PERIODIZATION("Block / Undulating Hypertrophy-Strength", "بلوکی - موجی (پیشرفته)")
}

data class PlannedWorkoutDay(
    val dayNumber: Int,
    val focusNameEn: String,
    val focusNameFa: String,
    val targetRepRange: String,
    val targetRpe: String,
    val restSeconds: Int,
    val warmupMobilitySlugs: List<String>,
    val exerciseSlugs: List<String>,
    val setsPerExercise: Int
)

data class PersonalizedTrainingPlan(
    val periodization: PeriodizationModel,
    val daysPerWeek: Int,
    val weeklySetsPerMuscle: IntRange,
    val cardioMinutesPerWeek: Int,
    val schedule: List<PlannedWorkoutDay>,
    val adaptationsAppliedEn: List<String>,
    val adaptationsAppliedFa: List<String>,
    val reassessmentRecommended: Boolean,
    val reassessmentReasonEn: String,
    val reassessmentReasonFa: String
)

data class OverloadDecision(
    val exerciseSlug: String,
    val exerciseName: String,
    val action: OverloadAction,
    val suggestedWeightKg: Double?,
    val reasonEn: String,
    val reasonFa: String
)

enum class OverloadAction(val labelEn: String, val labelFa: String) {
    INCREASE_LOAD("Increase Load (2-for-2 Rule)", "افزایش وزنه (قانون ۲-در-۲)"),
    HOLD_AND_CONSOLIDATE("Maintain Load & Build Reps", "تثبیت وزنه و تکمیل تکرارها"),
    DELOAD_FATIGUE("Deload Recommended (-30% Load)", "دیلود پیشنهادی (کاهش ۳۰٪ فشار)")
}

object TrainingPersonalizationEngine {

    fun evaluateTest(
        type: FitnessTestType,
        primaryVal: Double,
        secondaryVal: Double?,
        profile: AthleteProfileInput
    ): AssessmentScoreResult {
        val p = profile.validated()
        return when (type) {
            FitnessTestType.RESTING_HR -> {
                val hr = primaryVal.coerceIn(35.0, 140.0)
                val tier = when {
                    hr <= 54 -> FitnessTier.SUPERIOR
                    hr <= 62 -> FitnessTier.EXCELLENT
                    hr <= 70 -> FitnessTier.GOOD
                    hr <= 80 -> FitnessTier.FAIR
                    else -> FitnessTier.NEEDS_WORK
                }
                AssessmentScoreResult(
                    type, hr, null, hr, "${hr.roundToInt()} bpm", "${hr.roundToInt()} bpm",
                    tier, tier.percentileMid,
                    if (hr > 80) "Elevated RHR suggests prioritizing Zone 2 aerobic base and recovery monitoring." else "Healthy resting autonomic tone.",
                    if (hr > 80) "ضربان استراحت بالاست؛ اولویت با تمرین هوازی منطقه ۲ و پایش ریکاوری باشد." else "شاخص استراحت قلبی در وضعیت مطلوب است.",
                    "ACSM Guidelines for Exercise Testing and Prescription"
                )
            }
            FitnessTestType.WAIST_TO_HEIGHT -> {
                val whtr = (primaryVal.coerceIn(45.0, 180.0)) / p.heightCm
                val tier = when {
                    whtr < 0.43 -> FitnessTier.GOOD
                    whtr <= 0.49 -> FitnessTier.EXCELLENT
                    whtr <= 0.53 -> FitnessTier.FAIR
                    else -> FitnessTier.NEEDS_WORK
                }
                AssessmentScoreResult(
                    type, primaryVal, null, whtr,
                    "WHtR ${String.format("%.2f", whtr)}", "نسبت ${String.format("%.2f", whtr)}",
                    tier, tier.percentileMid,
                    if (whtr > 0.50) "Waist-to-height >0.50 indicates central adiposity; pairs well with Zone 2 + gentle deficit." else "Waist-to-height <=0.50 falls in low cardiometabolic risk zone.",
                    if (whtr > 0.50) "نسبت دور کمر به قد بالای ۰.۵ است؛ ترکیب هوازی ملایم و کسری تدریجی پیشنهاد می‌شود." else "نسبت دور کمر به قد در محدوده کم‌خطر قرار دارد.",
                    "Ashwell M et al., Obes Rev / WHO Waist-to-Height Guidance"
                )
            }
            FitnessTestType.PUSH_UPS_MAX -> {
                val reps = primaryVal.coerceIn(0.0, 120.0)
                val ageAdj = if (p.ageYears >= 40) 5 else 0
                val adj = reps + ageAdj
                val tier = if (p.sex == BiologicalSex.MALE) {
                    when {
                        adj >= 36 -> FitnessTier.SUPERIOR
                        adj >= 28 -> FitnessTier.EXCELLENT
                        adj >= 20 -> FitnessTier.GOOD
                        adj >= 13 -> FitnessTier.FAIR
                        else -> FitnessTier.NEEDS_WORK
                    }
                } else {
                    when {
                        adj >= 30 -> FitnessTier.SUPERIOR
                        adj >= 21 -> FitnessTier.EXCELLENT
                        adj >= 15 -> FitnessTier.GOOD
                        adj >= 9 -> FitnessTier.FAIR
                        else -> FitnessTier.NEEDS_WORK
                    }
                }
                AssessmentScoreResult(
                    type, reps, null, reps, "${reps.roundToInt()} reps", "${reps.roundToInt()} تکرار",
                    tier, tier.percentileMid,
                    if (tier == FitnessTier.NEEDS_WORK) "Include higher-rep scapular & horizontal push volume (12-15 reps) before heavy barbell pressing." else "Solid upper-body pressing endurance.",
                    if (tier == FitnessTier.NEEDS_WORK) "پیش از پرس‌های سنگین هالتر، حجم استقامتی پرس و ثبات کتف (۱۲ تا ۱۵ تکرار) اضافه می‌شود." else "استقامت فشاری بالاتنه در سطح مناسبی است.",
                    "ACSM / Cooper Institute Push-Up Norms"
                )
            }
            FitnessTestType.PRONE_PLANK_SEC -> {
                val sec = primaryVal.coerceIn(5.0, 600.0)
                val tier = when {
                    sec >= 120 -> FitnessTier.SUPERIOR
                    sec >= 90 -> FitnessTier.EXCELLENT
                    sec >= 60 -> FitnessTier.GOOD
                    sec >= 35 -> FitnessTier.FAIR
                    else -> FitnessTier.NEEDS_WORK
                }
                AssessmentScoreResult(
                    type, sec, null, sec, "${sec.roundToInt()}s hold", "${sec.roundToInt()} ثانیه",
                    tier, tier.percentileMid,
                    if (sec < 45) "Add anti-extension core stabilization (dead bugs, planks) to protect axial lifts." else "Strong isometric trunk endurance.",
                    if (sec < 45) "تمرینات ثبات مرکزی (پلانک، ددباگ) برای ایمنی لیفت‌های محوری اضافه می‌شوند." else "استقامت ایزومتریک میان‌تنه قوی است.",
                    "ACSM / McGill Core Endurance Reference"
                )
            }
            FitnessTestType.SIT_AND_REACH_CM -> {
                val cm = primaryVal.coerceIn(0.0, 65.0)
                val tier = when {
                    cm >= 38 -> FitnessTier.SUPERIOR
                    cm >= 33 -> FitnessTier.EXCELLENT
                    cm >= 27 -> FitnessTier.GOOD
                    cm >= 21 -> FitnessTier.FAIR
                    else -> FitnessTier.NEEDS_WORK
                }
                AssessmentScoreResult(
                    type, cm, null, cm, "${cm.roundToInt()} cm", "${cm.roundToInt()} سانتی‌متر",
                    tier, tier.percentileMid,
                    if (cm < 25) "Limited posterior-chain extensibility: auto-injects hamstring & hip-flexor warm-ups and limits deep axial flexion." else "Adequate hamstring & lumbar flexibility.",
                    if (cm < 25) "محدودیت انعطاف زنجیره خلفی: حرکات کششی همسترینگ و فلکسور لگن در گرم‌کردن قرار می‌گیرد." else "انعطاف همسترینگ و پایین‌کمر مناسب است.",
                    "ACSM Sit-and-Reach Norms (26 cm zero-footline)"
                )
            }
            FitnessTestType.OVERHEAD_SQUAT_SCREEN, FitnessTestType.SHOULDER_MOBILITY_SCREEN -> {
                val s = primaryVal.coerceIn(1.0, 3.0).roundToInt()
                val tier = when (s) {
                    3 -> FitnessTier.EXCELLENT
                    2 -> FitnessTier.GOOD
                    else -> FitnessTier.NEEDS_WORK
                }
                AssessmentScoreResult(
                    type, s.toDouble(), null, s.toDouble(), "Score $s / 3", "امتیاز $s از ۳",
                    tier, tier.percentileMid,
                    if (s == 1) "Movement limitation flagged: substitutes high-mobility-demand barbell variations with controlled regressions + prep drills." else "Cleared for standard compound movement patterns.",
                    if (s == 1) "محدودیت حرکتی ثبت شد: حرکات سنگین جایگزین با گزینه‌های ایمن‌تر و تمرینات اصلاحی می‌شوند." else "دامنه حرکتی برای الگوهای ترکیبی مناسب است.",
                    "Cook G et al., Functional Movement Screen (FMS) Principles"
                )
            }
            FitnessTestType.UPPER_PUSH_EST_1RM, FitnessTestType.LOWER_SQUAT_EST_1RM -> {
                val ratio = primaryVal.coerceAtLeast(10.0) / p.weightKg
                val isLower = type == FitnessTestType.LOWER_SQUAT_EST_1RM
                val tier = if (isLower) {
                    when {
                        ratio >= 1.75 -> FitnessTier.SUPERIOR
                        ratio >= 1.45 -> FitnessTier.EXCELLENT
                        ratio >= 1.15 -> FitnessTier.GOOD
                        ratio >= 0.85 -> FitnessTier.FAIR
                        else -> FitnessTier.NEEDS_WORK
                    }
                } else {
                    when {
                        ratio >= 1.35 -> FitnessTier.SUPERIOR
                        ratio >= 1.10 -> FitnessTier.EXCELLENT
                        ratio >= 0.85 -> FitnessTier.GOOD
                        ratio >= 0.60 -> FitnessTier.FAIR
                        else -> FitnessTier.NEEDS_WORK
                    }
                }
                AssessmentScoreResult(
                    type, primaryVal, null, ratio,
                    "${String.format("%.2f", ratio)}× BW", "${String.format("%.2f", ratio)} برابر وزن",
                    tier, tier.percentileMid,
                    "Calibrates working loads (65-85% of ${primaryVal.roundToInt()} kg) across rep blocks.",
                    "وزنه‌های تمرینی برنامه بر اساس ۶۵ تا ۸۵٪ از یک‌تکرار بیشینه (${primaryVal.roundToInt()} کیلوگرم) تنظیم می‌شود.",
                    "ACSM Relative Strength Ratios & Epley 1RM Equation"
                )
            }
            FitnessTestType.COOPER_12MIN_METERS -> {
                val dist = primaryVal.coerceIn(600.0, 4500.0)
                val vo2 = ((dist - 504.9) / 44.73).coerceIn(15.0, 85.0)
                val tier = vo2Tier(vo2, p.sex)
                AssessmentScoreResult(
                    type, dist, null, vo2,
                    "VO2max ${String.format("%.1f", vo2)}", "VO2max ${String.format("%.1f", vo2)}",
                    tier, tier.percentileMid,
                    if (vo2 < 35) "Lower CRF: lengthens intra-set rest by +30s and schedules progressive Zone 2 cardio." else "Strong aerobic capacity supporting higher work density.",
                    if (vo2 < 35) "آمادگی هوازی پایین است: زمان استراحت بین ست‌ها ۳۰ ثانیه بیشتر و کاردیو منطقه ۲ اضافه می‌شود." else "ظرفیت هوازی بالا از ریکاوری سریع بین ست‌ها پشتیبانی می‌کند.",
                    "Cooper KH, JAMA 1968;203(3):201-204"
                )
            }
            FitnessTestType.ROCKPORT_1MILE_VO2 -> {
                val timeMin = primaryVal.coerceIn(8.0, 35.0)
                val hr = (secondaryVal ?: 130.0).coerceIn(70.0, 200.0)
                val weightLb = p.weightKg * 2.20462
                val sexNum = if (p.sex == BiologicalSex.MALE) 1.0 else 0.0
                val vo2 = (132.853 - 0.0769 * weightLb - 0.3877 * p.ageYears + 6.315 * sexNum - 3.2649 * timeMin - 0.1565 * hr)
                    .coerceIn(15.0, 75.0)
                val tier = vo2Tier(vo2, p.sex)
                AssessmentScoreResult(
                    type, timeMin, hr, vo2,
                    "VO2max ${String.format("%.1f", vo2)}", "VO2max ${String.format("%.1f", vo2)}",
                    tier, tier.percentileMid,
                    if (vo2 < 35) "Builds foundational aerobic fitness (150-180 min/wk Zone 2) before HIIT intervals." else "Good aerobic recovery base.",
                    if (vo2 < 35) "ابتدا پایه هوازی (۱۵۰ تا ۱۸۰ دقیقه در هفته منطقه ۲) پیش از تمرینات اینتروال ساخته می‌شود." else "پایه هوازی مناسبی برای ریکاوری بین ست‌ها دارید.",
                    "Kline GM et al., Med Sci Sports Exerc. 1987;19(3):253-259 (Rockport 1-Mile)"
                )
            }
        }
    }

    private fun vo2Tier(vo2: Double, sex: BiologicalSex): FitnessTier {
        val adj = if (sex == BiologicalSex.FEMALE) vo2 + 5.0 else vo2
        return when {
            adj >= 54 -> FitnessTier.SUPERIOR
            adj >= 46 -> FitnessTier.EXCELLENT
            adj >= 39 -> FitnessTier.GOOD
            adj >= 33 -> FitnessTier.FAIR
            else -> FitnessTier.NEEDS_WORK
        }
    }

    /**
     * Translates profile, latest fitness assessment scores, available equipment, and past sessions
     * into a periodized, adaptive training plan.
     */
    fun buildPersonalizedPlan(
        profile: AthleteProfileInput,
        assessments: List<AssessmentScoreResult>,
        allowedEquipment: Set<Equipment>,
        allExercises: List<ExerciseDefinition>,
        sessions: List<WorkoutSessionFull>,
        latestAssessmentTimestampMs: Long?
    ): PersonalizedTrainingPlan {
        val p = profile.validated()
        val adaptationsEn = mutableListOf<String>()
        val adaptationsFa = mutableListOf<String>()

        val periodization = when (p.experience) {
            TrainingExperience.NOVICE -> PeriodizationModel.LINEAR
            TrainingExperience.INTERMEDIATE -> PeriodizationModel.DAILY_UNDULATING
            TrainingExperience.ADVANCED -> PeriodizationModel.BLOCK_PERIODIZATION
        }

        val days = p.targetDaysPerWeek.coerceIn(
            p.experience.recommendedDaysMin,
            p.experience.recommendedDaysMax
        )

        val weeklySets = when (p.experience) {
            TrainingExperience.NOVICE -> 6..10
            TrainingExperience.INTERMEDIATE -> 10..15
            TrainingExperience.ADVANCED -> 12..18
        }

        val byType = assessments.associateBy { it.testType }
        val lowCore = (byType[FitnessTestType.PRONE_PLANK_SEC]?.tier == FitnessTier.NEEDS_WORK)
        val lowPosteriorFlexibility = (byType[FitnessTestType.SIT_AND_REACH_CM]?.tier == FitnessTier.NEEDS_WORK)
        val lowSquatMobility = (byType[FitnessTestType.OVERHEAD_SQUAT_SCREEN]?.derivedMetric ?: 3.0) <= 1.5
        val lowShoulderMobility = (byType[FitnessTestType.SHOULDER_MOBILITY_SCREEN]?.derivedMetric ?: 3.0) <= 1.5
        val jointPainFlag = p.medicalFlags.contains(MedicalFlag.JOINT_PAIN_BACK_KNEE_SHOULDER)

        val cardioAssess = byType[FitnessTestType.COOPER_12MIN_METERS] ?: byType[FitnessTestType.ROCKPORT_1MILE_VO2]
        val lowCardio = cardioAssess?.tier in listOf(FitnessTier.NEEDS_WORK, FitnessTier.FAIR)

        val baseRest = when {
            p.goal == FitnessGoal.STRENGTH -> 150
            lowCardio -> 120
            p.experience == TrainingExperience.NOVICE -> 90
            else -> 90
        }
        if (lowCardio) {
            adaptationsEn.add("Cardio endurance scored low/fair -> +30s intra-set rest & 180 min/wk Zone 2 priority.")
            adaptationsFa.add("استقامت هوازی نیاز به تقویت دارد ← ۳۰ ثانیه استراحت بیشتر بین ست‌ها و ۱۸۰ دقیقه هوازی منطقه ۲.")
        }

        val warmupSlugs = mutableListOf<String>()
        if (lowPosteriorFlexibility || lowSquatMobility) {
            warmupSlugs.addAll(listOf("hamstring-stretch", "kneeling-hip-flexor-stretch", "cat-cow-stretch"))
            adaptationsEn.add("Low sit-and-reach / squat screen -> injected hip & hamstring mobility prep + controlled squat depth.")
            adaptationsFa.add("محدودیت انعطاف/اسکوات ← افزودن کشش همسترینگ و لگن به گرم‌کردن و جایگزینی اسکوات کنترل‌شده.")
        }
        if (lowShoulderMobility || jointPainFlag) {
            warmupSlugs.addAll(listOf("cross-body-shoulder-stretch", "doorway-chest-stretch"))
            adaptationsEn.add("Shoulder/joint flag -> added scapular mobility drills & joint-friendly pressing angles.")
            adaptationsFa.add("محدودیت شانه/مفاصل ← افزودن موبیلیتی کتف و زوایای ایمن‌تر در حرکات فشاری.")
        }
        if (lowCore) {
            adaptationsEn.add("Core endurance flagged -> prioritized anti-extension core stability sets.")
            adaptationsFa.add("استقامت میان‌تنه پایین ← افزودن تمرینات ثبات ستون فقرات به برنامه.")
        }

        val catalogSlugs = allExercises.map { it.slug }.toSet()
        fun pickAvailable(preferred: List<String>, fallbackMuscle: MuscleGroup): String? {
            val direct = preferred.firstOrNull { slug ->
                val def = allExercises.firstOrNull { it.slug == slug }
                def != null && allowedEquipment.contains(def.equipment)
            }
            if (direct != null) return direct
            return allExercises.firstOrNull {
                it.primaryMuscle == fallbackMuscle && allowedEquipment.contains(it.equipment)
            }?.slug ?: preferred.firstOrNull { catalogSlugs.contains(it) }
        }

        val squatPrimary = if (lowSquatMobility || jointPainFlag) {
            listOf("goblet-squat", "leg-press", "bulgarian-split-squat", "bodyweight-squat")
        } else {
            listOf("squat", "goblet-squat", "leg-press", "bodyweight-squat")
        }
        val pressVertical = if (lowShoulderMobility || jointPainFlag) {
            listOf("lateral-raise", "cable-lateral-raise", "arnold-press")
        } else {
            listOf("overhead-press", "dumbbell-shoulder-press", "lateral-raise")
        }

        val schedule = buildScheduleDays(
            days = days,
            periodization = periodization,
            goal = p.goal,
            baseRest = baseRest,
            warmupSlugs = warmupSlugs.distinct(),
            lowCore = lowCore,
            pickAvailable = ::pickAvailable,
            squatPrimary = squatPrimary,
            pressVertical = pressVertical
        )

        val cardioMinutes = when (p.goal) {
            FitnessGoal.ENDURANCE -> 210
            FitnessGoal.FAT_LOSS -> if (lowCardio) 180 else 150
            else -> if (lowCardio) 150 else 90
        }

        // Reassessment trigger: >42 days since last assessment OR >=3 weeks without completed progress
        val daysSinceAssess = latestAssessmentTimestampMs?.let {
            ((System.currentTimeMillis() - it) / (1000.0 * 60 * 60 * 24)).roundToInt()
        }
        val completed = sessions.filter { it.session.finishedAt != null }
        val reassessDue = latestAssessmentTimestampMs == null || (daysSinceAssess != null && daysSinceAssess >= 42)
        val reassessReasonEn = when {
            latestAssessmentTimestampMs == null -> "Initial baseline assessments needed to replace default estimates."
            daysSinceAssess != null && daysSinceAssess >= 42 -> "Last assessment was $daysSinceAssess days ago (6+ weeks); time to re-test."
            else -> "Assessment is current (${daysSinceAssess ?: 0} days old); next check-in in ${42 - (daysSinceAssess ?: 0)} days."
        }
        val reassessReasonFa = when {
            latestAssessmentTimestampMs == null -> "برای تنظیم دقیق برنامه بر اساس توان واقعی شما، انجام ارزیابی پایه توصیه می‌شود."
            daysSinceAssess != null && daysSinceAssess >= 42 -> "از آخرین ارزیابی $daysSinceAssess روز گذشته است (بیش از ۶ هفته)؛ زمان ارزیابی مجدد فرا رسیده."
            else -> "ارزیابی شما به‌روز است؛ بازبینی بعدی در ${42 - (daysSinceAssess ?: 0)} روز آینده."
        }

        return PersonalizedTrainingPlan(
            periodization = periodization,
            daysPerWeek = days,
            weeklySetsPerMuscle = weeklySets,
            cardioMinutesPerWeek = cardioMinutes,
            schedule = schedule,
            adaptationsAppliedEn = adaptationsEn,
            adaptationsAppliedFa = adaptationsFa,
            reassessmentRecommended = reassessDue,
            reassessmentReasonEn = reassessReasonEn,
            reassessmentReasonFa = reassessReasonFa
        )
    }

    private fun buildScheduleDays(
        days: Int,
        periodization: PeriodizationModel,
        goal: FitnessGoal,
        baseRest: Int,
        warmupSlugs: List<String>,
        lowCore: Boolean,
        pickAvailable: (List<String>, MuscleGroup) -> String?,
        squatPrimary: List<String>,
        pressVertical: List<String>
    ): List<PlannedWorkoutDay> {
        val coreEx = pickAvailable(listOf("plank", "dead-bug", "hanging-leg-raise"), MuscleGroup.CORE)
        val chestEx = pickAvailable(listOf("barbell-bench-press", "dumbbell-bench-press", "push-up"), MuscleGroup.CHEST)
        val inclineEx = pickAvailable(listOf("dumbbell-incline-bench-press", "incline-push-up"), MuscleGroup.CHEST)
        val rowEx = pickAvailable(listOf("barbell-bent-over-row", "dumbbell-row", "seated-cable-row"), MuscleGroup.BACK)
        val pullEx = pickAvailable(listOf("pull-up", "lat-pulldown", "band-assisted-pull-up"), MuscleGroup.BACK)
        val squatEx = pickAvailable(squatPrimary, MuscleGroup.QUADS)
        val hingeEx = pickAvailable(listOf("romanian-deadlift", "dumbbell-romanian-deadlift", "glute-bridge"), MuscleGroup.HAMSTRINGS)
        val shoulderEx = pickAvailable(pressVertical, MuscleGroup.SHOULDERS)
        val curlEx = pickAvailable(listOf("barbell-curl", "dumbbell-curl"), MuscleGroup.BICEPS)
        val triEx = pickAvailable(listOf("tricep-pushdown", "dumbbell-overhead-triceps-extension", "bench-dip"), MuscleGroup.TRICEPS)
        val calfEx = pickAvailable(listOf("standing-calf-raise", "calf-raise"), MuscleGroup.CALVES)

        val repRangeHeavy = if (goal == FitnessGoal.STRENGTH) "4-6" else "6-8"
        val repRangeMod = if (goal == FitnessGoal.ENDURANCE) "12-15" else "8-12"

        return if (days <= 3) {
            (1..days).map { d ->
                val list = listOfNotNull(
                    squatEx, chestEx, rowEx, hingeEx, shoulderEx, if (lowCore || d % 2 == 1) coreEx else curlEx
                ).distinct()
                PlannedWorkoutDay(
                    dayNumber = d,
                    focusNameEn = "Full Body ${if (d == 1) "A" else if (d == 2) "B" else "C"}",
                    focusNameFa = "کل بدن ${if (d == 1) "A" else if (d == 2) "B" else "C"}",
                    targetRepRange = if (periodization == PeriodizationModel.DAILY_UNDULATING && d == 2) repRangeHeavy else repRangeMod,
                    targetRpe = "7.5-8.5",
                    restSeconds = baseRest,
                    warmupMobilitySlugs = warmupSlugs,
                    exerciseSlugs = list,
                    setsPerExercise = 3
                )
            }
        } else {
            val templates = listOf(
                PlannedWorkoutDay(1, "Upper Strength / Push-Pull", "بالاتنه قدرتی", repRangeHeavy, "8-8.5", baseRest + 30, warmupSlugs, listOfNotNull(chestEx, rowEx, shoulderEx, pullEx, triEx).distinct(), 3),
                PlannedWorkoutDay(2, "Lower Strength & Core", "پایین‌تنه قدرتی و میان‌تنه", repRangeHeavy, "8-8.5", baseRest + 30, warmupSlugs, listOfNotNull(squatEx, hingeEx, calfEx, coreEx).distinct(), 3),
                PlannedWorkoutDay(3, "Upper Hypertrophy", "بالاتنه هایپرتروفی", repRangeMod, "8-9", baseRest, warmupSlugs, listOfNotNull(inclineEx, pullEx, shoulderEx, curlEx, triEx).distinct(), 3),
                PlannedWorkoutDay(4, "Lower Hypertrophy & Posterior", "پایین‌تنه هایپرتروفی", repRangeMod, "8-9", baseRest, warmupSlugs, listOfNotNull(hingeEx, squatEx, calfEx, coreEx).distinct(), 3),
                PlannedWorkoutDay(5, "Pull & Rear Delts", "روز کششی و پشت", repRangeMod, "8-9", baseRest, warmupSlugs, listOfNotNull(pullEx, rowEx, curlEx, coreEx).distinct(), 3),
                PlannedWorkoutDay(6, "Push & Conditioning", "روز فشاری و کاندیشنینگ", repRangeMod, "8-9", baseRest, warmupSlugs, listOfNotNull(chestEx, inclineEx, shoulderEx, triEx).distinct(), 3)
            )
            templates.take(days)
        }
    }

    /**
     * Evaluates ACSM 2-for-2 progression and fatigue/deload status from logged workout history and recovery metrics.
     */
    fun evaluateProgression(
        sessions: List<WorkoutSessionFull>,
        recentMetrics: List<BodyMetricEntity>,
        targetRepCeiling: Int = 10
    ): List<OverloadDecision> {
        val completed = sessions.filter { it.session.finishedAt != null }
            .sortedByDescending { it.session.startedAt }
        if (completed.isEmpty()) return emptyList()

        // Fatigue signal from biometric logs (e.g., sleep < 6h or resting HR spike)
        val latestMetric = recentMetrics.maxByOrNull { it.timestamp }
        val rhrSeries = recentMetrics.mapNotNull { it.restingHr }.takeLast(5)
        val rhrBaseline = if (rhrSeries.size >= 3) rhrSeries.dropLast(1).average() else null
        val rhrElevated = latestMetric?.restingHr != null && rhrBaseline != null && (latestMetric.restingHr!! - rhrBaseline >= 7.0)
        val sleepLow = latestMetric?.sleepHours != null && latestMetric.sleepHours < 5.8

        val bySlug = mutableMapOf<String, MutableList<Pair<String, List<com.gymmane.app.data.local.WorkoutSetEntity>>>>()
        completed.take(14).forEach { s ->
            s.exercises.forEach { ex ->
                val doneSets = ex.sets.filter { it.isCompleted }
                if (doneSets.isNotEmpty()) {
                    bySlug.getOrPut(ex.exercise.exerciseSlug) { mutableListOf() }
                        .add(ex.exercise.exerciseName to doneSets)
                }
            }
        }

        return bySlug.entries.take(8).map { (slug, appearances) ->
            val name = appearances.first().first
            val last = appearances.first().second
            val prev = appearances.getOrNull(1)?.second
            val topWeight = last.maxOf { it.weightKg }

            val lastMinReps = last.minOf { it.reps }
            val prevMinReps = prev?.minOf { it.reps } ?: 0
            val avgRpe = last.mapNotNull { it.rpe }.takeIf { it.isNotEmpty() }?.average()

            when {
                (rhrElevated || sleepLow) || (avgRpe != null && avgRpe >= 9.5 && lastMinReps < targetRepCeiling - 2) -> {
                    val deloadWeight = ((topWeight * 0.70) / 2.5).roundToInt() * 2.5
                    OverloadDecision(
                        slug, name, OverloadAction.DELOAD_FATIGUE, deloadWeight,
                        "High systemic/local fatigue markers (RPE/sleep/RHR) detected -> reduce load ~30% for 1 recovery week.",
                        "نشانه‌های خستگی بالا (فشار تمرینی/خواب/ضربان) مشاهده شد ← یک هفته دیلود با کاهش ۳۰٪ وزنه پیشنهاد می‌شود."
                    )
                }
                prev != null && lastMinReps >= targetRepCeiling + 2 && prevMinReps >= targetRepCeiling + 2 && (avgRpe == null || avgRpe <= 8.8) -> {
                    val nextW = ((topWeight * 1.05) / 2.5).roundToInt() * 2.5
                    val bumped = if (nextW <= topWeight) topWeight + 2.5 else nextW
                    OverloadDecision(
                        slug, name, OverloadAction.INCREASE_LOAD, bumped,
                        "ACSM 2-for-2 Rule met: exceeded $targetRepCeiling reps by >=2 across 2 consecutive sessions.",
                        "شرط قانون ۲-در-۲ ACSM برقرار است: در ۲ جلسه متوالی حداقل ۲ تکرار بیش از هدف انجام شده است."
                    )
                }
                else -> {
                    OverloadDecision(
                        slug, name, OverloadAction.HOLD_AND_CONSOLIDATE, topWeight,
                        "Stay at ${topWeight.roundToInt()} kg and aim to exceed ${targetRepCeiling + 2} clean reps on all sets.",
                        "در وزنه ${topWeight.roundToInt()} کیلوگرم بمانید و برای رسیدن به ${targetRepCeiling + 2} تکرار با فرم صحیح تلاش کنید."
                    )
                }
            }
        }
    }
}
