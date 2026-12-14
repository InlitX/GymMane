package com.gymmane.app.data.local

import android.content.Context
import androidx.room.Database
import androidx.room.Room
import androidx.room.RoomDatabase
import androidx.sqlite.db.SupportSQLiteDatabase
import com.gymmane.app.data.model.Equipment
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch

@Database(
    entities = [
        WorkoutSessionEntity::class,
        WorkoutExerciseEntity::class,
        WorkoutSetEntity::class,
        RoutineEntity::class,
        CustomExerciseEntity::class,
        FavoriteExerciseEntity::class,
        ExerciseConfigEntity::class,
        BodyMetricEntity::class,
        FoodLogEntity::class,
        WaterLogEntity::class,
        SupplementEntity::class,
        JournalEntryEntity::class,
        PlaceEntity::class,
        RecoveryLogEntity::class,
        RouteEntity::class,
        GymPassEntity::class,
        ProgressPhotoEntity::class,
        FitnessAssessmentEntity::class,
        CustomRecipeEntity::class
    ],
    version = 3,
    exportSchema = false
)
abstract class GymDatabase : RoomDatabase() {
    abstract fun workoutDao(): WorkoutDao
    abstract fun routineDao(): RoutineDao
    abstract fun customExerciseDao(): CustomExerciseDao
    abstract fun bodyMetricDao(): BodyMetricDao
    abstract fun nutritionDao(): NutritionDao
    abstract fun journalDao(): JournalDao
    abstract fun placeDao(): PlaceDao
    abstract fun extraDao(): RecoveryRoutePassDao
    abstract fun coachDao(): CoachDao

    companion object {
        @Volatile
        private var INSTANCE: GymDatabase? = null

        fun getInstance(context: Context): GymDatabase {
            return INSTANCE ?: synchronized(this) {
                val instance = Room.databaseBuilder(
                    context.applicationContext,
                    GymDatabase::class.java,
                    "gymmane.db"
                )
                    .fallbackToDestructiveMigration(true)
                    .addCallback(SeedCallback())
                    .build()
                INSTANCE = instance
                instance
            }
        }

        private class SeedCallback : Callback() {
            override fun onCreate(db: SupportSQLiteDatabase) {
                super.onCreate(db)
                CoroutineScope(Dispatchers.IO).launch {
                    INSTANCE?.let { seedDefaults(it) }
                }
            }
        }

        suspend fun seedDefaults(db: GymDatabase) {
            val placeDao = db.placeDao()
            if (placeDao.getPlacesSnapshot().isEmpty()) {
                val allEquip = Equipment.entries.joinToString(",") { it.name }
                placeDao.insert(
                    PlaceEntity(
                        name = "Commercial Gym",
                        equipmentCsv = allEquip,
                        isActive = true
                    )
                )
                placeDao.insert(
                    PlaceEntity(
                        name = "Home Gym",
                        equipmentCsv = listOf(
                            Equipment.DUMBBELL,
                            Equipment.KETTLEBELL,
                            Equipment.BAND,
                            Equipment.BODYWEIGHT
                        ).joinToString(",") { it.name },
                        isActive = false
                    )
                )
                placeDao.insert(
                    PlaceEntity(
                        name = "Bodyweight & Rings",
                        equipmentCsv = listOf(
                            Equipment.BODYWEIGHT,
                            Equipment.RINGS,
                            Equipment.BAND
                        ).joinToString(",") { it.name },
                        isActive = false
                    )
                )
            }

            val routineDao = db.routineDao()
            if (routineDao.getRoutinesSnapshot().isEmpty()) {
                routineDao.insertRoutine(
                    RoutineEntity(
                        name = "Pull Day",
                        description = "Vertical pulling, heavy rows, rear delts, and arm flexion",
                        scheduledDaysCsv = "1,4",
                        exerciseSlugsCsv = "pull-up,barbell-bent-over-row,lat-pulldown,face-pull,barbell-curl",
                        defaultRestSeconds = 90
                    )
                )
                routineDao.insertRoutine(
                    RoutineEntity(
                        name = "Push Day",
                        description = "Heavy horizontal press, incline volume, lateral & triceps isolation",
                        scheduledDaysCsv = "2,5",
                        exerciseSlugsCsv = "barbell-bench-press,dumbbell-incline-bench-press,overhead-press,lateral-raise,tricep-pushdown",
                        defaultRestSeconds = 120
                    )
                )
                routineDao.insertRoutine(
                    RoutineEntity(
                        name = "Leg Day",
                        description = "Squat pattern, hinge pattern, unilateral drive, and calves",
                        scheduledDaysCsv = "3,6",
                        exerciseSlugsCsv = "squat,romanian-deadlift,bulgarian-split-squat,leg-curl,standing-calf-raise",
                        defaultRestSeconds = 120
                    )
                )
            }

            val nutritionDao = db.nutritionDao()
            nutritionDao.insertSupplement(
                SupplementEntity(name = "Creatine", dose = "5g daily", stockCount = 60)
            )
            nutritionDao.insertSupplement(
                SupplementEntity(name = "Vitamin D", dose = "2000 IU", stockCount = 90)
            )
            nutritionDao.insertSupplement(
                SupplementEntity(name = "Omega-3", dose = "2 capsules", stockCount = 45)
            )
            nutritionDao.insertSupplement(
                SupplementEntity(name = "Magnesium", dose = "400mg evening", stockCount = 50)
            )
        }
    }
}
