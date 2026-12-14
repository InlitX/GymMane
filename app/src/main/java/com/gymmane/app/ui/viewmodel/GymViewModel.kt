package com.gymmane.app.ui.viewmodel

import android.app.Application
import android.content.Context
import android.media.MediaPlayer
import android.os.Build
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager
import androidx.lifecycle.AndroidViewModel
import androidx.lifecycle.viewModelScope
import com.gymmane.app.GymManeApp
import com.gymmane.app.data.local.*
import com.gymmane.app.data.model.*
import com.gymmane.app.data.preferences.UserPreferences
import com.gymmane.app.data.repository.GymRepository
import com.gymmane.app.domain.audit.DecisionAuditEngine
import com.gymmane.app.domain.audit.DecisionTraceEntry
import com.gymmane.app.domain.nutrition.*
import com.gymmane.app.domain.science.*
import com.gymmane.app.domain.training.*
import kotlinx.coroutines.Job
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.launch
import java.util.Calendar
import kotlin.math.*

data class RestTimerState(
    val isActive: Boolean = false,
    val isPaused: Boolean = false,
    val remainingSeconds: Int = 0,
    val totalSeconds: Int = 90,
    val exerciseName: String = ""
)

data class SessionSummaryResult(
    val title: String,
    val durationSeconds: Long,
    val totalVolumeKg: Double,
    val completedSets: Int,
    val newPrExercises: List<String>
)

data class SmartCoachState(
    val athleteProfile: AthleteProfileInput = AthleteProfileInput(),
    val energyResult: EnergyCalculationResult = NutritionScienceEngine.calculateEnergyAndTargets(AthleteProfileInput()),
    val macroTargets: MacroTargets = NutritionScienceEngine.calculateMacroTargets(AthleteProfileInput(), 2400),
    val protocolEvaluations: List<ProtocolEvaluation> = emptyList(),
    val activeProtocolEval: ProtocolEvaluation? = null,
    val mealDistribution: List<MealDistributionSlot> = emptyList(),
    val latestAssessments: List<AssessmentScoreResult> = emptyList(),
    val assessmentHistory: List<FitnessAssessmentEntity> = emptyList(),
    val trainingPlan: PersonalizedTrainingPlan? = null,
    val overloadDecisions: List<OverloadDecision> = emptyList(),
    val auditTrail: List<DecisionTraceEntry> = emptyList(),
    val weightCyclingDetected: Boolean = false,
    val todayDailyNutrients: NutrientProfile = NutrientProfile(),
    val todayDailyMicros: List<MicronutrientEvaluation> = emptyList(),
    val todayMealMicros: Map<String, Pair<NutrientProfile, List<MicronutrientEvaluation>>> = emptyMap(),
    val customRecipes: List<CustomRecipeEntity> = emptyList()
)

data class GymUiState(
    val prefs: UserPreferences = UserPreferences(),
    val sessions: List<WorkoutSessionFull> = emptyList(),
    val activeSession: WorkoutSessionFull? = null,
    val routines: List<RoutineEntity> = emptyList(),
    val exercises: List<ExerciseDefinition> = emptyList(),
    val favoriteSlugs: Set<String> = emptySet(),
    val exerciseConfigs: Map<String, ExerciseConfigEntity> = emptyMap(),
    val bodyMetrics: List<BodyMetricEntity> = emptyList(),
    val journalEntries: List<JournalEntryEntity> = emptyList(),
    val places: List<PlaceEntity> = emptyList(),
    val todayFood: List<FoodLogEntity> = emptyList(),
    val todayWater: List<WaterLogEntity> = emptyList(),
    val allFood: List<FoodLogEntity> = emptyList(),
    val allWater: List<WaterLogEntity> = emptyList(),
    val supplements: List<SupplementEntity> = emptyList(),
    val recoveryLogs: List<RecoveryLogEntity> = emptyList(),
    val routes: List<RouteEntity> = emptyList(),
    val gymPasses: List<GymPassEntity> = emptyList(),
    val progressPhotos: List<ProgressPhotoEntity> = emptyList(),
    val streakDays: Int = 0,
    val weeklyWorkoutsCompleted: Int = 0,
    val badges: List<BadgeDefinition> = emptyList(),
    val coach: SmartCoachState = SmartCoachState()
) {
    val activePlace: PlaceEntity? get() = places.firstOrNull { it.isActive } ?: places.firstOrNull()
}

class GymViewModel(application: Application) : AndroidViewModel(application) {
    private val repo: GymRepository = (application as GymManeApp).repository
    private val todayStamp = GymRepository.todayStamp()

    private val _restTimer = MutableStateFlow(RestTimerState())
    val restTimer: StateFlow<RestTimerState> = _restTimer.asStateFlow()

    private val _sessionElapsedSeconds = MutableStateFlow(0L)
    val sessionElapsedSeconds: StateFlow<Long> = _sessionElapsedSeconds.asStateFlow()

    private val _sessionPaused = MutableStateFlow(false)
    val sessionPaused: StateFlow<Boolean> = _sessionPaused.asStateFlow()

    private val _summaryResult = MutableStateFlow<SessionSummaryResult?>(null)
    val summaryResult: StateFlow<SessionSummaryResult?> = _summaryResult.asStateFlow()

    private val _statusBanner = MutableStateFlow<String?>(null)
    val statusBanner: StateFlow<String?> = _statusBanner.asStateFlow()

    private var restJob: Job? = null
    private var sessionTickerJob: Job? = null

    private val coreFlow = combine(
        repo.preferences,
        repo.allSessions,
        repo.activeSession,
        repo.routines,
        repo.allExercises
    ) { prefs, sessions, active, routines, exercises ->
        CoreBundle(prefs, sessions, active, routines, exercises)
    }

