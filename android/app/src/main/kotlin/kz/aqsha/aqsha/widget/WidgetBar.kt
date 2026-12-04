package kz.aqsha.aqsha.widget

import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.RectF

/**
 * Полоса прогресса картинкой: в RemoteViews нельзя менять цвета
 * ProgressBar на старых Android, а цвета — стиля Aqsha.
 */
object WidgetBar {
    /**
     * Полоса [widthPx]×[heightPx]: дорожка [track], заполнение [fill] на
     * долю [progress] (0…1) и, если [pace] ≥ 0, риска темпа цветом [tick].
     */
    fun draw(
        widthPx: Int,
        heightPx: Int,
        progress: Double,
        track: Int,
        fill: Int,
        pace: Double = -1.0,
        tick: Int = fill,
    ): Bitmap {
        val width = widthPx.coerceAtLeast(1)
        val height = heightPx.coerceAtLeast(1)
        val bitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bitmap)
        val paint = Paint(Paint.ANTI_ALIAS_FLAG)
        // Риска выше полосы: полоса — средние 60 % высоты, если риска есть.
        val barTop = if (pace >= 0) height * 0.2f else 0f
        val barBottom = if (pace >= 0) height * 0.8f else height.toFloat()
        val radius = (barBottom - barTop) / 2f

        paint.color = track
        canvas.drawRoundRect(RectF(0f, barTop, width.toFloat(), barBottom), radius, radius, paint)

        val share = progress.coerceIn(0.0, 1.0).toFloat()
        if (share > 0f) {
            paint.color = fill
            val right = (width * share).coerceAtLeast(radius * 2)
            canvas.drawRoundRect(RectF(0f, barTop, right, barBottom), radius, radius, paint)
        }

        if (pace >= 0) {
            paint.color = tick
            val x = (width * pace.coerceIn(0.0, 1.0)).toFloat()
            val half = (height * 0.08f).coerceAtLeast(1.5f)
            canvas.drawRoundRect(
                RectF(x - half, 0f, x + half, height.toFloat()),
                half,
                half,
                paint,
            )
        }
        return bitmap
    }
}
