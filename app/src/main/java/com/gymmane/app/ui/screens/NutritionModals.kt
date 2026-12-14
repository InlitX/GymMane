package com.gymmane.app.ui.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.platform.testTag
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.unit.dp
import com.gymmane.app.data.local.FoodLogEntity
import com.gymmane.app.data.repository.GymRepository
import com.gymmane.app.domain.nutrition.*
import com.gymmane.app.domain.science.*
import com.gymmane.app.ui.components.*
import com.gymmane.app.ui.theme.*
import java.util.Locale
import kotlin.math.roundToInt

@Composable
fun RichFoodPickerDialog(
    initialSlot: String,
    onDismiss: () -> Unit,
    onLogRichFood: (RichFoodItem, Double, CookingState, String) -> Unit,
    onLogCustomFood: (String, Int, Float, Float, Float, String) -> Unit
) {
    val fa = isPersian()
    var search by remember { mutableStateOf("") }
    var cuisineFilter by remember { mutableStateOf<FoodCuisine?>(null) }
    var slot by remember { mutableStateOf(initialSlot) }
    var selectedFood by remember { mutableStateOf<RichFoodItem?>(null) }
    var cookingState by remember { mutableStateOf(CookingState.COOKED) }
    var gramsText by remember { mutableStateOf("100") }
    var showSubsFor by remember { mutableStateOf<RichFoodItem?>(null) }

    var customMode by remember { mutableStateOf(false) }
    var customName by remember { mutableStateOf("") }
    var customKcal by remember { mutableStateOf("") }
    var customP by remember { mutableStateOf("") }
    var customC by remember { mutableStateOf("") }
    var customF by remember { mutableStateOf("") }

    val filteredFoods = remember(search, cuisineFilter) {
        FoodAndRecipeEngine.richFoods.filter { item ->
            val matchesCuisine = cuisineFilter == null || item.cuisine == cuisineFilter
            val matchesQuery = search.isBlank() ||
                item.nameEn.contains(search, ignoreCase = true) ||
                item.nameFa.contains(search, ignoreCase = true) ||
                item.category.contains(search, ignoreCase = true)
            matchesCuisine && matchesQuery
        }
    }

    AlertDialog(
        onDismissRequest = onDismiss,
        title = {
            Text(
                when {
                    customMode -> tr("Custom Food Entry", "ثبت غذای دلخواه")
                    selectedFood != null -> if (fa) selectedFood!!.nameFa else selectedFood!!.nameEn
                    else -> tr("Food Database (Iranian & Global)", "بانک غذا (ایرانی و بین‌المللی)")
                }
            )
        },
        text = {
            Column(modifier = Modifier.heightIn(max = 460.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                LazyRow(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                    items(listOf("Breakfast" to "صبحانه", "Lunch" to "ناهار", "Dinner" to "شام", "Snack" to "میان‌وعده")) { (en, faName) ->
                        FilterChip(selected = slot == en, onClick = { slot = en }, label = { Text(if (fa) faName else en) })
                    }
                }

                when {
                    customMode -> {
                        OutlinedTextField(value = customName, onValueChange = { customName = it }, label = { Text(tr("Food name", "نام غذا")) }, singleLine = true, modifier = Modifier.fillMaxWidth())
                        OutlinedTextField(value = customKcal, onValueChange = { customKcal = it }, label = { Text(tr("Calories", "کالری")) }, keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Number), singleLine = true, modifier = Modifier.fillMaxWidth())
                        Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                            OutlinedTextField(value = customP, onValueChange = { customP = it }, label = { Text(tr("Prot g", "پروتئین")) }, keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Decimal), singleLine = true, modifier = Modifier.weight(1f))
                            OutlinedTextField(value = customC, onValueChange = { customC = it }, label = { Text(tr("Carb g", "کربوهیدرات")) }, keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Decimal), singleLine = true, modifier = Modifier.weight(1f))
                            OutlinedTextField(value = customF, onValueChange = { customF = it }, label = { Text(tr("Fat g", "چربی")) }, keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Decimal), singleLine = true, modifier = Modifier.weight(1f))
                        }
                    }

                    selectedFood != null -> {
                        val food = selectedFood!!
                        val grams = gramsText.toDoubleOrNull()?.coerceIn(1.0, 2000.0) ?: 100.0
                        val preview = food.nutrientsFor(grams, cookingState)

                        Text(tr("State (Raw / Cooked conversion)", "وضعیت (تبدیل خودکار خام و پخته)"), style = MaterialTheme.typography.labelMedium)
                        Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                            listOf(CookingState.RAW, CookingState.COOKED, CookingState.READY).forEach { st ->
                                if (st == food.defaultState || food.rawToCookedYieldFactor != 1.0) {
                                    FilterChip(
                                        selected = cookingState == st,
                                        onClick = { cookingState = st },
                                        label = { Text(if (fa) st.labelFa else st.labelEn) }
                                    )
                                }
                            }
                        }

                        if (food.servings.isNotEmpty()) {
                            LazyRow(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                                items(food.servings) { srv ->
                                    AssistChip(
                                        onClick = {
                                            gramsText = srv.grams.roundToInt().toString()
                                            cookingState = food.defaultState
                                        },
                                        label = { Text(if (fa) srv.labelFa else srv.labelEn) }
                                    )
                                }
                            }
                        }

                        OutlinedTextField(
                            value = gramsText,
                            onValueChange = { gramsText = it },
                            label = { Text(tr("Amount (grams)", "مقدار (گرم)")) },
                            keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Decimal),
                            singleLine = true,
                            modifier = Modifier.fillMaxWidth()
                        )

                        Surface(color = MaterialTheme.colorScheme.surfaceContainerHigh, shape = RoundedCornerShape(12.dp), modifier = Modifier.fillMaxWidth()) {
                            Column(modifier = Modifier.padding(10.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                                Text("${preview.calories.roundToInt()} kcal", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold, color = PeachAccent)
                                Text(
                                    "P ${String.format(Locale.ROOT, "%.1f", preview.proteinG)}g · C ${String.format(Locale.ROOT, "%.1f", preview.carbsG)}g · F ${String.format(Locale.ROOT, "%.1f", preview.totalFatG)}g (Sat ${String.format(Locale.ROOT, "%.1f", preview.saturatedFatG)}g) · Fiber ${String.format(Locale.ROOT, "%.1f", preview.fiberG)}g",
                                    style = MaterialTheme.typography.labelMedium
                                )
                                Text(
                                    "Fe ${String.format(Locale.ROOT, "%.1f", preview.ironMg)}mg · Ca ${preview.calciumMg.roundToInt()}mg · K ${preview.potassiumMg.roundToInt()}mg · Na ${preview.sodiumMg.roundToInt()}mg",
                                    style = MaterialTheme.typography.labelSmall,
                                    color = MaterialTheme.colorScheme.onSurfaceVariant
                                )
                            }
                        }

                        TextButton(onClick = { showSubsFor = food }) {
                            Icon(Icons.Rounded.SwapHoriz, contentDescription = null, modifier = Modifier.size(18.dp))
                            Spacer(Modifier.width(6.dp))
                            Text(tr("Smart Substitutes", "مشاهده جایگزین‌های هوشمند"))
                        }

                        showSubsFor?.let { src ->
                            val subs = FoodAndRecipeEngine.findSubstitutions(src, grams)
                            if (subs.isNotEmpty()) {
                                Text(tr("Swaps matching calories/protein:", "جایگزین‌های هم‌تراز:"), style = MaterialTheme.typography.labelSmall, color = SageFresh)
                                subs.forEach { opt ->
                                    Surface(
                                        color = MaterialTheme.colorScheme.surfaceContainer,
                                        shape = RoundedCornerShape(10.dp),
                                        modifier = Modifier.fillMaxWidth().clickable {
                                            selectedFood = opt.food
                                            cookingState = opt.food.defaultState
                                            gramsText = opt.matchedGrams.roundToInt().toString()
                                            showSubsFor = null
                                        }
                                    ) {
                                        Column(modifier = Modifier.padding(8.dp)) {
                                            Text(
                                                "${if (fa) opt.food.nameFa else opt.food.nameEn} (${opt.matchedGrams.roundToInt()}g)",
                                                style = MaterialTheme.typography.labelLarge
                                            )
                                            Text(if (fa) opt.reasonFa else opt.reasonEn, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                                        }
                                    }
                                }
                            }
                        }
                    }

                    else -> {
                        LazyRow(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                            item {
                                FilterChip(selected = cuisineFilter == null, onClick = { cuisineFilter = null }, label = { Text(tr("All", "همه")) })
                            }
                            items(FoodCuisine.entries) { c ->
                                FilterChip(selected = cuisineFilter == c, onClick = { cuisineFilter = c }, label = { Text(if (fa) c.labelFa else c.labelEn) })
                            }
                        }
                        OutlinedTextField(
                            value = search,
                            onValueChange = { search = it },
                            label = { Text(tr("Search (e.g. Joojeh, Rice, کباب, قورمه)", "جستجو (مثلاً جوجه‌کباب، برنج، مرغ)")) },
                            singleLine = true,
                            modifier = Modifier.fillMaxWidth()
                        )
                        LazyColumn(modifier = Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                            items(filteredFoods, key = { it.id }) { item ->
                                val preset = item.servings.firstOrNull()
                                val refGrams = preset?.grams ?: 100.0
                                val refNut = item.nutrientsFor(refGrams, item.defaultState)
                                Surface(
                                    modifier = Modifier
                                        .fillMaxWidth()
                                        .clickable {
                                            selectedFood = item
                                            cookingState = item.defaultState
                                            gramsText = refGrams.roundToInt().toString()
                                        },
                                    color = MaterialTheme.colorScheme.surfaceContainerHigh,
                                    shape = RoundedCornerShape(12.dp)
                                ) {
                                    Row(modifier = Modifier.padding(10.dp), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                                        Column(modifier = Modifier.weight(1f)) {
                                            Text(if (fa) item.nameFa else item.nameEn, style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.SemiBold)
                                            Text(
                                                "${preset?.let { if (fa) it.labelFa else it.labelEn } ?: "100g"} · P ${refNut.proteinG.roundToInt()}g C ${refNut.carbsG.roundToInt()}g F ${refNut.totalFatG.roundToInt()}g",
                                                style = MaterialTheme.typography.labelSmall,
                                                color = MaterialTheme.colorScheme.onSurfaceVariant
                                            )
                                        }
                                        Text("${refNut.calories.roundToInt()} kcal", style = MaterialTheme.typography.labelLarge, color = PeachAccent)
                                    }
                                }
                            }
                        }
                    }
                }
            }
        },
        confirmButton = {
            when {
                customMode -> Button(enabled = customName.isNotBlank(), onClick = {
                    onLogCustomFood(customName.trim(), customKcal.toIntOrNull() ?: 0, customP.toFloatOrNull() ?: 0f, customC.toFloatOrNull() ?: 0f, customF.toFloatOrNull() ?: 0f, slot)
                }) { Text(tr("Add", "ثبت")) }

                selectedFood != null -> Button(onClick = {
                    val g = gramsText.toDoubleOrNull()?.coerceIn(1.0, 2000.0) ?: 100.0
                    onLogRichFood(selectedFood!!, g, cookingState, slot)
                }, modifier = Modifier.testTag("confirm_rich_food_button")) { Text(tr("Log Food", "ثبت غذا")) }

                else -> TextButton(onClick = { customMode = true }) { Text(tr("Custom Entry", "ورود دستی")) }
            }
        },
        dismissButton = {
            if (selectedFood != null || customMode) {
                TextButton(onClick = {
                    selectedFood = null
                    customMode = false
                    showSubsFor = null
                }) { Text(tr("Back", "بازگشت")) }
            } else {
                TextButton(onClick = onDismiss) { Text(tr("Close", "بستن")) }
            }
        }
    )
}

