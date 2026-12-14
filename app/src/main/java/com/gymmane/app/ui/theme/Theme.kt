package com.gymmane.app.ui.theme

import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Shapes
import androidx.compose.material3.Typography
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.Font
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.gymmane.app.R

// GymMane Official Screenshot Palette
val PeachAccent = Color(0xFFD9A184)
val PeachDeep = Color(0xFF9E4E27)
val SageFresh = Color(0xFF8FA377)
val SageLight = Color(0xFF3D7A52)
val AmberWarm = Color(0xFFE0B15A)
val CoralFatigued = Color(0xFFD95C4A)
val BetaPurpleBg = Color(0xFF281F36)
val BetaPurpleText = Color(0xFFBA96F0)
val WaterBlue = Color(0xFF6BB5E8)

// Dark Matte Obsidian Tokens (matches all 26 screenshots)
val ObsidianBg = Color(0xFF0E0E0E)
val ObsidianDot = Color(0xFF242424)
val CardDark = Color(0xFF191919)
val CardDarkElevated = Color(0xFF232323)
val CardDarkBorder = Color(0xFF2A2A2A)
val InkWhite = Color(0xFFF6F6F6)
val InkMuted = Color(0xFF8E8E93)

// Light Ivory Tokens
val IvoryBg = Color(0xFFFAF7F3)
val IvoryDot = Color(0xFFE3DDD5)
val CardLight = Color(0xFFF0ECE6)
val CardLightElevated = Color(0xFFE6E0D8)
val CardLightBorder = Color(0xFFD6CEC4)
val EspressoInk = Color(0xFF1A1713)
val EspressoMuted = Color(0xFF6B6259)

val LightColors = lightColorScheme(
    primary = PeachDeep,
    onPrimary = Color.White,
    primaryContainer = Color(0xFFF6DFD3),
    onPrimaryContainer = Color(0xFF471C06),
    secondary = SageLight,
    onSecondary = Color.White,
    secondaryContainer = Color(0xFFD6EBD9),
    onSecondaryContainer = Color(0xFF10381F),
    tertiary = Color(0xFF9A6A12),
    onTertiary = Color.White,
    tertiaryContainer = Color(0xFFF7E7C4),
    onTertiaryContainer = Color(0xFF3D2800),
    background = IvoryBg,
    onBackground = EspressoInk,
    surface = IvoryBg,
    onSurface = EspressoInk,
    surfaceVariant = CardLight,
    onSurfaceVariant = EspressoMuted,
    surfaceContainerLow = Color(0xFFF5F1EB),
    surfaceContainer = CardLight,
    surfaceContainerHigh = CardLightElevated,
    outline = CardLightBorder,
    outlineVariant = Color(0xFFE2DCD3),
    error = Color(0xFFB3261E),
    onError = Color.White
)

val DarkColors = darkColorScheme(
    primary = PeachAccent,
    onPrimary = ObsidianBg,
    primaryContainer = Color(0xFF3A2920),
    onPrimaryContainer = Color(0xFFFFDFD0),
    secondary = SageFresh,
    onSecondary = ObsidianBg,
    secondaryContainer = Color(0xFF242E1F),
    onSecondaryContainer = Color(0xFFD5E6C4),
    tertiary = AmberWarm,
    onTertiary = ObsidianBg,
    tertiaryContainer = Color(0xFF3A2D14),
    onTertiaryContainer = Color(0xFFFFE4AF),
    background = ObsidianBg,
    onBackground = InkWhite,
    surface = ObsidianBg,
    onSurface = InkWhite,
    surfaceVariant = CardDark,
    onSurfaceVariant = InkMuted,
    surfaceContainerLow = Color(0xFF141414),
    surfaceContainer = CardDark,
    surfaceContainerHigh = CardDarkElevated,
    outline = CardDarkBorder,
    outlineVariant = Color(0xFF262626),
    error = CoralFatigued,
    onError = Color(0xFF2B0704)
)

val NunitoFontFamily = FontFamily(
    Font(R.font.nunito, FontWeight.Normal),
    Font(R.font.nunito, FontWeight.Medium),
    Font(R.font.nunito, FontWeight.SemiBold),
    Font(R.font.nunito_extrabold, FontWeight.Bold),
    Font(R.font.nunito_extrabold, FontWeight.ExtraBold)
)

val GymTypography = Typography(
    displaySmall = TextStyle(
        fontFamily = NunitoFontFamily,
        fontWeight = FontWeight.ExtraBold,
        fontSize = 31.sp,
        lineHeight = 36.sp
    ),
    headlineMedium = TextStyle(
        fontFamily = NunitoFontFamily,
        fontWeight = FontWeight.ExtraBold,
        fontSize = 25.sp,
        lineHeight = 30.sp
    ),
    headlineSmall = TextStyle(
        fontFamily = NunitoFontFamily,
        fontWeight = FontWeight.Bold,
        fontSize = 21.sp,
        lineHeight = 26.sp
    ),
    titleLarge = TextStyle(
        fontFamily = NunitoFontFamily,
        fontWeight = FontWeight.Bold,
        fontSize = 18.sp,
        lineHeight = 24.sp
    ),
    titleMedium = TextStyle(
        fontFamily = NunitoFontFamily,
        fontWeight = FontWeight.SemiBold,
        fontSize = 16.sp,
        lineHeight = 22.sp
    ),
    bodyLarge = TextStyle(
        fontFamily = NunitoFontFamily,
        fontWeight = FontWeight.Normal,
        fontSize = 15.sp,
        lineHeight = 22.sp
    ),
    bodyMedium = TextStyle(
        fontFamily = NunitoFontFamily,
        fontWeight = FontWeight.Normal,
        fontSize = 14.sp,
        lineHeight = 20.sp
    ),
    labelLarge = TextStyle(
        fontFamily = NunitoFontFamily,
        fontWeight = FontWeight.Bold,
        fontSize = 14.sp,
        lineHeight = 18.sp
    ),
    labelMedium = TextStyle(
        fontFamily = NunitoFontFamily,
        fontWeight = FontWeight.SemiBold,
        fontSize = 12.sp,
        lineHeight = 16.sp
    ),
    labelSmall = TextStyle(
        fontFamily = NunitoFontFamily,
        fontWeight = FontWeight.SemiBold,
        fontSize = 11.sp,
        lineHeight = 14.sp
    )
)

val GymShapes = Shapes(
    small = RoundedCornerShape(12.dp),
    medium = RoundedCornerShape(18.dp),
    large = RoundedCornerShape(22.dp),
    extraLarge = RoundedCornerShape(28.dp)
)

@Composable
fun GymManeTheme(
    darkTheme: Boolean,
    content: @Composable () -> Unit
) {
    MaterialTheme(
        colorScheme = if (darkTheme) DarkColors else LightColors,
        typography = GymTypography,
        shapes = GymShapes,
        content = content
    )
}
