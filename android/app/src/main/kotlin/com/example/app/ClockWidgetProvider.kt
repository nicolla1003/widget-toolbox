package com.example.app

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.SharedPreferences
import android.widget.RemoteViews
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/**
 * Android AppWidget provider for the Clock widget.
 *
 * Reads config written by home_widget (stored in "HomeWidgetPreferences")
 * and applies it to the RemoteViews layout.
 *
 * Keys must match HomeWidgetKeys in widget_constants.dart.
 */
class ClockWidgetProvider : AppWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        for (widgetId in appWidgetIds) {
            updateWidget(context, appWidgetManager, widgetId)
        }
    }

    companion object {
        private const val PREFS_NAME = "HomeWidgetPreferences"

        // Keys matching HomeWidgetKeys in widget_constants.dart
        private const val KEY_PALETTE  = "clock_palette"
        private const val KEY_FONT     = "clock_font"
        private const val KEY_SIZE     = "clock_size"
        private const val KEY_STYLE    = "clock_style"
        private const val KEY_SHOW_24H = "clock_show_24h"
        private const val KEY_SHOW_DATE = "clock_show_date"

        fun updateWidget(
            context: Context,
            appWidgetManager: AppWidgetManager,
            appWidgetId: Int
        ) {
            val prefs: SharedPreferences =
                context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)

            val styleIndex  = prefs.getInt(KEY_STYLE, 0)
            val show24h     = prefs.getBoolean(KEY_SHOW_24H, false)
            val showDate    = prefs.getBoolean(KEY_SHOW_DATE, true)
            val paletteIndex = prefs.getInt(KEY_PALETTE, 0)

            val views = RemoteViews(context.packageName, R.layout.clock_widget_layout)

            // Time
            val timeFmt = SimpleDateFormat(if (show24h) "HH:mm" else "hh:mm", Locale.getDefault())
            views.setTextViewText(R.id.clock_time, timeFmt.format(Date()))

            // Date
            if (showDate) {
                val dateFmt = SimpleDateFormat("EEE, MMM d", Locale.getDefault())
                views.setTextViewText(R.id.clock_date, dateFmt.format(Date()))
                views.setViewVisibility(R.id.clock_date, android.view.View.VISIBLE)
            } else {
                views.setViewVisibility(R.id.clock_date, android.view.View.GONE)
            }

            // Background tint from palette
            val bgColors = intArrayOf(
                0xFF0A0A1A.toInt(), // Midnight
                0xFF0A1628.toInt(), // Ocean
                0xFF1A0A0A.toInt(), // Sunset
                0xFF0A1A14.toInt(), // Forest
                0xFF14101E.toInt(), // Lavender
                0xFFFFFFFF.toInt(), // Minimal
                0xFF0A0A14.toInt(), // Neon
                0xFF1A1408.toInt(), // Earth
            )
            val accentColors = intArrayOf(
                0xFF6C5CE7.toInt(),
                0xFF0984E3.toInt(),
                0xFFE17055.toInt(),
                0xFF00B894.toInt(),
                0xFFA29BFE.toInt(),
                0xFFCCCCCC.toInt(),
                0xFFFF00FF.toInt(),
                0xFFC4A35A.toInt(),
            )
            val textColors = intArrayOf(
                0xFFFFFFFF.toInt(),
                0xFFE0F0FF.toInt(),
                0xFFFFE0D6.toInt(),
                0xFFD6FFF0.toInt(),
                0xFFE8E4FF.toInt(),
                0xFF222222.toInt(),
                0xFFFF88FF.toInt(),
                0xFFFFE8B8.toInt(),
            )

            val safeIdx = paletteIndex.coerceIn(0, bgColors.size - 1)
            views.setInt(R.id.clock_root, "setBackgroundColor", bgColors[safeIdx])
            views.setTextColor(R.id.clock_time, textColors[safeIdx])
            views.setTextColor(R.id.clock_date, accentColors[safeIdx])

            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
