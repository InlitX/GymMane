package com.gymmane.app.ui.components

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.Icon
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.StrokeJoin
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.gymmane.app.ui.theme.*

/**
 * Custom crisp Canvas artworks matching the Bento folder cards, Water/Shaker bottles,
 * Sauna/Cold/Contrast/Lungs illustrations, and 12 Tool calculator icons from the screenshots.
 */

@Composable
fun BentoFolderHeaderRoutines(modifier: Modifier = Modifier) {
    Canvas(modifier = modifier.height(34.dp).fillMaxWidth()) {
        val w = size.width
        drawRoundRect(
            color = Color(0xFF7FA37C),
            topLeft = Offset(w * 0.08f, 6.dp.toPx()),
            size = Size(w * 0.38f, 24.dp.toPx()),
            cornerRadius = CornerRadius(6.dp.toPx(), 6.dp.toPx())
        )
        drawRoundRect(
            color = Color(0xFF9C89B8),
            topLeft = Offset(w * 0.56f, 6.dp.toPx()),
            size = Size(w * 0.36f, 24.dp.toPx()),
            cornerRadius = CornerRadius(6.dp.toPx(), 6.dp.toPx())
        )
        drawRoundRect(
            color = PeachAccent,
            topLeft = Offset(w * 0.22f, 0f),
            size = Size(w * 0.56f, 32.dp.toPx()),
            cornerRadius = CornerRadius(8.dp.toPx(), 8.dp.toPx())
        )
        drawLine(Color(0xFF6B4C3B), Offset(w * 0.30f, 10.dp.toPx()), Offset(w * 0.68f, 10.dp.toPx()), strokeWidth = 2.dp.toPx(), cap = StrokeCap.Round)
        drawLine(Color(0xFF6B4C3B), Offset(w * 0.30f, 17.dp.toPx()), Offset(w * 0.56f, 17.dp.toPx()), strokeWidth = 2.dp.toPx(), cap = StrokeCap.Round)
    }
}

@Composable
fun BentoFolderHeaderTools(modifier: Modifier = Modifier) {
    Box(modifier = modifier.height(34.dp).fillMaxWidth(), contentAlignment = Alignment.Center) {
        Canvas(modifier = Modifier.fillMaxSize()) {
            val w = size.width
            drawRoundRect(
                color = Color(0xFF3E352F),
                topLeft = Offset(w * 0.08f, 6.dp.toPx()),
                size = Size(w * 0.36f, 24.dp.toPx()),
                cornerRadius = CornerRadius(6.dp.toPx(), 6.dp.toPx())
            )
            drawRoundRect(
                color = Color(0xFF47403B),
                topLeft = Offset(w * 0.56f, 6.dp.toPx()),
                size = Size(w * 0.36f, 24.dp.toPx()),
                cornerRadius = CornerRadius(6.dp.toPx(), 6.dp.toPx())
            )
            drawRoundRect(
                color = Color(0xFF6B6B6E),
                topLeft = Offset(w * 0.26f, 0f),
                size = Size(w * 0.48f, 32.dp.toPx()),
                cornerRadius = CornerRadius(9.dp.toPx(), 9.dp.toPx())
            )
        }
        Icon(Icons.Rounded.FitnessCenter, contentDescription = null, tint = Color.White, modifier = Modifier.size(16.dp))
    }
}

@Composable
fun BentoFolderHeaderJournal(modifier: Modifier = Modifier) {
    Canvas(modifier = modifier.height(34.dp).fillMaxWidth()) {
        val w = size.width
        drawRoundRect(
            color = Color(0xFFD6B966),
            topLeft = Offset(w * 0.08f, 5.dp.toPx()),
            size = Size(w * 0.34f, 25.dp.toPx()),
            cornerRadius = CornerRadius(5.dp.toPx(), 5.dp.toPx())
        )
        drawRoundRect(
            color = PeachAccent,
            topLeft = Offset(w * 0.58f, 5.dp.toPx()),
            size = Size(w * 0.34f, 25.dp.toPx()),
            cornerRadius = CornerRadius(5.dp.toPx(), 5.dp.toPx())
        )
        drawRoundRect(
            color = SageFresh,
            topLeft = Offset(w * 0.28f, 0f),
            size = Size(w * 0.44f, 32.dp.toPx()),
            cornerRadius = CornerRadius(7.dp.toPx(), 7.dp.toPx())
        )
        drawLine(Color(0xFF3E4A35), Offset(w * 0.35f, 11.dp.toPx()), Offset(w * 0.64f, 11.dp.toPx()), strokeWidth = 2.dp.toPx(), cap = StrokeCap.Round)
        drawLine(Color(0xFF3E4A35), Offset(w * 0.35f, 18.dp.toPx()), Offset(w * 0.56f, 18.dp.toPx()), strokeWidth = 2.dp.toPx(), cap = StrokeCap.Round)
    }
}

