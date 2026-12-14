package com.gymmane.app.data.local

import androidx.room.Dao
import androidx.room.Embedded
import androidx.room.Insert
import androidx.room.OnConflictStrategy
import androidx.room.Query
import androidx.room.Relation
import androidx.room.Transaction
import androidx.room.Update
import kotlinx.coroutines.flow.Flow

data class WorkoutExerciseWithSets(
    @Embedded val exercise: WorkoutExerciseEntity,
    @Relation(
        parentColumn = "id",
        entityColumn = "workoutExerciseId"
    )
    val sets: List<WorkoutSetEntity>
)

data class WorkoutSessionFull(
    @Embedded val session: WorkoutSessionEntity,
    @Relation(
        entity = WorkoutExerciseEntity::class,
        parentColumn = "id",
        entityColumn = "sessionId"
    )
    val exercises: List<WorkoutExerciseWithSets>
)

@Dao
interface WorkoutDao {
    @Transaction
    @Query("SELECT * FROM workout_sessions ORDER BY startedAt DESC")
    fun observeAllSessions(): Flow<List<WorkoutSessionFull>>

    @Transaction
    @Query("SELECT * FROM workout_sessions WHERE id = :id")
    fun observeSessionById(id: Long): Flow<WorkoutSessionFull?>

    @Transaction
    @Query("SELECT * FROM workout_sessions WHERE finishedAt IS NULL ORDER BY startedAt DESC LIMIT 1")
    fun observeActiveSession(): Flow<WorkoutSessionFull?>

    @Transaction
    @Query("SELECT * FROM workout_sessions ORDER BY startedAt DESC")
    suspend fun getAllSessionsSnapshot(): List<WorkoutSessionFull>

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertSession(session: WorkoutSessionEntity): Long

    @Update
    suspend fun updateSession(session: WorkoutSessionEntity)

    @Query("DELETE FROM workout_sessions WHERE id = :sessionId")
    suspend fun deleteSession(sessionId: Long)

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertWorkoutExercise(exercise: WorkoutExerciseEntity): Long

    @Update
    suspend fun updateWorkoutExercise(exercise: WorkoutExerciseEntity)

    @Query("DELETE FROM workout_exercises WHERE id = :id")
    suspend fun deleteWorkoutExercise(id: Long)

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertSet(set: WorkoutSetEntity): Long

    @Update
    suspend fun updateSet(set: WorkoutSetEntity)

    @Query("DELETE FROM workout_sets WHERE id = :setId")
    suspend fun deleteSet(setId: Long)

    @Query("DELETE FROM workout_sessions")
    suspend fun clearAllSessions()
}

@Dao
interface RoutineDao {
    @Query("SELECT * FROM routines ORDER BY id ASC")
    fun observeRoutines(): Flow<List<RoutineEntity>>

    @Query("SELECT * FROM routines ORDER BY id ASC")
    suspend fun getRoutinesSnapshot(): List<RoutineEntity>

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertRoutine(routine: RoutineEntity): Long

    @Update
    suspend fun updateRoutine(routine: RoutineEntity)

    @Query("DELETE FROM routines WHERE id = :id")
    suspend fun deleteRoutine(id: Long)

    @Query("DELETE FROM routines")
    suspend fun clearAll()
}

@Dao
interface CustomExerciseDao {
    @Query("SELECT * FROM custom_exercises ORDER BY name ASC")
    fun observeCustomExercises(): Flow<List<CustomExerciseEntity>>

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insert(exercise: CustomExerciseEntity)

    @Query("DELETE FROM custom_exercises WHERE slug = :slug")
    suspend fun delete(slug: String)

    @Query("DELETE FROM custom_exercises")
    suspend fun clearAll()

    @Query("SELECT * FROM favorite_exercises")
    fun observeFavorites(): Flow<List<FavoriteExerciseEntity>>

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun addFavorite(fav: FavoriteExerciseEntity)

    @Query("DELETE FROM favorite_exercises WHERE slug = :slug")
    suspend fun removeFavorite(slug: String)

    @Query("DELETE FROM favorite_exercises")
    suspend fun clearFavorites()

    @Query("SELECT * FROM exercise_configs")
    fun observeConfigs(): Flow<List<ExerciseConfigEntity>>

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun upsertConfig(cfg: ExerciseConfigEntity)

    @Query("DELETE FROM exercise_configs")
    suspend fun clearConfigs()
}

@Dao
interface BodyMetricDao {
    @Query("SELECT * FROM body_metrics ORDER BY timestamp DESC")
    fun observeMetrics(): Flow<List<BodyMetricEntity>>

    @Query("SELECT * FROM body_metrics ORDER BY timestamp DESC")
    suspend fun getMetricsSnapshot(): List<BodyMetricEntity>

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insert(metric: BodyMetricEntity): Long

    @Query("DELETE FROM body_metrics WHERE id = :id")
    suspend fun delete(id: Long)

    @Query("DELETE FROM body_metrics")
    suspend fun clearAll()
}

@Dao
interface NutritionDao {
    @Query("SELECT * FROM food_logs WHERE dayStamp = :dayStamp ORDER BY id DESC")
    fun observeFoodForDay(dayStamp: String): Flow<List<FoodLogEntity>>

