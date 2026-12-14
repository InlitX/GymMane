package com.gymmane.app.ui.components

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.layout.*
import androidx.compose.material3.MaterialTheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.StrokeJoin
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.graphics.drawscope.Fill
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.luminance
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.unit.dp
import com.gymmane.app.data.model.MuscleGroup
import com.gymmane.app.data.model.MuscleMapMode
import com.gymmane.app.ui.theme.PeachAccent
import com.gymmane.app.ui.theme.SageFresh

private data class AnatomicalPolygon(
    val muscle: MuscleGroup,
    val buildPath: (w: Float, h: Float) -> Path,
    val hitRect: Rect
)

/**
 * Dual-view (Front + Back) anatomical muscle map matching Photos 5, 13, 14, 15.
 * Supports Week, 30D, Recovery, and Untrained color scales as well as interactive selection.
 */
@Composable
fun DualAnatomicalBodyMap(
    mode: MuscleMapMode,
    muscleValues: Map<MuscleGroup, Float>, // 0f..1f intensity / recovery / staleness
    selectedMuscles: Set<MuscleGroup> = emptySet(),
    onMuscleTap: ((MuscleGroup) -> Unit)? = null,
    modifier: Modifier = Modifier
) {
    val isDark = MaterialTheme.colorScheme.background.luminance() < 0.5f
    val silhouetteFill = if (isDark) Color(0xFF2D2D2D) else Color(0xFFD5CFC7)
    val outlineColor = if (isDark) Color(0xFF101010) else Color(0xFF4A443E)

    Row(
        modifier = modifier.fillMaxWidth(),
        horizontalArrangement = Arrangement.spacedBy(8.dp)
    ) {
        SingleAnatomicalFigure(
            isFront = true,
            mode = mode,
            muscleValues = muscleValues,
            selectedMuscles = selectedMuscles,
            silhouetteFill = silhouetteFill,
            outlineColor = outlineColor,
            onMuscleTap = onMuscleTap,
            modifier = Modifier
                .weight(1f)
                .aspectRatio(0.56f)
        )
        SingleAnatomicalFigure(
            isFront = false,
            mode = mode,
            muscleValues = muscleValues,
            selectedMuscles = selectedMuscles,
            silhouetteFill = silhouetteFill,
            outlineColor = outlineColor,
            onMuscleTap = onMuscleTap,
            modifier = Modifier
                .weight(1f)
                .aspectRatio(0.56f)
        )
    }
}

@Composable
fun BodyMapView(
    isFront: Boolean,
    selectedMuscles: Set<MuscleGroup>,
    muscleHeat: Map<MuscleGroup, Float> = emptyMap(),
    onToggleMuscle: ((MuscleGroup) -> Unit)? = null,
    modifier: Modifier = Modifier
) {
    val isDark = MaterialTheme.colorScheme.background.luminance() < 0.5f
    SingleAnatomicalFigure(
        isFront = isFront,
        mode = MuscleMapMode.WEEK,
        muscleValues = muscleHeat,
        selectedMuscles = selectedMuscles,
        silhouetteFill = if (isDark) Color(0xFF2D2D2D) else Color(0xFFD5CFC7),
        outlineColor = if (isDark) Color(0xFF101010) else Color(0xFF4A443E),
        onMuscleTap = onToggleMuscle,
        modifier = modifier.aspectRatio(0.58f)
    )
}

