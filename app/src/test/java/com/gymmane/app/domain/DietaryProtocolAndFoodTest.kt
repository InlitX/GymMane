package com.gymmane.app.domain

import com.gymmane.app.domain.nutrition.*
import com.gymmane.app.domain.science.*
import org.junit.Assert.*
import org.junit.Test

class DietaryProtocolAndFoodTest {

    @Test
    fun `contraindications block ketogenic and fasting safely and Yo-Yo Dieting is never selectable`() {
        val highRiskUser = AthleteProfileInput(
            sex = BiologicalSex.FEMALE,
            ageYears = 34,
            weightKg = 74.0,
            heightCm = 165.0,
            goal = FitnessGoal.FAT_LOSS,
            medicalFlags = setOf(MedicalFlag.DIABETES_INSULIN_OR_SGLT2, MedicalFlag.EATING_DISORDER_HISTORY)
        )
        val evals = DietaryProtocolEngine.evaluateAll(highRiskUser, targetDailyKcal = 1900)

        val keto = evals.first { it.spec.id == DietaryProtocolId.KETOGENIC }
        val atkins = evals.first { it.spec.id == DietaryProtocolId.ATKINS }
        val fasting = evals.first { it.spec.id == DietaryProtocolId.INTERMITTENT_FASTING }
        val med = evals.first { it.spec.id == DietaryProtocolId.MEDITERRANEAN }
        val yoyo = evals.first { it.spec.id == DietaryProtocolId.YO_YO_DIETING }

        assertEquals(EligibilityStatus.CONTRAINDICATED, keto.status)
        assertEquals(EligibilityStatus.CONTRAINDICATED, atkins.status)
        assertEquals(EligibilityStatus.CONTRAINDICATED, fasting.status)
        assertEquals(EligibilityStatus.RECOMMENDED, med.status)
        assertFalse(yoyo.spec.id.isSelectableProtocol)
        assertEquals(EligibilityStatus.EDUCATIONAL_WARNING, yoyo.status)
    }

    @Test
    fun `weight cycling detector catches rapid yo-yo reversals within 90 days`() {
        val dayMs = 24L * 60 * 60 * 1000
        val now = 1_750_000_000_000L
        val cyclingHistory = listOf(
            WeightTrendPoint(now - 75 * dayMs, 80.0),
            WeightTrendPoint(now - 55 * dayMs, 76.5), // -4.4%
            WeightTrendPoint(now - 35 * dayMs, 79.8), // +4.3% (rev 1)
            WeightTrendPoint(now - 15 * dayMs, 76.8), // -3.8% (rev 2)
            WeightTrendPoint(now, 79.5)               // +3.5% (rev 3)
        )
        assertTrue(DietaryProtocolEngine.detectWeightCycling(cyclingHistory))

        val steadyCut = listOf(
            WeightTrendPoint(now - 60 * dayMs, 80.0),
            WeightTrendPoint(now - 45 * dayMs, 79.0),
            WeightTrendPoint(now - 30 * dayMs, 78.2),
            WeightTrendPoint(now - 15 * dayMs, 77.4),
            WeightTrendPoint(now, 76.5)
        )
        assertFalse(DietaryProtocolEngine.detectWeightCycling(steadyCut))
    }

    @Test
    fun `raw vs cooked rice yield conversion preserves nutrient mass`() {
        val rice = FoodAndRecipeEngine.findById("rice_cooked")!!
        // 100g raw rice yields 280g cooked rice (yield factor = 2.8)
        val fromRaw = rice.nutrientsFor(grams = 100.0, state = CookingState.RAW)
        val fromCooked = rice.nutrientsFor(grams = 280.0, state = CookingState.COOKED)

        assertEquals(fromRaw.calories, fromCooked.calories, 0.5)
        assertEquals(fromRaw.carbsG, fromCooked.carbsG, 0.2)
        assertEquals(fromRaw.proteinG, fromCooked.proteinG, 0.2)
    }

    @Test
    fun `iranian cuisine foods exist, recipe builder aggregates macros and micros, and substitutions match role`() {
        val iranianDishes = FoodAndRecipeEngine.richFoods.filter { it.cuisine == FoodCuisine.IRANIAN }
        assertTrue("Expected rich Iranian cuisine catalog >= 15 dishes", iranianDishes.size >= 15)

        val joojeh = FoodAndRecipeEngine.findById("joojeh_kabab")!!
        val rice = FoodAndRecipeEngine.findById("rice_cooked")!!
        val oliveOil = FoodAndRecipeEngine.findById("olive_oil")!!

        val summary = FoodAndRecipeEngine.calculateRecipeNutrition(
            ingredients = listOf(
                RecipeIngredientSpec(joojeh, 200.0, CookingState.COOKED),
                RecipeIngredientSpec(rice, 220.0, CookingState.COOKED),
                RecipeIngredientSpec(oliveOil, 10.0, CookingState.READY)
            ),
            servingsCount = 2
        )

        val expectedTotalKcal = (172.0 * 2.0) + (130.0 * 2.2) + (884.0 * 0.1)
        assertEquals(expectedTotalKcal, summary.totalNutrients.calories, 1.0)
        assertEquals(expectedTotalKcal / 2.0, summary.perServingNutrients.calories, 0.5)
        assertTrue(summary.perServingNutrients.vitaminB6Mg > 0.4)
        assertTrue(summary.perServingNutrients.vitaminEMg > 0.5)

        val koobideh = FoodAndRecipeEngine.findById("kabab_koobideh")!!
        val subs = FoodAndRecipeEngine.findSubstitutions(koobideh, 110.0)
        assertTrue(subs.isNotEmpty())
        assertTrue(subs.any { it.food.id == "lean_beef_cooked" })
    }
}
