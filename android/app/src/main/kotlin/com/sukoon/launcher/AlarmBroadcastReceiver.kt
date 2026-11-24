package com.sukoon.launcher

import android.app.AlarmManager
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.IntentFilter
import androidx.core.content.ContextCompat
import android.content.Intent
import android.content.SharedPreferences
import android.database.ContentObserver
import android.media.AudioAttributes
import android.media.AudioManager
import android.media.MediaPlayer
import android.net.Uri
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import android.util.Log
import androidx.core.app.NotificationCompat

/**
 * AlarmBroadcastReceiver — entry-point for ALL native prayer alarms.
 *
 * Mode: "adhan" (only mode now)
 *   Shows a heads-up notification with a Dismiss action.
 *   Plays adhan_madinah.mp3 via MediaPlayer at ALARM stream volume.
 *   User stops sound by: pressing volume key, tapping Dismiss, or
 *   after 228 seconds (3m48s = full adhan length).
 */
class AlarmBroadcastReceiver : BroadcastReceiver() {

    companion object {
        private const val TAG = "AlarmBroadcastReceiver"

        // Notification channel
        const val CHANNEL_ADHAN = "prayer_adhan_native_v2" // v2 = no vibration

        // Intent extras
        const val EXTRA_PRAYER_NAME = "prayer_name"
        const val EXTRA_NOTIF_TYPE  = "notif_type"

        private const val ACTION = "com.sukoon.launcher.PRAYER_ALARM"

        // Static MediaPlayer so it survives across onReceive() calls and can
        // be stopped by the Dismiss PendingIntent.
        private var playbackContext: Context? = null
        private var screenOffReceiver: BroadcastReceiver? = null
        private var ringingPrayer: String? = null
        const val ACTION_ADHAN_STOPPED = "com.sukoon.launcher.ADHAN_STOPPED"
        private var adhanPlayer: MediaPlayer? = null
        private var adhanStopHandler: Handler? = null
        private var adhanStopRunnable: Runnable? = null

        /** ContentObserver that watches alarm volume — fires when volume button pressed */
        private var volumeObserver: ContentObserver? = null

        // PendingIntent request codes (one per prayer)
        val prayerRequestCodes = mapOf(
            "Fajr"    to 5000,
            "Dhuhr"   to 5001,
            "Asr"     to 5002,
            "Maghrib" to 5003,
            "Isha"    to 5004,
            "Sunrise" to 5005,
            "Suhoor"  to 5010,
            "Iftar"   to 5011,
        )
        val prayerNotificationIds = mapOf(
            "Fajr"    to 3000,
            "Dhuhr"   to 3001,
            "Asr"     to 3002,
            "Maghrib" to 3003,
            "Isha"    to 3004,
            "Sunrise" to 3005,
            "Suhoor"  to 3010,
            "Iftar"   to 3011,
        )

        // Action for the "Dismiss" button on adhan notifications
        const val ACTION_DISMISS_ADHAN = "com.sukoon.launcher.DISMISS_ADHAN"

        /** Schedule a native alarm that fires this receiver. */
        fun scheduleAlarm(
            context: Context,
            prayerName: String,
            triggerAtMillis: Long,
            notifType: String = "adhan",
            snooze: Boolean = false,
        ) {
            val am = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
            val pi = buildPendingIntent(context, prayerName, notifType, snooze)

            // setAlarmClock → survives Doze, shows alarm icon, guaranteed exact
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                if (am.canScheduleExactAlarms()) {
                    am.setAlarmClock(AlarmManager.AlarmClockInfo(triggerAtMillis, null), pi)
                } else {
                    am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, triggerAtMillis, pi)
                }
            } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                am.setAlarmClock(AlarmManager.AlarmClockInfo(triggerAtMillis, null), pi)
            } else {
                am.setExact(AlarmManager.RTC_WAKEUP, triggerAtMillis, pi)
            }
            Log.d(TAG, "Native [$notifType] alarm scheduled for $prayerName at $triggerAtMillis")
        }

        /** Cancel a previously scheduled alarm for this prayer. */
        fun cancelAlarm(context: Context, prayerName: String) {
            val am = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
            // Cancel both modes (we don't know which was scheduled)
            am.cancel(buildPendingIntent(context, prayerName, "adhan"))
            am.cancel(buildPendingIntent(context, prayerName, "adhan", true))
            Log.d(TAG, "Native alarm cancelled for $prayerName")
        }

        /** Refresh an existing alarm's copy without replaying or rescheduling it. */
        fun refreshLocalizedNotification(context: Context) {
            ringingPrayer?.let { AlarmBroadcastReceiver().showAdhanNotification(context, it) }
        }

        /** Stop any currently-playing adhan sound. Called by Dismiss action. */
        fun stopAdhanSound() {
            adhanStopRunnable?.let { adhanStopHandler?.removeCallbacks(it) }
            adhanStopRunnable = null
            adhanStopHandler = null
            val context = playbackContext
            val prayer = ringingPrayer
            playbackContext = null
            ringingPrayer = null
            val player = adhanPlayer
            adhanPlayer = null
            try { player?.setOnCompletionListener(null); player?.release() } catch (e: Exception) {
                Log.w(TAG, "Could not release adhan player", e)
            }
            if (context != null) {
                screenOffReceiver?.let { context.unregisterReceiver(it) }
                volumeObserver?.let { context.contentResolver.unregisterContentObserver(it) }
                if (prayer != null) {
                    context.getSystemService(NotificationManager::class.java).cancel(prayerNotificationIds[prayer] ?: 3000)
                    context.sendBroadcast(Intent(ACTION_ADHAN_STOPPED).setPackage(context.packageName)
                        .putExtra(EXTRA_PRAYER_NAME, prayer))
                }
            }
            screenOffReceiver = null
            volumeObserver = null
        }

        private fun buildPendingIntent(
            context: Context,
            prayerName: String,
            notifType: String,
            snooze: Boolean = false,
        ): PendingIntent {
            val intent = Intent(context, AlarmBroadcastReceiver::class.java).apply {
                action = ACTION
                putExtra(EXTRA_PRAYER_NAME, prayerName)
                putExtra(EXTRA_NOTIF_TYPE, notifType)
            }
            val flags = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M)
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            else PendingIntent.FLAG_UPDATE_CURRENT

            return PendingIntent.getBroadcast(
                context,
                (prayerRequestCodes[prayerName] ?: 5000) + (if (snooze) 100 else 0),
                intent,
                flags,
            )
        }

        private fun prefs(context: Context): SharedPreferences =
            context.getSharedPreferences("prayer_alarm_prefs", Context.MODE_PRIVATE)
    }

    override fun onReceive(context: Context, intent: Intent) {
        // Handle the Dismiss action from the adhan notification
        if (intent.action == ACTION_DISMISS_ADHAN) {
            val prayerName = intent.getStringExtra(EXTRA_PRAYER_NAME) ?: "Prayer"
            stopAdhanSound()
            val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
            nm.cancel(prayerNotificationIds[prayerName] ?: 3000)
            Log.d(TAG, "Adhan dismissed for $prayerName")
            return
        }

        val prayerName = intent.getStringExtra(EXTRA_PRAYER_NAME) ?: "Prayer"
        val notifType  = intent.getStringExtra(EXTRA_NOTIF_TYPE)  ?: "adhan"
        Log.d(TAG, "🕌 Native alarm fired: $prayerName [$notifType]")

        ensureChannels(context)

        // ── ADHAN MODE ──────────────────────────────────────────────────────
        // Show a heads-up notification + play adhan at ALARM stream volume.
        stopAdhanSound()
        showAdhanNotification(context, prayerName)
        playAdhanSound(context, prayerName)
    }

    // ── ADHAN MODE helpers ────────────────────────────────────────────────────

    private fun showAdhanNotification(context: Context, prayerName: String) {
        val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager

        val piFlags = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M)
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        else PendingIntent.FLAG_UPDATE_CURRENT

        // Dismiss PendingIntent — stops sound + cancels notification
        val dismissIntent = Intent(context, AlarmBroadcastReceiver::class.java).apply {
            action = ACTION_DISMISS_ADHAN
            putExtra(EXTRA_PRAYER_NAME, prayerName)
        }
        val dismissPi = PendingIntent.getBroadcast(
            context, (prayerNotificationIds[prayerName] ?: 3000) + 200, dismissIntent, piFlags)

        // Full-screen intent — launches SalahAlarmActivity on lock screen / screen-off
        val fullScreenIntent = Intent(context, SalahAlarmActivity::class.java).apply {
            putExtra(SalahAlarmActivity.EXTRA_PRAYER_NAME, prayerName)
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_NO_HISTORY)
        }
        val fullScreenPi = PendingIntent.getActivity(
            context,
            (prayerNotificationIds[prayerName] ?: 3000) + 300,
            fullScreenIntent,
            piFlags,
        )

        val notification = NotificationCompat.Builder(context, CHANNEL_ADHAN)
            .setSmallIcon(android.R.drawable.ic_lock_idle_alarm)
            .setContentTitle(NativeAppLocale.text(context, R.string.prayer_alarm_title, NativeAppLocale.prayerName(context, prayerName)))
            .setContentText(getPrayerMessage(context, prayerName))
            .setStyle(NotificationCompat.BigTextStyle().bigText(getPrayerMessage(context, prayerName)))
            .setPriority(NotificationCompat.PRIORITY_MAX)          // MAX so full-screen fires
            .setCategory(NotificationCompat.CATEGORY_ALARM)        // ALARM category
            .setVisibility(NotificationCompat.VISIBILITY_PUBLIC)
            .setAutoCancel(false)
            .setOngoing(true)                                       // can't be swiped away
            .addAction(android.R.drawable.ic_menu_close_clear_cancel, NativeAppLocale.text(context, R.string.prayer_stop_adhan), dismissPi)
            .setContentIntent(fullScreenPi)
            .setFullScreenIntent(fullScreenPi, true)               // ← full-screen intent
            .setTimeoutAfter(238_000L)
            .build()

        nm.notify(prayerNotificationIds[prayerName] ?: 3000, notification)
        Log.d(TAG, "Adhan notification shown for $prayerName (fullScreen=true)")
    }

    private fun playAdhanSound(context: Context, prayerName: String) {
        playbackContext = context.applicationContext
        ringingPrayer = prayerName

        try {
            val adhanUri = Uri.parse("android.resource://${context.packageName}/raw/adhan_madinah")
            val player = MediaPlayer()
            adhanPlayer = player
            player.apply {
                setAudioAttributes(
                    AudioAttributes.Builder()
                        .setUsage(AudioAttributes.USAGE_ALARM)
                        .setContentType(AudioAttributes.CONTENT_TYPE_MUSIC)
                        .build()
                )
                setDataSource(context, adhanUri)
                prepare()
                setVolume(1.0f, 1.0f)
                isLooping = false
            }

            player.setOnCompletionListener { if (adhanPlayer === it) stopAdhanSound() }
            val screenOff = object : BroadcastReceiver() {
                override fun onReceive(ctx: Context, intent: Intent) {
                    if (intent.action == Intent.ACTION_SCREEN_OFF && adhanPlayer === player) stopAdhanSound()
                }
            }
            ContextCompat.registerReceiver(context.applicationContext, screenOff,
                IntentFilter(Intent.ACTION_SCREEN_OFF), ContextCompat.RECEIVER_NOT_EXPORTED)
            screenOffReceiver = screenOff
            registerVolumeObserver(context.applicationContext, prayerName)
            player.start()

            // Safety auto-stop after 238 seconds
            val handler = Handler(Looper.getMainLooper())
            val stopRunnable = Runnable {
                stopAdhanSound()
                unregisterVolumeObserver(context)
                val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
                nm.cancel(prayerNotificationIds[prayerName] ?: 3000)
            }
            handler.postDelayed(stopRunnable, 238_000L)
            adhanStopHandler  = handler
            adhanStopRunnable = stopRunnable
            try { SalahAlarmActivity.launch(context, prayerName) } catch (e: Exception) { Log.w(TAG, "Using alarm notification", e) }

        } catch (e: Exception) {
            stopAdhanSound()
            Log.e(TAG, "Failed to play adhan: ${e.message}")
        }
    }

    /**
     * Register a ContentObserver on the alarm volume URI.
     * Fires whenever the alarm volume changes (i.e. volume button is pressed).
     * Stops adhan immediately on first change — mirrors how a real alarm respects
     * volume buttons even when the screen is off.
     */
    private fun registerVolumeObserver(context: Context, prayerName: String) {
        val handler = Handler(Looper.getMainLooper())
        val am = context.getSystemService(Context.AUDIO_SERVICE) as AudioManager
        // Snapshot the alarm volume RIGHT NOW so we can detect any change,
        // including pressing volume-down when already at the minimum (1→0).
        val snapshotVolume = am.getStreamVolume(AudioManager.STREAM_ALARM)

        val observer = object : ContentObserver(handler) {
            // Use -1 sentinel so we skip the very first callback that fires
            // synchronously upon registration on some ROMs.
            override fun onChange(selfChange: Boolean) {
                if (volumeObserver !== this || am.getStreamVolume(AudioManager.STREAM_ALARM) == snapshotVolume) return
                stopAdhanSound()
                unregisterVolumeObserver(context)
                val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
                nm.cancel(prayerNotificationIds[prayerName] ?: 3000)
            }
        }
        val volumeUri = Settings.System.getUriFor("volume_alarm")
        context.contentResolver.registerContentObserver(volumeUri, false, observer)
        volumeObserver = observer
        Log.d(TAG, "Volume observer registered (baseline alarm vol=$snapshotVolume)")
    }

    private fun unregisterVolumeObserver(context: Context) {
        volumeObserver?.let {
            try { context.contentResolver.unregisterContentObserver(it) } catch (_: Exception) {}
            volumeObserver = null
            Log.d(TAG, "Volume observer unregistered")
        }
    }


    // ── Channel + message helpers ─────────────────────────────────────────────

    private fun ensureChannels(context: Context) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return
        val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager

        // Delete old channels from previous installs
        try { nm.deleteNotificationChannel("prayer_alarm_wake") } catch (_: Exception) {}
        try { nm.deleteNotificationChannel("prayer_adhan_native") } catch (_: Exception) {}
        try { nm.deleteNotificationChannel("prayer_alarm_wake_v2") } catch (_: Exception) {}  // old fullscreen channel

        // Adhan notification channel v2 (NO vibration — MediaPlayer handles audio)
        if (nm.getNotificationChannel(CHANNEL_ADHAN) == null) {
            val ch = NotificationChannel(CHANNEL_ADHAN, NativeAppLocale.text(context, R.string.prayer_channel_name), NotificationManager.IMPORTANCE_HIGH).apply {
                description = NativeAppLocale.text(context, R.string.prayer_channel_description)
                enableVibration(false)          // ← NO vibration
                lockscreenVisibility = android.app.Notification.VISIBILITY_PUBLIC
                setSound(null, null)            // MediaPlayer plays adhan, not the channel
            }
            nm.createNotificationChannel(ch)
        } else {
            nm.getNotificationChannel(CHANNEL_ADHAN)?.let { channel ->
                channel.name = NativeAppLocale.text(context, R.string.prayer_channel_name)
                channel.description = NativeAppLocale.text(context, R.string.prayer_channel_description)
                nm.createNotificationChannel(channel)
            }
        }
    }

    private fun getPrayerMessage(context: Context, prayerName: String): String {
        val id = when (prayerName) {
            "Fajr" -> R.string.prayer_message_fajr
            "Dhuhr" -> R.string.prayer_message_dhuhr
            "Asr" -> R.string.prayer_message_asr
            "Maghrib" -> R.string.prayer_message_maghrib
            "Isha" -> R.string.prayer_message_isha
            "Suhoor" -> R.string.prayer_message_suhoor
            "Iftar" -> R.string.prayer_message_iftar
            else -> R.string.prayer_message_default
        }
        return NativeAppLocale.text(context, id, NativeAppLocale.prayerName(context, prayerName))
    }
}
