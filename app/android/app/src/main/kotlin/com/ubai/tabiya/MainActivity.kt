package com.ubai.tabiya

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.os.BatteryManager
import android.os.Build
import android.os.PowerManager
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger
        EventChannel(messenger, "tabiya/device").setStreamHandler(DeviceWatch(applicationContext))
        MethodChannel(messenger, "tabiya/screen").setMethodCallHandler { call, result ->
            if (call.method != "keepOn") return@setMethodCallHandler result.notImplemented()
            val flag = WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON
            if (call.arguments == true) window.addFlags(flag) else window.clearFlags(flag)
            result.success(null)
        }
    }
}

/** Tells the app how the phone is doing. The other side is `lib/engine/device.dart`. */
private class DeviceWatch(private val context: Context) : EventChannel.StreamHandler {
    private val power = context.getSystemService(Context.POWER_SERVICE) as PowerManager
    private var sink: EventChannel.EventSink? = null
    private var battery: Intent? = null
    private var heatListener: PowerManager.OnThermalStatusChangedListener? = null

    private val receiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context, intent: Intent) {
            if (intent.action == Intent.ACTION_BATTERY_CHANGED) battery = intent
            send()
        }
    }

    override fun onListen(arguments: Any?, events: EventChannel.EventSink) {
        onCancel(null)
        sink = events
        val filter = IntentFilter(Intent.ACTION_BATTERY_CHANGED)
        filter.addAction(PowerManager.ACTION_POWER_SAVE_MODE_CHANGED)
        // Both come from the system alone. The answer is the battery's last known state.
        battery = context.registerReceiver(receiver, filter)
        if (Build.VERSION.SDK_INT >= 29) {
            heatListener = PowerManager.OnThermalStatusChangedListener { send() }
                .also { power.addThermalStatusListener(context.mainExecutor, it) }
        }
        send()
    }

    override fun onCancel(arguments: Any?) {
        if (sink == null) return
        sink = null
        context.unregisterReceiver(receiver)
        if (Build.VERSION.SDK_INT >= 29) heatListener?.let(power::removeThermalStatusListener)
    }

    private fun send() {
        val level = battery?.getIntExtra(BatteryManager.EXTRA_LEVEL, -1) ?: -1
        val scale = battery?.getIntExtra(BatteryManager.EXTRA_SCALE, -1) ?: -1
        val heat = if (Build.VERSION.SDK_INT < 29) 0 else when (power.currentThermalStatus) {
            PowerManager.THERMAL_STATUS_NONE -> 0
            PowerManager.THERMAL_STATUS_LIGHT -> 1
            PowerManager.THERMAL_STATUS_MODERATE, PowerManager.THERMAL_STATUS_SEVERE -> 2
            else -> 3
        }
        sink?.success(
            mapOf(
                "heat" to heat,
                "savesPower" to power.isPowerSaveMode,
                "battery" to if (level < 0 || scale <= 0) null else level * 100 / scale,
                "isCharging" to ((battery?.getIntExtra(BatteryManager.EXTRA_PLUGGED, 0) ?: 0) != 0),
            )
        )
    }
}