    private val secondaryFlow = combine(
        repo.bodyMetrics,
        repo.journalEntries,
        repo.places,
        repo.supplements,
        repo.observeFoodForDay(todayStamp)
    ) { metrics, journal, places, supplements, todayFood ->
        SecondaryBundle(metrics, journal, places, supplements, todayFood)
    }

    private val nutritionFlow = combine(
        repo.observeWaterForDay(todayStamp),
        repo.allFoodLogs,
        repo.allWaterLogs,
        repo.favorites,
        repo.exerciseConfigs
    ) { todayWater, allFood, allWater, favs, configs ->
        NutritionAndExBundle(todayWater, allFood, allWater, favs, configs)
    }

    private val extrasFlow = combine(
        repo.recoveryLogs,
        repo.routes,
        repo.gymPasses,
        repo.progressPhotos
    ) { rec, routes, passes, photos ->
        ExtrasBundle(rec, routes, passes, photos)
    }

    private val coachFlow = combine(
        repo.assessments,
        repo.recipes
    ) { assessments, recipes ->
        CoachBundle(assessments, recipes)
    }

    val uiState: StateFlow<GymUiState> = combine(
        coreFlow,
        secondaryFlow,
        nutritionFlow,
        extrasFlow,
        coachFlow
    ) { core, sec, nut, ext, coachData ->
        val completed = core.sessions.filter { it.session.finishedAt != null }
        val weekStart = Calendar.getInstance().apply {
            firstDayOfWeek = Calendar.MONDAY
            set(Calendar.DAY_OF_WEEK, Calendar.MONDAY)
            set(Calendar.HOUR_OF_DAY, 0)
            set(Calendar.MINUTE, 0)
            set(Calendar.SECOND, 0)
            set(Calendar.MILLISECOND, 0)
        }.timeInMillis
        val weeklyCount = completed.count { it.session.startedAt >= weekStart }
        val streak = GymRepository.computeStreak(core.sessions, core.prefs.restDaysCsv)
        val waterDays = nut.allWater.map { it.dayStamp }.toSet().size
        val badges = GymRepository.evaluateBadges(
            sessions = core.sessions,
            routinesCount = core.routines.size,
            foodCount = nut.allFood.size,
            waterDaysCount = waterDays,
            restDaysCsv = core.prefs.restDaysCsv
        )

        val smartCoach = buildSmartCoachState(
            prefs = core.prefs,
            sessions = core.sessions,
            exercises = core.exercises,
            places = sec.places,
            metrics = sec.metrics,
            todayFood = sec.todayFood,
            assessments = coachData.assessments,
            recipes = coachData.recipes
        )

        GymUiState(
            prefs = core.prefs,
            sessions = core.sessions,
            activeSession = core.active,
            routines = core.routines,
            exercises = core.exercises,
            favoriteSlugs = nut.favs.map { it.slug }.toSet(),
            exerciseConfigs = nut.configs.associateBy { it.slug },
            bodyMetrics = sec.metrics,
            journalEntries = sec.journal,
            places = sec.places,
            todayFood = sec.todayFood,
            todayWater = nut.todayWater,
            allFood = nut.allFood,
            allWater = nut.allWater,
            supplements = sec.supplements,
            recoveryLogs = ext.recoveryLogs,
            routes = ext.routes,
            gymPasses = ext.gymPasses,
            progressPhotos = ext.photos,
            streakDays = streak,
            weeklyWorkoutsCompleted = weeklyCount,
            badges = badges,
            coach = smartCoach
        )
    }.stateIn(viewModelScope, SharingStarted.WhileSubscribed(5000), GymUiState())

