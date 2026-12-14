package com.gymmane.app.domain.nutrition

import com.gymmane.app.domain.science.*
import kotlin.math.abs

enum class DietaryProtocolId(
    val titleEn: String,
    val titleFa: String,
    val isSelectableProtocol: Boolean = true
) {
    MEDITERRANEAN("Mediterranean Diet", "رژیم مدیترانه‌ای", true),
    BALANCED_PERFORMANCE("Balanced Athletic", "تغذیه متعادل ورزشی", true),
    INTERMITTENT_FASTING("Intermittent Fasting (16:8)", "روزه‌داری متناوب (۱۶:۸)", true),
    CARB_CYCLING("Carb Cycling", "چرخه کربوهیدرات (کارب سایکلینگ)", true),
    ATKINS("Atkins (Phased Low-Carb)", "اتکینز (کم‌کربوهیدرات مرحله‌ای)", true),
    KETOGENIC("Ketogenic Diet", "رژیم کتوژنیک", true),
    YO_YO_DIETING("Yo-Yo Dieting (Weight Cycling Risk)", "رژیم یویویی (خطر نوسان وزن)", false)
}

enum class EligibilityStatus(val labelEn: String, val labelFa: String) {
    RECOMMENDED("Recommended Fit", "پیشنهاد مناسب"),
    ELIGIBLE_WITH_CAUTION("Eligible with Monitoring", "مجاز با پایش"),
    CONTRAINDICATED("Contraindicated / Blocked", "ممنوع / دارای منع مصرف"),
    EDUCATIONAL_WARNING("Not Recommended (Risk Advisory)", "توصیه نمی‌شود (هشدار علمی)")
}

data class DietaryProtocolSpec(
    val id: DietaryProtocolId,
    val objectiveEn: String,
    val objectiveFa: String,
    val targetPopulationEn: String,
    val targetPopulationFa: String,
    val calorieRuleEn: String,
    val calorieRuleFa: String,
    val macroRuleEn: String,
    val macroRuleFa: String,
    val mealTimingEn: String,
    val mealTimingFa: String,
    val expectedOutcomesEn: String,
    val expectedOutcomesFa: String,
    val monitoringCriteriaEn: String,
    val monitoringCriteriaFa: String,
    val contraindicationsEn: List<String>,
    val contraindicationsFa: List<String>,
    val proteinPerKg: Double?,
    val carbRatio: Double?,
    val fatRatio: Double?,
    val maxCarbGrams: Int?,
    val mealSlots: List<String>
)

data class ProtocolEvaluation(
    val spec: DietaryProtocolSpec,
    val status: EligibilityStatus,
    val fitScore: Int, // 0..100
    val reasonsEn: List<String>,
    val reasonsFa: List<String>,
    val macroPreview: MacroTargets
)

object DietaryProtocolEngine {

