package com.gymmane.app.domain.nutrition

import com.gymmane.app.domain.science.NutrientProfile
import kotlin.math.abs
import kotlin.math.roundToInt

enum class FoodCuisine(val labelEn: String, val labelFa: String) {
    IRANIAN("Iranian Cuisine", "غذای ایرانی"),
    INTERNATIONAL("International", "بین‌المللی"),
    STAPLE("Raw / Core Staple", "ماده اولیه / پایه")
}

enum class CookingState(val labelEn: String, val labelFa: String) {
    RAW("Raw", "خام"),
    COOKED("Cooked", "پخته"),
    READY("Ready to eat", "آماده مصرف")
}

data class FoodServingPreset(
    val labelEn: String,
    val labelFa: String,
    val grams: Double
)

data class RichFoodItem(
    val id: String,
    val nameEn: String,
    val nameFa: String,
    val cuisine: FoodCuisine,
    val category: String, // Protein, Carbs, Healthy Fat, Traditional Dish, Veg & Fruit, Dairy
    val defaultState: CookingState,
    val rawToCookedYieldFactor: Double = 1.0, // e.g., 100g raw rice -> 280g cooked (2.8x); 100g raw chicken -> 75g cooked (0.75x)
    val per100g: NutrientProfile,
    val servings: List<FoodServingPreset>,
    val substitutionGroup: String
) {
    fun nutrientsFor(grams: Double, state: CookingState = defaultState): NutrientProfile {
        if (grams <= 0.0) return NutrientProfile()
        // All per100g values represent the food in its `defaultState`.
        // Converting between RAW and COOKED preserves nutrient mass across water gain/loss.
        val equivalentGramsInDefaultState = when {
            state == defaultState -> grams
            defaultState == CookingState.COOKED && state == CookingState.RAW -> grams * rawToCookedYieldFactor
            defaultState == CookingState.RAW && state == CookingState.COOKED -> grams / rawToCookedYieldFactor.coerceAtLeast(0.1)
            else -> grams
        }
        return per100g * (equivalentGramsInDefaultState / 100.0)
    }
}

data class RecipeIngredientSpec(
    val food: RichFoodItem,
    val grams: Double,
    val state: CookingState
)

data class RecipeNutritionSummary(
    val totalGrams: Double,
    val totalNutrients: NutrientProfile,
    val perServingNutrients: NutrientProfile,
    val servingsCount: Int
)

data class MealDistributionSlot(
    val slotName: String,
    val slotNameFa: String,
    val targetKcal: Int,
    val targetProteinG: Int,
    val targetCarbsG: Int,
    val targetFatG: Int,
    val timingNoteEn: String,
    val timingNoteFa: String
)

data class FoodSubstitutionOption(
    val food: RichFoodItem,
    val matchedGrams: Double,
    val reasonEn: String,
    val reasonFa: String
)

/**
 * Food Database (Iranian & International cuisines, raw/cooked yield conversion, 21+ micronutrients),
 * Recipe Aggregation Engine, Meal Distribution Planner, and Smart Substitution Matcher.
 */
object FoodAndRecipeEngine {

    fun calculateRecipeNutrition(
        ingredients: List<RecipeIngredientSpec>,
        servingsCount: Int
    ): RecipeNutritionSummary {
        val safeServings = servingsCount.coerceAtLeast(1)
        var totalNutrients = NutrientProfile()
        var totalGrams = 0.0
        ingredients.forEach { ing ->
            totalNutrients += ing.food.nutrientsFor(ing.grams, ing.state)
            totalGrams += ing.grams
        }
        return RecipeNutritionSummary(
            totalGrams = totalGrams,
            totalNutrients = totalNutrients,
            perServingNutrients = totalNutrients * (1.0 / safeServings),
            servingsCount = safeServings
        )
    }

    fun planMealDistribution(
        protocolId: DietaryProtocolId,
        targetKcal: Int,
        proteinG: Int,
        carbsG: Int,
        fatG: Int
    ): List<MealDistributionSlot> {
        return when (protocolId) {
            DietaryProtocolId.INTERMITTENT_FASTING -> listOf(
                MealDistributionSlot("Lunch", "ناهار (وعده اول)", (targetKcal * 0.40).roundToInt(), (proteinG * 0.40).roundToInt(), (carbsG * 0.45).roundToInt(), (fatG * 0.35).roundToInt(), "Open eating window with lean protein & fiber.", "شروع پنجره تغذیه با پروتئین باکیفیت و فیبر."),
                MealDistributionSlot("Snack", "میان‌وعده", (targetKcal * 0.20).roundToInt(), (proteinG * 0.20).roundToInt(), (carbsG * 0.25).roundToInt(), (fatG * 0.20).roundToInt(), "Pre- or post-training protein + fruit/dairy.", "پروتئین + میوه/لبنیات پیرامون تمرین."),
                MealDistributionSlot("Dinner", "شام (وعده پایانی)", (targetKcal * 0.40).roundToInt(), (proteinG * 0.40).roundToInt(), (carbsG * 0.30).roundToInt(), (fatG * 0.45).roundToInt(), "Slow-digesting protein & healthy fats before fast.", "پروتئین دیرجذب و چربی سالم پیش از شروع ناشتایی.")
            )
            DietaryProtocolId.KETOGENIC, DietaryProtocolId.ATKINS -> listOf(
                MealDistributionSlot("Breakfast", "صبحانه", (targetKcal * 0.30).roundToInt(), (proteinG * 0.30).roundToInt(), (carbsG * 0.25).roundToInt(), (fatG * 0.32).roundToInt(), "Eggs/greens + olive oil & electrolytes.", "تخم‌مرغ/سبزیجات برگی همراه روغن زیتون و الکترولیت."),
                MealDistributionSlot("Lunch", "ناهار", (targetKcal * 0.38).roundToInt(), (proteinG * 0.38).roundToInt(), (carbsG * 0.40).roundToInt(), (fatG * 0.36).roundToInt(), "Poultry/fish + non-starchy salad + avocado/nuts.", "مرغ یا ماهی + سالاد کم‌کربوهیدرات + مغزها/زیتون."),
                MealDistributionSlot("Dinner", "شام", (targetKcal * 0.32).roundToInt(), (proteinG * 0.32).roundToInt(), (carbsG * 0.35).roundToInt(), (fatG * 0.32).roundToInt(), "Moderate protein + fibrous greens + unsaturated fat.", "پروتئین متعادل + سبزیجات پرفیبر.")
            )
            else -> listOf(
                MealDistributionSlot("Breakfast", "صبحانه", (targetKcal * 0.25).roundToInt(), (proteinG * 0.25).roundToInt(), (carbsG * 0.28).roundToInt(), (fatG * 0.22).roundToInt(), "25-35g protein + whole-grain or fruit carbs.", "۲۵ تا ۳۵ گرم پروتئین + کربوهیدرات کامل."),
                MealDistributionSlot("Lunch", "ناهار", (targetKcal * 0.35).roundToInt(), (proteinG * 0.33).roundToInt(), (carbsG * 0.37).roundToInt(), (fatG * 0.35).roundToInt(), "Main mixed meal with balanced protein, rice/bread & vegetables.", "وعده اصلی متعادل شامل پروتئین، غلات و سبزیجات."),
                MealDistributionSlot("Dinner", "شام", (targetKcal * 0.28).roundToInt(), (proteinG * 0.30).roundToInt(), (carbsG * 0.23).roundToInt(), (fatG * 0.30).roundToInt(), "Lean protein + vegetables + controlled starch.", "پروتئین کم‌چرب + سبزیجات + نشاسته کنترل‌شده."),
                MealDistributionSlot("Snack", "میان‌وعده", (targetKcal * 0.12).roundToInt(), (proteinG * 0.12).roundToInt(), (carbsG * 0.12).roundToInt(), (fatG * 0.13).roundToInt(), "Dairy, nuts, whey, or fruit for protein distribution.", "لبنیات، مغزها، میوه یا وی برای تکمیل پروتئین.")
            )
        }
    }