    private fun buildSmartCoachState(
        prefs: UserPreferences,
        sessions: List<WorkoutSessionFull>,
        exercises: List<ExerciseDefinition>,
        places: List<PlaceEntity>,
        metrics: List<BodyMetricEntity>,
        todayFood: List<FoodLogEntity>,
        assessments: List<FitnessAssessmentEntity>,
        recipes: List<CustomRecipeEntity>
    ): SmartCoachState {
        val latestWeight = metrics.firstOrNull { it.weightKg != null }?.weightKg ?: prefs.bodyWeightKg.toDouble()
        val latestBf = prefs.bodyFatPct ?: metrics.firstOrNull { it.bodyFatPct != null }?.bodyFatPct
        val athlete = AthleteProfileInput(
            sex = prefs.biologicalSex,
            ageYears = prefs.ageYears,
            weightKg = latestWeight,
            heightCm = prefs.heightCm.toDouble(),
            bodyFatPct = latestBf,
            activityTier = prefs.activityTier,
            experience = prefs.experienceLevel,
            goal = prefs.fitnessGoal,
            targetWeeklyChangePct = prefs.targetWeeklyChangePct?.toDouble(),
            preferredFormula = prefs.preferredBmrFormula,
            medicalFlags = prefs.medicalFlags,
            targetDaysPerWeek = prefs.weeklyGoal.coerceIn(2, 6)
        ).validated()

        val cutoff14d = System.currentTimeMillis() - (14L * 24 * 60 * 60 * 1000)
        val total14dExerciseKcal = sessions
            .filter { it.session.finishedAt != null && it.session.startedAt >= cutoff14d }
            .sumOf { s ->
                val mins = (s.session.durationSeconds / 60).toInt().coerceAtLeast(15)
                NutritionScienceEngine.calculateExerciseKcal(
                    ScientificReferenceRegistry.MET_RESISTANCE_MODERATE,
                    athlete.weightKg,
                    mins
                )
            }
        val avgDailyExerciseKcal = (total14dExerciseKcal / 14.0).roundToInt()

        val weightHistory = metrics.filter { it.weightKg != null }
            .map { WeightTrendPoint(it.timestamp, it.weightKg!!) }

        val energy = NutritionScienceEngine.calculateEnergyAndTargets(
            profile = athlete,
            recentDailyExerciseAvgKcal = avgDailyExerciseKcal,
            weightHistory = weightHistory
        )

        val protocolEvals = DietaryProtocolEngine.evaluateAll(
            profile = athlete,
            targetDailyKcal = energy.targetDailyKcal,
            weightHistory = weightHistory
        )

        val desiredEval = protocolEvals.firstOrNull { it.spec.id == prefs.activeProtocolId }
        val activeProtocol = if (desiredEval != null &&
            desiredEval.spec.id.isSelectableProtocol &&
            desiredEval.status != EligibilityStatus.CONTRAINDICATED
        ) {
            desiredEval
        } else {
            protocolEvals.firstOrNull {
                it.spec.id.isSelectableProtocol && it.status != EligibilityStatus.CONTRAINDICATED
            }
        }

        val macros = activeProtocol?.macroPreview
            ?: NutritionScienceEngine.calculateMacroTargets(athlete, energy.targetDailyKcal)

        val mealPlan = FoodAndRecipeEngine.planMealDistribution(
            protocolId = activeProtocol?.spec?.id ?: DietaryProtocolId.BALANCED_PERFORMANCE,
            targetKcal = energy.targetDailyKcal,
            proteinG = macros.proteinG,
            carbsG = macros.carbsG,
            fatG = macros.totalFatG
        )

        val latestByType = linkedMapOf<FitnessTestType, AssessmentScoreResult>()
        var latestAssessTime: Long? = null
        assessments.sortedByDescending { it.timestamp }.forEach { entity ->
            if (latestAssessTime == null) latestAssessTime = entity.timestamp
            val type = runCatching { FitnessTestType.valueOf(entity.testTypeName) }.getOrNull() ?: return@forEach
            if (!latestByType.containsKey(type)) {
                latestByType[type] = TrainingPersonalizationEngine.evaluateTest(
                    type = type,
                    primaryVal = entity.primaryValue,
                    secondaryVal = entity.secondaryValue,
                    profile = athlete
                )
            }
        }
        val latestScored = latestByType.values.toList()

        val activePlace = places.firstOrNull { it.isActive } ?: places.firstOrNull()
        val allowedEquip = activePlace?.equipmentCsv?.split(",")
            ?.mapNotNull { runCatching { Equipment.valueOf(it.trim()) }.getOrNull() }
            ?.toSet()
            ?: Equipment.entries.toSet()

        val trainingPlan = TrainingPersonalizationEngine.buildPersonalizedPlan(
            profile = athlete,
            assessments = latestScored,
            allowedEquipment = allowedEquip,
            allExercises = exercises,
            sessions = sessions,
            latestAssessmentTimestampMs = latestAssessTime
        )

        val overloadDecisions = TrainingPersonalizationEngine.evaluateProgression(sessions, metrics)
        val audit = DecisionAuditEngine.buildAuditTrail(
            profile = athlete,
            energy = energy,
            macros = macros,
            activeProtocol = activeProtocol,
            assessments = latestScored,
            plan = trainingPlan
        )

        // Daily and per-meal micronutrient aggregation
        fun FoodLogEntity.toNutrients(): NutrientProfile {
            return GymRepository.decodeNutrients(this.nutrientsJson) ?: NutrientProfile(
                calories = this.calories.toDouble(),
                proteinG = this.proteinG.toDouble(),
                carbsG = this.carbsG.toDouble(),
                totalFatG = this.fatG.toDouble()
            )
        }

        var dailyNutrients = NutrientProfile()
        val mealSums = linkedMapOf<String, NutrientProfile>()
        todayFood.forEach { item ->
            val n = item.toNutrients()
            dailyNutrients += n
            val slot = item.mealSlot.ifBlank { "Lunch" }
            mealSums[slot] = (mealSums[slot] ?: NutrientProfile()) + n
        }

        val dailyMicros = NutritionScienceEngine.evaluateMicronutrients(
            intake = dailyNutrients,
            sex = athlete.sex,
            ageYears = athlete.ageYears,
            scaleFactor = 1.0
        )
        val mealMicros = mealSums.mapValues { (_, n) ->
            n to NutritionScienceEngine.evaluateMicronutrients(
                intake = n,
                sex = athlete.sex,
                ageYears = athlete.ageYears,
                scaleFactor = 0.33
            )
        }

        return SmartCoachState(
            athleteProfile = athlete,
            energyResult = energy,
            macroTargets = macros,
            protocolEvaluations = protocolEvals,
            activeProtocolEval = activeProtocol,
            mealDistribution = mealPlan,
            latestAssessments = latestScored,
            assessmentHistory = assessments,
            trainingPlan = trainingPlan,
            overloadDecisions = overloadDecisions,
            auditTrail = audit,
            weightCyclingDetected = DietaryProtocolEngine.detectWeightCycling(weightHistory),
            todayDailyNutrients = dailyNutrients,
            todayDailyMicros = dailyMicros,
            todayMealMicros = mealMicros,
            customRecipes = recipes
        )
    }

    init {
        viewModelScope.launch {
            repo.activeSession.collect { active ->
                sessionTickerJob?.cancel()
                if (active != null) {
                    _sessionElapsedSeconds.value = ((System.currentTimeMillis() - active.session.startedAt) / 1000L).coerceAtLeast(0L)
                    sessionTickerJob = viewModelScope.launch {
                        while (true) {
                            delay(1000L)
                            if (!_sessionPaused.value) {
                                _sessionElapsedSeconds.value += 1L
                            }
                        }
                    }
                } else {
                    _sessionElapsedSeconds.value = 0L
                    _sessionPaused.value = false
                    stopRestTimer()
                }
            }
        }
    }

    fun clearBanner() { _statusBanner.value = null }
    fun dismissSummary() { _summaryResult.value = null }
    fun toggleSessionPause() { _sessionPaused.value = !_sessionPaused.value }