    @Query("SELECT * FROM food_logs ORDER BY id DESC")
    fun observeAllFood(): Flow<List<FoodLogEntity>>

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertFood(food: FoodLogEntity): Long

    @Query("DELETE FROM food_logs WHERE id = :id")
    suspend fun deleteFood(id: Long)

    @Query("SELECT * FROM water_logs WHERE dayStamp = :dayStamp ORDER BY timestamp DESC")
    fun observeWaterForDay(dayStamp: String): Flow<List<WaterLogEntity>>

    @Query("SELECT * FROM water_logs ORDER BY timestamp DESC")
    fun observeAllWater(): Flow<List<WaterLogEntity>>

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertWater(water: WaterLogEntity): Long

    @Query("DELETE FROM water_logs WHERE id = :id")
    suspend fun deleteWater(id: Long)

    @Query("SELECT * FROM supplements ORDER BY name ASC")
    fun observeSupplements(): Flow<List<SupplementEntity>>

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertSupplement(supplement: SupplementEntity): Long

    @Update
    suspend fun updateSupplement(supplement: SupplementEntity)

    @Query("DELETE FROM supplements WHERE id = :id")
    suspend fun deleteSupplement(id: Long)

    @Query("DELETE FROM food_logs")
    suspend fun clearAllFood()

    @Query("DELETE FROM water_logs")
    suspend fun clearAllWater()

    @Query("DELETE FROM supplements")
    suspend fun clearAllSupplements()
}

@Dao
interface JournalDao {
    @Query("SELECT * FROM journal_entries ORDER BY timestamp DESC")
    fun observeEntries(): Flow<List<JournalEntryEntity>>

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insert(entry: JournalEntryEntity): Long

    @Query("DELETE FROM journal_entries WHERE id = :id")
    suspend fun delete(id: Long)

    @Query("DELETE FROM journal_entries")
    suspend fun clearAll()
}

@Dao
interface PlaceDao {
    @Query("SELECT * FROM places ORDER BY id ASC")
    fun observePlaces(): Flow<List<PlaceEntity>>

    @Query("SELECT * FROM places ORDER BY id ASC")
    suspend fun getPlacesSnapshot(): List<PlaceEntity>

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insert(place: PlaceEntity): Long

    @Update
    suspend fun update(place: PlaceEntity)

    @Query("UPDATE places SET isActive = (id = :activeId)")
    suspend fun setActivePlace(activeId: Long)

    @Query("DELETE FROM places WHERE id = :id")
    suspend fun delete(id: Long)

    @Query("DELETE FROM places")
    suspend fun clearAll()
}

@Dao
interface RecoveryRoutePassDao {
    @Query("SELECT * FROM recovery_logs ORDER BY timestamp DESC")
    fun observeRecoveryLogs(): Flow<List<RecoveryLogEntity>>

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertRecovery(log: RecoveryLogEntity): Long

    @Query("DELETE FROM recovery_logs WHERE id = :id")
    suspend fun deleteRecovery(id: Long)

    @Query("DELETE FROM recovery_logs")
    suspend fun clearRecovery()

    @Query("SELECT * FROM routes ORDER BY timestamp DESC")
    fun observeRoutes(): Flow<List<RouteEntity>>

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertRoute(route: RouteEntity): Long

    @Query("DELETE FROM routes WHERE id = :id")
    suspend fun deleteRoute(id: Long)

    @Query("DELETE FROM routes")
    suspend fun clearRoutes()

    @Query("SELECT * FROM gym_passes ORDER BY createdAt DESC")
    fun observeGymPasses(): Flow<List<GymPassEntity>>

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertGymPass(pass: GymPassEntity): Long

    @Query("DELETE FROM gym_passes WHERE id = :id")
    suspend fun deleteGymPass(id: Long)

    @Query("DELETE FROM gym_passes")
    suspend fun clearGymPasses()

    @Query("SELECT * FROM progress_photos ORDER BY timestamp DESC")
    fun observePhotos(): Flow<List<ProgressPhotoEntity>>

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertPhoto(photo: ProgressPhotoEntity): Long

    @Query("DELETE FROM progress_photos WHERE id = :id")
    suspend fun deletePhoto(id: Long)

    @Query("DELETE FROM progress_photos")
    suspend fun clearPhotos()
}

@Dao
interface CoachDao {
    @Query("SELECT * FROM fitness_assessments ORDER BY timestamp DESC")
    fun observeAssessments(): Flow<List<FitnessAssessmentEntity>>

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertAssessment(assessment: FitnessAssessmentEntity): Long

    @Query("DELETE FROM fitness_assessments WHERE id = :id")
    suspend fun deleteAssessment(id: Long)

    @Query("DELETE FROM fitness_assessments")
    suspend fun clearAssessments()

    @Query("SELECT * FROM custom_recipes ORDER BY createdAt DESC")
    fun observeRecipes(): Flow<List<CustomRecipeEntity>>

    @Insert(onConflict = OnConflictStrategy.REPLACE)
    suspend fun insertRecipe(recipe: CustomRecipeEntity): Long

    @Query("DELETE FROM custom_recipes WHERE id = :id")
    suspend fun deleteRecipe(id: Long)

    @Query("DELETE FROM custom_recipes")
    suspend fun clearRecipes()
}
