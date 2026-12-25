package dev.consoledeck.ui

import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.LinearGradient
import android.graphics.Paint
import android.graphics.RenderEffect
import android.graphics.Shader
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.os.Build
import android.widget.ImageView

class ParallaxBackdropController(
    private val context: Context,
    private val target: ImageView
) : SensorEventListener {

    private val sensorManager = context.getSystemService(Context.SENSOR_SERVICE) as SensorManager
    private val accel = sensorManager.getDefaultSensor(Sensor.TYPE_ACCELEROMETER)
    private val maxOffsetPx = 28f
    private var currentResId: Int = 0
    private var smoothX = 0f
    private var smoothY = 0f
    private val blurCache = mutableMapOf<Int, Bitmap>()

    init {
        target.scaleType = ImageView.ScaleType.CENTER_CROP
        target.scaleX = 1.14f
        target.scaleY = 1.14f
        target.setImageBitmap(buildFallbackCover())
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            target.setRenderEffect(
                RenderEffect.createBlurEffect(26f, 26f, Shader.TileMode.CLAMP)
            )
        }
    }

    fun setCoverRes(resId: Int) {
        if (resId == currentResId || resId == 0) return
        currentResId = resId
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            target.animate()
                .alpha(0.35f)
                .setDuration(120)
                .withEndAction {
                    target.setImageResource(resId)
                    target.animate().alpha(1f).setDuration(260).start()
                }
                .start()
        } else {
            val blurred = blurCache.getOrPut(resId) { createSoftBlur(resId) ?: buildFallbackCover() }
            target.setImageBitmap(blurred)
            target.alpha = 0.72f
        }
    }

    fun start() {
        accel?.let {
            sensorManager.registerListener(this, it, SensorManager.SENSOR_DELAY_UI)
        }
    }

    fun stop() {
        sensorManager.unregisterListener(this)
    }

    override fun onSensorChanged(event: SensorEvent) {
        val targetX = (event.values[1] / 9.81f).coerceIn(-1f, 1f) * maxOffsetPx
        val targetY = ((event.values[0] - 4.5f) / 9.81f).coerceIn(-1f, 1f) * (maxOffsetPx * 0.65f)
        smoothX += (targetX - smoothX) * 0.1f
        smoothY += (targetY - smoothY) * 0.1f
        target.translationX = smoothX
        target.translationY = smoothY
    }

    override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) = Unit

    private fun createSoftBlur(resId: Int): Bitmap? {
        val opts = BitmapFactory.Options().apply {
            inSampleSize = 8
            inPreferredConfig = Bitmap.Config.ARGB_8888
        }
        val raw = BitmapFactory.decodeResource(context.resources, resId, opts) ?: return null
        val w = raw.width
        val h = raw.height
        val src = IntArray(w * h)
        val tmp = IntArray(w * h)
        raw.getPixels(src, 0, w, 0, 0, w, h)
        raw.recycle()
        repeat(2) {
            boxBlurH(src, tmp, w, h, 3)
            boxBlurV(tmp, src, w, h, 3)
        }
        return Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888).apply {
            setPixels(src, 0, w, 0, 0, w, h)
        }
    }

    private fun boxBlurH(src: IntArray, dst: IntArray, w: Int, h: Int, r: Int) {
        val div = r * 2 + 1
        for (y in 0 until h) {
            val row = y * w
            for (x in 0 until w) {
                var rr = 0
                var gg = 0
                var bb = 0
                for (k in -r..r) {
                    val c = src[row + (x + k).coerceIn(0, w - 1)]
                    rr += (c ushr 16) and 0xFF
                    gg += (c ushr 8) and 0xFF
                    bb += c and 0xFF
                }
                dst[row + x] = (0xFF shl 24) or ((rr / div) shl 16) or ((gg / div) shl 8) or (bb / div)
            }
        }
    }

    private fun boxBlurV(src: IntArray, dst: IntArray, w: Int, h: Int, r: Int) {
        val div = r * 2 + 1
        for (x in 0 until w) {
            for (y in 0 until h) {
                var rr = 0
                var gg = 0
                var bb = 0
                for (k in -r..r) {
                    val c = src[(y + k).coerceIn(0, h - 1) * w + x]
                    rr += (c ushr 16) and 0xFF
                    gg += (c ushr 8) and 0xFF
                    bb += c and 0xFF
                }
                dst[y * w + x] = (0xFF shl 24) or ((rr / div) shl 16) or ((gg / div) shl 8) or (bb / div)
            }
        }
    }

    private fun buildFallbackCover(): Bitmap {
        val w = 160
        val h = 90
        val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bmp)
        val paint = Paint().apply {
            shader = LinearGradient(
                0f, 0f, w.toFloat(), h.toFloat(),
                Color.rgb(26, 8, 36),
                Color.rgb(78, 12, 32),
                Shader.TileMode.CLAMP
            )
        }
        canvas.drawRect(0f, 0f, w.toFloat(), h.toFloat(), paint)
        return bmp
    }
}
