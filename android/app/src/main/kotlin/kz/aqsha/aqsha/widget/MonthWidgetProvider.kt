package kz.aqsha.aqsha.widget

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.os.Bundle
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetProvider
import kz.aqsha.aqsha.R

/**
 * Средний виджет «Месяц»: потрачено и осталось (с общим бюджетом месяца),
 * ≈ N ₸ в день, полоса с риской темпа.
 */
class MonthWidgetProvider : HomeWidgetProvider() {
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
        val views = RemoteViews(context.packageName, R.layout.widget_month)
        val colors = snapshot.colors
        WidgetViews.frame(context, views, colors)
        val month = snapshot.month()
        if (month == null) {
            WidgetViews.text(views, R.id.month_title, context.getString(R.string.widget_open_app), colors.ink)
            views.setViewVisibility(R.id.month_bar, View.GONE)
            return views
        }
        WidgetViews.text(views, R.id.month_title, month.title, colors.ink)
        WidgetViews.text(views, R.id.month_days, month.days, colors.muted)
        WidgetViews.text(views, R.id.month_spent_label, month.spentLabel, colors.muted)
        WidgetViews.text(views, R.id.month_spent, month.spent, colors.ink)
        WidgetViews.text(views, R.id.month_left_label, month.leftLabel, colors.muted)
        WidgetViews.text(
            views,
            R.id.month_left,
            month.left,
            if (month.over) colors.error else colors.accentInk,
        )
        views.setViewVisibility(
            R.id.month_left_box,
            if (month.left.isEmpty()) View.INVISIBLE else View.VISIBLE,
        )
        WidgetViews.text(views, R.id.month_footer_left, month.footerLeft, colors.muted)
        WidgetViews.text(views, R.id.month_footer_right, month.footerRight, colors.muted)
        views.setViewVisibility(R.id.month_bar, View.VISIBLE)
        views.setImageViewBitmap(
            R.id.month_bar,
            WidgetBar.draw(
                widthPx = WidgetViews.barWidthPx(context, manager, id, 250, 14),
                heightPx = WidgetViews.dp(context, 10),
                progress = month.progress,
                track = colors.track,
                fill = if (month.over) colors.error else colors.accent,
                pace = month.pace,
                tick = colors.ink,
            ),
        )
        return views
    }
}