@Composable
fun NutritionBannerArt(modifier: Modifier = Modifier) {
    Canvas(modifier = modifier.height(38.dp).fillMaxWidth()) {
        val w = size.width
        // Salad bowl
        drawCircle(color = SageFresh, radius = 14.dp.toPx(), center = Offset(w * 0.10f, 22.dp.toPx()))
        drawCircle(color = Color(0xFFF3E7C9), radius = 8.dp.toPx(), center = Offset(w * 0.11f, 21.dp.toPx()))
        // Protein tub
        drawRoundRect(color = Color(0xFF3A3533), topLeft = Offset(w * 0.21f, 8.dp.toPx()), size = Size(24.dp.toPx(), 28.dp.toPx()), cornerRadius = CornerRadius(5.dp.toPx(), 5.dp.toPx()))
        // Water bottle
        drawRoundRect(color = WaterBlue, topLeft = Offset(w * 0.34f, 5.dp.toPx()), size = Size(18.dp.toPx(), 32.dp.toPx()), cornerRadius = CornerRadius(6.dp.toPx(), 6.dp.toPx()))
        // Egg pan
        drawCircle(color = Color(0xFF555555), radius = 14.dp.toPx(), center = Offset(w * 0.49f, 24.dp.toPx()))
        drawCircle(color = Color.White, radius = 9.dp.toPx(), center = Offset(w * 0.49f, 24.dp.toPx()))
        drawCircle(color = AmberWarm, radius = 4.dp.toPx(), center = Offset(w * 0.49f, 24.dp.toPx()))
        // Shaker
        drawRoundRect(color = Color(0xFFE6D6C3), topLeft = Offset(w * 0.62f, 8.dp.toPx()), size = Size(20.dp.toPx(), 28.dp.toPx()), cornerRadius = CornerRadius(5.dp.toPx(), 5.dp.toPx()))
        drawRoundRect(color = Color(0xFF355C7D), topLeft = Offset(w * 0.61f, 6.dp.toPx()), size = Size(22.dp.toPx(), 7.dp.toPx()), cornerRadius = CornerRadius(3.dp.toPx(), 3.dp.toPx()))
        // Energy can & dark chocolate
        drawRoundRect(color = Color(0xFFD94B43), topLeft = Offset(w * 0.76f, 10.dp.toPx()), size = Size(16.dp.toPx(), 26.dp.toPx()), cornerRadius = CornerRadius(4.dp.toPx(), 4.dp.toPx()))
        drawRoundRect(color = Color(0xFF5B3A29), topLeft = Offset(w * 0.87f, 10.dp.toPx()), size = Size(18.dp.toPx(), 26.dp.toPx()), cornerRadius = CornerRadius(3.dp.toPx(), 3.dp.toPx()))
    }
}

