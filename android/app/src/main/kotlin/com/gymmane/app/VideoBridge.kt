package com.gymmane.app

import android.app.Activity
import android.content.ContentValues
import android.media.MediaCodec
import android.media.MediaCodecInfo
import android.media.MediaFormat
import android.media.MediaMuxer
import android.media.MediaScannerConnection
import android.os.Build
import android.os.Environment
import android.os.Handler
import android.os.Looper
import android.provider.MediaStore
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.util.concurrent.Executors

object VideoBridge {
    const val CHANNEL = "gymmane/video"

    private val worker = Executors.newSingleThreadExecutor()
    private val main = Handler(Looper.getMainLooper())
    private var writer: Mp4Writer? = null

    fun attach(activity: Activity, ch: MethodChannel) {
        ch.setMethodCallHandler { call, result ->
            fun reply(block: () -> Any?) = worker.execute {
                val out = runCatching(block)
                main.post {
                    out.fold({ result.success(it) }, { result.error("video", it.message, null) })
                }
            }
            when (call.method) {
                "start" -> {
                    val path = call.argument<String>("path") ?: return@setMethodCallHandler result.error("video", "path", null)
                    val w = call.argument<Int>("width") ?: 1080
                    val h = call.argument<Int>("height") ?: 1920
                    val fps = call.argument<Int>("fps") ?: 30
                    reply {
                        writer?.cancel()
                        writer = Mp4Writer(path, w, h, fps)
                        true
                    }
                }
                "frame" -> {
                    val rgba = call.argument<ByteArray>("rgba") ?: return@setMethodCallHandler result.error("video", "rgba", null)
                    val stride = call.argument<Int>("stride") ?: 0
                    reply {
                        (writer ?: error("not started")).frame(rgba, stride)
                        true
                    }
                }
                "finish" -> reply {
                    val w = writer ?: error("not started")
                    writer = null
                    w.finish()
                }
                "cancel" -> reply {
                    writer?.cancel()
                    writer = null
                    true
                }
                "save" -> {
                    val path = call.argument<String>("path") ?: return@setMethodCallHandler result.error("video", "path", null)
                    val name = call.argument<String>("name") ?: "gymmane.mp4"
                    reply { save(activity, File(path), name) }
                }
                else -> result.notImplemented()
            }
        }
    }

    private fun save(activity: Activity, file: File, name: String): Boolean {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            val values = ContentValues().apply {
                put(MediaStore.Video.Media.DISPLAY_NAME, name)
                put(MediaStore.Video.Media.MIME_TYPE, "video/mp4")
                put(MediaStore.Video.Media.RELATIVE_PATH, "${Environment.DIRECTORY_MOVIES}/GymMane")
                put(MediaStore.Video.Media.IS_PENDING, 1)
            }
            val resolver = activity.contentResolver
            val uri = resolver.insert(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, values) ?: return false
            resolver.openOutputStream(uri)?.use { out -> file.inputStream().use { it.copyTo(out) } } ?: return false
            values.clear()
            values.put(MediaStore.Video.Media.IS_PENDING, 0)
            resolver.update(uri, values, null, null)
            return true
        }
        val dir = File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_MOVIES), "GymMane")
        if (!dir.exists() && !dir.mkdirs()) return false
        val target = File(dir, name)
        file.copyTo(target, overwrite = true)
        MediaScannerConnection.scanFile(activity, arrayOf(target.absolutePath), arrayOf("video/mp4"), null)
        return true
    }
}

private class Mp4Writer(private val path: String, private val width: Int, private val height: Int, private val fps: Int) {
    private val codec: MediaCodec = MediaCodec.createEncoderByType(MediaFormat.MIMETYPE_VIDEO_AVC)
    private val muxer = MediaMuxer(path, MediaMuxer.OutputFormat.MUXER_OUTPUT_MPEG_4)
    private val info = MediaCodec.BufferInfo()
    private var track = -1
    private var started = false
    private var count = 0L

