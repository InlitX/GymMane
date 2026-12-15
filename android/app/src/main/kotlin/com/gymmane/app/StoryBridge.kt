package com.gymmane.app

import android.app.Activity
import android.content.ClipData
import android.content.Intent
import androidx.core.content.FileProvider
import io.flutter.plugin.common.MethodChannel
import java.io.File

object StoryBridge {
    const val CHANNEL = "gymmane/story"
    private const val INSTAGRAM = "com.instagram.android"

    fun attach(activity: Activity, channel: MethodChannel) {
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "available" -> result.success(installed(activity))
                "share" -> result.success(
                    share(
                        activity,
                        call.argument<String>("sticker"),
                        call.argument<String>("background"),
                        call.argument<String>("top"),
                        call.argument<String>("bottom"),
                    )
                )
                else -> result.notImplemented()
            }
        }
    }

    private fun installed(activity: Activity): Boolean = try {
        activity.packageManager.getPackageInfo(INSTAGRAM, 0)
        true
    } catch (_: Exception) {
        false
    }

    private fun share(activity: Activity, sticker: String?, background: String?, top: String?, bottom: String?): Boolean {
        return try {
            val authority = "${activity.packageName}.stories"
            val intent = Intent("com.instagram.share.ADD_TO_STORY")
            intent.putExtra("source_application", activity.packageName)
            var clip: ClipData? = null
            if (background != null) {
                val uri = FileProvider.getUriForFile(activity, authority, File(background))
                intent.setDataAndType(uri, if (background.endsWith(".mp4")) "video/mp4" else "image/*")
                activity.grantUriPermission(INSTAGRAM, uri, Intent.FLAG_GRANT_READ_URI_PERMISSION)
                clip = ClipData.newRawUri("background", uri)
            } else {
                intent.type = "image/*"
            }
            if (sticker != null) {
                val uri = FileProvider.getUriForFile(activity, authority, File(sticker))
                intent.putExtra("interactive_asset_uri", uri)
                activity.grantUriPermission(INSTAGRAM, uri, Intent.FLAG_GRANT_READ_URI_PERMISSION)
                if (clip == null) clip = ClipData.newRawUri("sticker", uri) else clip.addItem(ClipData.Item(uri))
            }
            if (top != null) intent.putExtra("top_background_color", top)
            if (bottom != null) intent.putExtra("bottom_background_color", bottom)
            if (clip != null) intent.clipData = clip
            intent.flags = Intent.FLAG_GRANT_READ_URI_PERMISSION
            intent.setPackage(INSTAGRAM)
            if (intent.resolveActivity(activity.packageManager) == null) return false
            activity.startActivity(intent)
            true
        } catch (_: Exception) {
            false
        }
    }
}
