package com.ubai.tabiya

import android.Manifest
import android.app.Activity
import android.app.AlarmManager
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.Settings
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.util.Calendar
import org.json.JSONArray
import org.json.JSONObject

/** Notifications about moves that wait for review. The other side is `lib/phone/reminders.dart`. */
class Reminders(private val activity: Activity) : MethodChannel.MethodCallHandler {
    private var asking: MethodChannel.Result? = null

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "ask" -> ask(call.arguments as String, result)
            "areAllowed" -> result.success(areAllowed(activity))
            "openSettings" -> {
                activity.startActivity(settings())
                result.success(null)
            }
            "plan" -> {
                val group = call.argument<String>("group")!!
                val reminders = call.argument<List<Map<String, Any>>>("reminders")!!
                if (reminders.isNotEmpty()) prepare(activity, group)
                store(activity).edit().putString(PLAN, JSONArray(reminders.map(::JSONObject)).toString()).apply()
                wake(activity)
                result.success(null)
            }
            else -> result.notImplemented()
        }
    }

    private fun ask(group: String, result: MethodChannel.Result) {
        prepare(activity, group)
        // Before Android 13 nobody has to be asked.
        if (Build.VERSION.SDK_INT < 33 || areAllowed(activity)) return result.success(areAllowed(activity))
        asking?.success(false)
        asking = result
        activity.requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), REQUEST)
    }

    /** What the learner said to the phone's question. False when it was about something else. */
    fun answered(request: Int): Boolean {
        if (request != REQUEST) return false
        asking?.success(areAllowed(activity))
        asking = null
        return true
    }

    private fun settings(): Intent =
        if (Build.VERSION.SDK_INT >= 26) {
            Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
                .putExtra(Settings.EXTRA_APP_PACKAGE, activity.packageName)
        } else {
            Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.fromParts("package", activity.packageName, null))
        }

    companion object {
        const val REQUEST = 4101
        private const val PLAN = "plan"
        private const val CHANNEL = "reviews"
        private const val NOTIFICATION = 1

        /** Whoever has the app open sees what waits. */
        var isAppOpen = false

        private fun store(context: Context) = context.getSharedPreferences("reminders", Context.MODE_PRIVATE)

        private fun manager(context: Context) =
            context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager

        private fun areAllowed(context: Context): Boolean {
            val manager = manager(context)
            if (!manager.areNotificationsEnabled()) return false
            if (Build.VERSION.SDK_INT < 26) return true
            // Switched off for reminders alone.
            return manager.getNotificationChannel(CHANNEL)?.importance != NotificationManager.IMPORTANCE_NONE
        }

        private fun prepare(context: Context, group: String) {
            if (Build.VERSION.SDK_INT < 26) return
            manager(context).createNotificationChannel(
                NotificationChannel(CHANNEL, group, NotificationManager.IMPORTANCE_DEFAULT)
            )
        }

        fun clear(context: Context) = manager(context).cancel(NOTIFICATION)

        private fun plan(context: Context): List<JSONObject> {
            val plan = JSONArray(store(context).getString(PLAN, null) ?: return emptyList())
            return List(plan.length(), plan::getJSONObject)
        }

        /** The clock as it stands now, so 19:00 stays 19:00 in another time zone. */
        private fun timeOf(reminder: JSONObject): Long {
            val (year, month, day, hour, minute) = List(5, reminder.getJSONArray("at")::getInt)
            return Calendar.getInstance().apply {
                clear()
                set(year, month - 1, day, hour, minute)
            }.timeInMillis
        }

        /**
         * Asks the phone to call back at the next reminder. Only one is ever asked for. It may come some
         * minutes late, which saves the battery and needs no permission.
         */
        fun wake(context: Context) {
            val alarms = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
            val call = PendingIntent.getBroadcast(
                context,
                0,
                Intent(context, ReminderReceiver::class.java).setAction(ReminderReceiver.SHOW),
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )
            val now = System.currentTimeMillis()
            when (val next = plan(context).map(::timeOf).filter { it > now }.minOrNull()) {
                null -> alarms.cancel(call)
                else -> alarms.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, next, call)
            }
        }

        /** Shows the reminder whose time has just come. */
        fun show(context: Context) {
            if (isAppOpen || !areAllowed(context)) return
            val now = System.currentTimeMillis()
            // One that is hours late would come in the night.
            val reminder = plan(context).lastOrNull { timeOf(it) in now - 2 * 60 * 60 * 1000..now } ?: return
            val open = PendingIntent.getActivity(
                context,
                0,
                context.packageManager.getLaunchIntentForPackage(context.packageName),
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )
            @Suppress("DEPRECATION")
            val builder =
                if (Build.VERSION.SDK_INT >= 26) Notification.Builder(context, CHANNEL) else Notification.Builder(context)
            manager(context).notify(
                NOTIFICATION,
                builder
                    .setSmallIcon(R.drawable.ic_reminder)
                    .setContentTitle(reminder.getString("title"))
                    .setContentText(reminder.getString("text"))
                    .setContentIntent(open)
                    .setAutoCancel(true)
                    .build(),
            )
        }
    }
}

/** Called at the time of a reminder, and whenever the phone has forgotten what it was asked for. */
class ReminderReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action == SHOW) Reminders.show(context)
        Reminders.wake(context)
    }

    companion object {
        const val SHOW = "com.ubai.tabiya.SHOW_REMINDER"
    }
}
