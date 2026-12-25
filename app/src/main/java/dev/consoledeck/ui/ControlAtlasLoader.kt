package dev.consoledeck.ui

import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import dev.consoledeck.bridge.ControlAtlasSlot
import java.nio.ByteBuffer

object ControlAtlasLoader {
    // Matches libmain.so retropad slot order (0..18)
    private val LABELS = listOf(
        "",      // 0: touch_stick_base
        "",      // 1: touch_stick_cap
        "▲",     // 2: dpad_up
        "▼",     // 3: dpad_down
        "◀",     // 4: dpad_left
        "▶",     // 5: dpad_right
        "A",     // 6: button_a
        "B",     // 7: button_b
        "X",     // 8: button_x
        "Y",     // 9: button_y
        "L1",    // 10: button_l1
        "R1",    // 11: button_r1
        "L2",    // 12: button_l2
        "R2",    // 13: button_r2
        "L3",    // 14: button_l3
        "R3",    // 15: button_r3
        "START", // 16: button_start
        "MAP",   // 17: button_select
        "MENU"   // 18: hotkey_menu
    )

    fun buildDefaultAtlas(sizePx: Int = 96): List<ControlAtlasSlot> {
        val bgPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            color = Color.argb(140, 24, 27, 34)
            style = Paint.Style.FILL
        }
        val stickBasePaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            color = Color.argb(72, 24, 27, 34)
            style = Paint.Style.FILL
        }
        val stickCapPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            color = Color.argb(180, 199, 206, 219)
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
            isFakeBoldText = true
        }

        return LABELS.mapIndexed { index, label ->
            val bmp = Bitmap.createBitmap(sizePx, sizePx, Bitmap.Config.ARGB_8888)
            val canvas = Canvas(bmp)
            val r = sizePx / 2f
            when (index) {
                0 -> {
                    canvas.drawCircle(r, r, r - 4f, stickBasePaint)
                    canvas.drawCircle(r, r, r - 4f, ringPaint)
                }
                1 -> {
                    canvas.drawCircle(r, r, r * 0.65f, stickCapPaint)
                    canvas.drawCircle(r, r, r * 0.65f, ringPaint)
                }
                else -> {
                    canvas.drawCircle(r, r, r - 4f, bgPaint)
                    canvas.drawCircle(r, r, r - 4f, ringPaint)
                    textPaint.textSize = if (label.length >= 4) sizePx * 0.21f else sizePx * 0.30f
                    val y = r - (textPaint.descent() + textPaint.ascent()) / 2f
                    canvas.drawText(label, r, y, textPaint)
                }
            }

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
