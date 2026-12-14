package com.gymmane.app.domain.science

/**
 * Versioned, configurable registry of peer-reviewed equations, National Academies DRI tables,
 * WHO/EFSA limits, and ACSM/ISSN thresholds so no formula or limit is hardcoded arbitrarily inside UI.
 */
object ScientificReferenceRegistry {
    const val REGISTRY_VERSION = "2025.1-DRI-ACSM-ISSN"

    data class FormulaMeta(
        val id: String,
        val citation: String,
        val isEstablishedEquation: Boolean,
        val uncertaintyNoteEn: String,
        val uncertaintyNoteFa: String
    )

    val bmrFormulas = mapOf(
        BmrFormulaMode.MIFFLIN_ST_JEOR to FormulaMeta(
            id = "BMR_MIFFLIN_1990",
            citation = "Mifflin MD et al., Am J Clin Nutr. 1990;51(2):241-247 (Academy of Nutrition & Dietetics standard)",
            isEstablishedEquation = true,
            uncertaintyNoteEn = "Predicts resting energy expenditure within ±10% of indirect calorimetry in most adults.",
            uncertaintyNoteFa = "میزان متابولیسم پایه را در بیشتر بزرگسالان با دقت حدود ±۱۰٪ نسبت به کالری‌متری غیرمستقیم برآورد می‌کند."
        ),
        BmrFormulaMode.KATCH_MCARDLE to FormulaMeta(
            id = "BMR_KATCH_1996",
            citation = "McArdle WD, Katch FI, Katch VL. Exercise Physiology (1996): 370 + 21.6 * FFM(kg)",
            isEstablishedEquation = true,
            uncertaintyNoteEn = "Depends on accurate body-fat %; preferred over weight-only equations when BF% is known.",
            uncertaintyNoteFa = "وابسته به دقت درصد چربی بدن است و در صورت مشخص بودن توده بدون چربی از فرمول‌های مبتنی بر وزن کل دقیق‌تر است."
        ),
        BmrFormulaMode.CUNNINGHAM to FormulaMeta(
            id = "BMR_CUNNINGHAM_1980",
            citation = "Cunningham JJ, Am J Clin Nutr. 1980;33(11):2372-2374 & ISSN Position Stand (2017)",
            isEstablishedEquation = true,
            uncertaintyNoteEn = "Validated in resistance-trained and athletic cohorts with higher metabolically active lean mass.",
            uncertaintyNoteFa = "در ورزشکاران و افراد دارای توده عضلانی بالا اعتبارسنجی شده است."
        )
    )

    const val CITATION_WHO_SAT_FAT = "WHO Guidelines on Saturated Fatty Acid Intake (2023): <10% of total energy (<7% if elevated risk)"
    const val CITATION_DRI_MACROS = "National Academies of Sciences, Engineering, and Medicine (DRI): AMDR & Fiber 14 g/1,000 kcal"
    const val CITATION_ISSN_PROTEIN = "Jäger R et al., ISSN Position Stand: Protein and Exercise, J Int Soc Sports Nutr. 2017;14:20"
    const val CITATION_ISSN_DIETS = "Aragon AA et al., ISSN Position Stand: Diets and Body Composition, J Int Soc Sports Nutr. 2017;14:16"
    const val CITATION_COMPENDIUM_MET = "Ainsworth BE et al., Compendium of Physical Activities, Med Sci Sports Exerc. 2011"
    const val CITATION_ACSM_PROGRESSION = "ACSM Position Stand: Progression Models in Resistance Training for Healthy Adults, Med Sci Sports Exerc. 2009"

    data class DriReference(
        val key: String,
        val nameEn: String,
        val nameFa: String,
        val category: MicroCategory,
        val unit: String,
        val male19to50: Double,
        val male51Plus: Double,
        val female19to50: Double,
        val female51Plus: Double,
        val upperLimit: Double?,
        val citation: String,
        val extractor: (NutrientProfile) -> Double
    )

