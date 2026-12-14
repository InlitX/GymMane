package com.gymmane.app.domain

import com.gymmane.app.domain.science.*
import org.junit.Assert.*
import org.junit.Test
import kotlin.math.abs

class NutritionScienceEngineTest {

    @Test
    fun `bmr auto-selection chooses Mifflin without body fat, Katch for novice with BF, Cunningham for trained with BF`() {
        val noBf = AthleteProfileInput(sex = BiologicalSex.MALE, ageYears = 28, weightKg = 75.0, heightCm = 178.0, bodyFatPct = null, experience = TrainingExperience.INTERMEDIATE)
        val (bmrNoBf, fNoBf) = NutritionScienceEngine.calculateBmr(noBf)
        assertEquals(BmrFormulaMode.MIFFLIN_ST_JEOR, fNoBf)
        // Mifflin male: 10*75 + 6.25*178 - 5*28 + 5 = 750 + 1112.5 - 140 + 5 = 1727.5
        assertEquals(1727.5, bmrNoBf, 0.5)

        val noviceBf = noBf.copy(bodyFatPct = 18.0, experience = TrainingExperience.NOVICE)
        val (bmrKatch, fKatch) = NutritionScienceEngine.calculateBmr(noviceBf)
        assertEquals(BmrFormulaMode.KATCH_MCARDLE, fKatch)
        // LBM = 75 * 0.82 = 61.5; Katch = 370 + 21.6 * 61.5 = 1698.4
        assertEquals(1698.4, bmrKatch, 0.5)

        val advBf = noBf.copy(bodyFatPct = 15.0, experience = TrainingExperience.ADVANCED)
        val (bmrCunn, fCunn) = NutritionScienceEngine.calculateBmr(advBf)
        assertEquals(BmrFormulaMode.CUNNINGHAM, fCunn)
        // LBM = 75 * 0.85 = 63.75; Cunningham = 500 + 22 * 63.75 = 1902.5
        assertEquals(1902.5, bmrCunn, 0.5)
    }

    @Test
    fun `fat loss deficit scales dynamically by body weight and body fat rather than fixed -500 kcal`() {
        val heavierHighBf = AthleteProfileInput(
            sex = BiologicalSex.MALE, ageYears = 32, weightKg = 105.0, heightCm = 180.0,
            bodyFatPct = 32.0, activityTier = ActivityTier.MODERATE, goal = FitnessGoal.FAT_LOSS
        )
        val leanerLight = AthleteProfileInput(
            sex = BiologicalSex.FEMALE, ageYears = 27, weightKg = 58.0, heightCm = 165.0,
            bodyFatPct = 19.0, activityTier = ActivityTier.LIGHT, goal = FitnessGoal.FAT_LOSS
        )

        val heavyRes = NutritionScienceEngine.calculateEnergyAndTargets(heavierHighBf)
        val leanRes = NutritionScienceEngine.calculateEnergyAndTargets(leanerLight)

        assertTrue("Heavier higher-BF individual should receive a larger daily deficit than lean lighter individual",
            abs(heavyRes.rawGoalDeltaKcal) > abs(leanRes.rawGoalDeltaKcal))
        assertNotEquals(-500, heavyRes.rawGoalDeltaKcal)
        assertNotEquals(-500, leanRes.rawGoalDeltaKcal)
    }

    @Test
    fun `safety floors prevent unsafe calorie prescriptions and pregnancy blocks deficits`() {
        val tinyAggressiveCut = AthleteProfileInput(
            sex = BiologicalSex.FEMALE, ageYears = 30, weightKg = 49.0, heightCm = 156.0,
            activityTier = ActivityTier.SEDENTARY, goal = FitnessGoal.FAT_LOSS, targetWeeklyChangePct = -1.0
        )
        val res = NutritionScienceEngine.calculateEnergyAndTargets(tinyAggressiveCut)
        assertTrue(res.safetyFloorApplied)
        assertTrue(res.targetDailyKcal >= 1200)

        val pregnantCut = AthleteProfileInput(
            sex = BiologicalSex.FEMALE, ageYears = 29, weightKg = 68.0, heightCm = 166.0,
            activityTier = ActivityTier.LIGHT, goal = FitnessGoal.FAT_LOSS,
            medicalFlags = setOf(MedicalFlag.PREGNANCY_OR_LACTATION)
        )
        val pregRes = NutritionScienceEngine.calculateEnergyAndTargets(pregnantCut)
        assertTrue(pregRes.safetyFloorApplied)
        assertTrue(pregRes.targetDailyKcal >= pregRes.effectiveTdeeKcal)
        assertNotNull(pregRes.medicalWarningEn)
        assertNotNull(pregRes.medicalWarningFa)
    }

