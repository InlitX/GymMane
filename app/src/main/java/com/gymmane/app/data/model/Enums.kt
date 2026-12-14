package com.gymmane.app.data.model

import kotlinx.serialization.Serializable

@Serializable
enum class MuscleGroup(val label: String, val isFront: Boolean, val isBack: Boolean) {
    CHEST("Chest", true, false),
    BACK("Back & Lats", false, true),
    SHOULDERS("Shoulders", true, true),
    BICEPS("Biceps", true, false),
    TRICEPS("Triceps", false, true),
    FOREARMS("Forearms", true, true),
    CORE("Core & Abs", true, false),
    QUADS("Quads", true, false),
    HAMSTRINGS("Hamstrings", false, true),
    GLUTES("Glutes", false, true),
    CALVES("Calves", true, true),
    CARDIO("Cardio & Conditioning", true, true)
}

@Serializable
enum class Equipment(val label: String) {
    BARBELL("Barbell"),
    DUMBBELL("Dumbbell"),
    CABLE("Cable"),
    MACHINE("Machine"),
    KETTLEBELL("Kettlebell"),
    BODYWEIGHT("Bodyweight"),
    BAND("Resistance Band"),
    RINGS("Gymnastic Rings"),
    CARDIO("Cardio")
}

@Serializable
enum class SetType(val code: String, val label: String) {
    NORMAL("N", "Normal"),
    WARMUP("W", "Warm-up"),
    DROP("D", "Drop Set"),
    FAILURE("F", "Failure"),
    REST_PAUSE("R", "Rest-Pause"),
    CLUSTER("C", "Cluster")
}

@Serializable
enum class Difficulty(val label: String) {
    BEGINNER("Beginner"),
    INTERMEDIATE("Intermediate"),
    ADVANCED("Advanced")
}

enum class ThemeMode(val label: String) {
    SYSTEM("System"),
    LIGHT("Light"),
    DARK("Dark")
}

enum class WeightUnit(val label: String) {
    KG("kg"),
    LB("lb")
}

enum class RecoveryKind(val title: String, val subtitle: String, val isHeat: Boolean, val isCold: Boolean) {
    SAUNA("Sauna", "Time, heat and rounds", true, false),
    COLD_PLUNGE("Cold plunge", "Ice bath or cold shower", false, true),
    CONTRAST("Contrast", "Hot and cold, round after round", true, true),
    BREATHING("Breathing", "Guided, to slow everything down", false, false)
}

enum class MuscleMapMode(val label: String) {
    WEEK("Week"),
    THIRTY_DAYS("30D"),
    RECOVERY("Recovery"),
    UNTRAINED("Untrained")
}

data class ExerciseDefinition(
    val slug: String,
    val name: String,
    val primaryMuscle: MuscleGroup,
    val secondaryMuscles: List<MuscleGroup>,
    val equipment: Equipment,
    val difficulty: Difficulty = Difficulty.INTERMEDIATE,
    val instructions: String = "",
    val steps: List<String> = emptyList(),
    val isCustom: Boolean = false
)

data class FoodTemplate(
    val id: String,
    val name: String,
    val servingLabel: String,
    val calories: Int,
    val proteinG: Float,
    val carbsG: Float,
    val fatG: Float,
    val category: String
)

data class BadgeDefinition(
    val id: String,
    val title: String,
    val description: String,
    val assetKey: String,
    val isUnlocked: Boolean,
    val progressText: String
)
