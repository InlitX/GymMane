package com.gymmane.app.data.repository

import android.content.Context
import com.gymmane.app.data.catalog.ExerciseCatalogue
import com.gymmane.app.data.local.*
import com.gymmane.app.data.model.BadgeDefinition
import com.gymmane.app.data.model.Difficulty
import com.gymmane.app.data.model.Equipment
import com.gymmane.app.data.model.ExerciseDefinition
import com.gymmane.app.data.model.MuscleGroup
import com.gymmane.app.data.preferences.UserPreferences
import com.gymmane.app.data.preferences.UserPrefsRepository
import com.gymmane.app.domain.science.NutrientProfile
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.combine
import kotlinx.serialization.Serializable
import kotlinx.serialization.encodeToString
import kotlinx.serialization.json.Json
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Date
import java.util.Locale

@Serializable
data class FullBackupPayload(
    val version: Int = 2,
    val exportedAt: Long = System.currentTimeMillis(),
    val sessions: List<WorkoutSessionEntity> = emptyList(),
    val exercises: List<WorkoutExerciseEntity> = emptyList(),
    val sets: List<WorkoutSetEntity> = emptyList(),
    val routines: List<RoutineEntity> = emptyList(),
    val bodyMetrics: List<BodyMetricEntity> = emptyList(),
    val places: List<PlaceEntity> = emptyList()
)

