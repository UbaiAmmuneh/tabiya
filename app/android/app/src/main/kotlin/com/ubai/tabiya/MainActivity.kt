package com.ubai.tabiya

import android.content.ActivityNotFoundException
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.graphics.Rect
import android.media.AudioAttributes
import android.media.SoundPool
import android.net.Uri
import android.os.BatteryManager
import android.os.Build
import android.os.Bundle
import android.os.PowerManager
import android.view.View
import android.view.WindowManager
import io.flutter.FlutterInjector
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var sounds: Sounds? = null
    private val reminders = Reminders(this)
    private val documents = Documents(this)

    override fun onCreate(state: Bundle?) {
        documents.recall(state)
        super.onCreate(state)
    }

    override fun onSaveInstanceState(state: Bundle) {
        super.onSaveInstanceState(state)
        documents.remember(state)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger
        EventChannel(messenger, "tabiya/device").setStreamHandler(DeviceWatch(applicationContext))
        MethodChannel(messenger, "tabiya/screen").setMethodCallHandler { call, result ->
            when (call.method) {
                "keepOn" -> {
                    val flag = WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON
                    if (call.arguments == true) window.addFlags(flag) else window.clearFlags(flag)
                }
                "keepTouches" -> keepTouches(call.arguments<List<Int>>())
                "openPage" -> return@setMethodCallHandler result.success(openPage(call.arguments as String))
                else -> return@setMethodCallHandler result.notImplemented()
            }
            result.success(null)
        }
        sounds = Sounds(applicationContext)
        MethodChannel(messenger, "tabiya/sound").setMethodCallHandler { call, result ->
            if (call.method != "play") return@setMethodCallHandler result.notImplemented()
            sounds?.play(call.arguments as String)
            result.success(null)
        }
        MethodChannel(messenger, "tabiya/reminders").setMethodCallHandler(reminders)
        MethodChannel(messenger, "tabiya/documents").setMethodCallHandler(documents)
    }

    /** The browser loads the page. The app itself never goes online. False if there is no browser. */
    private fun openPage(address: String): Boolean {
        val page = Uri.parse(address)
        if (page.scheme != "https") return false
        return try {
            startActivity(Intent(Intent.ACTION_VIEW, page).addCategory(Intent.CATEGORY_BROWSABLE))
            true
        } catch (_: ActivityNotFoundException) {
            false
        }
    }

    /**
     * Asks Android not to take a finger that slides inwards from the edge of these areas for its own "back".
     * Each has four numbers: left, top, right and bottom. Android grants 200 dp on each side in all.
     */
    private fun keepTouches(areas: List<Int>?) {
        if (Build.VERSION.SDK_INT < 29) return
        val view = findViewById<View>(FLUTTER_VIEW_ID) ?: return
        view.systemGestureExclusionRects =
            areas.orEmpty().chunked(4) { (left, top, right, bottom) -> Rect(left, top, right, bottom) }
    }

    override fun onResume() {
        super.onResume()
        Reminders.isAppOpen = true
        Reminders.clear(this)
    }

    override fun onPause() {
        Reminders.isAppOpen = false
        super.onPause()
    }

    override fun onRequestPermissionsResult(request: Int, permissions: Array<out String>, results: IntArray) {
        if (!reminders.answered(request)) super.onRequestPermissionsResult(request, permissions, results)
    }

    @Suppress("DEPRECATION", "OVERRIDE_DEPRECATION")
    override fun onActivityResult(request: Int, answer: Int, data: Intent?) {
        if (!documents.finished(request, answer, data)) super.onActivityResult(request, answer, data)
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        sounds?.release()
        sounds = null
        super.cleanUpFlutterEngine(flutterEngine)
    }
}

/** Plays the short sounds of the board. The other side is `lib/ui/feel.dart`. */
private class Sounds(private val context: Context) {
    // Like the sounds of the phone's own buttons: they mix with music, and are silent when the phone is.
    private val pool = SoundPool.Builder()
        .setMaxStreams(2)
        .setAudioAttributes(
            AudioAttributes.Builder()
                .setUsage(AudioAttributes.USAGE_ASSISTANCE_SONIFICATION)
                .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                .build()
        )
        .build()
        .apply { setOnLoadCompleteListener { _, id, status -> if (status == 0) start(id) } }
    private val loaded = mutableMapOf<String, Int>()

    /** A sound that is not loaded yet plays as soon as it is. */
    fun play(asset: String) {
        loaded[asset]?.let { return start(it) }
        val key = FlutterInjector.instance().flutterLoader().getLookupKeyForAsset(asset)
        loaded[asset] = context.assets.openFd(key).use { pool.load(it, 1) }
    }

    private fun start(id: Int) {
        pool.play(id, 1f, 1f, 1, 0, 1f)
    }

    fun release() = pool.release()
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