    fun setAppLanguage(lang: AppLanguage) {
        viewModelScope.launch {
            repo.prefs.setAppLanguage(lang)
            _statusBanner.value = if (lang == AppLanguage.FA) "زبان برنامه به فارسی تغییر یافت" else "Language set to English"
        }
    }

    fun updateScienceProfile(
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
    ) {
        viewModelScope.launch {
            repo.prefs.setAthleteScienceProfile(
                sex = sex,
                ageYears = ageYears,
                weightKg = weightKg,
                heightCm = heightCm,
                bodyFatPct = bodyFatPct,
                activityTier = activityTier,
                experience = experience,
                goal = goal,
                formula = formula,
                medicalFlags = medicalFlags,
                weeklyGoalDays = weeklyGoalDays,
                targetWeeklyChangePct = targetWeeklyChangePct
            )
            val isFa = uiState.value.prefs.appLanguage == AppLanguage.FA
            _statusBanner.value = if (isFa) "پروفایل علمی ذخیره شد" else "Science profile updated"
        }
    }

    fun setActiveDietaryProtocol(id: DietaryProtocolId) {
        if (!id.isSelectableProtocol) return
        viewModelScope.launch {
            repo.prefs.setActiveProtocol(id)
            val isFa = uiState.value.prefs.appLanguage == AppLanguage.FA
            _statusBanner.value = if (isFa) "پروتکل ${id.titleFa} فعال شد" else "${id.titleEn} protocol activated"
        }
    }

    fun applyCoachNutritionTargets() {
        val coach = uiState.value.coach
        viewModelScope.launch {
            repo.prefs.setMacroAndCalorieTargets(
                kcal = coach.energyResult.targetDailyKcal,
                proteinG = coach.macroTargets.proteinG,
                carbsG = coach.macroTargets.carbsG,
                fatG = coach.macroTargets.totalFatG,
                waterMl = coach.macroTargets.waterMl
            )
            val isFa = uiState.value.prefs.appLanguage == AppLanguage.FA
            _statusBanner.value = if (isFa) "اهداف علمی روی صفحه تغذیه اعمال شد" else "Science calorie & macro targets applied to Nutrition"
        }
    }

    fun logFitnessAssessment(type: FitnessTestType, primaryValue: Double, secondaryValue: Double?, notes: String = "") {
        viewModelScope.launch {
            val scored = TrainingPersonalizationEngine.evaluateTest(
                type = type,
                primaryVal = primaryValue,
                secondaryVal = secondaryValue,
                profile = uiState.value.coach.athleteProfile
            )
            repo.saveAssessment(
                FitnessAssessmentEntity(
                    testTypeName = type.name,
                    primaryValue = primaryValue,
                    secondaryValue = secondaryValue,
                    derivedMetric = scored.derivedMetric,
                    tierName = scored.tier.name,
                    notes = notes
                )
            )
            val isFa = uiState.value.prefs.appLanguage == AppLanguage.FA
            _statusBanner.value = if (isFa) "آزمون ${type.titleFa} ثبت شد" else "${type.titleEn} assessment saved"
        }
    }

    fun deleteFitnessAssessment(id: Long) {
        viewModelScope.launch { repo.deleteAssessment(id) }
    }

    fun logRichFood(
        food: RichFoodItem,
        grams: Double,
        state: CookingState,
        mealSlot: String,
        dayStamp: String = todayStamp
    ) {
        viewModelScope.launch {
            val nut = food.nutrientsFor(grams, state)
            val isFa = uiState.value.prefs.appLanguage == AppLanguage.FA
            val stateLabel = if (isFa) state.labelFa else state.labelEn
            val displayName = "${if (isFa) food.nameFa else food.nameEn} (${grams.roundToInt()}g · $stateLabel)"
            repo.addFood(
                FoodLogEntity(
                    dayStamp = dayStamp,
                    name = displayName,
                    calories = nut.calories.roundToInt(),
                    proteinG = nut.proteinG.toFloat(),
                    carbsG = nut.carbsG.toFloat(),
                    fatG = nut.totalFatG.toFloat(),
                    servings = 1f,
                    mealSlot = mealSlot,
                    nutrientsJson = GymRepository.encodeNutrients(nut),
                    cuisine = food.cuisine.name
                )
            )
            _statusBanner.value = if (isFa) "$displayName ثبت شد" else "Logged $displayName"
        }
    }

    fun saveCustomRecipe(
        name: String,
        servingsCount: Int,
        ingredients: List<RecipeIngredientSpec>,
        alsoLogToMealSlot: String?,
        dayStamp: String = todayStamp
    ) {
        if (name.isBlank() || ingredients.isEmpty()) return
        viewModelScope.launch {
            val summary = FoodAndRecipeEngine.calculateRecipeNutrition(ingredients, servingsCount)
            val isFa = uiState.value.prefs.appLanguage == AppLanguage.FA
            val ingSummary = ingredients.joinToString(", ") {
                val n = if (isFa) it.food.nameFa else it.food.nameEn
                "$n ${it.grams.roundToInt()}g"
            }
            val encoded = GymRepository.encodeNutrients(summary.perServingNutrients)
            repo.saveRecipe(
                CustomRecipeEntity(
                    name = name.trim(),
                    servingsCount = summary.servingsCount,
                    ingredientsSummary = ingSummary,
                    perServingNutrientsJson = encoded
                )
            )
            if (!alsoLogToMealSlot.isNullOrBlank()) {
                val per = summary.perServingNutrients
                repo.addFood(
                    FoodLogEntity(
                        dayStamp = dayStamp,
                        name = "${name.trim()} (1/${summary.servingsCount})",
                        calories = per.calories.roundToInt(),
                        proteinG = per.proteinG.toFloat(),
                        carbsG = per.carbsG.toFloat(),
                        fatG = per.totalFatG.toFloat(),
                        servings = 1f,
                        mealSlot = alsoLogToMealSlot,
                        nutrientsJson = encoded,
                        cuisine = "RECIPE"
                    )
                )
            }
            _statusBanner.value = if (isFa) "دستور غذا ذخیره شد" else "Recipe saved"
        }
    }