    val micronutrientReferences: List<DriReference> = listOf(
        // Vitamins (National Academies DRI)
        DriReference("vitA", "Vitamin A", "ویتامین A", MicroCategory.VITAMIN, "µg RAE", 900.0, 900.0, 700.0, 700.0, 3000.0, "National Academies DRI (Vitamin A)", { it.vitaminAUg }),
        DriReference("vitC", "Vitamin C", "ویتامین C", MicroCategory.VITAMIN, "mg", 90.0, 90.0, 75.0, 75.0, 2000.0, "National Academies DRI (Vitamin C)", { it.vitaminCMg }),
        DriReference("vitD", "Vitamin D", "ویتامین D", MicroCategory.VITAMIN, "µg", 15.0, 15.0, 15.0, 15.0, 100.0, "National Academies DRI (600 IU = 15 µg)", { it.vitaminDUg }),
        DriReference("vitE", "Vitamin E", "ویتامین E", MicroCategory.VITAMIN, "mg", 15.0, 15.0, 15.0, 15.0, 1000.0, "National Academies DRI (Vitamin E)", { it.vitaminEMg }),
        DriReference("vitK", "Vitamin K", "ویتامین K", MicroCategory.VITAMIN, "µg", 120.0, 120.0, 90.0, 90.0, null, "National Academies DRI (AI)", { it.vitaminKUg }),
        DriReference("b1", "Thiamin (B1)", "تیامین (B1)", MicroCategory.VITAMIN, "mg", 1.2, 1.2, 1.1, 1.1, null, "National Academies DRI (B1)", { it.thiaminMg }),
        DriReference("b2", "Riboflavin (B2)", "ریبوفلاوین (B2)", MicroCategory.VITAMIN, "mg", 1.3, 1.3, 1.1, 1.1, null, "National Academies DRI (B2)", { it.riboflavinMg }),
        DriReference("b3", "Niacin (B3)", "نیاسین (B3)", MicroCategory.VITAMIN, "mg NE", 16.0, 16.0, 14.0, 14.0, 35.0, "National Academies DRI (UL applies to synthetic niacin)", { it.niacinMg }),
        DriReference("b6", "Vitamin B6", "ویتامین B6", MicroCategory.VITAMIN, "mg", 1.3, 1.7, 1.3, 1.5, 100.0, "National Academies DRI (B6)", { it.vitaminB6Mg }),
        DriReference("folate", "Folate (B9)", "فولات (B9)", MicroCategory.VITAMIN, "µg DFE", 400.0, 400.0, 400.0, 400.0, 1000.0, "National Academies DRI (UL for synthetic folic acid)", { it.folateUg }),
        DriReference("b12", "Vitamin B12", "ویتامین B12", MicroCategory.VITAMIN, "µg", 2.4, 2.4, 2.4, 2.4, null, "National Academies DRI (B12)", { it.vitaminB12Ug }),
        DriReference("choline", "Choline", "کولین", MicroCategory.VITAMIN, "mg", 550.0, 550.0, 425.0, 425.0, 3500.0, "National Academies DRI (Choline AI/UL)", { it.cholineMg }),

        // Macrominerals
        DriReference("calcium", "Calcium", "کلسیم", MicroCategory.MACROMINERAL, "mg", 1000.0, 1000.0, 1000.0, 1200.0, 2500.0, "National Academies DRI (Calcium)", { it.calciumMg }),
        DriReference("magnesium", "Magnesium", "منیزیم", MicroCategory.MACROMINERAL, "mg", 400.0, 420.0, 310.0, 320.0, null, "National Academies DRI (food magnesium has no UL; 350 mg supplement UL)", { it.magnesiumMg }),
        DriReference("phosphorus", "Phosphorus", "فسفر", MicroCategory.MACROMINERAL, "mg", 700.0, 700.0, 700.0, 700.0, 4000.0, "National Academies DRI (Phosphorus)", { it.phosphorusMg }),
        DriReference("potassium", "Potassium", "پتاسیم", MicroCategory.MACROMINERAL, "mg", 3400.0, 3400.0, 2600.0, 2600.0, null, "National Academies DRI (2019 AI)", { it.potassiumMg }),
        DriReference("sodium", "Sodium", "سدیم", MicroCategory.MACROMINERAL, "mg", 1500.0, 1500.0, 1500.0, 1500.0, 2300.0, "National Academies DRI & WHO CDRR (<2,300 mg/d)", { it.sodiumMg }),

        // Trace minerals
        DriReference("iron", "Iron", "آهن", MicroCategory.TRACE_MINERAL, "mg", 8.0, 8.0, 18.0, 8.0, 45.0, "National Academies DRI (Iron)", { it.ironMg }),
        DriReference("zinc", "Zinc", "روی (زینک)", MicroCategory.TRACE_MINERAL, "mg", 11.0, 11.0, 8.0, 8.0, 40.0, "National Academies DRI (Zinc)", { it.zincMg }),
        DriReference("copper", "Copper", "مس", MicroCategory.TRACE_MINERAL, "µg", 900.0, 900.0, 900.0, 900.0, 10000.0, "National Academies DRI (Copper)", { it.copperUg }),
        DriReference("selenium", "Selenium", "سلنیوم", MicroCategory.TRACE_MINERAL, "µg", 55.0, 55.0, 55.0, 55.0, 400.0, "National Academies DRI (Selenium)", { it.seleniumUg })
    )

    // Compendium of Physical Activities (MET constants)
    const val MET_RESISTANCE_MODERATE = 5.0
    const val MET_RESISTANCE_VIGOROUS = 6.0
    const val MET_RUNNING_MODERATE = 9.8
    const val MET_WALKING_BRISK = 4.3
    const val MET_MOBILITY_RECOVERY = 2.5
}