@Composable
fun WaterBottleGraphic(fillFraction: Float, modifier: Modifier = Modifier) {
    val clamped = fillFraction.coerceIn(0f, 1f)
    Canvas(modifier = modifier.size(width = 64.dp, height = 112.dp)) {
        val w = size.width
        val h = size.height
        // Cap
        drawRoundRect(
            color = Color(0xFF303030),
            topLeft = Offset(w * 0.26f, 0f),
            size = Size(w * 0.48f, h * 0.14f),
            cornerRadius = CornerRadius(6.dp.toPx(), 6.dp.toPx())
        )
        // Bottle body
        val bodyTop = h * 0.15f
        val bodyH = h * 0.84f
        drawRoundRect(
            color = Color(0xFF282B2E),
            topLeft = Offset(w * 0.12f, bodyTop),
            size = Size(w * 0.76f, bodyH),
            cornerRadius = CornerRadius(14.dp.toPx(), 14.dp.toPx())
        )
        // Filled water level
        if (clamped > 0.01f) {
            val fillH = (bodyH - 8.dp.toPx()) * clamped
            drawRoundRect(
                brush = Brush.verticalGradient(listOf(WaterBlue.copy(alpha = 0.85f), Color(0xFF3A82B8))),
                topLeft = Offset(w * 0.16f, bodyTop + bodyH - 4.dp.toPx() - fillH),
                size = Size(w * 0.68f, fillH),
                cornerRadius = CornerRadius(10.dp.toPx(), 10.dp.toPx())
            )
        }
        // Glass highlights
        drawRoundRect(
            color = Color.White.copy(alpha = 0.25f),
            topLeft = Offset(w * 0.12f, bodyTop),
            size = Size(w * 0.76f, bodyH),
            cornerRadius = CornerRadius(14.dp.toPx(), 14.dp.toPx()),
            style = Stroke(width = 1.5.dp.toPx())
        )
        drawLine(
            color = Color.White.copy(alpha = 0.22f),
            start = Offset(w * 0.26f, bodyTop + 12.dp.toPx()),
            end = Offset(w * 0.26f, bodyTop + bodyH - 12.dp.toPx()),
            strokeWidth = 2.dp.toPx(),
            cap = StrokeCap.Round
        )
    }
}

@Composable
fun ProteinShakerGraphic(fillFraction: Float, modifier: Modifier = Modifier) {
    val clamped = fillFraction.coerceIn(0f, 1f)
    Box(modifier = modifier.size(width = 68.dp, height = 112.dp), contentAlignment = Alignment.Center) {
        Canvas(modifier = Modifier.fillMaxSize()) {
            val w = size.width
            val h = size.height
            // Spout lid
            drawRoundRect(
                color = Color(0xFF2E2E2E),
                topLeft = Offset(w * 0.18f, h * 0.04f),
                size = Size(w * 0.64f, h * 0.16f),
                cornerRadius = CornerRadius(7.dp.toPx(), 7.dp.toPx())
            )
            // Tapered cup
            val path = Path().apply {
                moveTo(w * 0.16f, h * 0.21f)
                lineTo(w * 0.84f, h * 0.21f)
                lineTo(w * 0.74f, h * 0.96f)
                lineTo(w * 0.26f, h * 0.96f)
                close()
            }
            drawPath(path, Color(0xFF262423))
            if (clamped > 0.01f) {
                val fillTop = h * (0.96f - 0.70f * clamped)
                val fillPath = Path().apply {
                    moveTo(w * 0.22f, fillTop)
                    lineTo(w * 0.78f, fillTop)
                    lineTo(w * 0.73f, h * 0.94f)
                    lineTo(w * 0.27f, h * 0.94f)
                    close()
                }
                drawPath(fillPath, PeachAccent.copy(alpha = 0.78f))
            }
            drawPath(path, Color.White.copy(alpha = 0.26f), style = Stroke(width = 1.5.dp.toPx(), join = StrokeJoin.Round))
        }
        Column(horizontalAlignment = Alignment.CenterHorizontally, modifier = Modifier.padding(top = 18.dp)) {
            Icon(Icons.Rounded.DirectionsRun, contentDescription = null, tint = Color.White.copy(alpha = 0.7f), modifier = Modifier.size(16.dp))
            Text("GymMane", fontSize = 7.sp, fontWeight = FontWeight.Bold, color = Color.White.copy(alpha = 0.65f))
        }
    }
}