    /**
     * Suggests smart nutritional substitutions matching the primary energy/protein role
     * while improving saturated fat, fiber, or micronutrient density.
     */
    fun findSubstitutions(source: RichFoodItem, sourceGrams: Double = 100.0): List<FoodSubstitutionOption> {
        val srcNutrients = source.nutrientsFor(sourceGrams, source.defaultState)
        val candidates = richFoods.filter { it.id != source.id && it.substitutionGroup == source.substitutionGroup }
        return candidates.map { alt ->
            val matchedGrams = when (source.substitutionGroup) {
                "lean_protein", "red_protein" -> {
                    val altP = alt.per100g.proteinG.coerceAtLeast(1.0)
                    ((srcNutrients.proteinG / altP) * 100.0).coerceIn(30.0, 400.0)
                }
                else -> {
                    val altK = alt.per100g.calories.coerceAtLeast(10.0)
                    ((srcNutrients.calories / altK) * 100.0).coerceIn(30.0, 400.0)
                }
            }
            val roundedG = (matchedGrams / 5.0).roundToInt() * 5.0
            val altNut = alt.nutrientsFor(roundedG, alt.defaultState)
            val reasonEn = buildString {
                append("Matches ~${srcNutrients.calories.roundToInt()} kcal / ${srcNutrients.proteinG.roundToInt()}g protein")
                if (altNut.saturatedFatG < srcNutrients.saturatedFatG - 1.5) append(" with less saturated fat")
                if (altNut.fiberG > srcNutrients.fiberG + 1.5) append(" and higher fiber")
            }
            val reasonFa = buildString {
                append("معادل تقریبی ${srcNutrients.calories.roundToInt()} کالری / ${srcNutrients.proteinG.roundToInt()} گرم پروتئین")
                if (altNut.saturatedFatG < srcNutrients.saturatedFatG - 1.5) append(" با چربی اشباع کمتر")
                if (altNut.fiberG > srcNutrients.fiberG + 1.5) append(" و فیبر بیشتر")
            }
            FoodSubstitutionOption(alt, roundedG, reasonEn, reasonFa)
        }.sortedBy { abs(it.food.nutrientsFor(it.matchedGrams).calories - srcNutrients.calories) }.take(4)
    }

