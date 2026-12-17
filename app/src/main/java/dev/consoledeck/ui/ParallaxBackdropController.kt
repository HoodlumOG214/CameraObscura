package dev.consoledeck.ui

import android.content.Context
import android.graphics.Bitmap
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
    context: Context,
    private val target: ImageView
) : SensorEventListener {

    private val sensorManager = context.getSystemService(Context.SENSOR_SERVICE) as SensorManager
    private val accel = sensorManager.getDefaultSensor(Sensor.TYPE_ACCELEROMETER)
    private val maxOffsetPx = 24f

    init {
        target.scaleType = ImageView.ScaleType.CENTER_CROP
        target.scaleX = 1.08f
        target.scaleY = 1.08f
        target.setImageBitmap(buildFallbackCover())
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            target.setRenderEffect(
                RenderEffect.createBlurEffect(28f, 28f, Shader.TileMode.CLAMP)
            )
        } else {
            target.alpha = 0.42f
        }
    }

    fun updateAccent(seed: Int) {
        target.setImageBitmap(buildFallbackCover(seed))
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
        val tx = (event.values[0] / 9.81f).coerceIn(-1f, 1f) * maxOffsetPx
        val ty = (event.values[1] / 9.81f).coerceIn(-1f, 1f) * maxOffsetPx
        target.translationX = tx
        target.translationY = ty
    }

    override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) = Unit

    private fun buildFallbackCover(seed: Int = 0): Bitmap {
        val w = 160
        val h = 90
        val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(bmp)
        val c1 = if (seed % 2 == 0) Color.rgb(34, 18, 28) else Color.rgb(18, 28, 42)
        val c2 = if (seed % 2 == 0) Color.rgb(158, 27, 36) else Color.rgb(42, 74, 118)
        val paint = Paint().apply {
            shader = LinearGradient(0f, 0f, w.toFloat(), h.toFloat(), c1, c2, Shader.TileMode.CLAMP)
        }
        canvas.drawRect(0f, 0f, w.toFloat(), h.toFloat(), paint)
        return bmp
    }
}