@Composable
fun RecoveryCardArtwork(kind: com.gymmane.app.data.model.RecoveryKind, modifier: Modifier = Modifier) {
    when (kind) {
        com.gymmane.app.data.model.RecoveryKind.SAUNA -> {
            // Wooden bucket & steam
            Canvas(modifier = modifier.size(44.dp)) {
                val w = size.width; val h = size.height
                drawRoundRect(
                    color = Color(0xFFC08A54),
                    topLeft = Offset(w * 0.2f, h * 0.36f),
                    size = Size(w * 0.6f, h * 0.54f),
                    cornerRadius = CornerRadius(6.dp.toPx(), 6.dp.toPx())
                )
                drawLine(Color(0xFF7D532B), Offset(w * 0.2f, h * 0.52f), Offset(w * 0.8f, h * 0.52f), strokeWidth = 2.5.dp.toPx())
                drawLine(Color(0xFFDAB07D), Offset(w * 0.65f, h * 0.12f), Offset(w * 0.38f, h * 0.58f), strokeWidth = 4.dp.toPx(), cap = StrokeCap.Round)
            }
        }
        com.gymmane.app.data.model.RecoveryKind.COLD_PLUNGE -> {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Icon(Icons.Rounded.Thermostat, contentDescription = null, tint = WaterBlue, modifier = Modifier.size(34.dp))
                Icon(Icons.Rounded.AcUnit, contentDescription = null, tint = Color(0xFF9AD5FA), modifier = Modifier.size(28.dp))
            }
        }
        com.gymmane.app.data.model.RecoveryKind.CONTRAST -> {
            Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(2.dp)) {
                Icon(Icons.Rounded.LocalFireDepartment, contentDescription = null, tint = Color(0xFFFF784F), modifier = Modifier.size(30.dp))
                Icon(Icons.Rounded.AcUnit, contentDescription = null, tint = WaterBlue, modifier = Modifier.size(30.dp))
            }
        }
        com.gymmane.app.data.model.RecoveryKind.BREATHING -> {
            Canvas(modifier = modifier.size(44.dp)) {
                val w = size.width; val h = size.height
                drawRoundRect(color = Color(0xFF8FB5C9), topLeft = Offset(w * 0.45f, h * 0.08f), size = Size(w * 0.1f, h * 0.32f), cornerRadius = CornerRadius(3.dp.toPx()))
                drawOval(color = Color(0xFFD9887D), topLeft = Offset(w * 0.10f, h * 0.25f), size = Size(w * 0.36f, h * 0.62f))
                drawOval(color = Color(0xFFD9887D), topLeft = Offset(w * 0.54f, h * 0.25f), size = Size(w * 0.36f, h * 0.62f))
            }
        }
    }
}

@Composable
fun ToolTileArtwork(toolId: String, modifier: Modifier = Modifier) {
    when (toolId) {
        "1rm" -> Icon(Icons.Rounded.FitnessCenter, contentDescription = null, tint = PeachAccent, modifier = modifier.size(34.dp))
        "bmi" -> Icon(Icons.Rounded.MonitorWeight, contentDescription = null, tint = SageFresh, modifier = modifier.size(34.dp))
        "calories" -> Icon(Icons.Rounded.LocalFireDepartment, contentDescription = null, tint = Color(0xFFE8845A), modifier = modifier.size(34.dp))
        "bodyfat" -> Icon(Icons.Rounded.PieChart, contentDescription = null, tint = WaterBlue, modifier = modifier.size(34.dp))
        "ffmi" -> Icon(Icons.Rounded.Straighten, contentDescription = null, tint = SageFresh, modifier = modifier.size(34.dp))
        "plates" -> Icon(Icons.Rounded.ViewWeek, contentDescription = null, tint = WaterBlue, modifier = modifier.size(34.dp))
        "warmup" -> Icon(Icons.Rounded.BarChart, contentDescription = null, tint = AmberWarm, modifier = modifier.size(34.dp))
        "rpe" -> Icon(Icons.Rounded.Speed, contentDescription = null, tint = CoralFatigued, modifier = modifier.size(34.dp))
        "protein" -> Icon(Icons.Rounded.EggAlt, contentDescription = null, tint = PeachAccent, modifier = modifier.size(34.dp))
        "dots" -> Icon(Icons.Rounded.EmojiEvents, contentDescription = null, tint = AmberWarm, modifier = modifier.size(34.dp))
        "ideal" -> Icon(Icons.Rounded.AccessibilityNew, contentDescription = null, tint = SageFresh, modifier = modifier.size(34.dp))
        else -> Icon(Icons.Rounded.Timer, contentDescription = null, tint = WaterBlue, modifier = modifier.size(34.dp))
    }
}