    /**
     * Curated USDA FoodData Central & Iranian Food Composition Table (NNFTRI / FAO) per-100g reference dataset.
     */
    val richFoods: List<RichFoodItem> = listOf(
        // ==================== IRANIAN CUISINE ====================
        RichFoodItem(
            id = "joojeh_kabab",
            nameEn = "Joojeh Kabab (Grilled Saffron Chicken)",
            nameFa = "جوجه‌کباب زعفرانی",
            cuisine = FoodCuisine.IRANIAN,
            category = "Traditional Dish",
            defaultState = CookingState.COOKED,
            rawToCookedYieldFactor = 0.78,
            per100g = NutrientProfile(
                calories = 172.0, proteinG = 26.5, carbsG = 1.2, fiberG = 0.1,
                totalFatG = 6.8, saturatedFatG = 1.5, unsaturatedFatG = 4.9,
                vitaminAUg = 18.0, vitaminCMg = 1.0, vitaminDUg = 0.2, vitaminEMg = 0.7,
                thiaminMg = 0.08, riboflavinMg = 0.14, niacinMg = 10.5, vitaminB6Mg = 0.55,
                folateUg = 8.0, vitaminB12Ug = 0.4, cholineMg = 72.0,
                calciumMg = 16.0, magnesiumMg = 29.0, phosphorusMg = 220.0, potassiumMg = 320.0, sodiumMg = 340.0,
                ironMg = 0.9, zincMg = 1.3, copperUg = 65.0, seleniumUg = 24.0
            ),
            servings = listOf(FoodServingPreset("1 skewer (200g)", "۱ سیخ (۲۰۰ گرم)", 200.0), FoodServingPreset("100g", "۱۰۰ گرم", 100.0)),
            substitutionGroup = "lean_protein"
        ),
        RichFoodItem(
            id = "kabab_koobideh",
            nameEn = "Kabab Koobideh (Minced Lamb/Beef)",
            nameFa = "کباب کوبیده",
            cuisine = FoodCuisine.IRANIAN,
            category = "Traditional Dish",
            defaultState = CookingState.COOKED,
            rawToCookedYieldFactor = 0.72,
            per100g = NutrientProfile(
                calories = 278.0, proteinG = 19.5, carbsG = 2.8, fiberG = 0.3,
                totalFatG = 20.8, saturatedFatG = 9.2, unsaturatedFatG = 10.1,
                vitaminAUg = 4.0, vitaminCMg = 1.5, vitaminDUg = 0.3, vitaminEMg = 0.4,
                thiaminMg = 0.09, riboflavinMg = 0.21, niacinMg = 5.4, vitaminB6Mg = 0.30,
                folateUg = 12.0, vitaminB12Ug = 2.2, cholineMg = 78.0,
                calciumMg = 18.0, magnesiumMg = 21.0, phosphorusMg = 175.0, potassiumMg = 290.0, sodiumMg = 420.0,
                ironMg = 2.3, zincMg = 4.5, copperUg = 110.0, seleniumUg = 18.0
            ),
            servings = listOf(FoodServingPreset("1 skewer (110g)", "۱ سیخ (۱۱۰ گرم)", 110.0), FoodServingPreset("2 skewers (220g)", "۲ سیخ (۲۲۰ گرم)", 220.0)),
            substitutionGroup = "red_protein"
        ),
        RichFoodItem(
            id = "ghormeh_sabzi",
            nameEn = "Ghormeh Sabzi (Herb, Bean & Meat Stew)",
            nameFa = "خورشت قورمه‌سبزی",
            cuisine = FoodCuisine.IRANIAN,
            category = "Traditional Dish",
            defaultState = CookingState.COOKED,
            per100g = NutrientProfile(
                calories = 148.0, proteinG = 9.2, carbsG = 8.8, fiberG = 3.1,
                totalFatG = 8.4, saturatedFatG = 2.6, unsaturatedFatG = 5.3,
                vitaminAUg = 145.0, vitaminCMg = 11.0, vitaminEMg = 1.6, vitaminKUg = 95.0,
                thiaminMg = 0.09, riboflavinMg = 0.11, niacinMg = 2.1, vitaminB6Mg = 0.18,
                folateUg = 54.0, vitaminB12Ug = 0.7, cholineMg = 32.0,
                calciumMg = 48.0, magnesiumMg = 34.0, phosphorusMg = 105.0, potassiumMg = 285.0, sodiumMg = 360.0,
                ironMg = 2.2, zincMg = 1.7, copperUg = 140.0, seleniumUg = 7.0
            ),
            servings = listOf(FoodServingPreset("1 bowl (250g)", "۱ کاسه (۲۵۰ گرم)", 250.0), FoodServingPreset("100g", "۱۰۰ گرم", 100.0)),
            substitutionGroup = "stew"
        ),
        RichFoodItem(
            id = "gheymeh",
            nameEn = "Khoresht Gheymeh (Split Pea & Meat Stew)",
            nameFa = "خورشت قیمه (بدون سیب‌زمینی سرخ‌شده)",
            cuisine = FoodCuisine.IRANIAN,
            category = "Traditional Dish",
            defaultState = CookingState.COOKED,
            per100g = NutrientProfile(
                calories = 142.0, proteinG = 10.4, carbsG = 10.2, fiberG = 2.6,
                totalFatG = 6.5, saturatedFatG = 2.1, unsaturatedFatG = 4.0,
                vitaminAUg = 42.0, vitaminCMg = 6.5, vitaminEMg = 1.1, vitaminKUg = 8.0,
                thiaminMg = 0.11, riboflavinMg = 0.10, niacinMg = 2.4, vitaminB6Mg = 0.17,
                folateUg = 44.0, vitaminB12Ug = 0.8, cholineMg = 34.0,
                calciumMg = 22.0, magnesiumMg = 26.0, phosphorusMg = 115.0, potassiumMg = 290.0, sodiumMg = 350.0,
                ironMg = 1.8, zincMg = 1.9, copperUg = 130.0, seleniumUg = 9.0
            ),
            servings = listOf(FoodServingPreset("1 bowl (250g)", "۱ کاسه (۲۵۰ گرم)", 250.0)),
            substitutionGroup = "stew"
        ),
        RichFoodItem(
            id = "fesenjan",
            nameEn = "Khoresht Fesenjan (Walnut & Pomegranate Chicken)",
            nameFa = "خورشت فسنجان (با مرغ)",
            cuisine = FoodCuisine.IRANIAN,
            category = "Traditional Dish",
            defaultState = CookingState.COOKED,
            per100g = NutrientProfile(
                calories = 228.0, proteinG = 11.2, carbsG = 9.5, fiberG = 1.9,
                totalFatG = 16.5, saturatedFatG = 2.2, unsaturatedFatG = 13.6,
                vitaminAUg = 12.0, vitaminCMg = 2.0, vitaminEMg = 0.8, vitaminKUg = 4.0,
                thiaminMg = 0.12, riboflavinMg = 0.09, niacinMg = 3.2, vitaminB6Mg = 0.24,
                folateUg = 28.0, vitaminB12Ug = 0.2, cholineMg = 35.0,
                calciumMg = 28.0, magnesiumMg = 44.0, phosphorusMg = 148.0, potassiumMg = 260.0, sodiumMg = 260.0,
                ironMg = 1.3, zincMg = 1.2, copperUg = 320.0, seleniumUg = 10.0
            ),
            servings = listOf(FoodServingPreset("1 bowl (220g)", "۱ کاسه (۲۲۰ گرم)", 220.0)),
            substitutionGroup = "stew"
        ),
        RichFoodItem(
            id = "zereshk_polo_morgh",
            nameEn = "Zereshk Polo ba Morgh (Barberry Rice & Chicken)",
            nameFa = "زرشک‌پلو با مرغ",
            cuisine = FoodCuisine.IRANIAN,
            category = "Traditional Dish",
            defaultState = CookingState.COOKED,
            per100g = NutrientProfile(
                calories = 158.0, proteinG = 11.8, carbsG = 18.2, fiberG = 0.7,
                totalFatG = 4.1, saturatedFatG = 0.9, unsaturatedFatG = 2.9,
                vitaminAUg = 15.0, vitaminCMg = 4.2, vitaminEMg = 0.6,
                thiaminMg = 0.07, riboflavinMg = 0.09, niacinMg = 4.6, vitaminB6Mg = 0.28,
                folateUg = 14.0, vitaminB12Ug = 0.2, cholineMg = 36.0,
                calciumMg = 14.0, magnesiumMg = 22.0, phosphorusMg = 122.0, potassiumMg = 215.0, sodiumMg = 270.0,
                ironMg = 0.8, zincMg = 0.9, copperUg = 70.0, seleniumUg = 13.0
            ),
            servings = listOf(FoodServingPreset("1 plate (380g)", "۱ بشقاب (۳۸۰ گرم)", 380.0)),
            substitutionGroup = "mixed_meal"
        ),
        RichFoodItem(
            id = "adas_polo",
            nameEn = "Adas Polo (Lentil Rice)",
            nameFa = "عدس‌پلو",
            cuisine = FoodCuisine.IRANIAN,
            category = "Carbs",
            defaultState = CookingState.COOKED,
            per100g = NutrientProfile(
                calories = 145.0, proteinG = 5.4, carbsG = 23.5, fiberG = 3.4,
                totalFatG = 3.1, saturatedFatG = 0.5, unsaturatedFatG = 2.4,
                vitaminCMg = 1.2, vitaminEMg = 0.5,
                thiaminMg = 0.11, riboflavinMg = 0.05, niacinMg = 1.2, vitaminB6Mg = 0.12,
                folateUg = 68.0, cholineMg = 16.0,
                calciumMg = 16.0, magnesiumMg = 26.0, phosphorusMg = 95.0, potassiumMg = 195.0, sodiumMg = 220.0,
                ironMg = 1.7, zincMg = 0.9, copperUg = 160.0, seleniumUg = 5.0
            ),
            servings = listOf(FoodServingPreset("1 plate (260g)", "۱ بشقاب (۲۶۰ گرم)", 260.0), FoodServingPreset("1 ladle (120g)", "۱ کفگیر (۱۲۰ گرم)", 120.0)),
            substitutionGroup = "carb_base"
        ),
        RichFoodItem(
            id = "ash_reshteh",
            nameEn = "Ash Reshteh (Herb, Bean & Noodle Soup)",
            nameFa = "آش رشته",
            cuisine = FoodCuisine.IRANIAN,
            category = "Traditional Dish",
            defaultState = CookingState.COOKED,
            per100g = NutrientProfile(
                calories = 112.0, proteinG = 5.0, carbsG = 14.5, fiberG = 3.2,
                totalFatG = 3.8, saturatedFatG = 0.9, unsaturatedFatG = 2.7,
                vitaminAUg = 110.0, vitaminCMg = 8.0, vitaminEMg = 0.9, vitaminKUg = 75.0,
                thiaminMg = 0.08, riboflavinMg = 0.08, niacinMg = 0.9, vitaminB6Mg = 0.11,
                folateUg = 52.0, vitaminB12Ug = 0.2,
                calciumMg = 62.0, magnesiumMg = 29.0, phosphorusMg = 84.0, potassiumMg = 240.0, sodiumMg = 380.0,
                ironMg = 1.5, zincMg = 0.8, copperUg = 130.0, seleniumUg = 6.0
            ),
            servings = listOf(FoodServingPreset("1 bowl (300g)", "۱ کاسه (۳۰۰ گرم)", 300.0)),
            substitutionGroup = "stew"
        ),
        RichFoodItem(
            id = "mirza_ghasemi",
            nameEn = "Mirza Ghasemi (Smoked Eggplant, Tomato & Egg)",
            nameFa = "میرزاقاسمی",
            cuisine = FoodCuisine.IRANIAN,
            category = "Traditional Dish",
            defaultState = CookingState.COOKED,
            per100g = NutrientProfile(
                calories = 118.0, proteinG = 4.2, carbsG = 7.2, fiberG = 2.5,
                totalFatG = 8.2, saturatedFatG = 1.6, unsaturatedFatG = 6.1,
                vitaminAUg = 52.0, vitaminCMg = 9.0, vitaminEMg = 1.4, vitaminKUg = 10.0,
                thiaminMg = 0.05, riboflavinMg = 0.11, niacinMg = 0.7, vitaminB6Mg = 0.12,
                folateUg = 26.0, vitaminB12Ug = 0.25, cholineMg = 54.0,
                calciumMg = 24.0, magnesiumMg = 18.0, phosphorusMg = 68.0, potassiumMg = 245.0, sodiumMg = 280.0,
                ironMg = 0.8, zincMg = 0.5, seleniumUg = 7.0
            ),
            servings = listOf(FoodServingPreset("1 serving (200g)", "۱ پرس (۲۰۰ گرم)", 200.0)),
            substitutionGroup = "veg_dish"
        ),
        RichFoodItem(
            id = "kashke_bademjan",
            nameEn = "Kashke Bademjan (Eggplant & Whey Dip)",
            nameFa = "کشک بادمجان",
            cuisine = FoodCuisine.IRANIAN,
            category = "Traditional Dish",
            defaultState = CookingState.COOKED,
            per100g = NutrientProfile(
                calories = 152.0, proteinG = 6.2, carbsG = 8.4, fiberG = 2.4,
                totalFatG = 10.5, saturatedFatG = 2.2, unsaturatedFatG = 7.8,
                vitaminAUg = 14.0, vitaminCMg = 2.5, vitaminEMg = 1.2,
                riboflavinMg = 0.12, vitaminB6Mg = 0.11, folateUg = 22.0, vitaminB12Ug = 0.35,
                calciumMg = 135.0, magnesiumMg = 24.0, phosphorusMg = 118.0, potassiumMg = 250.0, sodiumMg = 450.0,
                ironMg = 0.7, zincMg = 0.8
            ),
            servings = listOf(FoodServingPreset("1 serving (200g)", "۱ پرس (۲۰۰ گرم)", 200.0)),
            substitutionGroup = "veg_dish"
        ),
        RichFoodItem(
            id = "kookoo_sabzi",
            nameEn = "Kookoo Sabzi (Persian Herb Frittata)",
            nameFa = "کوکو سبزی",
            cuisine = FoodCuisine.IRANIAN,
            category = "Traditional Dish",
            defaultState = CookingState.COOKED,
            per100g = NutrientProfile(
                calories = 165.0, proteinG = 8.8, carbsG = 5.4, fiberG = 2.2,
                totalFatG = 12.1, saturatedFatG = 2.7, unsaturatedFatG = 8.6,
                vitaminAUg = 210.0, vitaminCMg = 16.0, vitaminDUg = 1.1, vitaminEMg = 1.9, vitaminKUg = 180.0,
                riboflavinMg = 0.24, vitaminB6Mg = 0.15, folateUg = 64.0, vitaminB12Ug = 0.55, cholineMg = 145.0,
                calciumMg = 68.0, magnesiumMg = 28.0, phosphorusMg = 125.0, potassiumMg = 260.0, sodiumMg = 310.0,
                ironMg = 2.0, zincMg = 1.0, seleniumUg = 16.0
            ),
            servings = listOf(FoodServingPreset("1 slice (120g)", "۱ برش (۱۲۰ گرم)", 120.0)),
            substitutionGroup = "lean_protein"
        ),
        RichFoodItem(
            id = "sabzi_polo_mahi",
            nameEn = "Sabzi Polo ba Mahi (Herb Rice & Grilled Trout/Fish)",
            nameFa = "سبزی‌پلو با ماهی",
            cuisine = FoodCuisine.IRANIAN,
            category = "Traditional Dish",
            defaultState = CookingState.COOKED,
            per100g = NutrientProfile(
                calories = 152.0, proteinG = 11.4, carbsG = 16.5, fiberG = 1.1,
                totalFatG = 4.4, saturatedFatG = 0.8, unsaturatedFatG = 3.3,
                vitaminAUg = 65.0, vitaminCMg = 4.0, vitaminDUg = 5.2, vitaminEMg = 1.0, vitaminKUg = 42.0,
                niacinMg = 3.4, vitaminB6Mg = 0.25, folateUg = 24.0, vitaminB12Ug = 2.1, cholineMg = 45.0,
                calciumMg = 32.0, magnesiumMg = 28.0, phosphorusMg = 145.0, potassiumMg = 265.0, sodiumMg = 250.0,
                ironMg = 0.9, zincMg = 0.7, seleniumUg = 19.0
            ),
            servings = listOf(FoodServingPreset("1 plate (380g)", "۱ بشقاب (۳۸۰ گرم)", 380.0)),
            substitutionGroup = "mixed_meal"
        ),
        RichFoodItem(
            id = "sangak_bread",
            nameEn = "Sangak Whole-Wheat Bread",
            nameFa = "نان سنگک",
            cuisine = FoodCuisine.IRANIAN,
            category = "Carbs",
            defaultState = CookingState.READY,
            per100g = NutrientProfile(
                calories = 252.0, proteinG = 9.0, carbsG = 49.5, fiberG = 5.2,
                totalFatG = 1.6, saturatedFatG = 0.3, unsaturatedFatG = 1.1,
                thiaminMg = 0.28, riboflavinMg = 0.12, niacinMg = 3.8, vitaminB6Mg = 0.18, folateUg = 36.0,
                calciumMg = 32.0, magnesiumMg = 62.0, phosphorusMg = 175.0, potassiumMg = 195.0, sodiumMg = 410.0,
                ironMg = 2.8, zincMg = 1.8, copperUg = 240.0, seleniumUg = 28.0
            ),
            servings = listOf(FoodServingPreset("1 palm (30g)", "۱ کف دست (۳۰ گرم)", 30.0), FoodServingPreset("3 palms (90g)", "۳ کف دست (۹۰ گرم)", 90.0)),
            substitutionGroup = "carb_base"
        ),
        RichFoodItem(
            id = "barbari_bread",
            nameEn = "Barbari Bread",
            nameFa = "نان بربری",
            cuisine = FoodCuisine.IRANIAN,
            category = "Carbs",
            defaultState = CookingState.READY,
            per100g = NutrientProfile(
                calories = 274.0, proteinG = 8.4, carbsG = 54.0, fiberG = 2.4,
                totalFatG = 1.8, saturatedFatG = 0.3, unsaturatedFatG = 1.2,
                thiaminMg = 0.22, riboflavinMg = 0.10, niacinMg = 2.9, folateUg = 30.0,
                calciumMg = 24.0, magnesiumMg = 28.0, phosphorusMg = 105.0, potassiumMg = 120.0, sodiumMg = 480.0,
                ironMg = 2.1, zincMg = 0.9, seleniumUg = 24.0
            ),
            servings = listOf(FoodServingPreset("1 palm (30g)", "۱ کف دست (۳۰ گرم)", 30.0), FoodServingPreset("100g", "۱۰۰ گرم", 100.0)),
            substitutionGroup = "carb_base"
        ),
        RichFoodItem(
            id = "mast_o_khiar",
            nameEn = "Mast-o-Khiar (Yogurt & Cucumber)",
            nameFa = "ماست و خیار",
            cuisine = FoodCuisine.IRANIAN,
            category = "Dairy",
            defaultState = CookingState.READY,
            per100g = NutrientProfile(
                calories = 58.0, proteinG = 3.8, carbsG = 4.6, fiberG = 0.4,
                totalFatG = 2.5, saturatedFatG = 1.5, unsaturatedFatG = 0.8,
                vitaminAUg = 24.0, vitaminCMg = 2.2, vitaminKUg = 7.0,
                riboflavinMg = 0.16, vitaminB12Ug = 0.35, cholineMg = 14.0,
                calciumMg = 118.0, magnesiumMg = 14.0, phosphorusMg = 92.0, potassiumMg = 168.0, sodiumMg = 135.0,
                zincMg = 0.5, seleniumUg = 3.0
            ),
            servings = listOf(FoodServingPreset("1 bowl (150g)", "۱ پیاله (۱۵۰ گرم)", 150.0)),
            substitutionGroup = "dairy"
        ),
        RichFoodItem(
            id = "doogh",
            nameEn = "Doogh (Traditional Yogurt Drink)",
            nameFa = "دوغ سنتی",
            cuisine = FoodCuisine.IRANIAN,
            category = "Dairy",
            defaultState = CookingState.READY,
            per100g = NutrientProfile(
                calories = 24.0, proteinG = 1.6, carbsG = 2.0,
                totalFatG = 1.0, saturatedFatG = 0.6, unsaturatedFatG = 0.3,
                riboflavinMg = 0.08, vitaminB12Ug = 0.18,
                calciumMg = 58.0, magnesiumMg = 6.0, phosphorusMg = 45.0, potassiumMg = 78.0, sodiumMg = 240.0
            ),
            servings = listOf(FoodServingPreset("1 glass (250g)", "۱ لیوان (۲۵۰ میلی‌لیتر)", 250.0)),
            substitutionGroup = "dairy"
        ),
        RichFoodItem(
            id = "abgoosht",
            nameEn = "Abgoosht / Dizi (Lamb & Chickpea Broth)",
            nameFa = "آبگوشت (دیزی)",
            cuisine = FoodCuisine.IRANIAN,
            category = "Traditional Dish",
            defaultState = CookingState.COOKED,
            per100g = NutrientProfile(
                calories = 138.0, proteinG = 8.4, carbsG = 11.2, fiberG = 2.4,
                totalFatG = 6.5, saturatedFatG = 2.7, unsaturatedFatG = 3.4,
                vitaminAUg = 12.0, vitaminCMg = 4.5,
                thiaminMg = 0.07, riboflavinMg = 0.09, niacinMg = 2.1, vitaminB6Mg = 0.14, folateUg = 34.0, vitaminB12Ug = 0.7,
                calciumMg = 24.0, magnesiumMg = 24.0, phosphorusMg = 95.0, potassiumMg = 275.0, sodiumMg = 380.0,
                ironMg = 1.4, zincMg = 1.8
            ),
            servings = listOf(FoodServingPreset("1 dizi bowl (350g)", "۱ کاسه دیزی (۳۵۰ گرم)", 350.0)),
            substitutionGroup = "stew"
        ),

        // ==================== CORE STAPLES (RAW & COOKED) & INTERNATIONAL ====================
        RichFoodItem(
            id = "rice_cooked",
            nameEn = "Basmati / White Rice",
            nameFa = "برنج پخته (چلو/کته)",
            cuisine = FoodCuisine.STAPLE,
            category = "Carbs",
            defaultState = CookingState.COOKED,
            rawToCookedYieldFactor = 2.8,
            per100g = NutrientProfile(
                calories = 130.0, proteinG = 2.7, carbsG = 28.2, fiberG = 0.4,
                totalFatG = 0.3, saturatedFatG = 0.1, unsaturatedFatG = 0.2,
                thiaminMg = 0.02, niacinMg = 0.4, vitaminB6Mg = 0.05, folateUg = 4.0,
                calciumMg = 10.0, magnesiumMg = 12.0, phosphorusMg = 43.0, potassiumMg = 35.0, sodiumMg = 2.0,
                ironMg = 0.2, zincMg = 0.5, seleniumUg = 7.5
            ),
            servings = listOf(FoodServingPreset("1 ladle (110g cooked)", "۱ کفگیر (۱۱۰ گرم پخته)", 110.0), FoodServingPreset("200g cooked", "۲۰۰ گرم پخته", 200.0)),
            substitutionGroup = "carb_base"
        ),
        RichFoodItem(
            id = "chicken_breast_cooked",
            nameEn = "Chicken Breast",
            nameFa = "سینه مرغ",
            cuisine = FoodCuisine.STAPLE,
            category = "Protein",
            defaultState = CookingState.COOKED,
            rawToCookedYieldFactor = 0.75,
            per100g = NutrientProfile(
                calories = 165.0, proteinG = 31.0, carbsG = 0.0, fiberG = 0.0,
                totalFatG = 3.6, saturatedFatG = 1.0, unsaturatedFatG = 2.2,
                vitaminAUg = 6.0, vitaminEMg = 0.3,
                thiaminMg = 0.09, riboflavinMg = 0.12, niacinMg = 13.7, vitaminB6Mg = 0.60, folateUg = 4.0, vitaminB12Ug = 0.34, cholineMg = 85.0,
                calciumMg = 15.0, magnesiumMg = 29.0, phosphorusMg = 228.0, potassiumMg = 256.0, sodiumMg = 74.0,
                ironMg = 1.0, zincMg = 1.0, copperUg = 49.0, seleniumUg = 27.6
            ),
            servings = listOf(FoodServingPreset("150g cooked", "۱۵۰ گرم پخته", 150.0), FoodServingPreset("100g", "۱۰۰ گرم", 100.0)),
            substitutionGroup = "lean_protein"
        ),
        RichFoodItem(
            id = "salmon_cooked",
            nameEn = "Atlantic Salmon",
            nameFa = "ماهی سالمون",
            cuisine = FoodCuisine.INTERNATIONAL,
            category = "Protein",
            defaultState = CookingState.COOKED,
            rawToCookedYieldFactor = 0.80,
            per100g = NutrientProfile(
                calories = 206.0, proteinG = 22.1, carbsG = 0.0, fiberG = 0.0,
                totalFatG = 12.4, saturatedFatG = 2.5, unsaturatedFatG = 9.0,
                vitaminAUg = 69.0, vitaminDUg = 13.1, vitaminEMg = 1.1,
                thiaminMg = 0.28, riboflavinMg = 0.16, niacinMg = 8.0, vitaminB6Mg = 0.65, folateUg = 29.0, vitaminB12Ug = 2.8, cholineMg = 90.0,
                calciumMg = 15.0, magnesiumMg = 30.0, phosphorusMg = 252.0, potassiumMg = 384.0, sodiumMg = 61.0,
                ironMg = 0.4, zincMg = 0.4, seleniumUg = 41.4
            ),
            servings = listOf(FoodServingPreset("150g fillet", "۱۵۰ گرم فیله", 150.0)),
            substitutionGroup = "lean_protein"
        ),
        RichFoodItem(
            id = "whole_egg_cooked",
            nameEn = "Whole Egg",
            nameFa = "تخم‌مرغ کامل",
            cuisine = FoodCuisine.STAPLE,
            category = "Protein",
            defaultState = CookingState.COOKED,
            per100g = NutrientProfile(
                calories = 155.0, proteinG = 12.6, carbsG = 1.1, fiberG = 0.0,
                totalFatG = 10.6, saturatedFatG = 3.3, unsaturatedFatG = 6.0,
                vitaminAUg = 149.0, vitaminDUg = 2.2, vitaminEMg = 1.0,
                thiaminMg = 0.07, riboflavinMg = 0.51, niacinMg = 0.1, vitaminB6Mg = 0.12, folateUg = 44.0, vitaminB12Ug = 1.11, cholineMg = 294.0,
                calciumMg = 50.0, magnesiumMg = 10.0, phosphorusMg = 172.0, potassiumMg = 126.0, sodiumMg = 124.0,
                ironMg = 1.2, zincMg = 1.0, copperUg = 70.0, seleniumUg = 30.8
            ),
            servings = listOf(FoodServingPreset("1 large egg (50g)", "۱ عدد بزرگ (۵۰ گرم)", 50.0), FoodServingPreset("2 large eggs (100g)", "۲ عدد بزرگ (۱۰۰ گرم)", 100.0)),
            substitutionGroup = "lean_protein"
        ),
        RichFoodItem(
            id = "lean_beef_cooked",
            nameEn = "Lean Beef (93% Lean)",
            nameFa = "گوشت گوساله کم‌چرب",
            cuisine = FoodCuisine.STAPLE,
            category = "Protein",
            defaultState = CookingState.COOKED,
            rawToCookedYieldFactor = 0.74,
            per100g = NutrientProfile(
                calories = 193.0, proteinG = 26.2, carbsG = 0.0, fiberG = 0.0,
                totalFatG = 9.0, saturatedFatG = 3.8, unsaturatedFatG = 4.6,
                thiaminMg = 0.06, riboflavinMg = 0.20, niacinMg = 5.6, vitaminB6Mg = 0.42, folateUg = 8.0, vitaminB12Ug = 2.7, cholineMg = 82.0,
                calciumMg = 12.0, magnesiumMg = 22.0, phosphorusMg = 215.0, potassiumMg = 330.0, sodiumMg = 72.0,
                ironMg = 2.6, zincMg = 6.2, copperUg = 85.0, seleniumUg = 22.0
            ),
            servings = listOf(FoodServingPreset("150g cooked", "۱۵۰ گرم پخته", 150.0)),
            substitutionGroup = "red_protein"
        ),
        RichFoodItem(
            id = "tuna_water",
            nameEn = "Tuna Canned in Water",
            nameFa = "تن ماهی در آب",
            cuisine = FoodCuisine.INTERNATIONAL,
            category = "Protein",
            defaultState = CookingState.READY,
            per100g = NutrientProfile(
                calories = 116.0, proteinG = 25.5, carbsG = 0.0,
                totalFatG = 0.8, saturatedFatG = 0.2, unsaturatedFatG = 0.4,
                vitaminDUg = 1.7, niacinMg = 10.1, vitaminB6Mg = 0.35, vitaminB12Ug = 2.9, cholineMg = 30.0,
                calciumMg = 11.0, magnesiumMg = 27.0, phosphorusMg = 163.0, potassiumMg = 237.0, sodiumMg = 247.0,
                ironMg = 1.5, zincMg = 0.8, seleniumUg = 80.4
            ),
            servings = listOf(FoodServingPreset("1 can drained (140g)", "۱ قوطی آبکش (۱۴۰ گرم)", 140.0)),
            substitutionGroup = "lean_protein"
        ),
        RichFoodItem(
            id = "greek_yogurt_0",
            nameEn = "Greek / Strained Yogurt (Low-Fat)",
            nameFa = "ماست یونانی / چکیده کم‌چرب",
            cuisine = FoodCuisine.INTERNATIONAL,
            category = "Dairy",
            defaultState = CookingState.READY,
            per100g = NutrientProfile(
                calories = 59.0, proteinG = 10.2, carbsG = 3.6,
                totalFatG = 0.4, saturatedFatG = 0.2, unsaturatedFatG = 0.1,
                riboflavinMg = 0.28, vitaminB12Ug = 0.75, cholineMg = 15.0,
                calciumMg = 110.0, magnesiumMg = 11.0, phosphorusMg = 135.0, potassiumMg = 141.0, sodiumMg = 36.0,
                zincMg = 0.5, seleniumUg = 9.7
            ),
            servings = listOf(FoodServingPreset("200g cup", "۲۰۰ گرم", 200.0)),
            substitutionGroup = "dairy"
        ),
        RichFoodItem(
            id = "whey_isolate",
            nameEn = "Whey Protein Powder",
            nameFa = "پودر پروتئین وی",
            cuisine = FoodCuisine.INTERNATIONAL,
            category = "Protein",
            defaultState = CookingState.READY,
            per100g = NutrientProfile(
                calories = 390.0, proteinG = 80.0, carbsG = 8.0, fiberG = 1.0,
                totalFatG = 4.5, saturatedFatG = 2.0, unsaturatedFatG = 1.8,
                calciumMg = 400.0, magnesiumMg = 55.0, phosphorusMg = 320.0, potassiumMg = 450.0, sodiumMg = 260.0
            ),
            servings = listOf(FoodServingPreset("1 scoop (30g)", "۱ اسکوپ (۳۰ گرم)", 30.0)),
            substitutionGroup = "lean_protein"
        ),
        RichFoodItem(
            id = "lentils_cooked",
            nameEn = "Cooked Lentils",
            nameFa = "عدس پخته",
            cuisine = FoodCuisine.STAPLE,
            category = "Carbs",
            defaultState = CookingState.COOKED,
            rawToCookedYieldFactor = 2.5,
            per100g = NutrientProfile(
                calories = 116.0, proteinG = 9.0, carbsG = 20.1, fiberG = 7.9,
                totalFatG = 0.4, saturatedFatG = 0.1, unsaturatedFatG = 0.3,
                thiaminMg = 0.17, riboflavinMg = 0.07, niacinMg = 1.1, vitaminB6Mg = 0.18, folateUg = 181.0, cholineMg = 33.0,
                calciumMg = 19.0, magnesiumMg = 36.0, phosphorusMg = 180.0, potassiumMg = 369.0, sodiumMg = 2.0,
                ironMg = 3.3, zincMg = 1.3, copperUg = 251.0, seleniumUg = 2.8
            ),
            servings = listOf(FoodServingPreset("1 cup cooked (198g)", "۱ پیمانه پخته (۱۹۸ گرم)", 198.0)),
            substitutionGroup = "carb_base"
        ),
        RichFoodItem(
            id = "oats_raw",
            nameEn = "Rolled Oats",
            nameFa = "جو دوسر پرک",
            cuisine = FoodCuisine.STAPLE,
            category = "Carbs",
            defaultState = CookingState.RAW,
            rawToCookedYieldFactor = 2.6,
            per100g = NutrientProfile(
                calories = 389.0, proteinG = 16.9, carbsG = 66.3, fiberG = 10.6,
                totalFatG = 6.9, saturatedFatG = 1.2, unsaturatedFatG = 5.2,
                thiaminMg = 0.76, riboflavinMg = 0.14, niacinMg = 1.0, vitaminB6Mg = 0.12, folateUg = 56.0, cholineMg = 40.0,
                calciumMg = 54.0, magnesiumMg = 177.0, phosphorusMg = 523.0, potassiumMg = 429.0, sodiumMg = 2.0,
                ironMg = 4.7, zincMg = 4.0, copperUg = 626.0, seleniumUg = 28.9
            ),
            servings = listOf(FoodServingPreset("60g dry", "۶۰ گرم خشک", 60.0), FoodServingPreset("100g", "۱۰۰ گرم", 100.0)),
            substitutionGroup = "carb_base"
        ),
        RichFoodItem(
            id = "sweet_potato_cooked",
            nameEn = "Baked Sweet Potato",
            nameFa = "سیب‌زمینی شیرین تنوری",
            cuisine = FoodCuisine.INTERNATIONAL,
            category = "Carbs",
            defaultState = CookingState.COOKED,
            per100g = NutrientProfile(
                calories = 90.0, proteinG = 2.0, carbsG = 20.7, fiberG = 3.3,
                totalFatG = 0.2, saturatedFatG = 0.05, unsaturatedFatG = 0.1,
                vitaminAUg = 961.0, vitaminCMg = 19.6, vitaminEMg = 0.7, vitaminB6Mg = 0.29,
                calciumMg = 38.0, magnesiumMg = 27.0, phosphorusMg = 54.0, potassiumMg = 475.0, sodiumMg = 36.0,
                ironMg = 0.7, copperUg = 160.0
            ),
            servings = listOf(FoodServingPreset("200g medium", "۲۰۰ گرم متوسط", 200.0)),
            substitutionGroup = "carb_base"
        ),
        RichFoodItem(
            id = "quinoa_cooked",
            nameEn = "Cooked Quinoa",
            nameFa = "کینوا پخته",
            cuisine = FoodCuisine.INTERNATIONAL,
            category = "Carbs",
            defaultState = CookingState.COOKED,
            rawToCookedYieldFactor = 3.0,
            per100g = NutrientProfile(
                calories = 120.0, proteinG = 4.4, carbsG = 21.3, fiberG = 2.8,
                totalFatG = 1.9, saturatedFatG = 0.2, unsaturatedFatG = 1.5,
                vitaminEMg = 0.6, thiaminMg = 0.11, riboflavinMg = 0.11, vitaminB6Mg = 0.12, folateUg = 42.0,
                calciumMg = 17.0, magnesiumMg = 64.0, phosphorusMg = 152.0, potassiumMg = 172.0, sodiumMg = 7.0,
                ironMg = 1.5, zincMg = 1.1, copperUg = 192.0
            ),
            servings = listOf(FoodServingPreset("1 cup (185g)", "۱ پیمانه (۱۸۵ گرم)", 185.0)),
            substitutionGroup = "carb_base"
        ),
        RichFoodItem(
            id = "olive_oil",
            nameEn = "Extra Virgin Olive Oil",
            nameFa = "روغن زیتون فرابکر",
            cuisine = FoodCuisine.STAPLE,
            category = "Healthy Fat",
            defaultState = CookingState.READY,
            per100g = NutrientProfile(
                calories = 884.0, totalFatG = 100.0, saturatedFatG = 13.8, unsaturatedFatG = 83.5,
                vitaminEMg = 14.4, vitaminKUg = 60.2
            ),
            servings = listOf(FoodServingPreset("1 tbsp (14g)", "۱ قاشق غذاخوری (۱۴ گرم)", 14.0)),
            substitutionGroup = "fat_source"
        ),
        RichFoodItem(
            id = "walnuts",
            nameEn = "Walnuts",
            nameFa = "مغز گردو",
            cuisine = FoodCuisine.STAPLE,
            category = "Healthy Fat",
            defaultState = CookingState.READY,
            per100g = NutrientProfile(
                calories = 654.0, proteinG = 15.2, carbsG = 13.7, fiberG = 6.7,
                totalFatG = 65.2, saturatedFatG = 6.1, unsaturatedFatG = 56.1,
                vitaminEMg = 0.7, thiaminMg = 0.34, vitaminB6Mg = 0.54, folateUg = 98.0, cholineMg = 39.0,
                calciumMg = 98.0, magnesiumMg = 158.0, phosphorusMg = 346.0, potassiumMg = 441.0, sodiumMg = 2.0,
                ironMg = 2.9, zincMg = 3.1, copperUg = 1586.0, seleniumUg = 4.9
            ),
            servings = listOf(FoodServingPreset("30g handful", "۳۰ گرم", 30.0)),
            substitutionGroup = "fat_source"
        ),
        RichFoodItem(
            id = "almonds",
            nameEn = "Almonds",
            nameFa = "بادام درختی",
            cuisine = FoodCuisine.STAPLE,
            category = "Healthy Fat",
            defaultState = CookingState.READY,
            per100g = NutrientProfile(
                calories = 579.0, proteinG = 21.2, carbsG = 21.6, fiberG = 12.5,
                totalFatG = 49.9, saturatedFatG = 3.8, unsaturatedFatG = 43.7,
                vitaminEMg = 25.6, riboflavinMg = 1.14, niacinMg = 3.6, folateUg = 44.0, cholineMg = 52.0,
                calciumMg = 269.0, magnesiumMg = 270.0, phosphorusMg = 481.0, potassiumMg = 733.0, sodiumMg = 1.0,
                ironMg = 3.7, zincMg = 3.1, copperUg = 1031.0, seleniumUg = 4.1
            ),
            servings = listOf(FoodServingPreset("28g (23 almonds)", "۲۸ گرم", 28.0)),
            substitutionGroup = "fat_source"
        ),
        RichFoodItem(
            id = "broccoli_cooked",
            nameEn = "Steamed Broccoli",
            nameFa = "کلم بروکلی بخارپز",
            cuisine = FoodCuisine.INTERNATIONAL,
            category = "Veg & Fruit",
            defaultState = CookingState.COOKED,
            per100g = NutrientProfile(
                calories = 35.0, proteinG = 2.4, carbsG = 7.2, fiberG = 3.3,
                totalFatG = 0.4, saturatedFatG = 0.1, unsaturatedFatG = 0.2,
                vitaminAUg = 77.0, vitaminCMg = 64.9, vitaminEMg = 1.5, vitaminKUg = 141.0,
                riboflavinMg = 0.12, vitaminB6Mg = 0.20, folateUg = 108.0, cholineMg = 40.0,
                calciumMg = 40.0, magnesiumMg = 21.0, phosphorusMg = 67.0, potassiumMg = 293.0, sodiumMg = 41.0,
                ironMg = 0.7, zincMg = 0.5, seleniumUg = 1.6
            ),
            servings = listOf(FoodServingPreset("150g side", "۱۵۰ گرم", 150.0)),
            substitutionGroup = "veg_dish"
        ),
        RichFoodItem(
            id = "spinach_raw",
            nameEn = "Fresh Spinach",
            nameFa = "اسفناج تازه",
            cuisine = FoodCuisine.STAPLE,
            category = "Veg & Fruit",
            defaultState = CookingState.RAW,
            rawToCookedYieldFactor = 0.75,
            per100g = NutrientProfile(
                calories = 23.0, proteinG = 2.9, carbsG = 3.6, fiberG = 2.2,
                totalFatG = 0.4, vitaminAUg = 469.0, vitaminCMg = 28.1, vitaminEMg = 2.0, vitaminKUg = 483.0,
                riboflavinMg = 0.19, vitaminB6Mg = 0.20, folateUg = 194.0,
                calciumMg = 99.0, magnesiumMg = 79.0, phosphorusMg = 49.0, potassiumMg = 558.0, sodiumMg = 79.0,
                ironMg = 2.7, zincMg = 0.5, copperUg = 130.0
            ),
            servings = listOf(FoodServingPreset("60g bowl", "۶۰ گرم", 60.0)),
            substitutionGroup = "veg_dish"
        ),
        RichFoodItem(
            id = "banana",
            nameEn = "Banana",
            nameFa = "موز",
            cuisine = FoodCuisine.STAPLE,
            category = "Veg & Fruit",
            defaultState = CookingState.READY,
            per100g = NutrientProfile(
                calories = 89.0, proteinG = 1.1, carbsG = 22.8, fiberG = 2.6,
                totalFatG = 0.3, vitaminCMg = 8.7, vitaminB6Mg = 0.37, folateUg = 20.0,
                calciumMg = 5.0, magnesiumMg = 27.0, phosphorusMg = 22.0, potassiumMg = 358.0, sodiumMg = 1.0,
                copperUg = 78.0
            ),
            servings = listOf(FoodServingPreset("1 medium (118g)", "۱ عدد متوسط (۱۱۸ گرم)", 118.0)),
            substitutionGroup = "carb_base"
        ),
        RichFoodItem(
            id = "avocado",
            nameEn = "Avocado",
            nameFa = "آووکادو",
            cuisine = FoodCuisine.INTERNATIONAL,
            category = "Healthy Fat",
            defaultState = CookingState.READY,
            per100g = NutrientProfile(
                calories = 160.0, proteinG = 2.0, carbsG = 8.5, fiberG = 6.7,
                totalFatG = 14.7, saturatedFatG = 2.1, unsaturatedFatG = 11.6,
                vitaminCMg = 10.0, vitaminEMg = 2.1, vitaminKUg = 21.0,
                riboflavinMg = 0.13, niacinMg = 1.7, vitaminB6Mg = 0.26, folateUg = 81.0,
                calciumMg = 12.0, magnesiumMg = 29.0, phosphorusMg = 52.0, potassiumMg = 485.0, sodiumMg = 7.0,
                ironMg = 0.6, zincMg = 0.6, copperUg = 190.0
            ),
            servings = listOf(FoodServingPreset("1/2 avocado (75g)", "نصف عدد (۷۵ گرم)", 75.0)),
            substitutionGroup = "fat_source"
        ),
        RichFoodItem(
            id = "tofu_firm",
            nameEn = "Firm Tofu",
            nameFa = "توفو",
            cuisine = FoodCuisine.INTERNATIONAL,
            category = "Protein",
            defaultState = CookingState.READY,
            per100g = NutrientProfile(
                calories = 144.0, proteinG = 17.3, carbsG = 2.8, fiberG = 2.3,
                totalFatG = 8.7, saturatedFatG = 1.3, unsaturatedFatG = 6.9,
                calciumMg = 683.0, magnesiumMg = 58.0, phosphorusMg = 190.0, potassiumMg = 237.0, sodiumMg = 14.0,
                ironMg = 2.7, zincMg = 1.6, copperUg = 378.0, seleniumUg = 17.4
            ),
            servings = listOf(FoodServingPreset("150g block", "۱۵۰ گرم", 150.0)),
            substitutionGroup = "lean_protein"
        )
    )

    fun findById(id: String): RichFoodItem? = richFoods.firstOrNull { it.id == id }
}
