package com.gymmane.app

import android.Manifest
import android.annotation.SuppressLint
import android.app.Activity
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothGatt
import android.bluetooth.BluetoothGattCallback
import android.bluetooth.BluetoothGattCharacteristic
import android.bluetooth.BluetoothGattDescriptor
import android.bluetooth.BluetoothManager
import android.bluetooth.BluetoothProfile
import android.bluetooth.le.ScanFilter
import android.bluetooth.le.ScanResult
import android.companion.AssociationRequest
import android.companion.BluetoothLeDeviceFilter
import android.companion.CompanionDeviceManager
import android.content.Context
import android.content.Intent
import android.content.IntentSender
import android.content.pm.PackageManager
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.ParcelUuid
import android.os.Parcelable
import io.flutter.plugin.common.MethodChannel
import java.util.UUID

@SuppressLint("MissingPermission")
object StrapBridge {
    const val CHANNEL = "gymmane/strap"
    private const val PERMISSION_CODE = 4393
    private const val PAIR_CODE = 4394
    private val HR_SERVICE: UUID = UUID.fromString("0000180d-0000-1000-8000-00805f9b34fb")
    private val HR_MEASUREMENT: UUID = UUID.fromString("00002a37-0000-1000-8000-00805f9b34fb")
    private val CCCD: UUID = UUID.fromString("00002902-0000-1000-8000-00805f9b34fb")

    private val main = Handler(Looper.getMainLooper())
    private var channel: MethodChannel? = null
    private var pendingPermission: MethodChannel.Result? = null
    private var pendingPair: MethodChannel.Result? = null
    private var gatt: BluetoothGatt? = null
    private var wanted: String? = null
    private var app: Context? = null

