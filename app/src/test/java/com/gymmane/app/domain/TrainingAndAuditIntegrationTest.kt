package com.gymmane.app.domain

import com.gymmane.app.data.local.*
import com.gymmane.app.data.model.*
import com.gymmane.app.domain.audit.DecisionAuditEngine
import com.gymmane.app.domain.nutrition.DietaryProtocolEngine
import com.gymmane.app.domain.science.*
import com.gymmane.app.domain.training.*
import org.junit.Assert.*
import org.junit.Test

class TrainingAndAuditIntegrationTest {

    private val sampleExercises = listOf(
        ExerciseDefinition("squat", "Barbell Squat", MuscleGroup.QUADS, emptyList(), Equipment.BARBELL, Difficulty.INTERMEDIATE, ""),
        ExerciseDefinition("goblet-squat", "Goblet Squat", MuscleGroup.QUADS, emptyList(), Equipment.DUMBBELL, Difficulty.BEGINNER, ""),
        ExerciseDefinition("barbell-bench-press", "Barbell Bench Press", MuscleGroup.CHEST, emptyList(), Equipment.BARBELL, Difficulty.INTERMEDIATE, ""),
        ExerciseDefinition("dumbbell-bench-press", "Dumbbell Bench Press", MuscleGroup.CHEST, emptyList(), Equipment.DUMBBELL, Difficulty.BEGINNER, ""),
        ExerciseDefinition("dumbbell-incline-bench-press", "Incline Dumbbell Press", MuscleGroup.CHEST, emptyList(), Equipment.DUMBBELL, Difficulty.BEGINNER, ""),
        ExerciseDefinition("barbell-bent-over-row", "Barbell Row", MuscleGroup.BACK, emptyList(), Equipment.BARBELL, Difficulty.INTERMEDIATE, ""),
        ExerciseDefinition("pull-up", "Pull-Up", MuscleGroup.BACK, emptyList(), Equipment.BODYWEIGHT, Difficulty.INTERMEDIATE, ""),
        ExerciseDefinition("romanian-deadlift", "Romanian Deadlift", MuscleGroup.HAMSTRINGS, emptyList(), Equipment.BARBELL, Difficulty.INTERMEDIATE, ""),
        ExerciseDefinition("overhead-press", "Overhead Press", MuscleGroup.SHOULDERS, emptyList(), Equipment.BARBELL, Difficulty.INTERMEDIATE, ""),
        ExerciseDefinition("lateral-raise", "Lateral Raise", MuscleGroup.SHOULDERS, emptyList(), Equipment.DUMBBELL, Difficulty.BEGINNER, ""),
        ExerciseDefinition("barbell-curl", "Barbell Curl", MuscleGroup.BICEPS, emptyList(), Equipment.BARBELL, Difficulty.BEGINNER, ""),
        ExerciseDefinition("tricep-pushdown", "Tricep Pushdown", MuscleGroup.TRICEPS, emptyList(), Equipment.CABLE, Difficulty.BEGINNER, ""),
        ExerciseDefinition("plank", "Plank", MuscleGroup.CORE, emptyList(), Equipment.BODYWEIGHT, Difficulty.BEGINNER, ""),
        ExerciseDefinition("standing-calf-raise", "Standing Calf Raise", MuscleGroup.CALVES, emptyList(), Equipment.MACHINE, Difficulty.BEGINNER, "")
    )

    @Test
    fun `cardio and mobility tests compute validated VO2max and inject corrective adaptations`() {
        val profile = AthleteProfileInput(
            sex = BiologicalSex.MALE, ageYears = 30, weightKg = 80.0, heightCm = 178.0,
            experience = TrainingExperience.INTERMEDIATE, goal = FitnessGoal.RECOMPOSITION,
            targetDaysPerWeek = 4
        )

        val cooper = TrainingPersonalizationEngine.evaluateTest(FitnessTestType.COOPER_12MIN_METERS, 2400.0, null, profile)
        // (2400 - 504.9) / 44.73 = 42.37 ml/kg/min -> GOOD
        assertEquals(42.37, cooper.derivedMetric, 0.3)
        assertEquals(FitnessTier.GOOD, cooper.tier)

        val rockport = TrainingPersonalizationEngine.evaluateTest(FitnessTestType.ROCKPORT_1MILE_VO2, 16.0, 155.0, profile)
        assertTrue(rockport.derivedMetric in 20.0..60.0)

        val badSitReach = TrainingPersonalizationEngine.evaluateTest(FitnessTestType.SIT_AND_REACH_CM, 16.0, null, profile)
        val badSquatScreen = TrainingPersonalizationEngine.evaluateTest(FitnessTestType.OVERHEAD_SQUAT_SCREEN, 1.0, null, profile)
        val badShoulder = TrainingPersonalizationEngine.evaluateTest(FitnessTestType.SHOULDER_MOBILITY_SCREEN, 1.0, null, profile)

        val plan = TrainingPersonalizationEngine.buildPersonalizedPlan(
            profile = profile,
            assessments = listOf(cooper, badSitReach, badSquatScreen, badShoulder),
            allowedEquipment = Equipment.entries.toSet(),
            allExercises = sampleExercises,
            sessions = emptyList(),
            latestAssessmentTimestampMs = System.currentTimeMillis() - (50L * 24 * 60 * 60 * 1000) // 50 days -> needs reassessment
        )

        assertEquals(PeriodizationModel.DAILY_UNDULATING, plan.periodization)
        assertTrue(plan.reassessmentRecommended)
        assertTrue(plan.schedule.first().warmupMobilitySlugs.contains("hamstring-stretch"))
        assertTrue(plan.schedule.first().warmupMobilitySlugs.contains("cross-body-shoulder-stretch"))
        // Squat limitation should swap out barbell squat for goblet-squat
        val allPlannedSlugs = plan.schedule.flatMap { it.exerciseSlugs }
        assertFalse(allPlannedSlugs.contains("squat"))
        assertTrue(allPlannedSlugs.contains("goblet-squat"))
        // Shoulder limitation should swap out overhead-press for lateral-raise
        assertFalse(allPlannedSlugs.contains("overhead-press"))
        assertTrue(allPlannedSlugs.contains("lateral-raise"))
    }