@Composable
fun RecipeLabDialog(
    activeMealSlot: String,
    onDismiss: () -> Unit,
    onSaveRecipe: (String, Int, List<RecipeIngredientSpec>, String?) -> Unit
) {
    val fa = isPersian()
    var recipeName by remember { mutableStateOf("") }
    var servingsStr by remember { mutableStateOf("2") }
    var ingredients by remember { mutableStateOf<List<RecipeIngredientSpec>>(emptyList()) }
    var alsoLog by remember { mutableStateOf(true) }
    var search by remember { mutableStateOf("") }
    var pendingGrams by remember { mutableStateOf("150") }

    val safeServings = (servingsStr.toIntOrNull() ?: 2).coerceIn(1, 20)
    val summary = remember(ingredients, safeServings) {
        FoodAndRecipeEngine.calculateRecipeNutrition(ingredients, safeServings)
    }
    val matches = remember(search) {
        FoodAndRecipeEngine.richFoods.filter {
            search.isBlank() || it.nameEn.contains(search, true) || it.nameFa.contains(search, true)
        }.take(10)
    }

    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text(tr("Recipe Lab & Analyzer", "ساخت و آنالیز دستور غذا")) },
        text = {
            Column(modifier = Modifier.heightIn(max = 470.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    OutlinedTextField(value = recipeName, onValueChange = { recipeName = it }, label = { Text(tr("Recipe Name", "نام غذا")) }, singleLine = true, modifier = Modifier.weight(2f))
                    OutlinedTextField(value = servingsStr, onValueChange = { servingsStr = it }, label = { Text(tr("Servings", "پرس")) }, keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Number), singleLine = true, modifier = Modifier.weight(1f))
                }

                if (ingredients.isNotEmpty()) {
                    Surface(color = PeachAccent.copy(alpha = 0.14f), shape = RoundedCornerShape(12.dp), modifier = Modifier.fillMaxWidth()) {
                        val per = summary.perServingNutrients
                        Column(modifier = Modifier.padding(10.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                            Text(
                                tr("Per Serving (1/$safeServings): ${per.calories.roundToInt()} kcal", "ارزش هر پرس (۱ از $safeServings): ${per.calories.roundToInt()} کالری"),
                                style = MaterialTheme.typography.titleSmall,
                                fontWeight = FontWeight.Bold,
                                color = PeachAccent
                            )
                            Text(
                                "P ${per.proteinG.roundToInt()}g · C ${per.carbsG.roundToInt()}g · F ${per.totalFatG.roundToInt()}g · Fiber ${per.fiberG.roundToInt()}g · Fe ${String.format(Locale.ROOT, "%.1f", per.ironMg)}mg · Ca ${per.calciumMg.roundToInt()}mg",
                                style = MaterialTheme.typography.labelSmall
                            )
                        }
                    }
                    ingredients.forEachIndexed { idx, ing ->
                        Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                            Text("${if (fa) ing.food.nameFa else ing.food.nameEn} (${ing.grams.roundToInt()}g)", style = MaterialTheme.typography.bodySmall, modifier = Modifier.weight(1f))
                            IconButton(onClick = { ingredients = ingredients.toMutableList().also { it.removeAt(idx) } }, modifier = Modifier.size(26.dp)) {
                                Icon(Icons.Rounded.Close, contentDescription = "Remove", modifier = Modifier.size(16.dp))
                            }
                        }
                    }
                }

                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    OutlinedTextField(value = search, onValueChange = { search = it }, label = { Text(tr("Add ingredient", "افزودن ماده غذایی")) }, singleLine = true, modifier = Modifier.weight(2f))
                    OutlinedTextField(value = pendingGrams, onValueChange = { pendingGrams = it }, label = { Text("g") }, keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Number), singleLine = true, modifier = Modifier.weight(1f))
                }

                LazyColumn(modifier = Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                    items(matches, key = { it.id }) { food ->
                        Surface(
                            color = MaterialTheme.colorScheme.surfaceContainerHigh,
                            shape = RoundedCornerShape(10.dp),
                            modifier = Modifier.fillMaxWidth().clickable {
                                val g = pendingGrams.toDoubleOrNull()?.coerceIn(1.0, 2000.0) ?: 100.0
                                ingredients = ingredients + RecipeIngredientSpec(food, g, food.defaultState)
                            }
                        ) {
                            Row(modifier = Modifier.padding(8.dp), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.CenterVertically) {
                                Text("+ ${if (fa) food.nameFa else food.nameEn}", style = MaterialTheme.typography.labelMedium)
                                Text("${food.per100g.calories.roundToInt()} kcal/100g", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                        }
                    }
                }

                Row(verticalAlignment = Alignment.CenterVertically) {
                    Checkbox(checked = alsoLog, onCheckedChange = { alsoLog = it })
                    Text(tr("Also log 1 serving to $activeMealSlot", "ثبت همزمان ۱ پرس در وعده $activeMealSlot"), style = MaterialTheme.typography.bodySmall)
                }
            }
        },
        confirmButton = {
            Button(
                enabled = recipeName.isNotBlank() && ingredients.isNotEmpty(),
                onClick = {
                    onSaveRecipe(recipeName, safeServings, ingredients, if (alsoLog) activeMealSlot else null)
                    onDismiss()
                },
                modifier = Modifier.testTag("save_recipe_button")
            ) { Text(tr("Save Recipe", "ذخیره دستور")) }
        },
        dismissButton = { TextButton(onClick = onDismiss) { Text(tr("Cancel", "انصراف")) } }
    )
}

