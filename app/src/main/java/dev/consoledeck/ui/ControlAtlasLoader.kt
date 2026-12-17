package dev.consoledeck.ui

import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import dev.consoledeck.bridge.ControlAtlasSlot
import java.nio.ByteBuffer

object ControlAtlasLoader {
    private val LABELS = listOf(
        "A", "B", "X", "Y",
        "L1", "R1", "LT", "RT",
        "START", "SELECT", "DPAD", "STICK"
    )

    fun buildDefaultAtlas(sizePx: Int = 96): List<ControlAtlasSlot> {
        val bgPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            color = Color.argb(140, 24, 27, 34)
            style = Paint.Style.FILL
        }
        val ringPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            color = Color.argb(210, 199, 206, 219)
            style = Paint.Style.STROKE
            strokeWidth = 4f
        }
        val textPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            color = Color.WHITE
            textAlign = Paint.Align.CENTER
            textSize = sizePx * 0.28f
            isFakeBoldText = true
        }

        return LABELS.mapIndexed { index, label ->
            val bmp = Bitmap.createBitmap(sizePx, sizePx, Bitmap.Config.ARGB_8888)
            val canvas = Canvas(bmp)
            val r = sizePx / 2f
            canvas.drawCircle(r, r, r - 4f, bgPaint)
            canvas.drawCircle(r, r, r - 4f, ringPaint)

            val y = r - (textPaint.descent() + textPaint.ascent()) / 2f
            canvas.drawText(label, r, y, textPaint)

            val buf = ByteBuffer.allocate(bmp.byteCount)
            bmp.copyPixelsToBuffer(buf)
            bmp.recycle()

            ControlAtlasSlot(
                slotId = index,
                width = sizePx,
                height = sizePx,
                rgba8Bytes = buf.array()
            )
        }
    }
}
