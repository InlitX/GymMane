package com.gymmane.app.data.preferences

import android.content.Context
import androidx.datastore.preferences.core.booleanPreferencesKey
import androidx.datastore.preferences.core.doublePreferencesKey
import androidx.datastore.preferences.core.edit
import androidx.datastore.preferences.core.floatPreferencesKey
import androidx.datastore.preferences.core.intPreferencesKey
import androidx.datastore.preferences.core.stringPreferencesKey
import androidx.datastore.preferences.preferencesDataStore
import com.gymmane.app.data.model.ThemeMode
import com.gymmane.app.data.model.WeightUnit
import com.gymmane.app.domain.nutrition.DietaryProtocolId
import com.gymmane.app.domain.science.*
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.map

private val Context.dataStore by preferencesDataStore(name = "gymmane_prefs")

data class UserPreferences(
    val themeMode: ThemeMode = ThemeMode.DARK,
    val weightUnit: WeightUnit = WeightUnit.KG,
    val weeklyGoal: Int = 4,
    val defaultRestSeconds: Int = 90,
    val soundEnabled: Boolean = true,
    val vibrationEnabled: Boolean = true,
    val nutritionEnabled: Boolean = true,
    val calorieGoal: Int = 2649,
    val proteinGoalG: Int = 135,
    val carbsGoalG: Int = 392,
    val fatGoalG: Int = 60,
    val waterGoalMl: Int = 2750,
    val restDaysCsv: String = "7",
    val christmasMode: Boolean = true,
    val displayName: String = "Athlete",
    val username: String = "gymmane",
    val bodyWeightKg: Int = 75,
    val heightCm: Int = 178,
    // Science & Personalization Engine Preferences
    val appLanguage: AppLanguage = AppLanguage.EN,
    val biologicalSex: BiologicalSex = BiologicalSex.MALE,
    val ageYears: Int = 28,
    val activityTier: ActivityTier = ActivityTier.MODERATE,
    val experienceLevel: TrainingExperience = TrainingExperience.INTERMEDIATE,
    val fitnessGoal: FitnessGoal = FitnessGoal.RECOMPOSITION,
    val bodyFatPct: Double? = null,
    val preferredBmrFormula: BmrFormulaMode = BmrFormulaMode.AUTO,
    val medicalFlagsCsv: String = "",
    val activeProtocolId: DietaryProtocolId = DietaryProtocolId.BALANCED_PERFORMANCE,
    val targetWeeklyChangePct: Float? = null
) {
    val medicalFlags: Set<MedicalFlag>
        get() = medicalFlagsCsv.split(",")
            .mapNotNull { token -> runCatching { MedicalFlag.valueOf(token.trim()) }.getOrNull() }
            .toSet()
}

class UserPrefsRepository(private val context: Context) {
    private object Keys {
        val THEME_MODE = stringPreferencesKey("theme_mode")
        val WEIGHT_UNIT = stringPreferencesKey("weight_unit")
        val WEEKLY_GOAL = intPreferencesKey("weekly_goal")
        val DEFAULT_REST = intPreferencesKey("default_rest_seconds")
        val SOUND_ENABLED = booleanPreferencesKey("sound_enabled")
        val VIBRATION_ENABLED = booleanPreferencesKey("vibration_enabled")
        val NUTRITION_ENABLED = booleanPreferencesKey("nutrition_enabled")
        val CALORIE_GOAL = intPreferencesKey("calorie_goal")
        val PROTEIN_GOAL = intPreferencesKey("protein_goal")
        val CARBS_GOAL = intPreferencesKey("carbs_goal")
        val FAT_GOAL = intPreferencesKey("fat_goal")
        val WATER_GOAL = intPreferencesKey("water_goal")
        val REST_DAYS = stringPreferencesKey("rest_days")
        val CHRISTMAS_MODE = booleanPreferencesKey("christmas_mode")
        val DISPLAY_NAME = stringPreferencesKey("display_name")
        val USERNAME = stringPreferencesKey("username")
        val BODY_WEIGHT_KG = intPreferencesKey("body_weight_kg")
        val HEIGHT_CM = intPreferencesKey("height_cm")

        val APP_LANGUAGE = stringPreferencesKey("app_language")
        val BIOLOGICAL_SEX = stringPreferencesKey("biological_sex")
        val AGE_YEARS = intPreferencesKey("age_years")
        val ACTIVITY_TIER = stringPreferencesKey("activity_tier")
        val EXPERIENCE_LEVEL = stringPreferencesKey("experience_level")
        val FITNESS_GOAL = stringPreferencesKey("fitness_goal")
        val BODY_FAT_PCT = doublePreferencesKey("body_fat_pct")
        val BMR_FORMULA = stringPreferencesKey("bmr_formula")
        val MEDICAL_FLAGS = stringPreferencesKey("medical_flags")
        val ACTIVE_PROTOCOL = stringPreferencesKey("active_protocol")
        val TARGET_WEEKLY_PCT = floatPreferencesKey("target_weekly_pct")
    }