@Composable
private fun SingleAnatomicalFigure(
    isFront: Boolean,
    mode: MuscleMapMode,
    muscleValues: Map<MuscleGroup, Float>,
    selectedMuscles: Set<MuscleGroup>,
    silhouetteFill: Color,
    outlineColor: Color,
    onMuscleTap: ((MuscleGroup) -> Unit)?,
    modifier: Modifier = Modifier
) {
    val polygons = if (isFront) frontPolygons else backPolygons

    Canvas(
        modifier = modifier.pointerInput(isFront, onMuscleTap) {
            if (onMuscleTap != null) {
                detectTapGestures { offset ->
                    val nx = offset.x / size.width
                    val ny = offset.y / size.height
                    val hit = polygons.firstOrNull { p ->
                        nx in p.hitRect.left..p.hitRect.right && ny in p.hitRect.top..p.hitRect.bottom
                    }
                    hit?.let { onMuscleTap(it.muscle) }
                }
            }
        }
    ) {
        val w = size.width
        val h = size.height

        // Head, Neck, Hands & Feet base silhouette
        drawHeadAndExtremities(w, h, isFront, silhouetteFill, outlineColor)

        // Draw each muscle group polygon
        polygons.forEach { poly ->
            val v = muscleValues[poly.muscle] ?: when (mode) {
                MuscleMapMode.RECOVERY -> 1f
                MuscleMapMode.UNTRAINED -> 1f
                else -> 0f
            }
            val selected = selectedMuscles.contains(poly.muscle)
            val fill = if (selected) {
                PeachAccent
            } else {
                colorForMuscle(mode, v)
            }
            val path = poly.buildPath(w, h)
            drawPath(path = path, color = fill, style = Fill)
            drawPath(
                path = path,
                color = if (selected) Color.White else outlineColor,
                style = Stroke(width = if (selected) 2.dp.toPx() else 1.2.dp.toPx(), cap = StrokeCap.Round, join = StrokeJoin.Round)
            )
        }
    }
}

private fun colorForMuscle(mode: MuscleMapMode, value: Float): Color {
    val v = value.coerceIn(0f, 1f)
    return when (mode) {
        MuscleMapMode.WEEK, MuscleMapMode.THIRTY_DAYS -> when {
            v <= 0.02f -> Color(0xFF474747)
            v < 0.25f -> Color(0xFF7B4B34)
            v < 0.50f -> Color(0xFFB06635)
            v < 0.78f -> Color(0xFFDE8E35)
            else -> Color(0xFFF0BE59)
        }
        MuscleMapMode.RECOVERY -> when {
            v < 0.20f -> Color(0xFFD95C4A) // Fatigued
            v < 0.45f -> Color(0xFFDE8B4C)
            v < 0.68f -> Color(0xFFDFB95A)
            v < 0.88f -> Color(0xFFABA968)
            else -> SageFresh // Fresh
        }
        MuscleMapMode.UNTRAINED -> when {
            v < 0.25f -> Color(0xFF7D9468) // Recent
            v < 0.50f -> Color(0xFFB69A58)
            v < 0.75f -> Color(0xFFDE8E3E)
            else -> Color(0xFFD45A38) // Long ago
        }
    }
}

private fun DrawScope.drawHeadAndExtremities(
    w: Float,
    h: Float,
    isFront: Boolean,
    fill: Color,
    stroke: Color
) {
    // Head
    val head = Path().apply {
        moveTo(w * 0.50f, h * 0.035f)
        cubicTo(w * 0.59f, h * 0.035f, w * 0.60f, h * 0.125f, w * 0.535f, h * 0.145f)
        lineTo(w * 0.50f, h * 0.152f)
        lineTo(w * 0.465f, h * 0.145f)
        cubicTo(w * 0.40f, h * 0.125f, w * 0.41f, h * 0.035f, w * 0.50f, h * 0.035f)
        close()
    }
    drawPath(head, fill)

    // Neck base
    val neck = Path().apply {
        moveTo(w * 0.44f, h * 0.142f)
        lineTo(w * 0.56f, h * 0.142f)
        lineTo(w * 0.58f, h * 0.195f)
        lineTo(w * 0.42f, h * 0.195f)
        close()
    }
    drawPath(neck, fill)

    // Left & Right Hands
    listOf(-1f, 1f).forEach { dir ->
        val cx = 0.5f + dir * 0.37f
        val hand = Path().apply {
            moveTo(w * (cx - dir * 0.015f), h * 0.515f)
            lineTo(w * (cx + dir * 0.045f), h * 0.555f)
            lineTo(w * (cx + dir * 0.028f), h * 0.598f)
            lineTo(w * (cx - dir * 0.030f), h * 0.585f)
            close()
        }
        drawPath(hand, fill)
    }

    // Left & Right Feet
    listOf(-1f, 1f).forEach { dir ->
        val cx = 0.5f + dir * 0.135f
        val foot = Path().apply {
            moveTo(w * (cx - 0.035f), h * 0.905f)
            lineTo(w * (cx + 0.035f), h * 0.905f)
            lineTo(w * (cx + dir * 0.065f), h * 0.962f)
            lineTo(w * (cx - dir * 0.035f), h * 0.965f)
            close()
        }
        drawPath(foot, fill)
    }

    // Center pelvis/kneecap connective shadow
    if (isFront) {
        val pelvis = Path().apply {
            moveTo(w * 0.36f, h * 0.46f)
            lineTo(w * 0.64f, h * 0.46f)
            lineTo(w * 0.57f, h * 0.545f)
            lineTo(w * 0.43f, h * 0.545f)
            close()
        }
        drawPath(pelvis, fill)
        drawPath(pelvis, stroke, style = Stroke(width = 1.dp.toPx()))
    }
}

