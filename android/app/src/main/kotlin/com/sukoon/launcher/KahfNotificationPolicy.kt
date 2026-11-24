package com.sukoon.launcher

import android.app.AutomaticZenRule
import android.app.NotificationManager
import android.content.ComponentName
import android.content.Context
import android.net.Uri
import android.os.Build
import android.service.notification.Condition
import android.service.notification.ZenPolicy

internal object KahfNotificationPolicy {
    private val condition = Uri.parse("condition://com.sukoon.launcher/kahf")

    fun apply(context: Context, active: Boolean) {
        val nm = context.getSystemService(NotificationManager::class.java)
        val prefs = context.getSharedPreferences("kahf_notification_policy", Context.MODE_PRIVATE)
        if (active) check(nm.isNotificationPolicyAccessGranted) { NativeAppLocale.text(context, R.string.kahf_permission_error) }
        if (Build.VERSION.SDK_INT >= 29) {
            if (!nm.isNotificationPolicyAccessGranted) return
            val existing = nm.automaticZenRules.entries.firstOrNull { it.value.conditionId == condition }
            if (!active) {
                if (existing != null) check(nm.removeAutomaticZenRule(existing.key))
                return
            }
            val policy = ZenPolicy.Builder().disallowAllSounds().hideAllVisualEffects()
                .allowMedia(true).allowCalls(ZenPolicy.PEOPLE_TYPE_ANYONE).build()
            val rule = AutomaticZenRule(NativeAppLocale.text(context, R.string.kahf_mode_title), null, ComponentName(context, MainActivity::class.java),
                condition, policy, NotificationManager.INTERRUPTION_FILTER_PRIORITY, true)
            val id = existing?.key ?: checkNotNull(nm.addAutomaticZenRule(rule))
            if (existing != null) check(nm.updateAutomaticZenRule(id, rule))
            nm.setAutomaticZenRuleState(id, Condition(condition, NativeAppLocale.text(context, R.string.kahf_mode_title), Condition.STATE_TRUE))
        } else {
            if (active) {
                val old = nm.notificationPolicy
                if (!prefs.contains("filter")) check(prefs.edit().putInt("filter", nm.currentInterruptionFilter)
                    .putInt("categories", old.priorityCategories).putInt("calls", old.priorityCallSenders)
                    .putInt("messages", old.priorityMessageSenders).putInt("visuals", old.suppressedVisualEffects).commit())
                nm.notificationPolicy = NotificationManager.Policy(NotificationManager.Policy.PRIORITY_CATEGORY_CALLS or
                    (if (Build.VERSION.SDK_INT >= 28) NotificationManager.Policy.PRIORITY_CATEGORY_MEDIA else 0),
                    NotificationManager.Policy.PRIORITY_SENDERS_ANY, old.priorityMessageSenders, if (Build.VERSION.SDK_INT >= 28) 511 else 3)
                nm.setInterruptionFilter(NotificationManager.INTERRUPTION_FILTER_PRIORITY)
            } else if (prefs.contains("filter") && nm.isNotificationPolicyAccessGranted) {
                nm.notificationPolicy = NotificationManager.Policy(prefs.getInt("categories", 0), prefs.getInt("calls", 0),
                    prefs.getInt("messages", 0), prefs.getInt("visuals", 0))
                nm.setInterruptionFilter(prefs.getInt("filter", NotificationManager.INTERRUPTION_FILTER_ALL))
                prefs.edit().clear().apply()
            }
        }
    }
}
