package com.gymmane.app.domain.audit

import com.gymmane.app.domain.nutrition.ProtocolEvaluation
import com.gymmane.app.domain.science.*
import com.gymmane.app.domain.training.AssessmentScoreResult
import com.gymmane.app.domain.training.PersonalizedTrainingPlan

data class DecisionTraceEntry(
    val id: String,
    val titleEn: String,
    val titleFa: String,
    val inputsUsedEn: String,
    val inputsUsedFa: String,
    val indicatorsEn: String,
    val indicatorsFa: String,
    val formulaAndCitation: String,
    val triggerRuleEn: String,
    val triggerRuleFa: String
)

/**
 * Generates transparent, human-readable, traceable explanations for every nutrition and training recommendation.
 */
object DecisionAuditEngine {

    fun buildAuditTrail(
        profile: AthleteProfileInput,
        energy: EnergyCalculationResult,
        macros: MacroTargets,
        activeProtocol: ProtocolEvaluation?,
        assessments: List<AssessmentScoreResult>,
        plan: PersonalizedTrainingPlan
    ): List<DecisionTraceEntry> {
        val entries = mutableListOf<DecisionTraceEntry>()
        val p = profile.validated()

        entries.add(
            DecisionTraceEntry(
                id = "audit_energy",
                titleEn = "Energy & Calorie Target",
                titleFa = "تنظیم انرژی و کالری روزانه",
                inputsUsedEn = "Sex: ${p.sex.labelEn}, Age: ${p.ageYears}, Weight: ${p.weightKg} kg, Height: ${p.heightCm} cm" +
                    (p.bodyFatPct?.let { ", BF%: $it%" } ?: "") + ", Activity: ${p.activityTier.labelEn} (PAL ${p.activityTier.pal}), Goal: ${p.goal.labelEn}",
                inputsUsedFa = "جنسیت: ${p.sex.labelFa}، سن: ${p.ageYears}، وزن: ${p.weightKg} ک‌گ، قد: ${p.heightCm} س‌م" +
                    (p.bodyFatPct?.let { "، چربی: $it٪" } ?: "") + "، فعالیت: ${p.activityTier.labelFa}، هدف: ${p.goal.labelFa}",
                indicatorsEn = "BMR = ${energy.bmrKcal} kcal | Effective TDEE = ${energy.effectiveTdeeKcal} kcal | Target = ${energy.targetDailyKcal} kcal (${if (energy.rawGoalDeltaKcal >= 0) "+" else ""}${energy.rawGoalDeltaKcal} goal, ${if (energy.emaFeedbackDeltaKcal >= 0) "+" else ""}${energy.emaFeedbackDeltaKcal} EMA)",
                indicatorsFa = "متابولیسم پایه = ${energy.bmrKcal} | مصرف کل = ${energy.effectiveTdeeKcal} | هدف = ${energy.targetDailyKcal} کالری",
                formulaAndCitation = "${energy.formulaCitation} | ${ScientificReferenceRegistry.CITATION_ISSN_DIETS}",
                triggerRuleEn = "Auto-adjusts ±50-150 kcal if 14-day weight EMA diverges >30% from ${String.format("%.2f", energy.targetWeeklyChangeKg)} kg/wk; never drops below ${energy.safetyFloorKcal} kcal floor.",
                triggerRuleFa = "در صورت انحراف بیش از ۳۰٪ میانگین وزن ۱۴ روزه از نرخ هدف، کالری ±۵۰ تا ۱۵۰ تنظیم می‌شود و هرگز زیر کف ایمنی (${energy.safetyFloorKcal} کالری) نمی‌آید."
            )
        )

        entries.add(
            DecisionTraceEntry(
                id = "audit_macros",
                titleEn = "Macronutrients & Micronutrient Floors",
                titleFa = "توزیع درشت‌مغذی‌ها و کف ریزمغذی‌ها",
                inputsUsedEn = "Target ${energy.targetDailyKcal} kcal, Weight ${p.weightKg} kg, Sex ${p.sex.labelEn}, Age ${p.ageYears}",
                inputsUsedFa = "کالری هدف ${energy.targetDailyKcal}، وزن ${p.weightKg} کیلوگرم، جنسیت ${p.sex.labelFa}، سن ${p.ageYears}",
                indicatorsEn = "Protein ${macros.proteinG}g · Carbs ${macros.carbsG}g · Fat ${macros.totalFatG}g (Sat <= ${macros.maxSaturatedFatG}g) · Fiber ${macros.fiberG}g · Water ${macros.waterMl}ml",
                indicatorsFa = "پروتئین ${macros.proteinG} گرم · کربوهیدرات ${macros.carbsG} گرم · چربی ${macros.totalFatG} گرم (اشباع <=${macros.maxSaturatedFatG} گرم) · فیبر ${macros.fiberG} گرم",
                formulaAndCitation = "${ScientificReferenceRegistry.CITATION_ISSN_PROTEIN}; ${ScientificReferenceRegistry.CITATION_WHO_SAT_FAT}; ${ScientificReferenceRegistry.CITATION_DRI_MACROS}",
                triggerRuleEn = "Flags daily micronutrients <70% DRI/AI as low-intake risk and >UL as upper-limit caution.",
                triggerRuleFa = "ریزمغذی‌های کمتر از ۷۰٪ استاندارد DRI با هشدار کمبود و بیش از حد مجاز UL با هشدار ایمنی مشخص می‌شوند."
            )
        )

        activeProtocol?.let { prot ->
            entries.add(
                DecisionTraceEntry(
                    id = "audit_protocol",
                    titleEn = "Dietary Protocol Screening: ${prot.spec.id.titleEn}",
                    titleFa = "ارزیابی رژیم غذایی: ${prot.spec.id.titleFa}",
                    inputsUsedEn = "Medical flags: ${if (p.medicalFlags.isEmpty()) "None" else p.medicalFlags.joinToString { it.name }}, Goal: ${p.goal.labelEn}, Experience: ${p.experience.labelEn}",
                    inputsUsedFa = "موارد پزشکی: ${if (p.medicalFlags.isEmpty()) "ندارد" else p.medicalFlags.joinToString { it.labelFa }}، هدف: ${p.goal.labelFa}",
                    indicatorsEn = "Status: ${prot.status.labelEn} (Fit Score ${prot.fitScore}/100) · ${prot.reasonsEn.firstOrNull().orEmpty()}",
                    indicatorsFa = "وضعیت: ${prot.status.labelFa} (امتیاز ${prot.fitScore}/۱۰۰) · ${prot.reasonsFa.firstOrNull().orEmpty()}",
                    formulaAndCitation = "Clinical Contraindication & Sustainability Screening (ISSN / WHO / Clinical Nutrition Reviews)",
                    triggerRuleEn = prot.spec.monitoringCriteriaEn,
                    triggerRuleFa = prot.spec.monitoringCriteriaFa
                )
            )
        }

        val assessSummaryEn = if (assessments.isEmpty()) "No tests logged yet (using baseline experience rules)" else assessments.joinToString { "${it.testType.titleEn}: ${it.tier.labelEn}" }
        val assessSummaryFa = if (assessments.isEmpty()) "هنوز آزمونی ثبت نشده (استفاده از الگوی پایه)" else assessments.joinToString { "${it.testType.titleFa}: ${it.tier.labelFa}" }

        entries.add(
            DecisionTraceEntry(
                id = "audit_training",
                titleEn = "Training Periodization & Auto-Regulation",
                titleFa = "دوره‌بندی تمرین و تنظیم خودکار",
                inputsUsedEn = "Experience: ${p.experience.labelEn}, Days: ${plan.daysPerWeek}/wk, Assessments: $assessSummaryEn",
                inputsUsedFa = "سابقه: ${p.experience.labelFa}، ${plan.daysPerWeek} روز/هفته، آزمون‌ها: $assessSummaryFa",
                indicatorsEn = "Model: ${plan.periodization.labelEn} · Volume: ${plan.weeklySetsPerMuscle.first}-${plan.weeklySetsPerMuscle.last} sets/muscle/wk · Cardio: ${plan.cardioMinutesPerWeek} min/wk",
                indicatorsFa = "مدل: ${plan.periodization.labelFa} · حجم: ${plan.weeklySetsPerMuscle.first} تا ${plan.weeklySetsPerMuscle.last} ست هفتگی · هوازی: ${plan.cardioMinutesPerWeek} دقیقه/هفته",
                formulaAndCitation = "${ScientificReferenceRegistry.CITATION_ACSM_PROGRESSION} & Rockport/Cooper VO2max Equations",
                triggerRuleEn = "ACSM 2-for-2 Rule upgrades loads (+2.5-5%) after 2 sessions exceeding reps; fatigue/RHR spike triggers deload; reassessment due every 6 weeks.",
                triggerRuleFa = "قانون ۲-در-۲ ACSM پس از ۲ جلسه عبور از تکرار هدف وزن را افزایش می‌دهد؛ علائم خستگی منجر به دیلود و هر ۶ هفته آزمون مجدد پیشنهاد می‌شود."
            )
        )

        return entries
    }
}
