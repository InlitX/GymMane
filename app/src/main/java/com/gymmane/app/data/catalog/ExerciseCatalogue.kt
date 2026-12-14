package com.gymmane.app.data.catalog

import android.content.Context
import com.gymmane.app.data.model.Difficulty
import com.gymmane.app.data.model.Equipment
import com.gymmane.app.data.model.ExerciseDefinition
import com.gymmane.app.data.model.FoodTemplate
import com.gymmane.app.data.model.MuscleGroup

object ExerciseCatalogue {

    fun loadAll(context: Context): List<ExerciseDefinition> {
        val files = runCatching { context.assets.list("art")?.toList() ?: emptyList() }
            .getOrDefault(emptyList())
            .filter { it.endsWith(".txt") }
            .sorted()

        return files.map { filename ->
            val slug = filename.removeSuffix(".txt")
            classifySlug(slug)
        }
    }

    fun slugToTitle(slug: String): String {
        return slug.split("-").joinToString(" ") { part ->
            when (part.lowercase()) {
                "ez" -> "EZ"
                "jm" -> "JM"
                "t" -> "T"
                "y" -> "Y"
                "l" -> "L"
                "v" -> "V"
                "adv" -> "Adv."
                else -> part.replaceFirstChar { if (it.isLowerCase()) it.titlecase() else it.toString() }
            }
        }
    }