    fun logSavedRecipe(recipe: CustomRecipeEntity, servingsTaken: Double, mealSlot: String, dayStamp: String = todayStamp) {
        viewModelScope.launch {
            val base = GymRepository.decodeNutrients(recipe.perServingNutrientsJson) ?: return@launch
            val scaled = base * servingsTaken.coerceAtLeast(0.25)
            repo.addFood(
                FoodLogEntity(
                    dayStamp = dayStamp,
                    name = "${recipe.name} (${String.format(java.util.Locale.ROOT, "%.1f", servingsTaken)} srv)",
                    calories = scaled.calories.roundToInt(),
                    proteinG = scaled.proteinG.toFloat(),
                    carbsG = scaled.carbsG.toFloat(),
                    fatG = scaled.totalFatG.toFloat(),
                    servings = servingsTaken.toFloat(),
                    mealSlot = mealSlot,
                    nutrientsJson = GymRepository.encodeNutrients(scaled),
                    cuisine = "RECIPE"
                )
            )
        }
    }

    fun deleteCustomRecipe(id: Long) {
        viewModelScope.launch { repo.deleteRecipe(id) }
    }

    fun startPlannedWorkoutDay(day: PlannedWorkoutDay, onStarted: (Long) -> Unit) {
        val allSlugs = (day.warmupMobilitySlugs + day.exerciseSlugs).distinct()
        val isFa = uiState.value.prefs.appLanguage == AppLanguage.FA
        val title = if (isFa) day.focusNameFa else day.focusNameEn
        startWorkoutFromSlugs(
            title = title,
            slugs = allSlugs,
            isDeload = false,
            onStarted = onStarted
        )
    }

    fun startWorkoutFromSlugs(title: String, slugs: List<String>, isDeload: Boolean = false, onStarted: (Long) -> Unit) {
        viewModelScope.launch {
            val id = repo.startEmptyOrSeededSession(
                title = title,
                exerciseSlugs = slugs,
                isDeload = isDeload,
                defaultRestSeconds = uiState.value.prefs.defaultRestSeconds
            )
            onStarted(id)
        }
    }

    fun startWorkoutFromMuscles(muscles: Set<MuscleGroup>, isDeload: Boolean, onStarted: (Long) -> Unit) {
        viewModelScope.launch {
            val state = uiState.value
            val allowedEquipment = state.activePlace?.equipmentCsv
                ?.split(",")
                ?.mapNotNull { runCatching { Equipment.valueOf(it) }.getOrNull() }
                ?.toSet()
                ?: Equipment.entries.toSet()

            val candidates = state.exercises.filter { ex ->
                (muscles.isEmpty() || muscles.contains(ex.primaryMuscle)) &&
                    allowedEquipment.contains(ex.equipment)
            }
            val selected = if (muscles.isEmpty()) {
                listOf("barbell-bent-over-row", "pull-up", "barbell-curl", "face-pull")
            } else {
                muscles.flatMap { m ->
                    candidates.filter { it.primaryMuscle == m }.take(2).map { it.slug }
                }.distinct().take(7)
            }
            val title = if (muscles.isEmpty()) {
                "Pull Day"
            } else {
                muscles.take(2).joinToString(" & ") { it.label } + if (muscles.size > 2) " +" else ""
            }
            val id = repo.startEmptyOrSeededSession(
                title = title,
                exerciseSlugs = selected,
                isDeload = isDeload,
                defaultRestSeconds = state.prefs.defaultRestSeconds
            )
            onStarted(id)
        }
    }

    fun startWorkoutFromRoutine(routine: RoutineEntity, isDeload: Boolean = false, onStarted: (Long) -> Unit) {
        viewModelScope.launch {
            val slugs = routine.exerciseSlugsCsv.split(",").map { it.trim() }.filter { it.isNotEmpty() }
            val id = repo.startEmptyOrSeededSession(
                title = routine.name,
                exerciseSlugs = slugs,
                isDeload = isDeload,
                defaultRestSeconds = routine.defaultRestSeconds
            )
            onStarted(id)
        }
    }

    fun repeatWorkout(sessionFull: WorkoutSessionFull, onStarted: (Long) -> Unit) {
        viewModelScope.launch {
            val slugs = sessionFull.exercises.sortedBy { it.exercise.orderIndex }.map { it.exercise.exerciseSlug }
            val id = repo.startEmptyOrSeededSession(
                title = sessionFull.session.title,
                exerciseSlugs = slugs,
                isDeload = false,
                defaultRestSeconds = uiState.value.prefs.defaultRestSeconds
            )
            onStarted(id)
        }
    }

    fun addExerciseToActiveSession(exercise: ExerciseDefinition) {
        val active = uiState.value.activeSession ?: return
        viewModelScope.launch {
            repo.addExerciseToSession(active.session.id, exercise, uiState.value.prefs.defaultRestSeconds)
        }
    }

    fun removeExerciseFromSession(workoutExerciseId: Long) {
        viewModelScope.launch { repo.deleteWorkoutExercise(workoutExerciseId) }
    }

    fun toggleSuperset(exercise: WorkoutExerciseEntity) {
        viewModelScope.launch {
            val nextGroup = if (exercise.supersetGroup == null) "A" else null
            repo.updateWorkoutExercise(exercise.copy(supersetGroup = nextGroup))
        }
    }

    fun updateExerciseRest(exercise: WorkoutExerciseEntity, seconds: Int) {
        viewModelScope.launch {
            repo.updateWorkoutExercise(exercise.copy(restSeconds = seconds.coerceIn(15, 600)))
        }
    }