    init {
        val format = MediaFormat.createVideoFormat(MediaFormat.MIMETYPE_VIDEO_AVC, width, height).apply {
            setInteger(MediaFormat.KEY_COLOR_FORMAT, MediaCodecInfo.CodecCapabilities.COLOR_FormatYUV420Flexible)
            setInteger(MediaFormat.KEY_BIT_RATE, 10_000_000)
            setInteger(MediaFormat.KEY_FRAME_RATE, fps)
            setInteger(MediaFormat.KEY_I_FRAME_INTERVAL, 1)
        }
        codec.configure(format, null, null, MediaCodec.CONFIGURE_FLAG_ENCODE)
        codec.start()
    }

    fun frame(rgba: ByteArray, stride: Int) {
        val srcWidth = if (stride > 0) stride else width
        require(srcWidth >= width && rgba.size >= srcWidth * height * 4) { "frame size" }
        val index = nextInput()
        val image = codec.getInputImage(index) ?: error("no input image")
        val y = image.planes[0]
        val u = image.planes[1]
        val v = image.planes[2]
        val yBuf = y.buffer
        val uBuf = u.buffer
        val vBuf = v.buffer
        val yRow = y.rowStride
        val yPix = y.pixelStride
        val uRow = u.rowStride
        val uPix = u.pixelStride
        val vRow = v.rowStride
        val vPix = v.pixelStride
        for (row in 0 until height) {
            var src = row * srcWidth * 4
            var dst = row * yRow
            val chroma = row % 2 == 0
            val cRow = row / 2
            for (col in 0 until width) {
                val r = rgba[src].toInt() and 0xFF
                val g = rgba[src + 1].toInt() and 0xFF
                val b = rgba[src + 2].toInt() and 0xFF
                yBuf.put(dst, (((66 * r + 129 * g + 25 * b + 128) shr 8) + 16).toByte())
                if (chroma && col % 2 == 0) {
                    val c = col / 2
                    uBuf.put(cRow * uRow + c * uPix, (((-38 * r - 74 * g + 112 * b + 128) shr 8) + 128).toByte())
                    vBuf.put(cRow * vRow + c * vPix, (((112 * r - 94 * g - 18 * b + 128) shr 8) + 128).toByte())
                }
                src += 4
                dst += yPix
            }
        }
        codec.queueInputBuffer(index, 0, width * height * 3 / 2, count * 1_000_000L / fps, 0)
        count++
        drain(false)
    }

    fun finish(): String {
        val index = nextInput()
        codec.queueInputBuffer(index, 0, 0, count * 1_000_000L / fps, MediaCodec.BUFFER_FLAG_END_OF_STREAM)
        drain(true)
        release()
        return path
    }

    fun cancel() {
        runCatching { release() }
        File(path).delete()
    }

    private fun nextInput(): Int {
        while (true) {
            val index = codec.dequeueInputBuffer(10_000)
            if (index >= 0) return index
            drain(false)
        }
    }

    private fun drain(end: Boolean) {
        while (true) {
            val index = codec.dequeueOutputBuffer(info, if (end) 10_000 else 0)
            when {
                index == MediaCodec.INFO_TRY_AGAIN_LATER -> if (!end) return
                index == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED -> {
                    track = muxer.addTrack(codec.outputFormat)
                    muxer.start()
                    started = true
                }
                index >= 0 -> {
                    val buffer = codec.getOutputBuffer(index)
                    if (info.flags and MediaCodec.BUFFER_FLAG_CODEC_CONFIG != 0) info.size = 0
                    if (buffer != null && info.size > 0 && started) {
                        buffer.position(info.offset)
                        buffer.limit(info.offset + info.size)
                        muxer.writeSampleData(track, buffer, info)
                    }
                    codec.releaseOutputBuffer(index, false)
                    if (info.flags and MediaCodec.BUFFER_FLAG_END_OF_STREAM != 0) return
                }
            }
        }
    }

    private var released = false

    private fun release() {
        if (released) return
        released = true
        runCatching { codec.stop() }
        codec.release()
        if (started) runCatching { muxer.stop() }
        muxer.release()
    }
}