    fun attach(activity: Activity, ch: MethodChannel) {
        channel = ch
        app = activity.applicationContext
        ch.setMethodCallHandler { call, result ->
            when (call.method) {
                "canPair" -> result.success(canPair(activity))
                "available" -> result.success(adapterOn(activity))
                "granted" -> result.success(granted(activity))
                "permission" -> ask(activity, result)
                "pair" -> pair(activity, result)
                "forget" -> {
                    forget(activity, call.arguments as? String)
                    result.success(null)
                }
                "start" -> result.success(start(activity, call.arguments as? String))
                "stop" -> {
                    stop()
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
    }

    fun onPermissionResult(requestCode: Int, grantResults: IntArray): Boolean {
        if (requestCode != PERMISSION_CODE) return false
        pendingPermission?.success(grantResults.firstOrNull() == PackageManager.PERMISSION_GRANTED)
        pendingPermission = null
        return true
    }

    fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != PAIR_CODE) return false
        val result = pendingPair ?: return true
        pendingPair = null
        if (resultCode != Activity.RESULT_OK || data == null) {
            result.success(null)
            return true
        }
        val picked: Parcelable? = if (Build.VERSION.SDK_INT >= 33) {
            data.getParcelableExtra(CompanionDeviceManager.EXTRA_DEVICE, Parcelable::class.java)
        } else {
            @Suppress("DEPRECATION") data.getParcelableExtra(CompanionDeviceManager.EXTRA_DEVICE)
        }
        val (device, label) = when (picked) {
            is ScanResult -> picked.device to picked.scanRecord?.deviceName
            is BluetoothDevice -> picked to null
            else -> null to null
        }
        if (device == null) {
            result.success(null)
            return true
        }
        val name = label ?: runCatching { device.name }.getOrNull()
        result.success(mapOf("id" to device.address, "name" to (name ?: "")))
        return true
    }

    private fun adapter(context: Context) =
        (context.getSystemService(Context.BLUETOOTH_SERVICE) as? BluetoothManager)?.adapter

    private fun adapterOn(context: Context) = adapter(context)?.isEnabled == true

    private fun canPair(context: Context) =
        Build.VERSION.SDK_INT >= 26 &&
            adapter(context) != null &&
            context.packageManager.hasSystemFeature(PackageManager.FEATURE_COMPANION_DEVICE_SETUP) &&
            context.packageManager.hasSystemFeature(PackageManager.FEATURE_BLUETOOTH_LE)

    private fun granted(context: Context) =
        Build.VERSION.SDK_INT < 31 ||
            context.checkSelfPermission(Manifest.permission.BLUETOOTH_CONNECT) == PackageManager.PERMISSION_GRANTED

    private fun ask(activity: Activity, result: MethodChannel.Result) {
        if (granted(activity)) {
            result.success(true)
            return
        }
        pendingPermission?.success(false)
        pendingPermission = result
        activity.requestPermissions(arrayOf(Manifest.permission.BLUETOOTH_CONNECT), PERMISSION_CODE)
    }

    private fun pair(activity: Activity, result: MethodChannel.Result) {
        if (!canPair(activity)) {
            result.success(null)
            return
        }
        val cdm = activity.getSystemService(CompanionDeviceManager::class.java)
        if (cdm == null) {
            result.success(null)
            return
        }
        pendingPair?.success(null)
        pendingPair = result
        val filter = BluetoothLeDeviceFilter.Builder()
            .setScanFilter(ScanFilter.Builder().setServiceUuid(ParcelUuid(HR_SERVICE)).build())
            .build()
        val request = AssociationRequest.Builder().addDeviceFilter(filter).setSingleDevice(false).build()
        val callback = object : CompanionDeviceManager.Callback() {
            @Deprecated("Deprecated in Java")
            override fun onDeviceFound(chooserLauncher: IntentSender) {
                try {
                    activity.startIntentSenderForResult(chooserLauncher, PAIR_CODE, null, 0, 0, 0)
                } catch (e: Exception) {
                    pendingPair?.success(null)
                    pendingPair = null
                }
            }

            override fun onFailure(error: CharSequence?) {
                pendingPair?.success(null)
                pendingPair = null
            }
        }
        try {
            @Suppress("DEPRECATION") cdm.associate(request, callback, main)
        } catch (e: Exception) {
            pendingPair?.success(null)
            pendingPair = null
        }
    }

    private fun forget(context: Context, id: String?) {
        if (id == null) return
        if (wanted == id) stop()
        if (Build.VERSION.SDK_INT < 26) return
        runCatching {
            @Suppress("DEPRECATION") context.getSystemService(CompanionDeviceManager::class.java)?.disassociate(id)
        }
    }

    private fun start(context: Context, id: String?): Boolean {
        if (id.isNullOrEmpty() || !granted(context) || !adapterOn(context)) return false
        stop()
        wanted = id
        return connect(context, id, false)
    }

    private fun connect(context: Context, id: String, auto: Boolean): Boolean {
        val device = runCatching { adapter(context)?.getRemoteDevice(id) }.getOrNull() ?: return false
        gatt = runCatching { device.connectGatt(context, auto, callback, BluetoothDevice.TRANSPORT_LE) }.getOrNull()
        return gatt != null
    }

    private fun stop() {
        wanted = null
        val g = gatt ?: return
        gatt = null
        runCatching {
            g.disconnect()
            g.close()
        }
    }

    private fun send(method: String, value: Any?) = main.post { channel?.invokeMethod(method, value) }

    private fun read(value: ByteArray?) {
        if (value == null || value.size < 2) return
        val sixteen = (value[0].toInt() and 1) == 1
        if (sixteen && value.size < 3) return
        val bpm = if (sixteen) (value[1].toInt() and 0xFF) or ((value[2].toInt() and 0xFF) shl 8) else value[1].toInt() and 0xFF
        if (bpm > 0) send("bpm", bpm)
    }

    private val callback = object : BluetoothGattCallback() {
        override fun onConnectionStateChange(g: BluetoothGatt, status: Int, newState: Int) {
            main.post { changed(g, newState) }
        }

        override fun onServicesDiscovered(g: BluetoothGatt, status: Int) {
            main.post { if (g == gatt) subscribe(g) }
        }

        override fun onCharacteristicChanged(g: BluetoothGatt, ch: BluetoothGattCharacteristic, value: ByteArray) {
            if (ch.uuid == HR_MEASUREMENT) read(value)
        }

        @Deprecated("Deprecated in Java")
        override fun onCharacteristicChanged(g: BluetoothGatt, ch: BluetoothGattCharacteristic) {
            if (Build.VERSION.SDK_INT >= 33) return
            @Suppress("DEPRECATION")
            if (ch.uuid == HR_MEASUREMENT) read(ch.value)
        }
    }

    private fun changed(g: BluetoothGatt, newState: Int) {
        if (g != gatt) {
            runCatching { g.close() }
            return
        }
        if (newState == BluetoothProfile.STATE_CONNECTED) {
            g.discoverServices()
            return
        }
        if (newState != BluetoothProfile.STATE_DISCONNECTED) return
        send("lost", null)
        runCatching { g.close() }
        gatt = null
        val id = wanted ?: return
        val context = app ?: return
        main.postDelayed({ if (wanted == id && gatt == null) connect(context, id, true) }, 2000)
    }

    private fun subscribe(g: BluetoothGatt) {
        val ch = g.getService(HR_SERVICE)?.getCharacteristic(HR_MEASUREMENT) ?: return
        g.setCharacteristicNotification(ch, true)
        val desc = ch.getDescriptor(CCCD) ?: return
        if (Build.VERSION.SDK_INT >= 33) {
            g.writeDescriptor(desc, BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE)
        } else {
            @Suppress("DEPRECATION")
            desc.value = BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE
            @Suppress("DEPRECATION")
            g.writeDescriptor(desc)
        }
    }
}