    @Test
    fun `14 day EMA weight trend feedback triggers calorie correction only on sustained divergence`() {
        val dayMs = 24L * 60 * 60 * 1000
        val now = 1_750_000_000_000L

        // Short span (<14 days) -> 0 adjustment
        val shortHistory = listOf(
            WeightTrendPoint(now - 6 * dayMs, 80.0),
            WeightTrendPoint(now - 4 * dayMs, 79.9),
            WeightTrendPoint(now - 2 * dayMs, 79.8),
            WeightTrendPoint(now, 79.8)
        )
        assertEquals(0, NutritionScienceEngine.computeEmaCalorieAdjustment(shortHistory, expectedWeeklyKg = -0.5))

        // 15 days stagnant at 80.0 kg when expecting -0.5 kg/wk -> should reduce calories by ~75..150 kcal
        val stagnantHistory = listOf(
            WeightTrendPoint(now - 15 * dayMs, 80.0),
            WeightTrendPoint(now - 12 * dayMs, 80.0),
            WeightTrendPoint(now - 9 * dayMs, 80.0),
            WeightTrendPoint(now - 5 * dayMs, 80.0),
            WeightTrendPoint(now - 2 * dayMs, 80.0),
            WeightTrendPoint(now, 80.0)
        )
        val adj = NutritionScienceEngine.computeEmaCalorieAdjustment(stagnantHistory, expectedWeeklyKg = -0.5)
        assertTrue("Expected negative calorie adjustment on stalled weight loss, got $adj", adj in -150..-50)
    }

    @Test
    fun `macro and 21-micronutrient evaluations enforce WHO sat fat cap, DRI fiber, and UL warnings`() {
        val profile = AthleteProfileInput(sex = BiologicalSex.FEMALE, ageYears = 30, weightKg = 62.0, heightCm = 165.0, goal = FitnessGoal.FAT_LOSS)
        val macros = NutritionScienceEngine.calculateMacroTargets(profile, 1800)
        assertTrue(macros.maxSaturatedFatG <= (1800 * 0.10 / 9.0) + 1)
        assertTrue(macros.fiberG in 22..55)
        assertTrue(macros.proteinG >= (62 * 1.8).toInt())

        // Sparse intake vs high sodium/vitamin A test
        val intake = NutrientProfile(
            calories = 1800.0, proteinG = 120.0, vitaminAUg = 3500.0, // exceeds 3000 ug UL
            sodiumMg = 2600.0, // exceeds 2300 mg UL
            ironMg = 6.0, // female 19-50 DRI is 18 mg -> <70% -> LOW_RISK
            vitaminCMg = 90.0 // female DRI 75 mg -> ADEQUATE
        )
        val evals = NutritionScienceEngine.evaluateMicronutrients(intake, BiologicalSex.FEMALE, 30)
        assertEquals(21, evals.size)

        val vitA = evals.first { it.key == "vitA" }
        val sodium = evals.first { it.key == "sodium" }
        val iron = evals.first { it.key == "iron" }
        val vitC = evals.first { it.key == "vitC" }

        assertEquals(MicroStatus.EXCEEDS_UL, vitA.status)
        assertEquals(MicroStatus.EXCEEDS_UL, sodium.status)
        assertEquals(MicroStatus.LOW_RISK, iron.status)
        assertEquals(MicroStatus.ADEQUATE, vitC.status)
    }
}