    val allProtocols: List<DietaryProtocolSpec> = listOf(
        DietaryProtocolSpec(
            id = DietaryProtocolId.MEDITERRANEAN,
            objectiveEn = "Long-term cardiometabolic health, sustainable body composition, and anti-inflammatory micronutrient density.",
            objectiveFa = "ارتقای سلامت قلبی‌متابولیک، ترکیب بدنی پایدار و تامین بالای ریزمغذی‌های ضدالتهاب در بلندمدت.",
            targetPopulationEn = "General adults, fat-loss, maintenance, and longevity-focused athletes.",
            targetPopulationFa = "عموم بزرگسالان، کاهش چربی پایدار، تثبیت وزن و ورزشکاران علاقه‌مند به سلامت بلندمدت.",
            calorieRuleEn = "Individualized deficit (-0.25 to -0.75% BW/wk) or maintenance TDEE; protects micronutrient adequacy.",
            calorieRuleFa = "کسری یا نگهداری متناسب با ویژگی‌های فردی؛ تضمین‌کننده دریافت کافی ریزمغذی‌ها.",
            macroRuleEn = "Protein 1.5-2.0 g/kg; Carbs 45-50% (whole grains/legumes); Fat 28-35% predominantly MUFA/PUFA (olive oil, nuts, fish); Sat fat <9%.",
            macroRuleFa = "پروتئین ۱.۵ تا ۲ گرم/کیلوگرم؛ کربوهیدرات ۴۵ تا ۵۰٪ از منابع کامل؛ چربی ۲۸ تا ۳۵٪ عمدتاً غیرکشباع (زیتون، ماهی، مغزها)؛ اشباع <۹٪.",
            mealTimingEn = "3 main meals + 1 optional snack aligned with satiety and daytime activity.",
            mealTimingFa = "۳ وعده اصلی + ۱ میان‌وعده اختیاری متناسب با سیری و فعالیت روزانه.",
            expectedOutcomesEn = "Strongest RCT evidence (PREDIMED) for CVD reduction, lipid improvement, and multi-year adherence.",
            expectedOutcomesFa = "قوی‌ترین شواهد بالینی برای کاهش ریسک قلبی-عروقی، بهبود چربی خون و پایبندی بلندمدت.",
            monitoringCriteriaEn = "Track 14-day weight EMA, fiber >=14g/1000kcal, and weekly fish/legume variety.",
            monitoringCriteriaFa = "پایش میانگین وزن ۱۴ روزه، دریافت فیبر کافی و تنوع سبزیجات، حبوبات و ماهی.",
            contraindicationsEn = listOf("Rarely contraindicated; soften/cook raw vegetables during acute IBD/GI flares."),
            contraindicationsFa = listOf("به‌ندرت منع دارد؛ در التهاب حاد گوارشی فیبر خام را کاهش داده و پخته مصرف کنید."),
            proteinPerKg = 1.7,
            carbRatio = 0.45,
            fatRatio = 0.30,
            maxCarbGrams = null,
            mealSlots = listOf("Breakfast", "Lunch", "Dinner", "Snack")
        ),
        DietaryProtocolSpec(
            id = DietaryProtocolId.BALANCED_PERFORMANCE,
            objectiveEn = "Maximize strength, hypertrophy, and athletic training recovery with periodized peri-workout fueling.",
            objectiveFa = "بیشینه‌سازی قدرت، عضله‌سازی و ریکاوری تمرینی با توزیع بهینه کربوهیدرات و پروتئین پیرامون تمرین.",
            targetPopulationEn = "Resistance trainees, hybrid athletes, and active individuals prioritizing performance.",
            targetPopulationFa = "ورزشکاران قدرتی، بدنسازان و افراد پرتحرک با اولویت عملکرد ورزشی.",
            calorieRuleEn = "TDEE + modest surplus (+5-12%) for hypertrophy or controlled deficit (-0.4 to -0.6% BW/wk) for cutting.",
            calorieRuleFa = "مازاد ملایم (+۵ تا ۱۲٪) برای عضله‌سازی یا کسری کنترل‌شده برای حفظ عضله هنگام کاهش چربی.",
            macroRuleEn = "Protein 1.8-2.2 g/kg (ISSN); Fat 22-30%; Remaining calories to carbohydrates (45-55%).",
            macroRuleFa = "پروتئین ۱.۸ تا ۲.۲ گرم/کیلوگرم (استاندارد ISSN)؛ چربی ۲۲ تا ۳۰٪؛ مابقی از کربوهیدرات.",
            mealTimingEn = "3-4 protein-rich feedings spaced 3-5 hours apart (0.4 g/kg/meal), prioritizing carbs pre/post-workout.",
            mealTimingFa = "۳ تا ۴ وعده حاوی پروتئین با فاصله ۳ تا ۵ ساعت، با تمرکز کربوهیدرات قبل و بعد از تمرین.",
            expectedOutcomesEn = "Supports high training volume, glycogen replenishment, and maximal lean-mass retention.",
            expectedOutcomesFa = "پشتیبانی از حجم تمرینی بالا، پر شدن ذخایر گلیکوژن و حداکثر حفظ توده عضلانی.",
            monitoringCriteriaEn = "Monitor training performance, RPE drift, sleep, and 14-day weight slope.",
            monitoringCriteriaFa = "پایش عملکرد تمرینی، تغییرات RPE، کیفیت خواب و شیب وزن ۱۴ روزه.",
            contraindicationsEn = listOf("Check medical clearance if severe renal disease limits high protein without nephrologist approval."),
            contraindicationsFa = listOf("در بیماری کلیوی پیشرفته، سطح پروتئین باید با نظر پزشک متخصص تنظیم شود."),
            proteinPerKg = 2.0,
            carbRatio = 0.48,
            fatRatio = 0.25,
            maxCarbGrams = null,
            mealSlots = listOf("Breakfast", "Lunch", "Dinner", "Snack")
        ),
        DietaryProtocolSpec(
            id = DietaryProtocolId.INTERMITTENT_FASTING,
            objectiveEn = "Structured time-restricted eating (16:8 or 14:10) as an adherence tool for energy control.",
            objectiveFa = "محدودسازی پنجره زمانی غذا خوردن (۱۶:۸ یا ۱۴:۱۰) به‌عنوان ابزار کنترل کالری و پایبندی.",
            targetPopulationEn = "Healthy adults preferring fewer, larger meals and spontaneous appetite control.",
            targetPopulationFa = "بزرگسالان سالمی که وعده‌های کمتر و حجیم‌تر را ترجیح می‌دهند.",
            calorieRuleEn = "Produces weight loss equivalent to calorie-matched continuous restriction (no independent magic deficit).",
            calorieRuleFa = "کاهش وزن آن هم‌ارز با رژیم‌های هم‌کالری مداوم است و برتری جادویی مستقل از کالری ندارد.",
            macroRuleEn = "Protein 1.8-2.2 g/kg split over 2-3 meals inside the eating window; adequate hydration & electrolytes.",
            macroRuleFa = "پروتئین ۱.۸ تا ۲.۲ گرم/کیلوگرم تقسیم‌شده در ۲ تا ۳ وعده داخل پنجره غذا؛ آبرسانی کافی در ساعات ناشتایی.",
            mealTimingEn = "8-hour eating window (e.g., 12:00-20:00) with Lunch, Snack, and Dinner.",
            mealTimingFa = "پنجره ۸ ساعته تغذیه (مثلاً ۱۲ تا ۲۰) شامل ناهار، میان‌وعده و شام.",
            expectedOutcomesEn = "2-5% fat loss over 8-12 weeks when calorie deficit is maintained; watch protein distribution.",
            expectedOutcomesFa = "کاهش وزن ۲ تا ۵٪ طی ۸ تا ۱۲ هفته در صورت حفظ کسری کالری؛ نیاز به دقت در توزیع پروتئین.",
            monitoringCriteriaEn = "Reassess if fasting triggers binge rebound, dizziness, or workout performance drop.",
            monitoringCriteriaFa = "در صورت پرخوری جبرانی، سرگیجه یا افت عملکرد تمرینی، به وعده‌های منظم برگردید.",
            contraindicationsEn = listOf(
                "History of eating disorders (restriction-binge trigger).",
                "Pregnancy or breastfeeding.",
                "Diabetes on insulin or sulfonylureas (hypoglycemia risk).",
                "Underweight (BMI < 18.5) or under 18 years old."
            ),
            contraindicationsFa = listOf(
                "سابقه اختلالات خوردن (محرک چرخه محدودیت-پرخوری).",
                "دوران بارداری یا شیردهی.",
                "دیابت تحت درمان با انسولین یا سولفونیل‌اوره (خطر افت قند خون).",
                "کمبود وزن (BMI کمتر از ۱۸.۵) یا سن زیر ۱۸ سال."
            ),
            proteinPerKg = 1.9,
            carbRatio = 0.42,
            fatRatio = 0.30,
            maxCarbGrams = null,
            mealSlots = listOf("Lunch", "Snack", "Dinner")
        ),
        DietaryProtocolSpec(
            id = DietaryProtocolId.CARB_CYCLING,
            objectiveEn = "Align carbohydrate availability to high-output training days while reducing carbs on rest days.",
            objectiveFa = "تطبیق دریافت کربوهیدرات با روزهای تمرین سنگین و کاهش آن در روزهای استراحت.",
            targetPopulationEn = "Intermediate/advanced athletes managing body composition without sacrificing heavy-day output.",
            targetPopulationFa = "ورزشکاران سطح متوسط و پیشرفته برای مدیریت ترکیب بدنی هم‌زمان با حفظ کیفیت تمرینات سنگین.",
            calorieRuleEn = "Weekly energy average equals individualized target; high-carb days +10-15%, low-carb days -10-15%.",
            calorieRuleFa = "میانگین کالری هفتگی ثابت می‌ماند؛ روزهای پرفشار +۱۰ تا ۱۵٪ و روزهای استراحت -۱۰ تا ۱۵٪.",
            macroRuleEn = "Protein constant at 1.9-2.2 g/kg; Carbs alternate 1.5 g/kg (low) vs 3.5-4.5 g/kg (high); Fat adjusts inversely.",
            macroRuleFa = "پروتئین ثابت ۱.۹ تا ۲.۲ گرم/کیلوگرم؛ کربوهیدرات متغیر بین روزهای کم و پر؛ چربی به‌صورت معکوس تنظیم می‌شود.",
            mealTimingEn = "Concentrate high-carb meals 2 hours before and after intense resistance/cardio sessions.",
            mealTimingFa = "تمرکز وعده‌های پرکربوهیدرات در ۲ ساعت قبل و بعد از جلسات تمرین پرفشار.",
            expectedOutcomesEn = "Physiological fat loss matches calorie-equated diets; supports glycogen on heavy leg/pull sessions.",
            expectedOutcomesFa = "کاهش چربی مشابه رژیم‌های هم‌کالری است اما کارایی تمرینات سنگین را بهتر حفظ می‌کند.",
            monitoringCriteriaEn = "Requires consistent logging; switch to simpler protocol if adherence fatigue occurs.",
            monitoringCriteriaFa = "نیازمند ثبت دقیق است؛ در صورت خستگی ذهنی از رژیم، به الگوی متعادل ساده‌تر تغییر دهید.",
            contraindicationsEn = listOf(
                "Eating disorder history or tracking obsession.",
                "Beginners who have not yet mastered baseline calorie/protein consistency."
            ),
            contraindicationsFa = listOf(
                "سابقه اختلال خوردن یا وسواس شمارش کالری.",
                "افراد مبتدی که هنوز به ثبات پایه در کالری و پروتئین نرسیده‌اند."
            ),
            proteinPerKg = 2.0,
            carbRatio = 0.45,
            fatRatio = 0.25,
            maxCarbGrams = null,
            mealSlots = listOf("Breakfast", "Lunch", "Dinner", "Snack")
        ),
        DietaryProtocolSpec(
            id = DietaryProtocolId.ATKINS,
            objectiveEn = "Phased carbohydrate reduction starting very low (20-25g net) and progressively reintroducing fiber-rich carbs.",
            objectiveFa = "کاهش مرحله‌ای کربوهیدرات با شروع بسیار کم و بازگرداندن تدریجی کربوهیدرات‌های پرفیبر.",
            targetPopulationEn = "Adults seeking appetite suppression via lower glycemic load with planned long-term carb re-titration.",
            targetPopulationFa = "بزرگسالانی که به دنبال کنترل اشتها با بار گلیسمی پایین و افزایش تدریجی کربوهیدرات هستند.",
            calorieRuleEn = "Maintains individualized safe calorie range; avoids uncontrolled saturated fat overload.",
            calorieRuleFa = "در محدوده کالری ایمن فردی باقی می‌ماند و از مصرف بی‌رویه چربی اشباع پرهیز می‌کند.",
            macroRuleEn = "Phase 1-2: Carbs 30-50g; Protein 1.8 g/kg; Fat predominantly unsaturated + leafy greens for fiber/potassium.",
            macroRuleFa = "مراحل اولیه: کربوهیدرات ۳۰ تا ۵۰ گرم؛ پروتئین ۱.۸ گرم/کیلوگرم؛ اولویت با چربی غیراشباع و سبزیجات برگی.",
            mealTimingEn = "3 structured meals rich in protein, non-starchy vegetables, and olive/nut fats.",
            mealTimingFa = "۳ وعده منظم سرشار از پروتئین، سبزیجات غیرنشاسته‌ای و چربی‌های سالم.",
            expectedOutcomesEn = "Rapid early glycogen-water loss followed by fat loss proportional to calorie deficit.",
            expectedOutcomesFa = "کاهش وزن اولیه سریع (عمدتاً آب و گلیکوژن) و سپس کاهش چربی متناسب با کسری کالری.",
            monitoringCriteriaEn = "Monitor LDL-C, fiber (>=22g target via low-carb veggies), sodium/magnesium/potassium.",
            monitoringCriteriaFa = "پایش کلسترول LDL، فیبر روزانه و الکترولیت‌ها (سدیم، پتاسیم، منیزیم).",
            contraindicationsEn = listOf(
                "SGLT-2 inhibitor diabetes medication (ketoacidosis risk).",
                "Pregnancy/lactation, pancreatitis, or advanced renal/hepatic impairment.",
                "High-intensity anaerobic/endurance athletes needing high glycogen."
            ),
            contraindicationsFa = listOf(
                "مصرف داروهای دیابت SGLT-2 (خطر کتواسیدوز).",
                "بارداری/شیردهی، سابقه پانکراتیت یا نارسایی کلیوی/کبدی.",
                "ورزشکاران رشته‌های پرفشار بی‌هوازی نیازمند گلیکوژن بالا."
            ),
            proteinPerKg = 1.8,
            carbRatio = null,
            fatRatio = null,
            maxCarbGrams = 50,
            mealSlots = listOf("Breakfast", "Lunch", "Dinner")
        ),
        DietaryProtocolSpec(
            id = DietaryProtocolId.KETOGENIC,
            objectiveEn = "Nutritional ketosis (<30-40g net carbs) for specific metabolic, hepatic-fat, or appetite-control preferences.",
            objectiveFa = "کتوز تغذیه‌ای (کمتر از ۳۰ تا ۴۰ گرم کربوهیدرات) برای اهداف متابولیک خاص یا کنترل شدید اشتها.",
            targetPopulationEn = "Screened adults without medical contraindications who strongly prefer high-fat, very-low-carb foods.",
            targetPopulationFa = "بزرگسالان بدون منع پزشکی که رژیم پرچرب و بسیار کم‌کربوهیدرات را ترجیح می‌دهند.",
            calorieRuleEn = "Individualized target calories; metabolic advantage does not bypass energy balance.",
            calorieRuleFa = "مبتنی بر کالری هدف فردی؛ کتوز جایگزین قانون تعادل انرژی نیست.",
            macroRuleEn = "Carbs <= 35g; Protein 1.6-1.9 g/kg (to prevent gluconeogenesis displacement while protecting muscle); Remainder fat (~65-75%).",
            macroRuleFa = "کربوهیدرات <=۳۵ گرم؛ پروتئین ۱.۶ تا ۱.۹ گرم/کیلوگرم؛ مابقی انرژی از چربی‌های سالم (~۶۵ تا ۷۵٪).",
            mealTimingEn = "3 meals with strict electrolyte (Na/K/Mg) and low-carb vegetable micronutrient support.",
            mealTimingFa = "۳ وعده غذایی همراه با تامین دقیق الکترولیت‌ها و ریزمغذی‌های سبزیجات کم‌کربوهیدرات.",
            expectedOutcomesEn = "Notable intrahepatic fat & HbA1c improvements in clinical trials; high long-term dropout if overly rigid.",
            expectedOutcomesFa = "کاهش چشمگیر چربی کبد و بهبود قند خون در مطالعات بالینی؛ پایبندی بلندمدت نیازمند تنوع غذایی بالاست.",
            monitoringCriteriaEn = "Monitor electrolytes, fiber intake, bowel regularity, lipid profile (LDL/ApoB), and training power.",
            monitoringCriteriaFa = "پایش منظم الکترولیت‌ها، فیبر، چربی خون (LDL) و توان تمرینی.",
            contraindicationsEn = listOf(
                "CRITICAL: Concurrent SGLT-2 inhibitors (risk of euglycemic DKA).",
                "Pregnancy, breastfeeding, or under 18 without clinical epilepsy protocol.",
                "History of pancreatitis, advanced renal/hepatic disease, or eating disorders."
            ),
            contraindicationsFa = listOf(
                "هشدار حیاتی: هم‌زمانی با داروهای SGLT-2 دیابت (خطر کتواسیدوز دیابتی).",
                "بارداری، شیردهی یا سن زیر ۱۸ سال.",
                "سابقه پانکراتیت، بیماری پیشرفته کبد/کلیه یا اختلال خوردن."
            ),
            proteinPerKg = 1.7,
            carbRatio = null,
            fatRatio = null,
            maxCarbGrams = 35,
            mealSlots = listOf("Breakfast", "Lunch", "Dinner")
        ),
        DietaryProtocolSpec(
            id = DietaryProtocolId.YO_YO_DIETING,
            objectiveEn = "EDUCATIONAL RISK ADVISORY: Repeated cycles of aggressive crash dieting followed by rapid weight regain.",
            objectiveFa = "هشدار علمی (غیرقابل انتخاب): چرخه‌های مکرر رژیم‌های سخت‌گیرانه و بازگشت سریع وزن.",
            targetPopulationEn = "NOT RECOMMENDED FOR ANY USER. Shown transparently to explain risks and transition users to sustainable habits.",
            targetPopulationFa = "برای هیچ کاربری توصیه نمی‌شود. صرفاً برای آگاه‌سازی علمی و هدایت به رژیم پایدار نمایش داده می‌شود.",
            calorieRuleEn = "Crash deficits (>35% below TDEE) trigger hunger hormone surges, fatigue, and adherence collapse.",
            calorieRuleFa = "کسری‌های افراطی (>۳۵٪ زیر TDEE) باعث تشدید گرسنگی، افت انرژی و شکست پایبندی می‌شود.",
            macroRuleEn = "Unbalanced crash diets often under-deliver protein (<1.0 g/kg) and essential micronutrients.",
            macroRuleFa = "رژیم‌های شوک اغلب دچار کمبود شدید پروتئین و ریزمغذی‌های ضروری هستند.",
            mealTimingEn = "Erratic fasting-binge swings destabilize hunger cues.",
            mealTimingFa = "نوسانات شدید گرسنگی و پرخوری، سیگنال‌های طبیعی سیری را مختل می‌کند.",
            expectedOutcomesEn = "Lancet Diabetes & Endocrinology evidence: weight cycling does NOT permanently 'break' metabolism, so regaining shouldn't discourage a healthy restart—but sustainable, modest rates (Mediterranean / Balanced) outperform crash cycles.",
            expectedOutcomesFa = "شواهد علمی جدید نشان می‌دهد رژیم یویویی متابولیسم را برای همیشه خراب نمی‌کند و نباید باعث ناامیدی شود؛ اما جایگزینی چرخه‌های افراطی با کاهش وزن تدریجی و پایدار (مدیترانه‌ای/متعادل) بهترین نتیجه را دارد.",
            monitoringCriteriaEn = "Auto-flagged if weight history shows >=3 rapid swings >3% within 90 days -> triggers 2-week maintenance diet break.",
            monitoringCriteriaFa = "در صورت مشاهده نوسان‌های سریع وزن، سامانه به‌طور خودکار دوره تثبیت ۲ هفته‌ای پیشنهاد می‌دهد.",
            contraindicationsEn = listOf("Never prescribed as a strategy. Avoid extreme deficits and unsupervised crash diets."),
            contraindicationsFa = listOf("هرگز تجویز نمی‌شود. از رژیم‌های شوک و کسری‌های افراطی پرهیز کنید."),
            proteinPerKg = null,
            carbRatio = null,
            fatRatio = null,
            maxCarbGrams = null,
            mealSlots = emptyList()
        )
    )