    fun addSetToExercise(exerciseId: Long, currentSets: List<WorkoutSetEntity>) {
        viewModelScope.launch { repo.addSet(exerciseId, currentSets) }
    }

    fun updateSet(set: WorkoutSetEntity, triggerRestIfCompleted: Boolean = false, restSeconds: Int = 90, exerciseName: String = "") {
        viewModelScope.launch {
            repo.updateSet(set)
            if (triggerRestIfCompleted && set.isCompleted) {
                startRestTimer(restSeconds, exerciseName)
            }
        }
    }

    fun deleteSet(setId: Long) {
        viewModelScope.launch { repo.deleteSet(setId) }
    }

    fun startRestTimer(seconds: Int, exerciseName: String) {
        restJob?.cancel()
        _restTimer.value = RestTimerState(
            isActive = true,
            isPaused = false,
            remainingSeconds = seconds,
            totalSeconds = seconds,
            exerciseName = exerciseName
        )
        restJob = viewModelScope.launch {
            while (_restTimer.value.remainingSeconds > 0 && _restTimer.value.isActive) {
                delay(1000L)
                val curr = _restTimer.value
                if (!curr.isPaused && curr.isActive) {
                    val next = curr.remainingSeconds - 1
                    _restTimer.value = curr.copy(remainingSeconds = next)
                    if (next == 0) {
                        onRestFinished()
                        delay(1500L)
                        _restTimer.value = RestTimerState()
                    }
                }
            }
        }
    }

    fun adjustRestTimer(deltaSeconds: Int) {
        val curr = _restTimer.value
        if (!curr.isActive) return
        val next = (curr.remainingSeconds + deltaSeconds).coerceIn(5, 600)
        _restTimer.value = curr.copy(
            remainingSeconds = next,
            totalSeconds = maxOf(curr.totalSeconds, next)
        )
    }

    fun toggleRestPause() {
        val curr = _restTimer.value
        if (curr.isActive) _restTimer.value = curr.copy(isPaused = !curr.isPaused)
    }

    fun stopRestTimer() {
        restJob?.cancel()
        _restTimer.value = RestTimerState()
    }

