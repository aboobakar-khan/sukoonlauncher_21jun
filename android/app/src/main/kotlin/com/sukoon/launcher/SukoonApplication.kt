package com.sukoon.launcher

import android.app.Application
import android.content.res.Configuration

/** Keeps background Flutter isolates in sync even when no activity is running. */
class SukoonApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        NativeAppLocale.state(this)
        // Android can change the per-app language while this process is stopped.
        // Relabel existing channels on the next cold start without posting or
        // cancelling notifications before their services have restored state.
        NativeAppLocale.refreshNotificationChannels(this)
    }

    override fun onConfigurationChanged(newConfig: Configuration) {
        super.onConfigurationChanged(newConfig)
        NativeAppLocale.state(this)
        NativeAppLocale.refreshNotifications(this)
    }
}
