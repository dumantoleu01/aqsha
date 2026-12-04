package kz.aqsha.aqsha.widget

import android.content.Context
import android.content.SharedPreferences
import android.content.res.Configuration
import org.json.JSONException
import org.json.JSONObject
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Locale

/** Цвета выбранного стиля Aqsha для текущей темы (ARGB). */
data class WidgetColors(
    val surface: Int,
    val ink: Int,
    val muted: Int,
    val accent: Int,
    val accentInk: Int,
    val onAccent: Int,
    val track: Int,
    val error: Int,
)

/** «Сегодня»: подпись, сумма, полоса (-1 — нет) и «из ≈ N ₸». */
data class TodayData(
    val label: String,
    val value: String,
    val footer: String,
    val progress: Double,
    val over: Boolean,
)

/** «Месяц»: заголовок, потрачено / осталось, полоса и риска темпа (-1 — нет). */
data class MonthData(
    val title: String,
    val days: String,
    val spentLabel: String,
    val spent: String,
    val leftLabel: String,
    val left: String,
    val over: Boolean,
    val progress: Double,
    val pace: Double,
    val footerLeft: String,
    val footerRight: String,
)

/**
 * Снимок, который пишет Dart (`HomeWidgetSync`) под ключом [KEY]: готовые
 * строки на языке интерфейса и цвета стиля. Контракт — docs/home-widget.md.
 *
 * Если снимок сделан не сегодня (приложение не открывали), «Сегодня»
 * показывает ноль: назавтра — с «из ≈ N» на завтра, позже — без него.
 */
class WidgetSnapshot private constructor(
    private val json: JSONObject?,
    val colors: WidgetColors,
) {
    val isEmpty: Boolean get() = json == null

    fun today(): TodayData? {
        val root = json ?: return null
        val today = root.optJSONObject("today") ?: return null
        val date = root.optString("date")
        val label = today.optString("label")
        if (date == dayKey(0)) {
            return TodayData(
                label = label,
                value = today.optString("value"),
                footer = today.optString("footer"),
                progress = today.optDouble("progress", -1.0),
                over = today.optBoolean("over"),
            )
        }
        // Снимок вчерашний или старше: сегодня ещё ничего не потрачено.
        val next = if (date == dayKey(-1)) today.optString("nextFooter") else ""
        return TodayData(
            label = label,
            value = today.optString("zero"),
            footer = next,
            progress = if (next.isEmpty()) -1.0 else 0.0,
            over = false,
        )
    }

    fun month(): MonthData? {
        val month = json?.optJSONObject("month") ?: return null
        return MonthData(
            title = month.optString("title"),
            days = month.optString("days"),
            spentLabel = month.optString("spentLabel"),
            spent = month.optString("spent"),
            leftLabel = month.optString("leftLabel"),
            left = month.optString("left"),
            over = month.optBoolean("over"),
            progress = month.optDouble("progress", -1.0),
            pace = month.optDouble("pace", -1.0),
            footerLeft = month.optString("footerLeft"),
            footerRight = month.optString("footerRight"),
        )
    }

    companion object {
        /** Ключ снимка в HomeWidgetPreferences. */
        const val KEY = "aqsha_widget"

        fun read(context: Context, prefs: SharedPreferences): WidgetSnapshot {
            val json = prefs.getString(KEY, null)?.let { raw ->
                try {
                    JSONObject(raw)
                } catch (e: JSONException) {
                    null
                }
            }
            val night = (context.resources.configuration.uiMode and
                Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES
            val dark = when (json?.optString("theme")) {
                "dark" -> true
                "light" -> false
                else -> night
            }
            val palette = json?.optJSONObject("colors")
                ?.optJSONObject(if (dark) "dark" else "light")
            return WidgetSnapshot(json, colorsOf(palette, dark))
        }

        /** Цвета из снимка; нет снимка — «Түн» (стиль по умолчанию). */
        private fun colorsOf(palette: JSONObject?, dark: Boolean): WidgetColors {
            val fallback = if (dark) TUN_DARK else TUN_LIGHT
            if (palette == null) return fallback
            fun color(key: String, default: Int): Int =
                if (palette.has(key)) palette.optLong(key).toInt() else default
            return WidgetColors(
                surface = color("surface", fallback.surface),
                ink = color("ink", fallback.ink),
                muted = color("muted", fallback.muted),
                accent = color("accent", fallback.accent),
                accentInk = color("accentInk", fallback.accentInk),
                onAccent = color("onAccent", fallback.onAccent),
                track = color("track", fallback.track),
                error = color("error", fallback.error),
            )
        }

        /** Дата `гггг-мм-дд` со сдвигом [days] от сегодня. */
        private fun dayKey(days: Int): String {
            val calendar = Calendar.getInstance()
            calendar.add(Calendar.DAY_OF_YEAR, days)
            return SimpleDateFormat("yyyy-MM-dd", Locale.US).format(calendar.time)
        }

        private val TUN_LIGHT = WidgetColors(
            surface = 0xFFFFFFFF.toInt(),
            ink = 0xFF0B1324.toInt(),
            muted = 0xFF5B6880.toInt(),
            accent = 0xFF0A84D6.toInt(),
            accentInk = 0xFF0A4C7E.toInt(),
            onAccent = 0xFFFFFFFF.toInt(),
            track = 0xFFEAF0F8.toInt(),
            error = 0xFFD93A4A.toInt(),
        )

        private val TUN_DARK = WidgetColors(
            surface = 0xFF121A2A.toInt(),
            ink = 0xFFEEF3FF.toInt(),
            muted = 0xFF8A97B3.toInt(),
            accent = 0xFF4CC3FF.toInt(),
            accentInk = 0xFF9ADCFF.toInt(),
            onAccent = 0xFF0A0F1A.toInt(),
            track = 0xFF1A2438.toInt(),
            error = 0xFFFF6B7A.toInt(),
        )
    }
}