private fun mirrorX(x: Float, rightSide: Boolean): Float = if (rightSide) 1f - x else x

private fun symmetricPolygon(
    w: Float,
    h: Float,
    rightSide: Boolean,
    vararg pts: Pair<Float, Float>
): Path = Path().apply {
    pts.forEachIndexed { idx, (px, py) ->
        val x = w * mirrorX(px, rightSide)
        val y = h * py
        if (idx == 0) moveTo(x, y) else lineTo(x, y)
    }
    close()
}

private val frontPolygons: List<AnatomicalPolygon> = buildList {
    // Upper Traps / Shoulders neck bridge
    add(
        AnatomicalPolygon(
            MuscleGroup.SHOULDERS,
            { w, h ->
                symmetricPolygon(w, h, false, 0.43f to 0.165f, 0.33f to 0.195f, 0.41f to 0.21f, 0.495f to 0.195f)
            },
            Rect(0.32f, 0.16f, 0.50f, 0.21f)
        )
    )
    add(
        AnatomicalPolygon(
            MuscleGroup.SHOULDERS,
            { w, h ->
                symmetricPolygon(w, h, true, 0.43f to 0.165f, 0.33f to 0.195f, 0.41f to 0.21f, 0.495f to 0.195f)
            },
            Rect(0.50f, 0.16f, 0.68f, 0.21f)
        )
    )

    // Left & Right Deltoids
    listOf(false, true).forEach { right ->
        val hit = if (!right) Rect(0.22f, 0.19f, 0.35f, 0.29f) else Rect(0.65f, 0.19f, 0.78f, 0.29f)
        add(
            AnatomicalPolygon(
                MuscleGroup.SHOULDERS,
                { w, h ->
                    symmetricPolygon(
                        w, h, right,
                        0.32f to 0.195f, 0.25f to 0.22f, 0.225f to 0.275f,
                        0.26f to 0.305f, 0.315f to 0.27f, 0.34f to 0.215f
                    )
                },
                hit
            )
        )
    }

    // Left & Right Chest (Pectoralis Major)
    listOf(false, true).forEach { right ->
        val hit = if (!right) Rect(0.33f, 0.205f, 0.50f, 0.315f) else Rect(0.50f, 0.205f, 0.67f, 0.315f)
        add(
            AnatomicalPolygon(
                MuscleGroup.CHEST,
                { w, h ->
                    symmetricPolygon(
                        w, h, right,
                        0.495f to 0.215f, 0.345f to 0.21f, 0.32f to 0.275f,
                        0.365f to 0.315f, 0.495f to 0.31f
                    )
                },
                hit
            )
        )
    }

    // Left & Right Biceps
    listOf(false, true).forEach { right ->
        val hit = if (!right) Rect(0.19f, 0.28f, 0.29f, 0.405f) else Rect(0.71f, 0.28f, 0.81f, 0.405f)
        add(
            AnatomicalPolygon(
                MuscleGroup.BICEPS,
                { w, h ->
                    symmetricPolygon(
                        w, h, right,
                        0.255f to 0.305f, 0.21f to 0.33f, 0.195f to 0.395f,
                        0.235f to 0.41f, 0.285f to 0.355f, 0.305f to 0.285f
                    )
                },
                hit
            )
        )
    }

    // Left & Right Forearms
    listOf(false, true).forEach { right ->
        val hit = if (!right) Rect(0.11f, 0.395f, 0.24f, 0.525f) else Rect(0.76f, 0.395f, 0.89f, 0.525f)
        add(
            AnatomicalPolygon(
                MuscleGroup.FOREARMS,
                { w, h ->
                    symmetricPolygon(
                        w, h, right,
                        0.195f to 0.40f, 0.15f to 0.45f, 0.125f to 0.52f,
                        0.165f to 0.525f, 0.23f to 0.435f
                    )
                },
                hit
            )
        )
    }

    // Core (6-pack segments + obliques)
    for (row in 0..2) {
        val top = 0.32f + row * 0.048f
        val bot = top + 0.044f
        listOf(false, true).forEach { right ->
            add(
                AnatomicalPolygon(
                    MuscleGroup.CORE,
                    { w, h ->
                        symmetricPolygon(
                            w, h, right,
                            0.495f to top, 0.415f to top + 0.005f, 0.42f to bot, 0.495f to bot
                        )
                    },
                    Rect(0.41f, top, 0.59f, bot)
                )
            )
        }
    }
    // Lower abs & Obliques
    listOf(false, true).forEach { right ->
        add(
            AnatomicalPolygon(
                MuscleGroup.CORE,
                { w, h ->
                    symmetricPolygon(
                        w, h, right,
                        0.345f to 0.30f, 0.405f to 0.325f, 0.405f to 0.455f, 0.355f to 0.44f
                    )
                },
                Rect(if (!right) 0.34f else 0.59f, 0.30f, if (!right) 0.41f else 0.66f, 0.46f)
            )
        )
    }

    // Quads (Outer Sweep + Teardrop/Rectus)
    listOf(false, true).forEach { right ->
        val hit = if (!right) Rect(0.32f, 0.50f, 0.49f, 0.72f) else Rect(0.51f, 0.50f, 0.68f, 0.72f)
        // Outer Quad
        add(
            AnatomicalPolygon(
                MuscleGroup.QUADS,
                { w, h ->
                    symmetricPolygon(
                        w, h, right,
                        0.34f to 0.475f, 0.315f to 0.57f, 0.335f to 0.68f,
                        0.385f to 0.705f, 0.41f to 0.55f
                    )
                },
                hit
            )
        )
        // Inner Quad
        add(
            AnatomicalPolygon(
                MuscleGroup.QUADS,
                { w, h ->
                    symmetricPolygon(
                        w, h, right,
                        0.41f to 0.52f, 0.48f to 0.535f, 0.46f to 0.69f,
                        0.39f to 0.705f, 0.395f to 0.58f
                    )
                },
                hit
            )
        )
    }

    // Calves (Front Tibialis/Medial Head)
    listOf(false, true).forEach { right ->
        val hit = if (!right) Rect(0.33f, 0.73f, 0.45f, 0.90f) else Rect(0.55f, 0.73f, 0.67f, 0.90f)
        add(
            AnatomicalPolygon(
                MuscleGroup.CALVES,
                { w, h ->
                    symmetricPolygon(
                        w, h, right,
                        0.365f to 0.73f, 0.33f to 0.79f, 0.355f to 0.895f,
                        0.405f to 0.895f, 0.435f to 0.785f, 0.41f to 0.73f
                    )
                },
                hit
            )
        )
    }
}