@Composable
fun FoodMicronutrientInspectDialog(
    food: FoodLogEntity,
    sex: BiologicalSex,
    ageYears: Int,
    onDismiss: () -> Unit
) {
    val fa = isPersian()
    val profile = remember(food) {
        GymRepository.decodeNutrients(food.nutrientsJson) ?: NutrientProfile(
            calories = food.calories.toDouble(),
            proteinG = food.proteinG.toDouble(),
            carbsG = food.carbsG.toDouble(),
            totalFatG = food.fatG.toDouble()
        )
    }
    val micros = remember(profile, sex, ageYears) {
        NutritionScienceEngine.evaluateMicronutrients(profile, sex, ageYears, scaleFactor = 1.0)
    }

    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text(food.name) },
        text = {
            LazyColumn(modifier = Modifier.heightIn(max = 420.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                item {
                    Text(
                        tr(
                            "${food.calories} kcal · Fiber ${String.format(Locale.ROOT, "%.1f", profile.fiberG)}g · Sat Fat ${String.format(Locale.ROOT, "%.1f", profile.saturatedFatG)}g · Unsat ${String.format(Locale.ROOT, "%.1f", profile.unsaturatedFatG)}g",
                            "${food.calories} کالری · فیبر ${String.format(Locale.ROOT, "%.1f", profile.fiberG)}گ · چربی اشباع ${String.format(Locale.ROOT, "%.1f", profile.saturatedFatG)}گ"
                        ),
                        style = MaterialTheme.typography.labelLarge,
                        color = PeachAccent
                    )
                    HorizontalDivider(modifier = Modifier.padding(vertical = 4.dp))
                }
                items(micros, key = { it.key }) { m ->
                    Row(modifier = Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) {
                        Text(if (fa) m.nameFa else m.nameEn, style = MaterialTheme.typography.bodySmall)
                        Text(
                            "${String.format(Locale.ROOT, "%.1f", m.intake)} / ${String.format(Locale.ROOT, "%.0f", m.targetRdaOrAi)} ${m.unit} (${m.percentOfTarget}%)",
                            style = MaterialTheme.typography.labelSmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                    }
                }
            }
        },
        confirmButton = { TextButton(onClick = onDismiss) { Text(tr("Close", "بستن")) } }
    )
}
