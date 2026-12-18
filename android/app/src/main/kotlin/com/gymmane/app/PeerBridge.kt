package com.gymmane.app

import android.app.Activity
import android.content.Context
import android.net.Uri
import android.os.Handler
import android.os.Looper
import com.google.android.gms.common.ConnectionResult
import com.google.android.gms.common.GoogleApiAvailability
import com.google.android.gms.tasks.Task
import com.google.android.gms.tasks.Tasks
import com.google.android.gms.wearable.CapabilityClient
import com.google.android.gms.wearable.CapabilityInfo
import com.google.android.gms.wearable.DataClient
import com.google.android.gms.wearable.DataEvent
import com.google.android.gms.wearable.DataEventBuffer
import com.google.android.gms.wearable.MessageClient
import com.google.android.gms.wearable.MessageEvent
import com.google.android.gms.wearable.PutDataRequest
import com.google.android.gms.wearable.Wearable
import io.flutter.plugin.common.MethodChannel
import org.json.JSONArray
import org.json.JSONObject

object PeerBridge {
    const val CHANNEL = "gymmane/peer"
    private const val CAPABILITY = "gymmane_plus"
    private const val PREFIX = "/gm/"
    private const val PREFS = "gymmane_peer"
    private const val KEY = "pending"
    private val main = Handler(Looper.getMainLooper())
    private var channel: MethodChannel? = null
    private var context: Context? = null

    private val messageListener = MessageClient.OnMessageReceivedListener { event ->
        if (event.path.startsWith(PREFIX)) {
            deliverMessage(event.path, String(event.data, Charsets.UTF_8), event.sourceNodeId)
        }
    }

    private val dataListener = DataClient.OnDataChangedListener { events ->
        for (event in events) {
            if (event.type != DataEvent.TYPE_CHANGED) continue
            val path = event.dataItem.uri.path ?: continue
            if (!path.startsWith(PREFIX)) continue
            val bytes = event.dataItem.data ?: continue
            deliverData(path, String(bytes, Charsets.UTF_8))
        }
    }

    private val capabilityListener = CapabilityClient.OnCapabilityChangedListener { info ->
        val count = info.nodes.size
        main.post { channel?.invokeMethod("peers", count) }
    }

    val attached: Boolean
        get() = channel != null

    fun attach(activity: Activity, ch: MethodChannel) {
        detach()
        val ctx = activity.applicationContext
        context = ctx
        channel = ch
        ch.setMethodCallHandler { call, result ->
            when (call.method) {
                "available" -> result.success(
                    GoogleApiAvailability.getInstance().isGooglePlayServicesAvailable(ctx) == ConnectionResult.SUCCESS
                )
                "send" -> send(ctx, call.argument<String>("path"), call.argument<String>("data"), result)
                "put" -> put(ctx, call.argument<String>("path"), call.argument<String>("data"), result)
                "items" -> items(ctx, call.argument<String>("path"), result)
                "pending" -> result.success(takePending(ctx))
                "peers" -> peers(ctx, result)
                else -> result.notImplemented()
            }
        }
        try {
            Wearable.getMessageClient(ctx).addListener(messageListener)
            Wearable.getDataClient(ctx).addListener(dataListener)
            Wearable.getCapabilityClient(ctx).addListener(capabilityListener, CAPABILITY)
        } catch (e: Exception) {
        }
    }

    fun detach() {
        val ctx = context
        if (ctx != null) {
            try {
                Wearable.getMessageClient(ctx).removeListener(messageListener)
                Wearable.getDataClient(ctx).removeListener(dataListener)
                Wearable.getCapabilityClient(ctx).removeListener(capabilityListener)
            } catch (e: Exception) {
            }
        }
        channel?.setMethodCallHandler(null)
        channel = null
        context = null
    }

    fun deliverMessage(path: String, data: String, from: String) {
        main.post {
            channel?.invokeMethod("message", mapOf("path" to path, "data" to data, "from" to from))
        }
    }

    fun deliverData(path: String, data: String) {
        main.post {
            channel?.invokeMethod("data", mapOf("path" to path, "data" to data))
        }
    }