    fun evaluateAll(
        profile: AthleteProfileInput,
        targetDailyKcal: Int,
        weightHistory: List<WeightTrendPoint> = emptyList()
    ): List<ProtocolEvaluation> {
        val p = profile.validated()
        val bmi = p.weightKg / ((p.heightCm / 100.0) * (p.heightCm / 100.0))
        val weightCyclingDetected = detectWeightCycling(weightHistory)

        return allProtocols.map { spec ->
            if (!spec.id.isSelectableProtocol) {
                val reasonsEn = mutableListOf(
                    "Yo-yo dieting is an educational risk marker, not a valid nutrition protocol."
                )
                val reasonsFa = mutableListOf(
                    "رژیم یویویی یک الگوی پرخطر است و به‌عنوان برنامه غذایی انتخاب نمی‌شود."
                )
                if (weightCyclingDetected) {
                    reasonsEn.add("Recent weight history shows rapid up/down swings. A 2-week maintenance stabilization phase is recommended.")
                    reasonsFa.add("در تاریخچه وزن شما نوسان سریع مشاهده شد؛ توصیه می‌شود ابتدا ۲ هفته در کالری تثبیت بمانید.")
                }
                return@map ProtocolEvaluation(
                    spec = spec,
                    status = EligibilityStatus.EDUCATIONAL_WARNING,
                    fitScore = 0,
                    reasonsEn = reasonsEn,
                    reasonsFa = reasonsFa,
                    macroPreview = NutritionScienceEngine.calculateMacroTargets(p, targetDailyKcal)
                )
            }

            val reasonsEn = mutableListOf<String>()
            val reasonsFa = mutableListOf<String>()
            var blocked = false
            var caution = false
            var score = 72

            when (spec.id) {
                DietaryProtocolId.MEDITERRANEAN -> {
                    score = 94
                    reasonsEn.add("Highest long-term cardiometabolic evidence and micronutrient diversity.")
                    reasonsFa.add("بالاترین پشتوانه علمی برای سلامت قلبی، تنوع ریزمغذی و پایداری بلندمدت.")
                    if (weightCyclingDetected) {
                        score = 98
                        reasonsEn.add("Ideal transition away from rapid weight-cycling swings.")
                        reasonsFa.add("بهترین گزینه برای خروج از چرخه نوسان وزن.")
                    }
                }
                DietaryProtocolId.BALANCED_PERFORMANCE -> {
                    score = if (p.goal in listOf(FitnessGoal.MUSCLE_GAIN, FitnessGoal.STRENGTH, FitnessGoal.RECOMPOSITION, FitnessGoal.ENDURANCE)) 95 else 84
                    reasonsEn.add("Optimal glycogen and protein support for ${p.goal.labelEn.lowercase()}.")
                    reasonsFa.add("بهترین پشتیبانی از گلیکوژن و پروتئین برای هدف ${p.goal.labelFa}.")
                    if (p.medicalFlags.contains(MedicalFlag.RENAL_OR_HEPATIC_DISEASE)) {
                        caution = true
                        score -= 20
                        reasonsEn.add("Verify protein target (2.0 g/kg) with physician due to renal/hepatic history.")
                        reasonsFa.add("به دلیل سابقه بیماری کلیوی/کبدی، سطح پروتئین با پزشک هماهنگ شود.")
                    }
                }
                DietaryProtocolId.INTERMITTENT_FASTING -> {
                    if (p.medicalFlags.contains(MedicalFlag.EATING_DISORDER_HISTORY) ||
                        p.medicalFlags.contains(MedicalFlag.PREGNANCY_OR_LACTATION) ||
                        p.medicalFlags.contains(MedicalFlag.DIABETES_INSULIN_OR_SGLT2) ||
                        p.medicalFlags.contains(MedicalFlag.UNDER_18) ||
                        bmi < 18.5
                    ) {
                        blocked = true
                        score = 10
                        reasonsEn.add("Blocked due to medical/safety screening (ED history, pregnancy, insulin/SGLT-2, age <18, or BMI <18.5).")
                        reasonsFa.add("به دلیل محدودیت ایمنی (سابقه اختلال خوردن، بارداری، داروهای دیابت، سن زیر ۱۸ یا کمبود وزن) غیرفعال شد.")
                    } else if (p.goal == FitnessGoal.MUSCLE_GAIN) {
                        caution = true
                        score = 62
                        reasonsEn.add("Shorter eating window makes hitting high protein/calorie surplus harder for muscle gain.")
                        reasonsFa.add("پنجره تغذیه محدود ممکن است تامین کالری مازاد و توزیع پروتئین برای عضله‌سازی را دشوار کند.")
                    } else {
                        score = 80
                        reasonsEn.add("Suitable behavioral option if 2-3 meals fit your schedule without binge rebound.")
                        reasonsFa.add("گزینه رفتاری مناسب در صورت هماهنگی با برنامه روزانه و تامین پروتئین کافی.")
                    }
                }
                DietaryProtocolId.CARB_CYCLING -> {
                    if (p.medicalFlags.contains(MedicalFlag.EATING_DISORDER_HISTORY)) {
                        blocked = true
                        score = 15
                        reasonsEn.add("Blocked to avoid macro-tracking fixation with eating-disorder history.")
                        reasonsFa.add("به دلیل سابقه اختلال خوردن و ریسک وسواس تغذیه‌ای مسدود شد.")
                    } else if (p.experience == TrainingExperience.NOVICE) {
                        caution = true
                        score = 55
                        reasonsEn.add("Unnecessary complexity for novices; build consistent baseline intake first.")
                        reasonsFa.add("برای سطح مبتدی پیچیدگی غیرضروری دارد؛ ابتدا ثبات پایه بسازید.")
                    } else {
                        score = 83
                        reasonsEn.add("Fits ${p.experience.labelEn} trainees aligning carbs with heavy training days.")
                        reasonsFa.add("مناسب ورزشکاران متوسط/پیشرفته برای تطبیق کربوهیدرات با روزهای پرفشار.")
                    }
                }
                DietaryProtocolId.ATKINS, DietaryProtocolId.KETOGENIC -> {
                    if (p.medicalFlags.contains(MedicalFlag.DIABETES_INSULIN_OR_SGLT2) ||
                        p.medicalFlags.contains(MedicalFlag.PREGNANCY_OR_LACTATION) ||
                        p.medicalFlags.contains(MedicalFlag.RENAL_OR_HEPATIC_DISEASE) ||
                        p.medicalFlags.contains(MedicalFlag.EATING_DISORDER_HISTORY) ||
                        p.medicalFlags.contains(MedicalFlag.UNDER_18)
                    ) {
                        blocked = true
                        score = 5
                        reasonsEn.add("Contraindicated due to SGLT-2/insulin ketoacidosis risk, pregnancy, renal/hepatic history, or ED risk.")
                        reasonsFa.add("به دلیل ریسک کتواسیدوز (SGLT-2/انسولین)، بارداری، سابقه کلیوی/کبدی یا اختلال خوردن ممنوع است.")
                    } else if (p.goal == FitnessGoal.ENDURANCE || p.goal == FitnessGoal.MUSCLE_GAIN) {
                        caution = true
                        score = 48
                        reasonsEn.add("Very low carbohydrates can impair high-intensity glycolytic performance and hypertrophy output.")
                        reasonsFa.add("محدودیت شدید کربوهیدرات می‌تواند توان تمرینات پرفشار و رشد عضلانی را کاهش دهد.")
                    } else {
                        caution = true
                        score = 68
                        reasonsEn.add("Eligible short-term option; monitor fiber, potassium/magnesium, and blood lipids.")
                        reasonsFa.add("در کوتاه‌مدت مجاز است؛ پایش فیبر، الکترولیت‌ها و پروفایل چربی خون توصیه می‌شود.")
                    }
                }
                DietaryProtocolId.YO_YO_DIETING -> Unit
            }

            val status = when {
                blocked -> EligibilityStatus.CONTRAINDICATED
                caution -> EligibilityStatus.ELIGIBLE_WITH_CAUTION
                score >= 82 -> EligibilityStatus.RECOMMENDED
                else -> EligibilityStatus.ELIGIBLE_WITH_CAUTION
            }

            val previewMacros = NutritionScienceEngine.calculateMacroTargets(
                profile = p,
                targetKcal = targetDailyKcal,
                protocolProteinPerKg = spec.proteinPerKg,
                protocolCarbRatio = spec.carbRatio,
                protocolFatRatio = spec.fatRatio,
                protocolMaxCarbG = spec.maxCarbGrams
            )

            ProtocolEvaluation(
                spec = spec,
                status = status,
                fitScore = score.coerceIn(0, 100),
                reasonsEn = reasonsEn,
                reasonsFa = reasonsFa,
                macroPreview = previewMacros
            )
        }.sortedByDescending { if (it.spec.id.isSelectableProtocol) it.fitScore else -1 }
    }

    /**
     * Detects >= 2 directional reversals of >= 2.5% body weight within 90 days.
     */
    fun detectWeightCycling(history: List<WeightTrendPoint>): Boolean {
        if (history.size < 4) return false
        val cutoff = history.maxOf { it.timestampMs } - (90L * 24 * 60 * 60 * 1000)
        val pts = history.filter { it.timestampMs >= cutoff }.sortedBy { it.timestampMs }
        if (pts.size < 4) return false

        var reversals = 0
        var lastDir = 0
        var anchor = pts.first().weightKg
        for (i in 1 until pts.size) {
            val deltaPct = (pts[i].weightKg - anchor) / anchor * 100.0
            if (abs(deltaPct) >= 2.5) {
                val dir = if (deltaPct > 0) 1 else -1
                if (lastDir != 0 && dir != lastDir) reversals++
                lastDir = dir
                anchor = pts[i].weightKg
            }
        }
        return reversals >= 2
    }
}