    val preferences: Flow<UserPreferences> = context.dataStore.data.map { prefs ->
        UserPreferences(
            themeMode = runCatching { ThemeMode.valueOf(prefs[Keys.THEME_MODE] ?: "DARK") }.getOrDefault(ThemeMode.DARK),
            weightUnit = runCatching { WeightUnit.valueOf(prefs[Keys.WEIGHT_UNIT] ?: "KG") }.getOrDefault(WeightUnit.KG),
            weeklyGoal = prefs[Keys.WEEKLY_GOAL] ?: 4,
            defaultRestSeconds = prefs[Keys.DEFAULT_REST] ?: 90,
            soundEnabled = prefs[Keys.SOUND_ENABLED] ?: true,
            vibrationEnabled = prefs[Keys.VIBRATION_ENABLED] ?: true,
            nutritionEnabled = prefs[Keys.NUTRITION_ENABLED] ?: true,
            calorieGoal = prefs[Keys.CALORIE_GOAL] ?: 2649,
            proteinGoalG = prefs[Keys.PROTEIN_GOAL] ?: 135,
            carbsGoalG = prefs[Keys.CARBS_GOAL] ?: 392,
            fatGoalG = prefs[Keys.FAT_GOAL] ?: 60,
            waterGoalMl = prefs[Keys.WATER_GOAL] ?: 2750,
            restDaysCsv = prefs[Keys.REST_DAYS] ?: "7",
            christmasMode = prefs[Keys.CHRISTMAS_MODE] ?: true,
            displayName = prefs[Keys.DISPLAY_NAME] ?: "Athlete",
            username = prefs[Keys.USERNAME] ?: "gymmane",
            bodyWeightKg = prefs[Keys.BODY_WEIGHT_KG] ?: 75,
            heightCm = prefs[Keys.HEIGHT_CM] ?: 178,
            appLanguage = runCatching { AppLanguage.valueOf(prefs[Keys.APP_LANGUAGE] ?: "EN") }.getOrDefault(AppLanguage.EN),
            biologicalSex = runCatching { BiologicalSex.valueOf(prefs[Keys.BIOLOGICAL_SEX] ?: "MALE") }.getOrDefault(BiologicalSex.MALE),
            ageYears = prefs[Keys.AGE_YEARS] ?: 28,
            activityTier = runCatching { ActivityTier.valueOf(prefs[Keys.ACTIVITY_TIER] ?: "MODERATE") }.getOrDefault(ActivityTier.MODERATE),
            experienceLevel = runCatching { TrainingExperience.valueOf(prefs[Keys.EXPERIENCE_LEVEL] ?: "INTERMEDIATE") }.getOrDefault(TrainingExperience.INTERMEDIATE),
            fitnessGoal = runCatching { FitnessGoal.valueOf(prefs[Keys.FITNESS_GOAL] ?: "RECOMPOSITION") }.getOrDefault(FitnessGoal.RECOMPOSITION),
            bodyFatPct = prefs[Keys.BODY_FAT_PCT],
            preferredBmrFormula = runCatching { BmrFormulaMode.valueOf(prefs[Keys.BMR_FORMULA] ?: "AUTO") }.getOrDefault(BmrFormulaMode.AUTO),
            medicalFlagsCsv = prefs[Keys.MEDICAL_FLAGS] ?: "",
            activeProtocolId = runCatching { DietaryProtocolId.valueOf(prefs[Keys.ACTIVE_PROTOCOL] ?: "BALANCED_PERFORMANCE") }.getOrDefault(DietaryProtocolId.BALANCED_PERFORMANCE),
            targetWeeklyChangePct = prefs[Keys.TARGET_WEEKLY_PCT]
        )
    }