    private fun send(ctx: Context, path: String?, data: String?, result: MethodChannel.Result) {
        if (path == null || data == null) {
            result.success(0)
            return
        }
        try {
            val bytes = data.toByteArray(Charsets.UTF_8)
            Wearable.getCapabilityClient(ctx)
                .getCapability(CAPABILITY, CapabilityClient.FILTER_REACHABLE)
                .addOnCompleteListener { capTask: Task<CapabilityInfo> ->
                    if (!capTask.isSuccessful) {
                        result.success(0)
                        return@addOnCompleteListener
                    }
                    val nodes = capTask.result?.nodes ?: emptySet()
                    if (nodes.isEmpty()) {
                        result.success(0)
                        return@addOnCompleteListener
                    }
                    val client = Wearable.getMessageClient(ctx)
                    val sends = nodes.map { client.sendMessage(it.id, path, bytes) }
                    Tasks.whenAllComplete(sends).addOnCompleteListener {
                        result.success(sends.count { it.isSuccessful })
                    }
                }
        } catch (e: Exception) {
            result.success(0)
        }
    }

    private fun put(ctx: Context, path: String?, data: String?, result: MethodChannel.Result) {
        if (path == null || data == null) {
            result.success(false)
            return
        }
        try {
            val request = PutDataRequest.create(path)
                .setData(data.toByteArray(Charsets.UTF_8))
                .setUrgent()
            Wearable.getDataClient(ctx).putDataItem(request)
                .addOnCompleteListener { result.success(it.isSuccessful) }
        } catch (e: Exception) {
            result.success(false)
        }
    }

    private fun items(ctx: Context, path: String?, result: MethodChannel.Result) {
        if (path == null) {
            result.success(emptyList<String>())
            return
        }
        try {
            val uri = Uri.Builder().scheme(PutDataRequest.WEAR_URI_SCHEME).path(path).build()
            Wearable.getDataClient(ctx).getDataItems(uri, DataClient.FILTER_LITERAL)
                .addOnCompleteListener { task ->
                    val out = ArrayList<String>()
                    val buffer = if (task.isSuccessful) task.result else null
                    if (buffer != null) {
                        try {
                            for (item in buffer) {
                                val bytes = item.data ?: continue
                                out.add(String(bytes, Charsets.UTF_8))
                            }
                        } finally {
                            buffer.release()
                        }
                    }
                    result.success(out)
                }
        } catch (e: Exception) {
            result.success(emptyList<String>())
        }
    }

    private fun peers(ctx: Context, result: MethodChannel.Result) {
        try {
            Wearable.getCapabilityClient(ctx)
                .getCapability(CAPABILITY, CapabilityClient.FILTER_REACHABLE)
                .addOnCompleteListener { task ->
                    result.success(if (task.isSuccessful) task.result?.nodes?.size ?: 0 else 0)
                }
        } catch (e: Exception) {
            result.success(0)
        }
    }

    private fun takePending(ctx: Context): List<Map<String, String>> {
        val prefs = ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        val out = ArrayList<Map<String, String>>()
        synchronized(this) {
            val raw = prefs.getString(KEY, null)
            if (raw != null) {
                try {
                    val arr = JSONArray(raw)
                    for (i in 0 until arr.length()) {
                        val o = arr.getJSONObject(i)
                        out.add(mapOf("path" to o.optString("path"), "data" to o.optString("data")))
                    }
                } catch (e: Exception) {
                }
            }
            prefs.edit().remove(KEY).apply()
        }
        return out
    }

    fun storePending(ctx: Context, path: String, data: String) {
        val prefs = ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        synchronized(this) {
            val arr = try {
                JSONArray(prefs.getString(KEY, "[]"))
            } catch (e: Exception) {
                JSONArray()
            }
            val list = ArrayList<JSONObject>()
            for (i in 0 until arr.length()) list.add(arr.getJSONObject(i))
            list.add(JSONObject().put("path", path).put("data", data))
            val kept = if (list.size > 20) list.subList(list.size - 20, list.size) else list
            val next = JSONArray()
            kept.forEach { next.put(it) }
            prefs.edit().putString(KEY, next.toString()).apply()
        }
    }
}
