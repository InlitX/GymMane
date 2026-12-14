package com.gymmane.app.ui.components

import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.compositionLocalOf
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.unit.LayoutDirection
import com.gymmane.app.domain.science.AppLanguage

val LocalAppLanguage = compositionLocalOf { AppLanguage.EN }

@Composable
fun tr(en: String, fa: String): String =
    if (LocalAppLanguage.current == AppLanguage.FA) fa else en

@Composable
fun isPersian(): Boolean = LocalAppLanguage.current == AppLanguage.FA

@Composable
fun BilingualScope(
    language: AppLanguage,
    content: @Composable () -> Unit
) {
    val direction = if (language == AppLanguage.FA) LayoutDirection.Rtl else LayoutDirection.Ltr
    CompositionLocalProvider(
        LocalAppLanguage provides language,
        LocalLayoutDirection provides direction,
        content = content
    )
}