    suspend fun setThemeMode(mode: ThemeMode) = context.dataStore.edit { it[Keys.THEME_MODE] = mode.name }
    suspend fun setWeightUnit(unit: WeightUnit) = context.dataStore.edit { it[Keys.WEIGHT_UNIT] = unit.name }
    suspend fun setWeeklyGoal(goal: Int) = context.dataStore.edit { it[Keys.WEEKLY_GOAL] = goal.coerceIn(1, 7) }
    suspend fun setDefaultRest(seconds: Int) = context.dataStore.edit { it[Keys.DEFAULT_REST] = seconds.coerceIn(15, 600) }
    suspend fun setSoundEnabled(enabled: Boolean) = context.dataStore.edit { it[Keys.SOUND_ENABLED] = enabled }
    suspend fun setVibrationEnabled(enabled: Boolean) = context.dataStore.edit { it[Keys.VIBRATION_ENABLED] = enabled }
    suspend fun setNutritionEnabled(enabled: Boolean) = context.dataStore.edit { it[Keys.NUTRITION_ENABLED] = enabled }
    suspend fun setCalorieGoal(kcal: Int) = context.dataStore.edit { it[Keys.CALORIE_GOAL] = kcal.coerceIn(800, 8000) }
    suspend fun setProteinGoal(g: Int) = context.dataStore.edit { it[Keys.PROTEIN_GOAL] = g.coerceIn(20, 500) }
    suspend fun setWaterGoal(ml: Int) = context.dataStore.edit { it[Keys.WATER_GOAL] = ml.coerceIn(500, 8000) }
    suspend fun setRestDays(csv: String) = context.dataStore.edit { it[Keys.REST_DAYS] = csv }
    suspend fun setChristmasMode(enabled: Boolean) = context.dataStore.edit { it[Keys.CHRISTMAS_MODE] = enabled }
    suspend fun setAppLanguage(lang: AppLanguage) = context.dataStore.edit { it[Keys.APP_LANGUAGE] = lang.name }
    suspend fun setActiveProtocol(id: DietaryProtocolId) = context.dataStore.edit { it[Keys.ACTIVE_PROTOCOL] = id.name }

    suspend fun setMacroAndCalorieTargets(kcal: Int, proteinG: Int, carbsG: Int, fatG: Int, waterMl: Int) = context.dataStore.edit {
        it[Keys.CALORIE_GOAL] = kcal.coerceIn(800, 8000)
        it[Keys.PROTEIN_GOAL] = proteinG.coerceIn(20, 500)
        it[Keys.CARBS_GOAL] = carbsG.coerceIn(10, 900)
        it[Keys.FAT_GOAL] = fatG.coerceIn(15, 350)
        it[Keys.WATER_GOAL] = waterMl.coerceIn(500, 8000)
    }

    suspend fun setAthleteScienceProfile(
        sex: BiologicalSex,
        ageYears: Int,
        weightKg: Int,
        heightCm: Int,
        bodyFatPct: Double?,
        activityTier: ActivityTier,
        experience: TrainingExperience,
        goal: FitnessGoal,
        formula: BmrFormulaMode,
        medicalFlags: Set<MedicalFlag>,
        weeklyGoalDays: Int,
        targetWeeklyChangePct: Float?
    ) = context.dataStore.edit {
        it[Keys.BIOLOGICAL_SEX] = sex.name
        it[Keys.AGE_YEARS] = ageYears.coerceIn(13, 95)
        it[Keys.BODY_WEIGHT_KG] = weightKg.coerceIn(32, 260)
        it[Keys.HEIGHT_CM] = heightCm.coerceIn(120, 235)
        if (bodyFatPct != null) it[Keys.BODY_FAT_PCT] = bodyFatPct.coerceIn(3.5, 60.0) else it.remove(Keys.BODY_FAT_PCT)
        it[Keys.ACTIVITY_TIER] = activityTier.name
        it[Keys.EXPERIENCE_LEVEL] = experience.name
        it[Keys.FITNESS_GOAL] = goal.name
        it[Keys.BMR_FORMULA] = formula.name
        it[Keys.MEDICAL_FLAGS] = medicalFlags.joinToString(",") { f -> f.name }
        it[Keys.WEEKLY_GOAL] = weeklyGoalDays.coerceIn(2, 6)
        if (targetWeeklyChangePct != null) it[Keys.TARGET_WEEKLY_PCT] = targetWeeklyChangePct.coerceIn(-1.0f, 0.5f)
        else it.remove(Keys.TARGET_WEEKLY_PCT)
    }

    suspend fun setProfile(displayName: String, username: String, weightKg: Int, heightCm: Int) = context.dataStore.edit {
        it[Keys.DISPLAY_NAME] = displayName.ifBlank { "Athlete" }
        it[Keys.USERNAME] = username.ifBlank { "gymmane" }.lowercase().replace(" ", "")
        it[Keys.BODY_WEIGHT_KG] = weightKg.coerceIn(30, 250)
        it[Keys.HEIGHT_CM] = heightCm.coerceIn(120, 230)
    }
}
