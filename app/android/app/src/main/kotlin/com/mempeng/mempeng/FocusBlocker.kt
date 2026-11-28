package com.mempeng.mempeng

import android.app.AlarmManager
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.os.Build
import android.provider.Settings

/**
 * Mode Blokir Distraksi, Android part 1: mutes notifications by switching
 * Do Not Disturb to "alarms only" for the length of a focus session.
 *
 * Mempeng's own session-end tone uses the alarm stream, so it still plays.
 * The user's previous DND filter and policy are saved and restored on stop,
 * and an alarm restores them at the planned end even if the app is never
 * reopened. Emergency unlock calls [stop] and always succeeds.
 *
 * Not yet here (next step): per-app notification exceptions
 * (NotificationListenerService) and locking distracting apps
 * (Accessibility Service + overlay).
 */
object FocusBlocker {
    private const val PREFS = "mempeng_blocker"
    private const val KEY_ACTIVE = "active"
    private const val KEY_FILTER = "prevFilter"
    private const val KEY_CATS = "prevCategories"
    private const val KEY_CALLS = "prevCallSenders"
    private const val KEY_MSGS = "prevMessageSenders"

    private fun nm(c: Context) =
        c.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager

    fun hasPermission(c: Context): Boolean = nm(c).isNotificationPolicyAccessGranted

    fun requestPermission(c: Context) {
        val i = Intent(Settings.ACTION_NOTIFICATION_POLICY_ACCESS_SETTINGS)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        c.startActivity(i)
    }

    fun start(c: Context, endAtMillis: Long): Boolean {
        if (!hasPermission(c)) return false
        val nm = nm(c)
        val prefs = c.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        if (!prefs.getBoolean(KEY_ACTIVE, false)) {
            val p = nm.notificationPolicy
            prefs.edit()
                .putBoolean(KEY_ACTIVE, true)
                .putInt(KEY_FILTER, nm.currentInterruptionFilter)
                .putInt(KEY_CATS, p.priorityCategories)
                .putInt(KEY_CALLS, p.priorityCallSenders)
                .putInt(KEY_MSGS, p.priorityMessageSenders)
                .apply()
        }
        val alarmsOnly = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            NotificationManager.Policy.PRIORITY_CATEGORY_ALARMS
        } else 0
        nm.notificationPolicy = NotificationManager.Policy(alarmsOnly, 0, 0)
        nm.setInterruptionFilter(NotificationManager.INTERRUPTION_FILTER_PRIORITY)
        scheduleEnd(c, endAtMillis)
        return true
    }

    fun stop(c: Context) {
        cancelEnd(c)
        val prefs = c.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        if (!prefs.getBoolean(KEY_ACTIVE, false)) return
        if (hasPermission(c)) {
            val nm = nm(c)
            nm.notificationPolicy = NotificationManager.Policy(
                prefs.getInt(KEY_CATS, 0),
                prefs.getInt(KEY_CALLS, 0),
                prefs.getInt(KEY_MSGS, 0),
            )
            nm.setInterruptionFilter(
                prefs.getInt(KEY_FILTER, NotificationManager.INTERRUPTION_FILTER_ALL)
            )
        }
        prefs.edit().putBoolean(KEY_ACTIVE, false).apply()
    }

    private fun endIntent(c: Context) = PendingIntent.getBroadcast(
        c, 4201, Intent(c, BlockEndReceiver::class.java),
        PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
    )

    private fun scheduleEnd(c: Context, at: Long) {
        val am = c.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        val canExact = Build.VERSION.SDK_INT < Build.VERSION_CODES.S || am.canScheduleExactAlarms()
        if (canExact) {
            am.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, endIntent(c))
        } else {
            am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, endIntent(c))
        }
    }

    private fun cancelEnd(c: Context) {
        val am = c.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        am.cancel(endIntent(c))
    }
}

/** Restores Do Not Disturb when a session's planned end time passes. */
class BlockEndReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        FocusBlocker.stop(context)
    }
}