class GymRepository(
    private val context: Context,
    private val db: GymDatabase,
    val prefs: UserPrefsRepository
) {
    private val builtInExercises: List<ExerciseDefinition> by lazy {
        ExerciseCatalogue.loadAll(context)
    }

    private val json = Json { prettyPrint = true; ignoreUnknownKeys = true }

    val allSessions: Flow<List<WorkoutSessionFull>> = db.workoutDao().observeAllSessions()
    val activeSession: Flow<WorkoutSessionFull?> = db.workoutDao().observeActiveSession()
    val routines: Flow<List<RoutineEntity>> = db.routineDao().observeRoutines()
    val bodyMetrics: Flow<List<BodyMetricEntity>> = db.bodyMetricDao().observeMetrics()
    val journalEntries: Flow<List<JournalEntryEntity>> = db.journalDao().observeEntries()
    val places: Flow<List<PlaceEntity>> = db.placeDao().observePlaces()
    val supplements: Flow<List<SupplementEntity>> = db.nutritionDao().observeSupplements()
    val allFoodLogs: Flow<List<FoodLogEntity>> = db.nutritionDao().observeAllFood()
    val allWaterLogs: Flow<List<WaterLogEntity>> = db.nutritionDao().observeAllWater()
    val favorites: Flow<List<FavoriteExerciseEntity>> = db.customExerciseDao().observeFavorites()
    val exerciseConfigs: Flow<List<ExerciseConfigEntity>> = db.customExerciseDao().observeConfigs()
    val recoveryLogs: Flow<List<RecoveryLogEntity>> = db.extraDao().observeRecoveryLogs()
    val routes: Flow<List<RouteEntity>> = db.extraDao().observeRoutes()
    val gymPasses: Flow<List<GymPassEntity>> = db.extraDao().observeGymPasses()
    val progressPhotos: Flow<List<ProgressPhotoEntity>> = db.extraDao().observePhotos()
    val assessments: Flow<List<FitnessAssessmentEntity>> = db.coachDao().observeAssessments()
    val recipes: Flow<List<CustomRecipeEntity>> = db.coachDao().observeRecipes()
    val preferences: Flow<UserPreferences> = prefs.preferences

    val allExercises: Flow<List<ExerciseDefinition>> =
        db.customExerciseDao().observeCustomExercises().combine(allSessions) { custom, _ ->
            val mappedCustom = custom.map {
                ExerciseDefinition(
                    slug = it.slug,
                    name = it.name,
                    primaryMuscle = runCatching { MuscleGroup.valueOf(it.primaryMuscle) }.getOrDefault(MuscleGroup.CHEST),
                    secondaryMuscles = it.secondaryMusclesCsv.split(",").filter { s -> s.isNotBlank() }
                        .mapNotNull { s -> runCatching { MuscleGroup.valueOf(s) }.getOrNull() },
                    equipment = runCatching { Equipment.valueOf(it.equipment) }.getOrDefault(Equipment.DUMBBELL),
                    difficulty = runCatching { Difficulty.valueOf(it.difficulty) }.getOrDefault(Difficulty.INTERMEDIATE),
                    instructions = it.instructions,
                    steps = it.instructions.split("\n").filter { line -> line.isNotBlank() },
                    isCustom = true
                )
            }
            mappedCustom + builtInExercises
        }

    fun observeFoodForDay(dayStamp: String): Flow<List<FoodLogEntity>> = db.nutritionDao().observeFoodForDay(dayStamp)
    fun observeWaterForDay(dayStamp: String): Flow<List<WaterLogEntity>> = db.nutritionDao().observeWaterForDay(dayStamp)

    suspend fun startEmptyOrSeededSession(
        title: String,
        exerciseSlugs: List<String>,
        isDeload: Boolean = false,
        defaultRestSeconds: Int = 90
    ): Long {
        val activePlace = db.placeDao().getPlacesSnapshot().firstOrNull { it.isActive }?.name ?: "Commercial Gym"
        val now = System.currentTimeMillis()
        val sessionId = db.workoutDao().insertSession(
            WorkoutSessionEntity(
                title = title,
                startedAt = now,
                isDeload = isDeload,
                placeName = activePlace
            )
        )
        val pastSessions = db.workoutDao().getAllSessionsSnapshot().filter { it.session.finishedAt != null }
        val catalogMap = builtInExercises.associateBy { it.slug }

        exerciseSlugs.forEachIndexed { idx, slug ->
            val def = catalogMap[slug]
            val exName = def?.name ?: ExerciseCatalogue.slugToTitle(slug)
            val weId = db.workoutDao().insertWorkoutExercise(
                WorkoutExerciseEntity(
                    sessionId = sessionId,
                    exerciseSlug = slug,
                    exerciseName = exName,
                    orderIndex = idx,
                    restSeconds = defaultRestSeconds
                )
            )
            val lastSets = pastSessions
                .flatMap { it.exercises }
                .firstOrNull { it.exercise.exerciseSlug == slug }
                ?.sets
                ?.filter { it.isCompleted }
                .orEmpty()

            val count = maxOf(3, lastSets.size)
            for (s in 1..count) {
                val prev = lastSets.getOrNull(s - 1)
                val baseWeight = prev?.weightKg ?: 20.0
                val finalWeight = if (isDeload) (baseWeight * 0.7).toInt().toDouble() else baseWeight
                db.workoutDao().insertSet(
                    WorkoutSetEntity(
                        workoutExerciseId = weId,
                        setNumber = s,
                        setType = prev?.setType ?: "NORMAL",
                        weightKg = finalWeight,
                        reps = prev?.reps ?: 10,
                        isCompleted = false
                    )
                )
            }
        }
        return sessionId
    }

    suspend fun addExerciseToSession(sessionId: Long, exercise: ExerciseDefinition, restSeconds: Int) {
        val existing = db.workoutDao().getAllSessionsSnapshot().firstOrNull { it.session.id == sessionId }
        val nextIndex = existing?.exercises?.size ?: 0
        val weId = db.workoutDao().insertWorkoutExercise(
            WorkoutExerciseEntity(
                sessionId = sessionId,
                exerciseSlug = exercise.slug,
                exerciseName = exercise.name,
                orderIndex = nextIndex,
                restSeconds = restSeconds
            )
        )
        for (s in 1..3) {
            db.workoutDao().insertSet(
                WorkoutSetEntity(
                    workoutExerciseId = weId,
                    setNumber = s,
                    weightKg = 20.0,
                    reps = 10
                )
            )
        }
    }

    suspend fun addSet(workoutExerciseId: Long, currentSets: List<WorkoutSetEntity>) {
        val last = currentSets.lastOrNull()
        db.workoutDao().insertSet(
            WorkoutSetEntity(
                workoutExerciseId = workoutExerciseId,
                setNumber = currentSets.size + 1,
                setType = last?.setType ?: "NORMAL",
                weightKg = last?.weightKg ?: 20.0,
                reps = last?.reps ?: 10,
                isCompleted = false
            )
        )
    }

    suspend fun updateSet(set: WorkoutSetEntity) = db.workoutDao().updateSet(set)
    suspend fun deleteSet(setId: Long) = db.workoutDao().deleteSet(setId)
    suspend fun deleteWorkoutExercise(id: Long) = db.workoutDao().deleteWorkoutExercise(id)
    suspend fun updateWorkoutExercise(exercise: WorkoutExerciseEntity) = db.workoutDao().updateWorkoutExercise(exercise)

    suspend fun finishSession(session: WorkoutSessionEntity, notes: String) {
        val now = System.currentTimeMillis()
        val duration = ((now - session.startedAt) / 1000L).coerceAtLeast(60L)
        db.workoutDao().updateSession(
            session.copy(
                finishedAt = now,
                durationSeconds = duration,
                notes = notes
            )
        )
    }

    suspend fun discardSession(sessionId: Long) = db.workoutDao().deleteSession(sessionId)

    suspend fun saveRoutine(routine: RoutineEntity): Long = db.routineDao().insertRoutine(routine)
    suspend fun deleteRoutine(id: Long) = db.routineDao().deleteRoutine(id)

    suspend fun saveCustomExercise(exercise: CustomExerciseEntity) = db.customExerciseDao().insert(exercise)
    suspend fun toggleFavorite(slug: String, currentlyFav: Boolean) {
        if (currentlyFav) db.customExerciseDao().removeFavorite(slug)
        else db.customExerciseDao().addFavorite(FavoriteExerciseEntity(slug = slug))
    }
    suspend fun saveExerciseConfig(config: ExerciseConfigEntity) = db.customExerciseDao().upsertConfig(config)

    suspend fun saveBodyMetric(metric: BodyMetricEntity) = db.bodyMetricDao().insert(metric)
    suspend fun deleteBodyMetric(id: Long) = db.bodyMetricDao().delete(id)

    suspend fun addFood(food: FoodLogEntity) = db.nutritionDao().insertFood(food)
    suspend fun deleteFood(id: Long) = db.nutritionDao().deleteFood(id)
    suspend fun addWater(dayStamp: String, amountMl: Int) = db.nutritionDao().insertWater(WaterLogEntity(dayStamp = dayStamp, amountMl = amountMl))
    suspend fun toggleSupplementTaken(supplement: SupplementEntity, todayStamp: String) {
        val already = supplement.lastTakenDayStamp == todayStamp
        val newStock = if (already) supplement.stockCount + 1 else (supplement.stockCount - 1).coerceAtLeast(0)
        db.nutritionDao().updateSupplement(
            supplement.copy(
                stockCount = newStock,
                lastTakenDayStamp = if (already) "" else todayStamp
            )
        )
    }

    suspend fun addSupplement(name: String, dose: String, stock: Int) {
        db.nutritionDao().insertSupplement(SupplementEntity(name = name, dose = dose, stockCount = stock))
    }

    suspend fun deleteSupplement(id: Long) = db.nutritionDao().deleteSupplement(id)

    suspend fun saveJournalEntry(entry: JournalEntryEntity) = db.journalDao().insert(entry)
    suspend fun deleteJournalEntry(id: Long) = db.journalDao().delete(id)

    suspend fun setActivePlace(id: Long) = db.placeDao().setActivePlace(id)
    suspend fun savePlace(place: PlaceEntity) = db.placeDao().insert(place)
    suspend fun deletePlace(id: Long) = db.placeDao().delete(id)

    suspend fun addRecoveryLog(log: RecoveryLogEntity) = db.extraDao().insertRecovery(log)
    suspend fun deleteRecoveryLog(id: Long) = db.extraDao().deleteRecovery(id)

    suspend fun addRoute(route: RouteEntity) = db.extraDao().insertRoute(route)
    suspend fun deleteRoute(id: Long) = db.extraDao().deleteRoute(id)

    suspend fun addGymPass(pass: GymPassEntity) = db.extraDao().insertGymPass(pass)
    suspend fun deleteGymPass(id: Long) = db.extraDao().deleteGymPass(id)

    suspend fun addProgressPhoto(uriString: String, note: String = "") =
        db.extraDao().insertPhoto(ProgressPhotoEntity(uriString = uriString, note = note))
    suspend fun deleteProgressPhoto(id: Long) = db.extraDao().deletePhoto(id)

    suspend fun saveAssessment(entity: FitnessAssessmentEntity): Long = db.coachDao().insertAssessment(entity)
    suspend fun deleteAssessment(id: Long) = db.coachDao().deleteAssessment(id)
    suspend fun saveRecipe(recipe: CustomRecipeEntity): Long = db.coachDao().insertRecipe(recipe)
    suspend fun deleteRecipe(id: Long) = db.coachDao().deleteRecipe(id)

    suspend fun exportJsonBackup(): String {
        val fullSessions = db.workoutDao().getAllSessionsSnapshot()
        val payload = FullBackupPayload(
            sessions = fullSessions.map { it.session },
            exercises = fullSessions.flatMap { s -> s.exercises.map { it.exercise } },
            sets = fullSessions.flatMap { s -> s.exercises.flatMap { it.sets } },
            routines = db.routineDao().getRoutinesSnapshot(),
            bodyMetrics = db.bodyMetricDao().getMetricsSnapshot(),
            places = db.placeDao().getPlacesSnapshot()
        )
        return json.encodeToString(payload)
    }

    suspend fun importJsonBackup(raw: String): Boolean {
        return runCatching {
            val payload = json.decodeFromString<FullBackupPayload>(raw)
            val sessionIdMap = mutableMapOf<Long, Long>()
            payload.sessions.forEach { s ->
                val newId = db.workoutDao().insertSession(s.copy(id = 0))
                sessionIdMap[s.id] = newId
            }
            val exIdMap = mutableMapOf<Long, Long>()
            payload.exercises.forEach { ex ->
                val mappedSession = sessionIdMap[ex.sessionId] ?: return@forEach
                val newExId = db.workoutDao().insertWorkoutExercise(ex.copy(id = 0, sessionId = mappedSession))
                exIdMap[ex.id] = newExId
            }
            payload.sets.forEach { st ->
                val mappedEx = exIdMap[st.workoutExerciseId] ?: return@forEach
                db.workoutDao().insertSet(st.copy(id = 0, workoutExerciseId = mappedEx))
            }
            payload.routines.forEach { db.routineDao().insertRoutine(it.copy(id = 0)) }
            payload.bodyMetrics.forEach { db.bodyMetricDao().insert(it.copy(id = 0)) }
            true
        }.getOrDefault(false)
    }

    suspend fun exportCsv(): String {
        val sb = StringBuilder("Date,Workout,Exercise,Set,Type,WeightKg,Reps,RPE,Completed\n")
        val fmt = SimpleDateFormat("yyyy-MM-dd HH:mm", Locale.ROOT)
        val sessions = db.workoutDao().getAllSessionsSnapshot().filter { it.session.finishedAt != null }
        sessions.forEach { full ->
            val dateStr = fmt.format(Date(full.session.startedAt))
            full.exercises.forEach { ex ->
                ex.sets.forEach { st ->
                    sb.append("\"$dateStr\",\"${full.session.title}\",\"${ex.exercise.exerciseName}\",${st.setNumber},${st.setType},${st.weightKg},${st.reps},${st.rpe ?: ""},${st.isCompleted}\n")
                }
            }
        }
        return sb.toString()
    }

    suspend fun wipeAllData() {
        db.workoutDao().clearAllSessions()
        db.routineDao().clearAll()
        db.customExerciseDao().clearAll()
        db.customExerciseDao().clearFavorites()
        db.customExerciseDao().clearConfigs()
        db.bodyMetricDao().clearAll()
        db.nutritionDao().clearAllFood()
        db.nutritionDao().clearAllWater()
        db.nutritionDao().clearAllSupplements()
        db.journalDao().clearAll()
        db.placeDao().clearAll()
        db.extraDao().clearRecovery()
        db.extraDao().clearRoutes()
        db.extraDao().clearGymPasses()
        db.extraDao().clearPhotos()
        db.coachDao().clearAssessments()
        db.coachDao().clearRecipes()
        GymDatabase.seedDefaults(db)
    }

    companion object {
        private val compactJson = Json { ignoreUnknownKeys = true }

        fun encodeNutrients(profile: NutrientProfile): String =
            compactJson.encodeToString(profile)

        fun decodeNutrients(raw: String): NutrientProfile? =
            if (raw.isBlank()) null else runCatching { compactJson.decodeFromString<NutrientProfile>(raw) }.getOrNull()
        fun todayStamp(ms: Long = System.currentTimeMillis()): String {
            return SimpleDateFormat("yyyy-MM-dd", Locale.ROOT).format(Date(ms))
        }

        fun epley1Rm(weightKg: Double, reps: Int): Double {
            if (weightKg <= 0 || reps <= 0) return 0.0
            if (reps == 1) return weightKg
            return weightKg * (1.0 + reps / 30.0)
        }

        fun computeStreak(sessions: List<WorkoutSessionFull>, restDaysCsv: String): Int {
            val completed = sessions.filter { it.session.finishedAt != null }
            if (completed.isEmpty()) return 0
            val trainedDays = completed.map { todayStamp(it.session.startedAt) }.toSet()
            val restDays = restDaysCsv.split(",").mapNotNull { it.trim().toIntOrNull() }.toSet()

            val cal = Calendar.getInstance()
            var streak = 0
            val todayStr = todayStamp(cal.timeInMillis)
            if (!trainedDays.contains(todayStr)) {
                cal.add(Calendar.DAY_OF_YEAR, -1)
            }
            for (i in 0 until 365) {
                val stamp = todayStamp(cal.timeInMillis)
                val dow = ((cal.get(Calendar.DAY_OF_WEEK) + 5) % 7) + 1
                if (trainedDays.contains(stamp)) {
                    streak++
                } else if (!restDays.contains(dow)) {
                    break
                }
                cal.add(Calendar.DAY_OF_YEAR, -1)
            }
            return streak
        }

        fun evaluateBadges(
            sessions: List<WorkoutSessionFull>,
            routinesCount: Int,
            foodCount: Int,
            waterDaysCount: Int,
            restDaysCsv: String
        ): List<BadgeDefinition> {
            val completed = sessions.filter { it.session.finishedAt != null }
            val workoutCount = completed.size
            val totalSets = completed.sumOf { s -> s.exercises.sumOf { ex -> ex.sets.count { it.isCompleted } } }
            val totalTonnes = completed.sumOf { s ->
                s.exercises.sumOf { ex -> ex.sets.filter { it.isCompleted }.sumOf { it.weightKg * it.reps } }
            } / 1000.0
            val totalHours = completed.sumOf { it.session.durationSeconds } / 3600.0
            val streak = computeStreak(sessions, restDaysCsv)
            val earlyBird = completed.any {
                val c = Calendar.getInstance().apply { timeInMillis = it.session.startedAt }
                c.get(Calendar.HOUR_OF_DAY) < 7
            }
            val heavyDay = completed.any { s ->
                val vol = s.exercises.sumOf { ex -> ex.sets.filter { it.isCompleted }.sumOf { it.weightKg * it.reps } }
                vol >= 10000.0
            }
            val uniqueExercises = completed.flatMap { it.exercises.map { ex -> ex.exercise.exerciseSlug } }.toSet().size

            return listOf(
                BadgeDefinition("firstStep", "First step", "Opened GymMane and started your journey", "firstStep", true, "1/1"),
                BadgeDefinition("firstWorkout", "First Lift", "Complete your first workout", "firstWorkout", workoutCount >= 1, "${minOf(workoutCount, 1)}/1"),
                BadgeDefinition("firstRoutine", "Planner", "Create or customize a routine", "firstRoutine", routinesCount >= 1, "${minOf(routinesCount, 1)}/1"),
                BadgeDefinition("firstRecord", "First PR", "Set your first personal record", "firstRecord", workoutCount >= 1 && totalSets >= 1, if (workoutCount >= 1 && totalSets >= 1) "1/1" else "0/1"),
                BadgeDefinition("workouts10", "10 Sessions", "Complete 10 logged workouts", "workouts10", workoutCount >= 10, "${minOf(workoutCount, 10)}/10"),
                BadgeDefinition("workouts50", "50 Sessions", "Complete 50 logged workouts", "workouts50", workoutCount >= 50, "${minOf(workoutCount, 50)}/50"),
                BadgeDefinition("workouts100", "Century Club", "Complete 100 logged workouts", "workouts100", workoutCount >= 100, "${minOf(workoutCount, 100)}/100"),
                BadgeDefinition("streak3", "3-Day Spark", "Maintain a 3-day streak", "streak3", streak >= 3, "${minOf(streak, 3)}/3"),
                BadgeDefinition("streak7", "Week Warrior", "Maintain a 7-day streak", "streak7", streak >= 7, "${minOf(streak, 7)}/7"),
                BadgeDefinition("streak30", "30-Day Iron", "Maintain a 30-day streak", "streak30", streak >= 30, "${minOf(streak, 30)}/30"),
                BadgeDefinition("sets100", "100 Sets", "Log 100 completed sets", "sets100", totalSets >= 100, "${minOf(totalSets, 100)}/100"),
                BadgeDefinition("sets1000", "1,000 Sets", "Log 1,000 completed sets", "sets1000", totalSets >= 1000, "${minOf(totalSets, 1000)}/1000"),
                BadgeDefinition("tonne1", "First Tonne", "Lift 1,000 kg total volume", "tonne1", totalTonnes >= 1.0, String.format(Locale.ROOT, "%.1f/1t", minOf(totalTonnes, 1.0))),
                BadgeDefinition("tonnes10", "10 Tonnes", "Lift 10,000 kg total volume", "tonnes10", totalTonnes >= 10.0, String.format(Locale.ROOT, "%.1f/10t", minOf(totalTonnes, 10.0))),
                BadgeDefinition("tonnes100", "100 Tonnes", "Lift 100,000 kg total volume", "tonnes100", totalTonnes >= 100.0, String.format(Locale.ROOT, "%.0f/100t", minOf(totalTonnes, 100.0))),
                BadgeDefinition("hours10", "10 Hours", "Train for 10 total hours", "hours10", totalHours >= 10.0, String.format(Locale.ROOT, "%.1f/10h", minOf(totalHours, 10.0))),
                BadgeDefinition("exercises75", "Explorer", "Log 75 unique exercises", "exercises75", uniqueExercises >= 75, "${minOf(uniqueExercises, 75)}/75"),
                BadgeDefinition("earlyBird", "Early Bird", "Start a workout before 7:00 AM", "earlyBird", earlyBird, if (earlyBird) "Unlocked" else "0/1"),
                BadgeDefinition("heavyDay", "Heavy Day", "Lift 10+ tonnes in one session", "heavyDay", heavyDay, if (heavyDay) "Unlocked" else "0/1"),
                BadgeDefinition("food1", "First Fuel", "Log your first meal", "food1", foodCount >= 1, "${minOf(foodCount, 1)}/1"),
                BadgeDefinition("water30", "Hydrated", "Log water across 30 days", "water30", waterDaysCount >= 30, "${minOf(waterDaysCount, 30)}/30")
            )
        }
    }
}
