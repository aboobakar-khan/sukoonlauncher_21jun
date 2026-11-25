package com.sukoon.launcher

import android.app.LocaleManager
import android.content.Context
import android.content.res.Configuration
import android.content.res.Resources
import android.os.Build
import android.os.LocaleList
import java.util.Locale

/** Shared by activities, services and alarm receivers, including cold starts. */
internal object NativeAppLocale {
    private const val PREFS = "FlutterSharedPreferences"
    private const val MODE = "flutter.app_locale_mode"
    private const val RESOLVED = "flutter.app_resolved_locale"
    private const val MIGRATED = "native_locale_migrated"

    /** Flutter/BCP-47 uses `id`; old Android/Java APIs may return `in`. */
    internal fun canonicalLanguage(languageTag: String?): String? =
        when (languageTag?.replace('_', '-')?.substringBefore('-')?.lowercase(Locale.ROOT)) {
            "en" -> "en"
            "ar" -> "ar"
            "id", "in" -> "id"
            else -> null
        }

    fun systemLocale(context: Context): Locale = if (Build.VERSION.SDK_INT >= 33) {
        context.getSystemService(LocaleManager::class.java).systemLocales[0]
    } else {
        @Suppress("DEPRECATION")
        if (Build.VERSION.SDK_INT >= 24) Resources.getSystem().configuration.locales[0]
        else Resources.getSystem().configuration.locale
    }

    fun mode(context: Context): String {
        val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        if (Build.VERSION.SDK_INT >= 33) {
            val manager = context.getSystemService(LocaleManager::class.java)
            // Migrate an existing pre-Android-13 preference once. Subsequently
            // the OS is authoritative, including a cleared (system) selection.
            if (!prefs.getBoolean(MIGRATED, false)) {
                val saved = canonicalLanguage(prefs.getString(MODE, "system"))
                if (manager.applicationLocales.isEmpty && saved != null) {
                    manager.applicationLocales = LocaleList.forLanguageTags(saved)
                }
                prefs.edit().putBoolean(MIGRATED, true).commit()
            }
            val code = manager.applicationLocales.let { if (it.isEmpty) null else it[0].language }
            return canonicalLanguage(code) ?: "system"
        }
        return canonicalLanguage(prefs.getString(MODE, "system")) ?: "system"
    }

    fun locale(context: Context): Locale {
        val selected = mode(context)
        val code = if (selected == "system") systemLocale(context).language else selected
        return Locale.forLanguageTag(canonicalLanguage(code) ?: "en")
    }

    fun wrap(context: Context): Context {
        val config = Configuration(context.resources.configuration)
        val selectedLocale = locale(context)
        config.setLocale(selectedLocale)
        config.setLayoutDirection(selectedLocale)
        return context.createConfigurationContext(config)
    }

    fun text(context: Context, id: Int, vararg args: Any): String {
        val localized = wrap(context)
        return if (args.isEmpty()) localized.getString(id) else localized.getString(id, *args)
    }

    fun quantity(context: Context, id: Int, count: Int): String =
        wrap(context).resources.getQuantityString(id, count, count)

    fun prayerName(context: Context, name: String): String = text(context, when (name.lowercase(Locale.ROOT)) {
        "fajr" -> R.string.prayer_fajr
        "dhuhr" -> R.string.prayer_dhuhr
        "asr" -> R.string.prayer_asr
        "maghrib" -> R.string.prayer_maghrib
        "isha" -> R.string.prayer_isha
        "sunrise" -> R.string.prayer_sunrise
        "suhoor" -> R.string.prayer_suhoor
        "iftar" -> R.string.prayer_iftar
        else -> R.string.prayer_generic
    })

    fun state(context: Context): Map<String, String> {
        val selected = mode(context)
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
            .putString(MODE, selected)
            .putString(RESOLVED, canonicalLanguage(locale(context).language) ?: "en").commit()
        return mapOf("mode" to selected, "systemLanguageTag" to systemLocale(context).toLanguageTag(), "packageName" to context.packageName)
    }

    fun set(context: Context, requested: String): Map<String, String> {
        val selected = canonicalLanguage(requested) ?: "system"
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
            .putString(MODE, selected).putBoolean(MIGRATED, true).commit()
        if (Build.VERSION.SDK_INT >= 33) {
            context.getSystemService(LocaleManager::class.java).applicationLocales =
                LocaleList.forLanguageTags(if (selected == "system") "" else selected)
        }
        refreshNotifications(context)
        return state(context)
    }

    fun refreshNotifications(context: Context) {
        AppBlockerService.getRunningInstance()?.refreshNotification()
        SukoonNotificationListenerService.updateHintNotification(context)
        AlarmBroadcastReceiver.refreshLocalizedNotification(context)
        refreshNotificationChannels(context)
    }

    /** Safe during process creation, before services restore their live state. */
    fun refreshNotificationChannels(context: Context) {
        if (Build.VERSION.SDK_INT >= 26) {
            val manager = context.getSystemService(android.app.NotificationManager::class.java)
            // Relabel even inactive channels. Only mutate their display metadata;
            // sound, importance, vibration and user preferences stay intact.
            val channels = listOf(
                Triple(AlarmBroadcastReceiver.CHANNEL_ADHAN, R.string.prayer_channel_name, R.string.prayer_channel_description),
                Triple(AppBlockerService.CHANNEL_ID, R.string.focus_channel_name, R.string.focus_channel_description),
                Triple(SukoonNotificationListenerService.HINT_CHANNEL_ID, R.string.filter_channel_name, R.string.filter_channel_description),
                // Channels also created by Flutter must update when Android's
                // per-app language changes while no Flutter engine is running.
                Triple("prayer_reminder", R.string.prayer_reminder_channel_name, R.string.prayer_reminder_channel_description),
                Triple("prayer_adhan", R.string.prayer_adhan_channel_name, R.string.prayer_adhan_channel_description),
                Triple("prayer_alarm_preview", R.string.prayer_preview_channel_name, R.string.prayer_preview_channel_description)
            )
            for ((id, name, description) in channels) {
                manager.getNotificationChannel(id)?.let { channel ->
                    channel.name = text(context, name)
                    channel.description = text(context, description)
                    manager.createNotificationChannel(channel)
                }
            }
        }
    }
}