    @Test
    fun `ACSM 2-for-2 overload increases weight after 2 strong sessions and fatigue triggers deload`() {
        fun makeSession(id: Long, startedAt: Long, reps: Int, rpe: Float): WorkoutSessionFull {
            return WorkoutSessionFull(
                session = WorkoutSessionEntity(id = id, title = "Push", startedAt = startedAt, finishedAt = startedAt + 3600_000),
                exercises = listOf(
                    WorkoutExerciseWithSets(
                        exercise = WorkoutExerciseEntity(id = id * 10, sessionId = id, exerciseSlug = "barbell-bench-press", exerciseName = "Bench Press", orderIndex = 0),
                        sets = listOf(
                            WorkoutSetEntity(id = id * 100 + 1, workoutExerciseId = id * 10, setNumber = 1, weightKg = 80.0, reps = reps, rpe = rpe, isCompleted = true),
                            WorkoutSetEntity(id = id * 100 + 2, workoutExerciseId = id * 10, setNumber = 2, weightKg = 80.0, reps = reps, rpe = rpe, isCompleted = true)
                        )
                    )
                )
            )
        }

        val now = 1_750_000_000_000L
        val strongSessions = listOf(
            makeSession(1, now - 4 * 86_400_000L, reps = 12, rpe = 8.0f),
            makeSession(2, now - 1 * 86_400_000L, reps = 12, rpe = 8.2f)
        )
        val healthyMetrics = listOf(
            BodyMetricEntity(timestamp = now - 3 * 86_400_000L, sleepHours = 7.5, restingHr = 58),
            BodyMetricEntity(timestamp = now, sleepHours = 7.8, restingHr = 58)
        )
        val overloadDecisions = TrainingPersonalizationEngine.evaluateProgression(strongSessions, healthyMetrics, targetRepCeiling = 10)
        assertEquals(OverloadAction.INCREASE_LOAD, overloadDecisions.first().action)
        assertTrue((overloadDecisions.first().suggestedWeightKg ?: 0.0) > 80.0)

        val fatiguedMetrics = listOf(
            BodyMetricEntity(timestamp = now - 6 * 86_400_000L, sleepHours = 7.5, restingHr = 58),
            BodyMetricEntity(timestamp = now - 4 * 86_400_000L, sleepHours = 7.4, restingHr = 59),
            BodyMetricEntity(timestamp = now - 2 * 86_400_000L, sleepHours = 7.2, restingHr = 59),
            BodyMetricEntity(timestamp = now, sleepHours = 5.0, restingHr = 70)
        )
        val deloadDecisions = TrainingPersonalizationEngine.evaluateProgression(strongSessions, fatiguedMetrics, targetRepCeiling = 10)
        assertEquals(OverloadAction.DELOAD_FATIGUE, deloadDecisions.first().action)
    }

    @Test
    fun `decision audit engine produces end-to-end traceable bilingual audit trail`() {
        val profile = AthleteProfileInput(sex = BiologicalSex.MALE, ageYears = 29, weightKg = 78.0, heightCm = 180.0, goal = FitnessGoal.FAT_LOSS)
        val energy = NutritionScienceEngine.calculateEnergyAndTargets(profile)
        val evals = DietaryProtocolEngine.evaluateAll(profile, energy.targetDailyKcal)
        val med = evals.first { it.spec.id.name == "MEDITERRANEAN" }
        val macros = med.macroPreview
        val plan = TrainingPersonalizationEngine.buildPersonalizedPlan(profile, emptyList(), Equipment.entries.toSet(), sampleExercises, emptyList(), null)

        val trail = DecisionAuditEngine.buildAuditTrail(profile, energy, macros, med, emptyList(), plan)
        assertEquals(4, trail.size)
        assertTrue(trail.all { it.formulaAndCitation.isNotBlank() && it.inputsUsedFa.isNotBlank() && it.triggerRuleEn.isNotBlank() })
    }
}