    private fun classifySlug(slug: String): ExerciseDefinition {
        val s = slug.lowercase()
        val equipment = when {
            s.contains("barbell") || s.contains("ez-bar") || s == "bench-press" || s == "incline-bench-press" ||
                s == "decline-bench-press" || s == "close-grip-bench-press" || s == "deadlift" ||
                s == "romanian-deadlift" || s == "sumo-deadlift" || s == "trap-bar-deadlift" ||
                s == "squat" || s == "front-squat" || s == "overhead-squat" || s == "zercher-squat" ||
                s == "overhead-press" || s == "push-press" || s == "pendlay-row" || s == "t-bar-row" ||
                s == "meadows-row" || s == "good-morning" || s == "hip-thrust" || s == "landmine" ||
                s == "rack-pull" || s == "skull-crusher" || s == "preacher-curl" || s == "drag-curl" ||
                s == "jm-press" -> Equipment.BARBELL
            s.contains("dumbbell") || s == "arnold-press" || s == "hammer-curl" ||
                s == "concentration-curl" || s == "goblet-squat" || s == "tate-press" ||
                s == "zottman-curl" || s == "farmer-carry" || s == "incline-hammer-curl" ||
                s == "tricep-kickback" || s == "lateral-raise" || s == "front-raise" ||
                s == "rear-delt-fly" || s == "shrug" -> Equipment.DUMBBELL
            s.contains("kettlebell") -> Equipment.KETTLEBELL
            s.contains("cable") || s.contains("lat-pulldown") || s.contains("pulldown") ||
                s.contains("pushdown") || s.contains("face-pull") || s == "seated-row" -> Equipment.CABLE
            s.contains("machine") || s.contains("smith") || s == "leg-press" || s == "leg-extension" ||
                s == "leg-curl" || s == "lying-leg-curl" || s == "seated-leg-curl" ||
                s == "hack-squat" || s == "belt-squat" || s == "pec-deck" || s == "reverse-pec-deck" ||
                s == "chest-supported-row" || s == "seated-calf-raise" || s == "standing-calf-raise" ||
                s == "captains-chair-knee-raise" || s == "ab-wheel" || s == "back-extension" -> Equipment.MACHINE
            s.contains("band") -> Equipment.BAND
            s.contains("ring") -> Equipment.RINGS
            s == "running" || s == "cycling" || s == "swimming" || s == "rowing" || s == "elliptical" ||
                s == "assault-bike" || s == "skierg" || s == "stair-climber" || s == "jump-rope" ||
                s == "battle-ropes" || s == "hiking" || s == "walking" || s.startsWith("outdoor-") ||
                s == "treadmill-incline-walk" || s == "jumping-jack" || s == "high-knees" ||
                s == "burpee" || s == "half-burpee" -> Equipment.CARDIO
            else -> Equipment.BODYWEIGHT
        }

        val primary = when {
            s.contains("bench") || s.contains("push-up") || s.contains("chest") || s.contains("pec-deck") ||
                s.contains("fly") && !s.contains("reverse") && !s.contains("rear-delt") ||
                s.contains("pullover") || s == "planche-lean" || s.contains("planche") -> MuscleGroup.CHEST
            s.contains("bicep") || s.contains("curl") && !s.contains("leg") && !s.contains("hamstring") && !s.contains("wrist") -> MuscleGroup.BICEPS
            s.contains("tricep") || s.contains("pushdown") || s.contains("skull") || s.contains("dip") && !s.contains("hip") ||
                s.contains("tate") || s == "jm-press" -> MuscleGroup.TRICEPS
            s.contains("wrist") || s == "handgrip" || s == "farmer-carry" -> MuscleGroup.FOREARMS
            s.contains("shoulder") || s.contains("delt") || s.contains("lateral-raise") || s.contains("front-raise") ||
                s.contains("overhead-press") || s.contains("arnold") || s.contains("military-press") ||
                s.contains("upright-row") || s.contains("handstand") || s.contains("pike-push-up") ||
                s.contains("prone-y") || s.contains("prone-t") || s.contains("arm-circles") ||
                s == "battle-ropes" -> MuscleGroup.SHOULDERS
            s.contains("pull-up") || s.contains("chin-up") || s.contains("row") || s.contains("pulldown") ||
                s.contains("lat") || s.contains("shrug") || s.contains("lever") || s.contains("hang") ||
                s.contains("muscle-up") || s.contains("back-extension") || s.contains("superman") ||
                s.contains("reverse-snow-angel") || s.contains("face-pull") || s.contains("pull-apart") ||
                s == "skin-the-cat" -> MuscleGroup.BACK
            s.contains("calf") -> MuscleGroup.CALVES
            s.contains("glute") || s.contains("hip-thrust") || s.contains("clamshell") || s.contains("donkey-kick") ||
                s.contains("fire-hydrant") || s.contains("frog-pump") || s.contains("kickback") && !s.contains("tricep") ||
                s.contains("abduction") || s.contains("adduction") || s == "cable-pull-through" ||
                s == "hip-airplane" -> MuscleGroup.GLUTES
            s.contains("hamstring") || s.contains("romanian") || s.contains("leg-curl") || s.contains("good-morning") ||
                s.contains("deadlift") || s == "rack-pull" || s == "reverse-hyperextension" -> MuscleGroup.HAMSTRINGS
            s.contains("squat") || s.contains("lunge") || s.contains("leg-press") || s.contains("leg-extension") ||
                s.contains("step-up") || s.contains("step-down") || s == "wall-sit" ||
                s == "standing-quad-stretch" -> MuscleGroup.QUADS
            s.contains("crunch") || s.contains("plank") || s.contains("ab-") || s.contains("sit-up") ||
                s.contains("leg-raise") || s.contains("knee-raise") || s.contains("hollow") ||
                s.contains("dragon-flag") || s.contains("l-sit") || s.contains("russian-twist") ||
                s.contains("dead-bug") || s.contains("bird-dog") || s.contains("pallof") ||
                s.contains("woodchop") || s.contains("flutter-kick") || s.contains("heel-tap") ||
                s.contains("v-up") || s.contains("toe-touch") || s.contains("side-bend") ||
                s.contains("human-flag") || s.contains("mountain-climber") ||
                s.contains("knee-tuck") || s.contains("landmine-rotation") -> MuscleGroup.CORE
            equipment == Equipment.CARDIO || s.contains("run") || s.contains("walk") || s.contains("cycl") ||
                s.contains("swim") || s.contains("jump") || s.contains("burpee") || s.contains("crawl") ||
                s.contains("sprawl") || s.contains("skater") || s.contains("fast-feet") ||
                s.contains("inchworm") -> MuscleGroup.CARDIO
            else -> MuscleGroup.CHEST
        }

        val secondary = buildList {
            when (primary) {
                MuscleGroup.CHEST -> { add(MuscleGroup.TRICEPS); add(MuscleGroup.SHOULDERS) }
                MuscleGroup.BACK -> { add(MuscleGroup.BICEPS); add(MuscleGroup.FOREARMS) }
                MuscleGroup.SHOULDERS -> {
                    if (s == "battle-ropes") {
                        add(MuscleGroup.BACK); add(MuscleGroup.CORE)
                    } else {
                        add(MuscleGroup.TRICEPS)
                    }
                }
                MuscleGroup.QUADS -> { add(MuscleGroup.GLUTES); add(MuscleGroup.CORE) }
                MuscleGroup.HAMSTRINGS -> { add(MuscleGroup.GLUTES); add(MuscleGroup.BACK) }
                MuscleGroup.GLUTES -> { add(MuscleGroup.HAMSTRINGS) }
                MuscleGroup.BICEPS -> { add(MuscleGroup.FOREARMS) }
                else -> {}
            }
        }

        val difficulty = when {
            s.contains("planche") || s.contains("lever") || s.contains("muscle-up") ||
                s.contains("handstand-push") || s.contains("human-flag") || s.contains("pistol") ||
                s.contains("dragon-flag") || s.contains("one-arm") -> Difficulty.ADVANCED
            equipment == Equipment.BARBELL || s.contains("bulgarian") || s.contains("rings") ||
                s.contains("dip") || s.contains("pull-up") -> Difficulty.INTERMEDIATE
            else -> Difficulty.BEGINNER
        }

        val steps = when (s) {
            "battle-ropes" -> listOf(
                "Anchor the ropes and take an end in each hand.",
                "Step back until the ropes are almost tight and bend your knees.",
                "Sit into a quarter squat with your chest up.",
                "Slam the ropes up and down alternately to make waves.",
                "Keep your core braced and the waves going for the whole set."
            )
            else -> when (primary) {
                MuscleGroup.CHEST -> listOf(
                    "Set your shoulder blades back and down against the bench or floor.",
                    "Grip comfortably outside shoulder width with wrists stacked over elbows.",
                    "Lower the weight under control for 2-3 seconds toward the mid-chest line.",
                    "Drive evenly through your feet and press back up without flaring elbows excessively."
                )
                MuscleGroup.BACK -> listOf(
                    "Brace your torso and establish a stable grip on the bar, handles, or dumbbells.",
                    "Initiate each rep by depressing and retracting your shoulder blades.",
                    "Pull with your elbows rather than your hands until peak upper-back contraction.",
                    "Pause briefly at the top, then return smoothly to a full lat stretch."
                )
                MuscleGroup.SHOULDERS -> listOf(
                    "Stack your ribcage over your pelvis and brace your abs before lifting.",
                    "Avoid shrugging your upper traps at the start of the movement.",
                    "Move along the scapular plane with smooth, controlled tempo.",
                    "Lower slowly back to the starting position without dropping tension."
                )
                MuscleGroup.BICEPS -> listOf(
                    "Pin your upper arms steadily at your sides without leaning backward.",
                    "Curl upward smoothly by flexing the elbow while keeping wrists neutral.",
                    "Squeeze the biceps firmly at the top for half a second.",
                    "Lower under full control until the arms reach near-full extension."
                )
                MuscleGroup.TRICEPS -> listOf(
                    "Fix your elbows in space and keep upper arms stationary throughout.",
                    "Lower or bend slowly to achieve a deep stretch across the long head.",
                    "Extend cleanly to lockout by contracting the triceps without torso sway.",
                    "Control the return path to keep constant tension on the muscle."
                )
                MuscleGroup.QUADS -> listOf(
                    "Plant your feet firmly shoulder-width apart and brace your midsection.",
                    "Break at the knees and hips together while keeping your chest proud.",
                    "Descend to full comfortable depth with knees tracking over toes.",
                    "Drive upward through the midfoot while maintaining an upright torso."
                )
                MuscleGroup.HAMSTRINGS -> listOf(
                    "Maintain a soft knee bend and lock your spine in a neutral position.",
                    "Push your hips straight backward until you feel a strong hamstring stretch.",
                    "Keep the weight close to your legs throughout the descent.",
                    "Drive hips forward explosively to stand tall without hyperextending."
                )
                MuscleGroup.GLUTES -> listOf(
                    "Align heels directly under knees when seated or planted on the floor.",
                    "Brace ribs down and tuck the pelvis slightly at the top of each rep.",
                    "Pause for 1 full second at peak glute squeeze.",
                    "Lower under control without losing spinal alignment."
                )
                MuscleGroup.CORE -> listOf(
                    "Exhale lightly to pull your ribcage down and engage your deep core.",
                    "Prevent your lower back from arching away from neutral.",
                    "Perform each repetition smoothly without using hip momentum.",
                    "Hold peak contraction briefly before returning with control."
                )
                MuscleGroup.CALVES -> listOf(
                    "Place the balls of your feet securely on the edge of the platform or floor.",
                    "Lower your heels fully and pause 2 seconds to eliminate bounce.",
                    "Press powerfully onto your big toes to reach full plantarflexion.",
                    "Hold the top peak for 1 second before descending slowly."
                )
                MuscleGroup.FOREARMS -> listOf(
                    "Keep your elbows anchored and wrists aligned smoothly.",
                    "Move only at the wrist or grip joints through a complete range of motion.",
                    "Avoid rushing the lowering phase so forearm flexors/extensors stay loaded."
                )
                MuscleGroup.CARDIO -> listOf(
                    "Establish an upright posture with relaxed shoulders before picking up pace.",
                    "Find a sustainable cadence and coordinate steady nasal/mouth breathing.",
                    "Stay light on your feet or smooth through the stroke for the entire interval."
                )
            }
        }

        return ExerciseDefinition(
            slug = slug,
            name = slugToTitle(slug),
            primaryMuscle = primary,
            secondaryMuscles = secondary,
            equipment = equipment,
            difficulty = difficulty,
            instructions = steps.joinToString(" "),
            steps = steps
        )
    }