private val backPolygons: List<AnatomicalPolygon> = buildList {
    // Traps & Upper Back
    listOf(false, true).forEach { right ->
        add(
            AnatomicalPolygon(
                MuscleGroup.BACK,
                { w, h ->
                    symmetricPolygon(
                        w, h, right,
                        0.495f to 0.16f, 0.43f to 0.165f, 0.335f to 0.205f,
                        0.415f to 0.285f, 0.495f to 0.32f
                    )
                },
                Rect(0.33f, 0.16f, 0.67f, 0.32f)
            )
        )
    }

    // Rear Delts
    listOf(false, true).forEach { right ->
        val hit = if (!right) Rect(0.22f, 0.195f, 0.34f, 0.29f) else Rect(0.66f, 0.195f, 0.78f, 0.29f)
        add(
            AnatomicalPolygon(
                MuscleGroup.SHOULDERS,
                { w, h ->
                    symmetricPolygon(
                        w, h, right,
                        0.33f to 0.205f, 0.25f to 0.22f, 0.225f to 0.28f,
                        0.265f to 0.30f, 0.335f to 0.265f
                    )
                },
                hit
            )
        )
    }

    // Lats & Mid/Lower Back
    listOf(false, true).forEach { right ->
        add(
            AnatomicalPolygon(
                MuscleGroup.BACK,
                { w, h ->
                    symmetricPolygon(
                        w, h, right,
                        0.345f to 0.27f, 0.415f to 0.29f, 0.495f to 0.325f,
                        0.485f to 0.44f, 0.37f to 0.42f, 0.335f to 0.32f
                    )
                },
                Rect(0.33f, 0.27f, 0.67f, 0.44f)
            )
        )
    }

    // Triceps
    listOf(false, true).forEach { right ->
        val hit = if (!right) Rect(0.19f, 0.285f, 0.29f, 0.405f) else Rect(0.71f, 0.285f, 0.81f, 0.405f)
        add(
            AnatomicalPolygon(
                MuscleGroup.TRICEPS,
                { w, h ->
                    symmetricPolygon(
                        w, h, right,
                        0.255f to 0.30f, 0.21f to 0.33f, 0.195f to 0.395f,
                        0.235f to 0.41f, 0.285f to 0.355f, 0.305f to 0.285f
                    )
                },
                hit
            )
        )
    }

    // Forearms
    listOf(false, true).forEach { right ->
        val hit = if (!right) Rect(0.11f, 0.395f, 0.24f, 0.525f) else Rect(0.76f, 0.395f, 0.89f, 0.525f)
        add(
            AnatomicalPolygon(
                MuscleGroup.FOREARMS,
                { w, h ->
                    symmetricPolygon(
                        w, h, right,
                        0.195f to 0.40f, 0.15f to 0.45f, 0.125f to 0.52f,
                        0.165f to 0.525f, 0.23f to 0.435f
                    )
                },
                hit
            )
        )
    }

    // Glutes
    listOf(false, true).forEach { right ->
        val hit = if (!right) Rect(0.34f, 0.44f, 0.495f, 0.56f) else Rect(0.505f, 0.44f, 0.66f, 0.56f)
        add(
            AnatomicalPolygon(
                MuscleGroup.GLUTES,
                { w, h ->
                    symmetricPolygon(
                        w, h, right,
                        0.495f to 0.445f, 0.37f to 0.435f, 0.335f to 0.515f,
                        0.385f to 0.56f, 0.49f to 0.555f
                    )
                },
                hit
            )
        )
    }

    // Hamstrings
    listOf(false, true).forEach { right ->
        val hit = if (!right) Rect(0.33f, 0.555f, 0.485f, 0.725f) else Rect(0.515f, 0.555f, 0.67f, 0.725f)
        add(
            AnatomicalPolygon(
                MuscleGroup.HAMSTRINGS,
                { w, h ->
                    symmetricPolygon(
                        w, h, right,
                        0.38f to 0.56f, 0.475f to 0.56f, 0.455f to 0.715f,
                        0.365f to 0.715f, 0.33f to 0.625f
                    )
                },
                hit
            )
        )
    }

    // Calves (Gastrocnemius medial + lateral)
    listOf(false, true).forEach { right ->
        val hit = if (!right) Rect(0.33f, 0.73f, 0.46f, 0.90f) else Rect(0.54f, 0.73f, 0.67f, 0.90f)
        add(
            AnatomicalPolygon(
                MuscleGroup.CALVES,
                { w, h ->
                    symmetricPolygon(
                        w, h, right,
                        0.365f to 0.73f, 0.435f to 0.73f, 0.45f to 0.80f,
                        0.41f to 0.895f, 0.36f to 0.895f, 0.335f to 0.795f
                    )
                },
                hit
            )
        )
    }
}
