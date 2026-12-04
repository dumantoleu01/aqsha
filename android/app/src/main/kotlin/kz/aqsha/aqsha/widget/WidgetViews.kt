package kz.aqsha.aqsha.widget

import android.appwidget.AppWidgetManager
import android.content.Context
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import kz.aqsha.aqsha.MainActivity
import kz.aqsha.aqsha.R

/** Общее для обоих виджетов: подложка, знак, тап и размеры полос. */
object WidgetViews {
    /** Подложка и знак «₸» в цветах стиля; тап — открыть Aqsha. */
    fun frame(context: Context, views: RemoteViews, colors: WidgetColors) {
        views.setInt(R.id.widget_bg, "setColorFilter", colors.surface)
        views.setInt(R.id.widget_logo_bg, "setColorFilter", colors.accent)
        views.setTextColor(R.id.widget_logo, colors.onAccent)
        views.setOnClickPendingIntent(
            R.id.widget_root,
            HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java),
        )
    }

    /** Текст или, если пусто, скрыть. */
    fun text(views: RemoteViews, id: Int, value: String, color: Int) {
        views.setTextViewText(id, value)
        views.setTextColor(id, color)
        views.setViewVisibility(id, if (value.isEmpty()) View.GONE else View.VISIBLE)
    }

    /**
     * Ширина полосы в пикселях: ширина виджета из настроек лаунчера минус
     * отступы [paddingDp] с двух сторон.
     */
    fun barWidthPx(
        context: Context,
        manager: AppWidgetManager,
        widgetId: Int,
        fallbackDp: Int,
        paddingDp: Int,
    ): Int {
        val options = manager.getAppWidgetOptions(widgetId)
        val widthDp = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, 0)
            .takeIf { it > 0 } ?: fallbackDp
        return dp(context, widthDp - paddingDp * 2)
    }

    fun dp(context: Context, value: Int): Int =
        (value * context.resources.displayMetrics.density).toInt()
}