    val foodTemplates: List<FoodTemplate> = listOf(
        FoodTemplate("chicken_breast", "Chicken Breast (cooked)", "150g", 248, 46.5f, 0f, 5.4f, "Protein"),
        FoodTemplate("eggs_whole", "Whole Eggs (2 large)", "2 eggs", 143, 12.6f, 0.8f, 9.5f, "Protein"),
        FoodTemplate("greek_yogurt", "Greek Yogurt 0%", "200g", 118, 20.0f, 7.2f, 0.4f, "Protein"),
        FoodTemplate("whey_scoop", "Whey Protein Shake", "1 scoop (30g)", 120, 24.0f, 2.5f, 1.5f, "Protein"),
        FoodTemplate("salmon", "Atlantic Salmon", "150g", 312, 30.0f, 0f, 20.0f, "Protein"),
        FoodTemplate("lean_beef", "Lean Ground Beef 93/7", "150g", 230, 32.0f, 0f, 10.5f, "Protein"),
        FoodTemplate("tuna_can", "Tuna in Water", "1 can (140g)", 150, 33.0f, 0f, 1.2f, "Protein"),
        FoodTemplate("cottage_cheese", "Low-Fat Cottage Cheese", "200g", 164, 24.0f, 6.8f, 4.4f, "Protein"),
        FoodTemplate("tofu_firm", "Firm Tofu", "150g", 144, 15.6f, 3.0f, 8.0f, "Protein"),
        FoodTemplate("white_rice", "Cooked White Rice", "200g", 260, 5.4f, 56.0f, 0.6f, "Carbs"),
        FoodTemplate("oats", "Rolled Oats", "60g dry", 230, 8.0f, 40.0f, 4.2f, "Carbs"),
        FoodTemplate("sweet_potato", "Baked Sweet Potato", "200g", 180, 4.0f, 41.4f, 0.3f, "Carbs"),
        FoodTemplate("banana", "Banana (medium)", "120g", 105, 1.3f, 27.0f, 0.4f, "Carbs"),
        FoodTemplate("sourdough", "Sourdough Bread", "2 slices", 220, 8.0f, 42.0f, 1.5f, "Carbs"),
        FoodTemplate("pasta_cooked", "Whole Wheat Pasta (cooked)", "200g", 248, 10.6f, 52.0f, 1.1f, "Carbs"),
        FoodTemplate("blueberries", "Blueberries", "150g", 85, 1.1f, 21.0f, 0.5f, "Carbs"),
        FoodTemplate("avocado", "Avocado", "1/2 medium", 120, 1.5f, 6.0f, 11.0f, "Fats"),
        FoodTemplate("peanut_butter", "Natural Peanut Butter", "32g (2 tbsp)", 190, 7.0f, 7.0f, 16.0f, "Fats"),
        FoodTemplate("almonds", "Roasted Almonds", "30g", 174, 6.3f, 6.0f, 15.0f, "Fats"),
        FoodTemplate("olive_oil", "Extra Virgin Olive Oil", "1 tbsp (14g)", 120, 0f, 0f, 14.0f, "Fats"),
        FoodTemplate("broccoli", "Steamed Broccoli", "150g", 52, 4.2f, 10.0f, 0.5f, "Greens"),
        FoodTemplate("mixed_salad", "Mixed Greens Bowl", "150g", 35, 2.5f, 6.0f, 0.4f, "Greens"),
        FoodTemplate("protein_bar", "Protein Bar", "1 bar (60g)", 210, 20.0f, 22.0f, 7.0f, "Snacks"),
        FoodTemplate("milk_whole", "Whole Milk", "250ml", 150, 8.0f, 12.0f, 8.0f, "Dairy")
    )
}
