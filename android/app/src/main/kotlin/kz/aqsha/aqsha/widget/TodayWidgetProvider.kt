package kz.aqsha.aqsha.widget

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.os.Bundle
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetProvider
import kz.aqsha.aqsha.R

/** Малый виджет «Сегодня: потрачено N ₸, из ≈ M ₸». */
class TodayWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        val snapshot = WidgetSnapshot.read(context, widgetData)
        for (id in appWidgetIds) {
            appWidgetManager.updateAppWidget(id, build(context, appWidgetManager, id, snapshot))
        }
    }

    override fun onAppWidgetOptionsChanged(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetId: Int,
        newOptions: Bundle,
    ) {
        super.onAppWidgetOptionsChanged(context, appWidgetManager, appWidgetId, newOptions)
        onUpdate(context, appWidgetManager, intArrayOf(appWidgetId))
    }

    private fun build(
        context: Context,
        manager: AppWidgetManager,
        id: Int,
        snapshot: WidgetSnapshot,
    ): RemoteViews {
        val views = RemoteViews(context.packageName, R.layout.widget_today)
        val colors = snapshot.colors
        WidgetViews.frame(context, views, colors)
        val today = snapshot.today()
        if (today == null) {
            WidgetViews.text(views, R.id.today_label, context.getString(R.string.widget_open_app), colors.muted)
            WidgetViews.text(views, R.id.today_value, "—", colors.ink)
            views.setViewVisibility(R.id.today_bar, View.GONE)
            views.setViewVisibility(R.id.today_footer, View.GONE)
            return views
        }
        WidgetViews.text(views, R.id.today_label, today.label, colors.muted)
        WidgetViews.text(views, R.id.today_value, today.value, colors.ink)
        WidgetViews.text(views, R.id.today_footer, today.footer, colors.muted)
        if (today.progress < 0) {
            views.setViewVisibility(R.id.today_bar, View.GONE)
        } else {
            views.setViewVisibility(R.id.today_bar, View.VISIBLE)
            views.setImageViewBitmap(
                R.id.today_bar,
                WidgetBar.draw(
                    widthPx = WidgetViews.barWidthPx(context, manager, id, 110, 12),
                    heightPx = WidgetViews.dp(context, 5),
                    progress = today.progress,
                    track = colors.track,
                    fill = if (today.over) colors.error else colors.accent,
                ),
            )
        }
        return views
    }
}
