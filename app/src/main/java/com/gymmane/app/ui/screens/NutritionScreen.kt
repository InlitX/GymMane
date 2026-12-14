package com.gymmane.app.ui.screens

import androidx.activity.compose.BackHandler
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.luminance
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.gymmane.app.data.local.CustomRecipeEntity
import com.gymmane.app.data.local.FoodLogEntity
import com.gymmane.app.data.local.SupplementEntity
import com.gymmane.app.data.repository.GymRepository
import com.gymmane.app.domain.nutrition.CookingState
import com.gymmane.app.domain.nutrition.FoodAndRecipeEngine
import com.gymmane.app.domain.nutrition.RecipeIngredientSpec
import com.gymmane.app.domain.nutrition.RichFoodItem
import com.gymmane.app.domain.science.MicroCategory
import com.gymmane.app.domain.science.MicroStatus
import com.gymmane.app.ui.components.*
import com.gymmane.app.ui.theme.*
import com.gymmane.app.ui.viewmodel.GymUiState
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Locale
import kotlin.math.roundToInt

@Composable
fun NutritionScreen(
    state: GymUiState,
    onBack: () -> Unit,
    onLogFood: (String, Int, Float, Float, Float, Float, String, String) -> Unit,
    onLogRichFood: (RichFoodItem, Double, CookingState, String, String) -> Unit,
    onSaveRecipe: (String, Int, List<RecipeIngredientSpec>, String?, String) -> Unit,
    onLogSavedRecipe: (CustomRecipeEntity, Double, String, String) -> Unit,
    onDeleteRecipe: (Long) -> Unit,
    onDeleteFood: (Long) -> Unit,
    onLogWater: (Int, String) -> Unit,
    onToggleSupplement: (SupplementEntity) -> Unit,
    onAddSupplement: (String, String, Int) -> Unit,
    onDeleteSupplement: (Long) -> Unit,
    onSetCalorieGoal: (Int) -> Unit,
    onSetProteinGoal: (Int) -> Unit
) {
    BackHandler(onBack = onBack)

    val fa = state.prefs.appLanguage == com.gymmane.app.domain.science.AppLanguage.FA
    var selectedDayOffset by remember { mutableIntStateOf(0) }
    var showFoodDialog by remember { mutableStateOf(false) }
    var showRecipeDialog by remember { mutableStateOf(false) }
    var showSuppDialog by remember { mutableStateOf(false) }
    var showTargetsDialog by remember { mutableStateOf(false) }
    var inspectFood by remember { mutableStateOf<FoodLogEntity?>(null) }
    var activeMealSlot by remember { mutableStateOf("Lunch") }
    var microScopeSlot by remember { mutableStateOf<String?>(null) } // null = Full Day
    var microCategoryFilter by remember { mutableStateOf<MicroCategory?>(null) }

    val weekDays = remember {
        val cal = Calendar.getInstance()
        val dowFmt = SimpleDateFormat("EEEEE", Locale.ENGLISH)
        val numFmt = SimpleDateFormat("d", Locale.ENGLISH)
        List(7) { offset ->
            val c = (cal.clone() as Calendar).apply { add(Calendar.DAY_OF_YEAR, offset) }
            Triple(
                if (offset == 0) "Today" else dowFmt.format(c.time),
                numFmt.format(c.time),
                GymRepository.todayStamp(c.timeInMillis)
            )
        }
    }
    val selectedDayStamp = weekDays[selectedDayOffset].third

    val dayFoods = remember(state.allFood, selectedDayStamp) {
        state.allFood.filter { it.dayStamp == selectedDayStamp }
    }
    val dayWater = remember(state.allWater, selectedDayStamp) {
        state.allWater.filter { it.dayStamp == selectedDayStamp }.sumOf { it.amountMl }
    }

    val totalKcal = dayFoods.sumOf { it.calories }
    val totalP = dayFoods.sumOf { it.proteinG.toDouble() }.toInt()
    val totalC = dayFoods.sumOf { it.carbsG.toDouble() }.toInt()
    val totalF = dayFoods.sumOf { it.fatG.toDouble() }.toInt()
    val remainingKcal = (state.prefs.calorieGoal - totalKcal).coerceAtLeast(0)
    val isDark = MaterialTheme.colorScheme.background.luminance() < 0.5f

    val quickChips = listOf("Creatine", "Vitamin D", "Omega-3", "Magnesium", "Multivitamin", "Caffeine")

    BilingualScope(language = state.prefs.appLanguage) {
        LazyColumn(
            modifier = Modifier.fillMaxSize(),
            contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 12.dp, bottom = 48.dp),
            verticalArrangement = Arrangement.spacedBy(14.dp)
        ) {
            // Header
            item {
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                        CircleBackBtn(onClick = onBack)
                        Column {
                            Text(tr("Nutrition", "تغذیه و ریزمغذی‌ها"), style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.ExtraBold)
                            Text(if (selectedDayOffset == 0) tr("Today", "امروز") else selectedDayStamp, style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                    }
                    Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        CircleIconBtn(icon = Icons.Rounded.MenuBook, contentDescription = "Recipe lab", onClick = { showRecipeDialog = true })
                        CircleIconBtn(icon = Icons.Rounded.Tune, contentDescription = "Macro targets", onClick = { showTargetsDialog = true })
                    }
                }
            }

            // 7-Day Date Selector
            item {
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.SpaceBetween
                ) {
                    weekDays.forEachIndexed { idx, (dow, dayNum, _) ->
                        val selected = idx == selectedDayOffset
                        Column(
                            horizontalAlignment = Alignment.CenterHorizontally,
                            verticalArrangement = Arrangement.spacedBy(6.dp),
                            modifier = Modifier.clickable { selectedDayOffset = idx }
                        ) {
                            Text(
                                text = dow,
                                style = MaterialTheme.typography.labelSmall,
                                color = if (selected) MaterialTheme.colorScheme.onSurface else MaterialTheme.colorScheme.onSurfaceVariant,
                                fontWeight = if (selected) FontWeight.Bold else FontWeight.Normal
                            )
                            Box(
                                modifier = Modifier
                                    .size(38.dp)
                                    .clip(CircleShape)
                                    .background(if (selected) (if (isDark) Color.White else EspressoInk) else Color.Transparent),
                                contentAlignment = Alignment.Center
                            ) {
                                Text(
                                    text = dayNum,
                                    style = MaterialTheme.typography.titleMedium,
                                    fontWeight = FontWeight.Bold,
                                    color = if (selected) (if (isDark) Color(0xFF0E0E0E) else Color.White) else MaterialTheme.colorScheme.onSurfaceVariant
                                )
                            }
                        }
                    }
                }
            }

            // Calorie Ring & Macros Card
            item {
                GymCard(modifier = Modifier.fillMaxWidth()) {
                    Column(modifier = Modifier.padding(18.dp), verticalArrangement = Arrangement.spacedBy(18.dp)) {
                        Row(
                            modifier = Modifier.fillMaxWidth(),
                            horizontalArrangement = Arrangement.SpaceBetween,
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Column(horizontalAlignment = Alignment.CenterHorizontally, modifier = Modifier.weight(1f)) {
                                Icon(Icons.Rounded.Restaurant, contentDescription = null, tint = PeachAccent, modifier = Modifier.size(18.dp))
                                Spacer(Modifier.height(4.dp))
                                Text("$totalKcal", style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.ExtraBold)
                                Text(tr("Eaten", "مصرفی"), style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            }

                            Box(modifier = Modifier.size(148.dp), contentAlignment = Alignment.Center) {
                                val track = MaterialTheme.colorScheme.surfaceContainerHigh
                                val prog = (totalKcal.toFloat() / state.prefs.calorieGoal.coerceAtLeast(1)).coerceIn(0f, 1f)
                                Canvas(modifier = Modifier.fillMaxSize()) {
                                    drawArc(track, 0f, 360f, false, style = Stroke(12.dp.toPx(), cap = StrokeCap.Round))
                                    if (prog > 0f) {
                                        drawArc(PeachAccent, -90f, 360f * prog, false, style = Stroke(12.dp.toPx(), cap = StrokeCap.Round))
                                    }
                                }
                                Column(horizontalAlignment = Alignment.CenterHorizontally) {
                                    Text(tr("Remaining", "باقیمانده"), style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                                    Text("$remainingKcal", style = MaterialTheme.typography.displaySmall, fontWeight = FontWeight.ExtraBold)
                                    Text("of ${state.prefs.calorieGoal} kcal", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                                }
                            }

                            Column(horizontalAlignment = Alignment.CenterHorizontally, modifier = Modifier.weight(1f)) {
                                Icon(Icons.Rounded.LocalFireDepartment, contentDescription = null, tint = AmberWarm, modifier = Modifier.size(18.dp))
                                Spacer(Modifier.height(4.dp))
                                Text("${state.coach.energyResult.loggedExerciseAvgKcal}", style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.ExtraBold)
                                Text(tr("Exercise", "تمرین"), style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                        }

                        Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(14.dp)) {
                            MacroProgressCol(tr("Carbs", "کربو"), totalC, state.prefs.carbsGoalG, AmberWarm, Modifier.weight(1f))
                            MacroProgressCol(tr("Protein", "پروتئین"), totalP, state.prefs.proteinGoalG, PeachAccent, Modifier.weight(1f))
                            MacroProgressCol(tr("Fat", "چربی"), totalF, state.prefs.fatGoalG, SageFresh, Modifier.weight(1f))
                        }

                        // Fiber & Saturated/Unsaturated Fat quality line
                        val dailyNut = state.coach.todayDailyNutrients
                        val macroTarget = state.coach.macroTargets
                        Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) {
                            Text(
                                tr("Fiber ${dailyNut.fiberG.roundToInt()}/${macroTarget.fiberG}g", "فیبر ${dailyNut.fiberG.roundToInt()}/${macroTarget.fiberG}گ"),
                                style = MaterialTheme.typography.labelSmall,
                                color = WaterBlue
                            )
                            Text(
                                tr("Sat ${dailyNut.saturatedFatG.roundToInt()}<=${macroTarget.maxSaturatedFatG}g · Unsat ${dailyNut.unsaturatedFatG.roundToInt()}g",
                                    "اشباع ${dailyNut.saturatedFatG.roundToInt()}<=${macroTarget.maxSaturatedFatG}گ · غیراشباع ${dailyNut.unsaturatedFatG.roundToInt()}گ"),
                                style = MaterialTheme.typography.labelSmall,
                                color = MaterialTheme.colorScheme.onSurfaceVariant
                            )
                        }
                    }
                }
            }

            // Protocol Meal Distribution Guide
            if (state.coach.mealDistribution.isNotEmpty()) {
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        Column(modifier = Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                            val activeName = state.coach.activeProtocolEval?.spec?.id?.let { if (fa) it.titleFa else it.titleEn } ?: ""
                            Text(
                                tr("MEAL DISTRIBUTION · $activeName", "تقسیم وعده‌ها · $activeName"),
                                style = MaterialTheme.typography.labelSmall,
                                color = PeachAccent
                            )
                            LazyRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                                items(state.coach.mealDistribution, key = { it.slotName }) { slot ->
                                    val selected = activeMealSlot == slot.slotName
                                    Surface(
                                        color = if (selected) PeachAccent.copy(alpha = 0.2f) else MaterialTheme.colorScheme.surfaceContainerHigh,
                                        shape = RoundedCornerShape(14.dp),
                                        modifier = Modifier
                                            .border(1.dp, if (selected) PeachAccent else MaterialTheme.colorScheme.outline, RoundedCornerShape(14.dp))
                                            .clickable { activeMealSlot = slot.slotName }
                                    ) {
                                        Column(modifier = Modifier.padding(10.dp), verticalArrangement = Arrangement.spacedBy(2.dp)) {
                                            Text(if (fa) slot.slotNameFa else slot.slotName, style = MaterialTheme.typography.labelLarge, fontWeight = FontWeight.Bold)
                                            Text("${slot.targetKcal} kcal · P${slot.targetProteinG} C${slot.targetCarbsG} F${slot.targetFatG}", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }

            // Search / Log Iranian & International Foods + Recipe Lab
            item {
                Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(10.dp), verticalAlignment = Alignment.CenterVertically) {
                    Surface(
                        color = MaterialTheme.colorScheme.surfaceContainer,
                        shape = CircleShape,
                        modifier = Modifier
                            .weight(1f)
                            .border(1.dp, MaterialTheme.colorScheme.outline, CircleShape)
                            .clickable { showFoodDialog = true }
                    ) {
                        Row(modifier = Modifier.padding(horizontal = 16.dp, vertical = 14.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                            Icon(Icons.Rounded.Search, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant)
                            Text(
                                tr("Search Iranian, global, raw/cooked...", "جستجوی غذای ایرانی، بین‌المللی، خام/پخته..."),
                                color = MaterialTheme.colorScheme.onSurfaceVariant
                            )
                        }
                    }
                    CircleIconBtn(
                        icon = Icons.Rounded.Add,
                        contentDescription = "Log food",
                        onClick = { showFoodDialog = true },
                        modifier = Modifier.size(50.dp).testTag("add_food_button")
                    )
                }
            }

            // Quick Action Card + Recipe Lab CTA
            item {
                GymCard(modifier = Modifier.fillMaxWidth()) {
                    Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
                        Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                            Text(
                                if (dayFoods.isEmpty()) tr("Nothing logged yet.", "هنوز غذایی ثبت نشده.") else tr("${dayFoods.size} items logged", "${dayFoods.size} مورد ثبت‌شده"),
                                style = MaterialTheme.typography.bodyMedium,
                                color = MaterialTheme.colorScheme.onSurfaceVariant
                            )
                            Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                                MacroPill("P", "${totalP}g", PeachAccent)
                                MacroPill("C", "${totalC}g", AmberWarm)
                                MacroPill("F", "${totalF}g", SageFresh)
                            }
                        }

                        Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(10.dp), verticalAlignment = Alignment.CenterVertically) {
                            GymPillButton(
                                text = tr("Add to ${activeMealSlot.lowercase()}", "افزودن به $activeMealSlot"),
                                onClick = { showFoodDialog = true },
                                modifier = Modifier.weight(1f)
                            )
                            OutlinedButton(onClick = { showRecipeDialog = true }, modifier = Modifier.testTag("open_recipe_lab_button")) {
                                Icon(Icons.Rounded.MenuBook, contentDescription = null, modifier = Modifier.size(16.dp))
                                Spacer(Modifier.width(4.dp))
                                Text(tr("Recipe", "دستور غذا"))
                            }
                        }
                    }
                }
            }

            // Saved Custom Recipes Shelf
            if (state.coach.customRecipes.isNotEmpty()) {
                item {
                    GymCard(modifier = Modifier.fillMaxWidth()) {
                        Column(modifier = Modifier.padding(14.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                            Text(tr("SAVED RECIPES", "دستورهای غذای ذخیره‌شده"), style = MaterialTheme.typography.labelSmall, color = PeachAccent)
                            state.coach.customRecipes.forEach { recipe ->
                                val per = GymRepository.decodeNutrients(recipe.perServingNutrientsJson)
                                Row(
                                    modifier = Modifier.fillMaxWidth(),
                                    horizontalArrangement = Arrangement.SpaceBetween,
                                    verticalAlignment = Alignment.CenterVertically
                                ) {
                                    Column(modifier = Modifier.weight(1f)) {
                                        Text(recipe.name, style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.Bold)
                                        Text(
                                            "${per?.calories?.roundToInt() ?: 0} kcal/srv · ${recipe.ingredientsSummary}",
                                            style = MaterialTheme.typography.labelSmall,
                                            color = MaterialTheme.colorScheme.onSurfaceVariant
                                        )
                                    }
                                    Row {
                                        TextButton(onClick = { onLogSavedRecipe(recipe, 1.0, activeMealSlot, selectedDayStamp) }) {
                                            Text(tr("+1 Srv", "+۱ پرس"))
                                        }
                                        IconButton(onClick = { onDeleteRecipe(recipe.id) }) {
                                            Icon(Icons.Rounded.DeleteOutline, contentDescription = "Delete")
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }

            // Side-by-Side WATER Bottle & PROTEIN Shaker Cards
            item {
                Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    GymCard(
                        modifier = Modifier.weight(1f),
                        onClick = { onLogWater(250, selectedDayStamp) }
                    ) {
                        Column(
                            modifier = Modifier.fillMaxWidth().padding(16.dp),
                            verticalArrangement = Arrangement.spacedBy(10.dp)
                        ) {
                            Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                                Text(tr("WATER", "آب"), style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                                Icon(Icons.Rounded.MoreHoriz, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.size(18.dp))
                            }
                            Box(modifier = Modifier.fillMaxWidth(), contentAlignment = Alignment.Center) {
                                WaterBottleGraphic(fillFraction = dayWater.toFloat() / state.prefs.waterGoalMl.coerceAtLeast(1))
                            }
                            Row(verticalAlignment = Alignment.Bottom) {
                                Text(
                                    text = if (dayWater == 0) "0" else String.format(Locale.ROOT, "%.2f", dayWater / 1000f),
                                    style = MaterialTheme.typography.headlineMedium,
                                    fontWeight = FontWeight.ExtraBold
                                )
                                Text(
                                    text = " / ${String.format(Locale.ROOT, "%.2f", state.prefs.waterGoalMl / 1000f)} L",
                                    style = MaterialTheme.typography.labelMedium,
                                    color = MaterialTheme.colorScheme.onSurfaceVariant
                                )
                            }
                            Text(tr("Tap the glass: + 250 ml", "ضربه بزنید: +۲۵۰ میلی‌لیتر"), style = MaterialTheme.typography.labelMedium, color = WaterBlue)
                        }
                    }

                    GymCard(
                        modifier = Modifier.weight(1f),
                        onClick = {
                            val whey = FoodAndRecipeEngine.findById("whey_isolate")
                            if (whey != null) onLogRichFood(whey, 30.0, CookingState.READY, "Snack", selectedDayStamp)
                            else onLogFood("Whey Protein Shake", 120, 24f, 2.5f, 1.5f, 1f, "Snack", selectedDayStamp)
                        }
                    ) {
                        Column(
                            modifier = Modifier.fillMaxWidth().padding(16.dp),
                            verticalArrangement = Arrangement.spacedBy(10.dp)
                        ) {
                            Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                                Text(tr("PROTEIN", "پروتئین"), style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                                Icon(Icons.Rounded.MoreHoriz, contentDescription = null, tint = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.size(18.dp))
                            }
                            Box(modifier = Modifier.fillMaxWidth(), contentAlignment = Alignment.Center) {
                                ProteinShakerGraphic(fillFraction = totalP.toFloat() / state.prefs.proteinGoalG.coerceAtLeast(1))
                            }
                            Row(verticalAlignment = Alignment.Bottom) {
                                Text("$totalP", style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.ExtraBold)
                                Text(" / ${state.prefs.proteinGoalG} g", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                            Text(tr("Tap to log whey scoop", "ضربه برای ثبت ۱ اسکوپ وی"), style = MaterialTheme.typography.labelMedium, color = PeachAccent)
                        }
                    }
                }
            }

            // 21-Micronutrient Breakdown (Daily & Per-Meal Level)
            item {
                val activeMicros = remember(microScopeSlot, state.coach.todayDailyMicros, state.coach.todayMealMicros, microCategoryFilter) {
                    val base = if (microScopeSlot == null) state.coach.todayDailyMicros
                    else state.coach.todayMealMicros[microScopeSlot]?.second.orEmpty()
                    if (microCategoryFilter == null) base else base.filter { it.category == microCategoryFilter }
                }

                GymCard(modifier = Modifier.fillMaxWidth()) {
                    Column(modifier = Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                        Text(
                            tr("MICRONUTRIENTS (DAILY & PER-MEAL)", "ریزمغذی‌ها (سطح روزانه و هر وعده)"),
                            style = MaterialTheme.typography.labelSmall,
                            color = PeachAccent
                        )
                        LazyRow(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                            item {
                                FilterChip(
                                    selected = microScopeSlot == null,
                                    onClick = { microScopeSlot = null },
                                    label = { Text(tr("Full Day", "کل روز")) }
                                )
                            }
                            items(listOf("Breakfast", "Lunch", "Dinner", "Snack")) { slot ->
                                FilterChip(
                                    selected = microScopeSlot == slot,
                                    onClick = { microScopeSlot = slot },
                                    label = { Text(slot) }
                                )
                            }
                        }
                        LazyRow(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                            item {
                                FilterChip(selected = microCategoryFilter == null, onClick = { microCategoryFilter = null }, label = { Text(tr("All (21)", "همه (۲۱)")) })
                            }
                            items(MicroCategory.entries) { cat ->
                                FilterChip(selected = microCategoryFilter == cat, onClick = { microCategoryFilter = cat }, label = { Text(if (fa) cat.labelFa else cat.labelEn) })
                            }
                        }

                        if (activeMicros.isEmpty()) {
                            Text(
                                tr("No foods logged in this slot yet.", "در این بخش غذایی ثبت نشده است."),
                                style = MaterialTheme.typography.bodySmall,
                                color = MaterialTheme.colorScheme.onSurfaceVariant
                            )
                        } else {
                            activeMicros.forEach { m ->
                                val color = when (m.status) {
                                    MicroStatus.ADEQUATE -> SageFresh
                                    MicroStatus.LOW_RISK -> AmberWarm
                                    MicroStatus.HIGH_NEAR_UL -> AmberWarm
                                    MicroStatus.EXCEEDS_UL -> CoralFatigued
                                }
                                Column(verticalArrangement = Arrangement.spacedBy(3.dp)) {
                                    Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) {
                                        Text(if (fa) m.nameFa else m.nameEn, style = MaterialTheme.typography.labelMedium)
                                        Text(
                                            "${String.format(Locale.ROOT, "%.1f", m.intake)}/${String.format(Locale.ROOT, "%.0f", m.targetRdaOrAi)} ${m.unit} (${m.percentOfTarget}%)",
                                            style = MaterialTheme.typography.labelSmall,
                                            color = color
                                        )
                                    }
                                    LinearProgressIndicator(
                                        progress = { (m.percentOfTarget / 100f).coerceIn(0f, 1f) },
                                        color = color,
                                        trackColor = MaterialTheme.colorScheme.surfaceContainerHigh,
                                        modifier = Modifier.fillMaxWidth().height(4.dp).clip(CircleShape)
                                    )
                                }
                            }
                        }
                    }
                }
            }

            // SUPPLEMENTS Quick Chip Card
            item {
                GymCard(modifier = Modifier.fillMaxWidth()) {
                    Column(modifier = Modifier.padding(18.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
                        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                            Icon(Icons.Rounded.Medication, contentDescription = null, tint = PeachAccent, modifier = Modifier.size(18.dp))
                            Text(tr("SUPPLEMENTS", "مکمل‌ها"), style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, letterSpacing = 1.sp)
                        }

                        state.supplements.forEach { supp ->
                            val taken = supp.lastTakenDayStamp == selectedDayStamp
                            Row(
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .clip(RoundedCornerShape(12.dp))
                                    .background(MaterialTheme.colorScheme.surfaceContainerHigh)
                                    .clickable { onToggleSupplement(supp) }
                                    .padding(horizontal = 12.dp, vertical = 8.dp),
                                horizontalArrangement = Arrangement.SpaceBetween,
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                                    Icon(
                                        if (taken) Icons.Rounded.CheckCircle else Icons.Rounded.Add,
                                        contentDescription = null,
                                        tint = if (taken) SageFresh else MaterialTheme.colorScheme.onSurface,
                                        modifier = Modifier.size(18.dp)
                                    )
                                    Text(supp.name, style = MaterialTheme.typography.labelLarge)
                                    Text(supp.dose, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                                }
                                IconButton(onClick = { onDeleteSupplement(supp.id) }, modifier = Modifier.size(28.dp)) {
                                    Icon(Icons.Rounded.Close, contentDescription = "Remove", modifier = Modifier.size(16.dp))
                                }
                            }
                        }

                        Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                            quickChips.chunked(2).forEach { pair ->
                                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                                    pair.forEach { chipName ->
                                        Surface(
                                            color = MaterialTheme.colorScheme.surfaceContainerHigh,
                                            shape = CircleShape,
                                            modifier = Modifier
                                                .border(1.dp, MaterialTheme.colorScheme.outline, CircleShape)
                                                .clickable { onAddSupplement(chipName, "1 serving", 30) }
                                        ) {
                                            Text("+ $chipName", style = MaterialTheme.typography.labelLarge, modifier = Modifier.padding(horizontal = 14.dp, vertical = 9.dp))
                                        }
                                    }
                                }
                            }
                        }

                        Text(
                            text = tr("+ New supplement", "+ افزودن مکمل جدید"),
                            style = MaterialTheme.typography.labelLarge,
                            color = PeachAccent,
                            modifier = Modifier.clickable { showSuppDialog = true }
                        )
                    }
                }
            }

            // Logged Foods List (tap any food to inspect Food-level micronutrients)
            if (dayFoods.isNotEmpty()) {
                item { Text(tr("LOGGED TODAY (TAP FOR MICRONUTRIENTS)", "غذاهای ثبت‌شده (لمس برای مشاهده ریزمغذی‌ها)"), style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant) }
                items(dayFoods, key = { it.id }) { food ->
                    GymCard(modifier = Modifier.fillMaxWidth(), onClick = { inspectFood = food }) {
                        Row(modifier = Modifier.padding(14.dp), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                            Column(modifier = Modifier.weight(1f)) {
                                Text(food.name, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                                Text(
                                    "${food.mealSlot} · ${food.calories} kcal · P ${food.proteinG.toInt()}g · C ${food.carbsG.toInt()}g · F ${food.fatG.toInt()}g",
                                    style = MaterialTheme.typography.labelMedium,
                                    color = MaterialTheme.colorScheme.onSurfaceVariant
                                )
                            }
                            IconButton(onClick = { onDeleteFood(food.id) }) {
                                Icon(Icons.Rounded.DeleteOutline, contentDescription = "Delete")
                            }
                        }
                    }
                }
            }
        }

        if (showFoodDialog) {
            RichFoodPickerDialog(
                initialSlot = activeMealSlot,
                onDismiss = { showFoodDialog = false },
                onLogRichFood = { food, grams, cookState, slot ->
                    activeMealSlot = slot
                    onLogRichFood(food, grams, cookState, slot, selectedDayStamp)
                    showFoodDialog = false
                },
                onLogCustomFood = { name, kcal, p, c, f, slot ->
                    activeMealSlot = slot
                    onLogFood(name, kcal, p, c, f, 1f, slot, selectedDayStamp)
                    showFoodDialog = false
                }
            )
        }

        if (showRecipeDialog) {
            RecipeLabDialog(
                activeMealSlot = activeMealSlot,
                onDismiss = { showRecipeDialog = false },
                onSaveRecipe = { name, srv, ings, logSlot ->
                    onSaveRecipe(name, srv, ings, logSlot, selectedDayStamp)
                }
            )
        }

        inspectFood?.let { item ->
            FoodMicronutrientInspectDialog(
                food = item,
                sex = state.coach.athleteProfile.sex,
                ageYears = state.coach.athleteProfile.ageYears,
                onDismiss = { inspectFood = null }
            )
        }

        if (showSuppDialog) {
            var name by remember { mutableStateOf("") }
            var dose by remember { mutableStateOf("") }
            AlertDialog(
                onDismissRequest = { showSuppDialog = false },
                title = { Text(tr("New supplement", "مکمل جدید")) },
                text = {
                    Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                        OutlinedTextField(value = name, onValueChange = { name = it }, label = { Text(tr("Name", "نام")) }, singleLine = true, modifier = Modifier.fillMaxWidth())
                        OutlinedTextField(value = dose, onValueChange = { dose = it }, label = { Text(tr("Dose (e.g. 5g)", "دوز (مثلاً ۵ گرم)")) }, singleLine = true, modifier = Modifier.fillMaxWidth())
                    }
                },
                confirmButton = {
                    Button(enabled = name.isNotBlank(), onClick = {
                        onAddSupplement(name.trim(), dose.ifBlank { "1 serving" }, 30)
                        showSuppDialog = false
                    }) { Text(tr("Save", "ذخیره")) }
                },
                dismissButton = { TextButton(onClick = { showSuppDialog = false }) { Text(tr("Cancel", "انصراف")) } }
            )
        }

        if (showTargetsDialog) {
            var kcal by remember { mutableIntStateOf(state.prefs.calorieGoal) }
            var prot by remember { mutableIntStateOf(state.prefs.proteinGoalG) }
            AlertDialog(
                onDismissRequest = { showTargetsDialog = false },
                title = { Text(tr("Daily nutrition goals", "اهداف روزانه تغذیه")) },
                text = {
                    Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                        Text(tr("Calories: $kcal kcal", "کالری: $kcal"), style = MaterialTheme.typography.titleMedium)
                        Slider(value = kcal.toFloat(), onValueChange = { kcal = (it.toInt() / 50) * 50 }, valueRange = 1200f..4500f)
                        Text(tr("Protein: $prot g", "پروتئین: $prot گرم"), style = MaterialTheme.typography.titleMedium)
                        Slider(value = prot.toFloat(), onValueChange = { prot = (it.toInt() / 5) * 5 }, valueRange = 60f..300f)
                    }
                },
                confirmButton = {
                    Button(onClick = {
                        onSetCalorieGoal(kcal)
                        onSetProteinGoal(prot)
                        showTargetsDialog = false
                    }) { Text(tr("Save", "ذخیره")) }
                },
                dismissButton = { TextButton(onClick = { showTargetsDialog = false }) { Text(tr("Cancel", "انصراف")) } }
            )
        }
    }
}

@Composable
private fun MacroProgressCol(label: String, current: Int, goal: Int, color: Color, modifier: Modifier = Modifier) {
    Column(modifier = modifier, horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.spacedBy(6.dp)) {
        Text("$current/${goal}g", style = MaterialTheme.typography.labelLarge, fontWeight = FontWeight.Bold)
        LinearProgressIndicator(
            progress = { (current.toFloat() / goal.coerceAtLeast(1)).coerceIn(0f, 1f) },
            color = color,
            trackColor = MaterialTheme.colorScheme.surfaceContainerHigh,
            modifier = Modifier.fillMaxWidth().height(5.dp).clip(CircleShape)
        )
        Text(label, style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
    }
}

@Composable
private fun MacroPill(letter: String, value: String, color: Color) {
    Surface(color = MaterialTheme.colorScheme.surfaceContainerHigh, shape = CircleShape) {
        Row(modifier = Modifier.padding(horizontal = 8.dp, vertical = 4.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(4.dp)) {
            Box(Modifier.size(16.dp).clip(CircleShape).background(color.copy(alpha = 0.25f)), contentAlignment = Alignment.Center) {
                Text(letter, fontSize = 10.sp, fontWeight = FontWeight.Bold, color = color)
            }
            Text(value, style = MaterialTheme.typography.labelSmall)
        }
    }
}