    private fun onRestFinished() {
        val prefs = uiState.value.prefs
        val ctx = getApplication<Application>()
        if (prefs.soundEnabled) {
            runCatching {
                val afd = ctx.assets.openFd("audio/rest_over.wav")
                MediaPlayer().apply {
                    setDataSource(afd.fileDescriptor, afd.startOffset, afd.length)
                    afd.close()
                    setOnCompletionListener { it.release() }
                    prepare()
                    start()
                }
            }
        }
        if (prefs.vibrationEnabled) {
            runCatching {
                val vibrator = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                    (ctx.getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as VibratorManager).defaultVibrator
                } else {
                    @Suppress("DEPRECATION")
                    ctx.getSystemService(Context.VIBRATOR_SERVICE) as Vibrator
                }
                val pattern = longArrayOf(0, 280, 140, 320)
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    vibrator.vibrate(VibrationEffect.createWaveform(pattern, -1))
                } else {
                    @Suppress("DEPRECATION")
                    vibrator.vibrate(pattern, -1)
                }
            }
        }
    }

    fun finishActiveSession(notes: String, onFinished: () -> Unit) {
        val active = uiState.value.activeSession ?: return
        viewModelScope.launch {
            val prevCompleted = uiState.value.sessions.filter { it.session.finishedAt != null && it.session.id != active.session.id }
            val prevBest1Rm = mutableMapOf<String, Double>()
            prevCompleted.forEach { s ->
                s.exercises.forEach { ex ->
                    val best = ex.sets.filter { it.isCompleted }.maxOfOrNull { GymRepository.epley1Rm(it.weightKg, it.reps) } ?: 0.0
                    prevBest1Rm[ex.exercise.exerciseSlug] = maxOf(prevBest1Rm[ex.exercise.exerciseSlug] ?: 0.0, best)
                }
            }

            val newPrs = mutableListOf<String>()
            var vol = 0.0
            var setsDone = 0
            active.exercises.forEach { ex ->
                val doneSets = ex.sets.filter { it.isCompleted }
                setsDone += doneSets.size
                vol += doneSets.sumOf { it.weightKg * it.reps }
                val bestNow = doneSets.maxOfOrNull { GymRepository.epley1Rm(it.weightKg, it.reps) } ?: 0.0
                if (bestNow > 0 && bestNow > (prevBest1Rm[ex.exercise.exerciseSlug] ?: 0.0)) {
                    newPrs.add(ex.exercise.exerciseName)
                }
            }

            repo.finishSession(active.session, notes)
            stopRestTimer()
            _summaryResult.value = SessionSummaryResult(
                title = active.session.title,
                durationSeconds = _sessionElapsedSeconds.value.coerceAtLeast(60L),
                totalVolumeKg = vol,
                completedSets = setsDone,
                newPrExercises = newPrs
            )
            onFinished()
        }
    }

    fun discardActiveSession(onDiscarded: () -> Unit) {
        val active = uiState.value.activeSession ?: return
        viewModelScope.launch {
            repo.discardSession(active.session.id)
            stopRestTimer()
            onDiscarded()
        }
    }

    fun deleteHistorySession(sessionId: Long) {
        viewModelScope.launch { repo.discardSession(sessionId) }
    }

    fun saveRoutine(routine: RoutineEntity) {
        viewModelScope.launch {
            repo.saveRoutine(routine)
            _statusBanner.value = "Routine saved"
        }
    }

    fun deleteRoutine(id: Long) {
        viewModelScope.launch { repo.deleteRoutine(id) }
    }

    fun addExerciseToRoutine(routine: RoutineEntity, slug: String) {
        val current = routine.exerciseSlugsCsv.split(",").map { it.trim() }.filter { it.isNotEmpty() }
        if (current.contains(slug)) return
        val updated = (current + slug).joinToString(",")
        viewModelScope.launch {
            repo.saveRoutine(routine.copy(exerciseSlugsCsv = updated))
            _statusBanner.value = "Added to ${routine.name}"
        }
    }

    fun toggleFavoriteExercise(slug: String) {
        val isFav = uiState.value.favoriteSlugs.contains(slug)
        viewModelScope.launch { repo.toggleFavorite(slug, isFav) }
    }

    fun saveExerciseConfig(slug: String, restSeconds: Int, logByTime: Boolean, notes: String) {
        viewModelScope.launch {
            repo.saveExerciseConfig(ExerciseConfigEntity(slug, restSeconds, logByTime, notes))
        }
    }

    fun saveCustomExercise(
        name: String,
        primaryMuscle: MuscleGroup,
        equipment: Equipment,
        difficulty: Difficulty,
        instructions: String
    ) {
        viewModelScope.launch {
            val slug = "custom-" + name.lowercase().replace(Regex("[^a-z0-9]+"), "-").trim('-') + "-" + (System.currentTimeMillis() % 10000)
            repo.saveCustomExercise(
                CustomExerciseEntity(
                    slug = slug,
                    name = name,
                    primaryMuscle = primaryMuscle.name,
                    equipment = equipment.name,
                    difficulty = difficulty.name,
                    instructions = instructions
                )
            )
            _statusBanner.value = "Added $name"
        }
    }

    fun logBodyMetric(
        weightKg: Double?,
        bodyFatPct: Double?,
        waistCm: Double?,
        armCm: Double?,
        steps: Int?,
        sleepHours: Double?,
        restingHr: Int?,
        notes: String
    ) {
        viewModelScope.launch {
            repo.saveBodyMetric(
                BodyMetricEntity(
                    weightKg = weightKg,
                    bodyFatPct = bodyFatPct,
                    waistCm = waistCm,
                    armCm = armCm,
                    steps = steps,
                    sleepHours = sleepHours,
                    restingHr = restingHr,
                    notes = notes
                )
            )
            _statusBanner.value = "Measurements saved"
        }
    }

    fun deleteBodyMetric(id: Long) {
        viewModelScope.launch { repo.deleteBodyMetric(id) }
    }

    fun logFood(name: String, kcal: Int, p: Float, c: Float, f: Float, servings: Float, mealSlot: String, dayStamp: String = todayStamp) {
        viewModelScope.launch {
            repo.addFood(
                FoodLogEntity(
                    dayStamp = dayStamp,
                    name = name,
                    calories = (kcal * servings).toInt(),
                    proteinG = p * servings,
                    carbsG = c * servings,
                    fatG = f * servings,
                    servings = servings,
                    mealSlot = mealSlot
                )
            )
        }
    }

    fun deleteFood(id: Long) {
        viewModelScope.launch { repo.deleteFood(id) }
    }

    fun logWater(amountMl: Int, dayStamp: String = todayStamp) {
        viewModelScope.launch { repo.addWater(dayStamp, amountMl) }
    }

    fun toggleSupplement(supplement: SupplementEntity) {
        viewModelScope.launch { repo.toggleSupplementTaken(supplement, todayStamp) }
    }

    fun addSupplement(name: String, dose: String, stock: Int) {
        viewModelScope.launch { repo.addSupplement(name, dose, stock) }
    }

    fun deleteSupplement(id: Long) {
        viewModelScope.launch { repo.deleteSupplement(id) }
    }

    fun saveJournalEntry(title: String, content: String, mood: String) {
        viewModelScope.launch {
            repo.saveJournalEntry(JournalEntryEntity(title = title, content = content, mood = mood))
            _statusBanner.value = "Journal note saved"
        }
    }

    fun deleteJournalEntry(id: Long) {
        viewModelScope.launch { repo.deleteJournalEntry(id) }
    }

    fun setActivePlace(id: Long) {
        viewModelScope.launch { repo.setActivePlace(id) }
    }

    fun savePlace(name: String, equipment: Set<Equipment>) {
        viewModelScope.launch {
            repo.savePlace(
                PlaceEntity(
                    name = name,
                    equipmentCsv = equipment.joinToString(",") { it.name },
                    isActive = false
                )
            )
            _statusBanner.value = "Saved place \"$name\""
        }
    }

    fun deletePlace(id: Long) {
        viewModelScope.launch { repo.deletePlace(id) }
    }

    fun logRecovery(kind: RecoveryKind, durationSeconds: Int, restSeconds: Int, tempC: Int?, rounds: Int, feelingNote: String) {
        viewModelScope.launch {
            repo.addRecoveryLog(
                RecoveryLogEntity(
                    kind = kind.name,
                    durationSeconds = durationSeconds,
                    restSeconds = restSeconds,
                    temperatureC = tempC,
                    rounds = rounds,
                    feelingNote = feelingNote
                )
            )
            _statusBanner.value = "${kind.title} logged"
        }
    }

    fun deleteRecovery(id: Long) {
        viewModelScope.launch { repo.deleteRecoveryLog(id) }
    }

    fun importGpxText(filename: String, xmlText: String) {
        viewModelScope.launch {
            val regex = Regex("""lat="([-0-9.]+)"\s+lon="([-0-9.]+)"""")
            val pts = regex.findAll(xmlText).map {
                it.groupValues[1].toDouble() to it.groupValues[2].toDouble()
            }.toList()
            val eleRegex = Regex("""<ele>([-0-9.]+)</ele>""")
            val eles = eleRegex.findAll(xmlText).mapNotNull { it.groupValues[1].toDoubleOrNull() }.toList()

            var distKm = 0.0
            for (i in 1 until pts.size) {
                distKm += haversineKm(pts[i - 1].first, pts[i - 1].second, pts[i].first, pts[i].second)
            }
            var gainM = 0.0
            for (i in 1 until eles.size) {
                val diff = eles[i] - eles[i - 1]
                if (diff > 0) gainM += diff
            }

            val nameMatch = Regex("""<name>(.*?)</name>""").find(xmlText)?.groupValues?.getOrNull(1)
            val cleanName = nameMatch?.takeIf { it.isNotBlank() }
                ?: filename.substringBeforeLast(".").ifBlank { "Imported Route" }

            val stepPts = if (pts.size > 80) pts.chunked(maxOf(1, pts.size / 80)).map { it.first() } else pts
            val encoded = stepPts.joinToString(";") { "${it.first},${it.second}" }

            repo.addRoute(
                RouteEntity(
                    name = cleanName,
                    activityType = if (distKm > 15.0) "Ride" else "Run",
                    distanceKm = if (distKm > 0) distKm else 5.2,
                    durationSeconds = ((if (distKm > 0) distKm else 5.2) * 330).toLong(),
                    elevationGainM = gainM.roundToInt(),
                    polylineEncoded = encoded
                )
            )
            _statusBanner.value = "Route imported"
        }
    }

    fun deleteRoute(id: Long) {
        viewModelScope.launch { repo.deleteRoute(id) }
    }

    fun addGymPass(gymName: String, memberCode: String) {
        viewModelScope.launch {
            repo.addGymPass(GymPassEntity(gymName = gymName, memberCode = memberCode))
            _statusBanner.value = "Gym pass added"
        }
    }

    fun deleteGymPass(id: Long) {
        viewModelScope.launch { repo.deleteGymPass(id) }
    }

    fun addProgressPhoto(uriString: String) {
        viewModelScope.launch {
            repo.addProgressPhoto(uriString)
            _statusBanner.value = "Progress photo saved"
        }
    }

    fun deleteProgressPhoto(id: Long) {
        viewModelScope.launch { repo.deleteProgressPhoto(id) }
    }

    fun setThemeMode(mode: ThemeMode) = viewModelScope.launch { repo.prefs.setThemeMode(mode) }
    fun setWeightUnit(unit: WeightUnit) = viewModelScope.launch { repo.prefs.setWeightUnit(unit) }
    fun setWeeklyGoal(goal: Int) = viewModelScope.launch { repo.prefs.setWeeklyGoal(goal) }
    fun setDefaultRest(sec: Int) = viewModelScope.launch { repo.prefs.setDefaultRest(sec) }
    fun setSoundEnabled(on: Boolean) = viewModelScope.launch { repo.prefs.setSoundEnabled(on) }
    fun setVibrationEnabled(on: Boolean) = viewModelScope.launch { repo.prefs.setVibrationEnabled(on) }
    fun setNutritionEnabled(on: Boolean) = viewModelScope.launch { repo.prefs.setNutritionEnabled(on) }
    fun setCalorieGoal(kcal: Int) = viewModelScope.launch { repo.prefs.setCalorieGoal(kcal) }
    fun setProteinGoal(g: Int) = viewModelScope.launch { repo.prefs.setProteinGoal(g) }
    fun setWaterGoal(ml: Int) = viewModelScope.launch { repo.prefs.setWaterGoal(ml) }
    fun setChristmasMode(on: Boolean) = viewModelScope.launch { repo.prefs.setChristmasMode(on) }
    fun updateProfile(name: String, username: String, weightKg: Int, heightCm: Int) =
        viewModelScope.launch { repo.prefs.setProfile(name, username, weightKg, heightCm) }

    suspend fun generateJsonBackup(): String = repo.exportJsonBackup()
    suspend fun generateCsvExport(): String = repo.exportCsv()

    fun importJsonBackup(raw: String) {
        viewModelScope.launch {
            val ok = repo.importJsonBackup(raw)
            _statusBanner.value = if (ok) "Backup restored successfully" else "Invalid backup file"
        }
    }

    fun wipeAllData() {
        viewModelScope.launch {
            repo.wipeAllData()
            _statusBanner.value = "All local data cleared"
        }
    }

    private fun haversineKm(lat1: Double, lon1: Double, lat2: Double, lon2: Double): Double {
        val r = 6371.0
        val dLat = Math.toRadians(lat2 - lat1)
        val dLon = Math.toRadians(lon2 - lon1)
        val a = sin(dLat / 2).pow(2) + cos(Math.toRadians(lat1)) * cos(Math.toRadians(lat2)) * sin(dLon / 2).pow(2)
        return 2 * r * asin(sqrt(a))
    }

    private data class CoreBundle(
        val prefs: UserPreferences,
        val sessions: List<WorkoutSessionFull>,
        val active: WorkoutSessionFull?,
        val routines: List<RoutineEntity>,
        val exercises: List<ExerciseDefinition>
    )

    private data class SecondaryBundle(
        val metrics: List<BodyMetricEntity>,
        val journal: List<JournalEntryEntity>,
        val places: List<PlaceEntity>,
        val supplements: List<SupplementEntity>,
        val todayFood: List<FoodLogEntity>
    )

    private data class NutritionAndExBundle(
        val todayWater: List<WaterLogEntity>,
        val allFood: List<FoodLogEntity>,
        val allWater: List<WaterLogEntity>,
        val favs: List<FavoriteExerciseEntity>,
        val configs: List<ExerciseConfigEntity>
    )

    private data class ExtrasBundle(
        val recoveryLogs: List<RecoveryLogEntity>,
        val routes: List<RouteEntity>,
        val gymPasses: List<GymPassEntity>,
        val photos: List<ProgressPhotoEntity>
    )

    private data class CoachBundle(
        val assessments: List<FitnessAssessmentEntity>,
        val recipes: List<CustomRecipeEntity>
    )
}
