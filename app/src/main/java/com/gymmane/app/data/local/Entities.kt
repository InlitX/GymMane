package com.gymmane.app.data.local

import androidx.room.Entity
import androidx.room.ForeignKey
import androidx.room.Index
import androidx.room.PrimaryKey
import kotlinx.serialization.Serializable

@Serializable
@Entity(tableName = "workout_sessions")
data class WorkoutSessionEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val title: String,
    val startedAt: Long,
    val finishedAt: Long? = null,
    val durationSeconds: Long = 0,
    val notes: String = "",
    val isDeload: Boolean = false,
    val placeName: String = "Commercial Gym"
)

@Serializable
@Entity(
    tableName = "workout_exercises",
    foreignKeys = [
        ForeignKey(
            entity = WorkoutSessionEntity::class,
            parentColumns = ["id"],
            childColumns = ["sessionId"],
            onDelete = ForeignKey.CASCADE
        )
    ],
    indices = [Index("sessionId")]
)
data class WorkoutExerciseEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val sessionId: Long,
    val exerciseSlug: String,
    val exerciseName: String,
    val orderIndex: Int,
    val supersetGroup: String? = null,
    val restSeconds: Int = 90,
    val notes: String = ""
)

@Serializable
@Entity(
    tableName = "workout_sets",
    foreignKeys = [
        ForeignKey(
            entity = WorkoutExerciseEntity::class,
            parentColumns = ["id"],
            childColumns = ["workoutExerciseId"],
            onDelete = ForeignKey.CASCADE
        )
    ],
    indices = [Index("workoutExerciseId")]
)
data class WorkoutSetEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val workoutExerciseId: Long,
    val setNumber: Int,
    val setType: String = "NORMAL",
    val weightKg: Double = 0.0,
    val reps: Int = 0,
    val rpe: Float? = null,
    val isCompleted: Boolean = false,
    val completedAt: Long? = null
)

@Serializable
@Entity(tableName = "routines")
data class RoutineEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val name: String,
    val description: String = "",
    val scheduledDaysCsv: String = "",
    val exerciseSlugsCsv: String = "",
    val defaultRestSeconds: Int = 90
)

@Serializable
@Entity(tableName = "custom_exercises")
data class CustomExerciseEntity(
    @PrimaryKey val slug: String,
    val name: String,
    val primaryMuscle: String,
    val secondaryMusclesCsv: String = "",
    val equipment: String,
    val difficulty: String = "INTERMEDIATE",
    val instructions: String = ""
)

@Serializable
@Entity(tableName = "favorite_exercises")
data class FavoriteExerciseEntity(
    @PrimaryKey val slug: String,
    val addedAt: Long = System.currentTimeMillis()
)

@Serializable
@Entity(tableName = "exercise_configs")
data class ExerciseConfigEntity(
    @PrimaryKey val slug: String,
    val restSeconds: Int = 90,
    val logByTime: Boolean = false,
    val notes: String = ""
)

@Serializable
@Entity(tableName = "body_metrics")
data class BodyMetricEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val timestamp: Long = System.currentTimeMillis(),
    val weightKg: Double? = null,
    val bodyFatPct: Double? = null,
    val waistCm: Double? = null,
    val chestCm: Double? = null,
    val armCm: Double? = null,
    val thighCm: Double? = null,
    val steps: Int? = null,
    val sleepHours: Double? = null,
    val restingHr: Int? = null,
    val notes: String = ""
)

@Serializable
@Entity(tableName = "food_logs")
data class FoodLogEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val dayStamp: String,
    val name: String,
    val calories: Int,
    val proteinG: Float,
    val carbsG: Float,
    val fatG: Float,
    val servings: Float = 1f,
    val mealSlot: String = "Lunch",
    val nutrientsJson: String = "",
    val cuisine: String = ""
)

@Serializable
@Entity(tableName = "water_logs")
data class WaterLogEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val dayStamp: String,
    val amountMl: Int,
    val timestamp: Long = System.currentTimeMillis()
)

@Serializable
@Entity(tableName = "supplements")
data class SupplementEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val name: String,
    val dose: String,
    val stockCount: Int,
    val lastTakenDayStamp: String = ""
)

@Serializable
@Entity(tableName = "journal_entries")
data class JournalEntryEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val timestamp: Long = System.currentTimeMillis(),
    val title: String,
    val content: String,
    val mood: String = "Strong"
)

@Serializable
@Entity(tableName = "places")
data class PlaceEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val name: String,
    val equipmentCsv: String,
    val isActive: Boolean = false
)

@Serializable
@Entity(tableName = "recovery_logs")
data class RecoveryLogEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val kind: String, // SAUNA, COLD_PLUNGE, CONTRAST, BREATHING
    val durationSeconds: Int,
    val restSeconds: Int = 0,
    val temperatureC: Int? = null,
    val rounds: Int = 1,
    val feelingNote: String = "",
    val timestamp: Long = System.currentTimeMillis()
)

@Serializable
@Entity(tableName = "routes")
data class RouteEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val name: String,
    val activityType: String = "Run",
    val distanceKm: Double,
    val durationSeconds: Long,
    val elevationGainM: Int = 0,
    val polylineEncoded: String = "",
    val timestamp: Long = System.currentTimeMillis()
)

@Serializable
@Entity(tableName = "gym_passes")
data class GymPassEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val gymName: String,
    val memberCode: String,
    val createdAt: Long = System.currentTimeMillis()
)

@Serializable
@Entity(tableName = "progress_photos")
data class ProgressPhotoEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val uriString: String,
    val note: String = "",
    val timestamp: Long = System.currentTimeMillis()
)

@Serializable
@Entity(tableName = "fitness_assessments")
data class FitnessAssessmentEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val timestamp: Long = System.currentTimeMillis(),
    val testTypeName: String,
    val primaryValue: Double,
    val secondaryValue: Double? = null,
    val derivedMetric: Double,
    val tierName: String,
    val notes: String = ""
)

@Serializable
@Entity(tableName = "custom_recipes")
data class CustomRecipeEntity(
    @PrimaryKey(autoGenerate = true) val id: Long = 0,
    val name: String,
    val servingsCount: Int = 2,
    val ingredientsSummary: String,
    val perServingNutrientsJson: String,
    val createdAt: Long = System.currentTimeMillis()
)
