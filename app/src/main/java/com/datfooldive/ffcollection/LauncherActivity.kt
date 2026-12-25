package com.datfooldive.ffcollection
import com.cameraobscura.R

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Color
import android.graphics.RenderEffect
import android.graphics.Shader
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Environment
import android.provider.Settings
import android.util.TypedValue
import android.view.Gravity
import android.view.KeyEvent
import android.view.View
import android.view.WindowInsets
import android.view.WindowInsetsController
import android.view.WindowManager
import android.view.animation.DecelerateInterpolator
import android.widget.Button
import android.widget.FrameLayout
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.TextView
import kotlin.math.min
import kotlin.math.roundToInt

class LauncherActivity : Activity(), SensorEventListener {
    private var accelSensor: Sensor? = null
    private var sensorManager: SensorManager? = null
    private lateinit var modals: LauncherModals
    private lateinit var playButton: Button
    private lateinit var titleView: TextView

    private val bgLayers = arrayOfNulls<ImageView>(GameCatalog.ALL.size)
    private val coverFrames = arrayOfNulls<FrameLayout>(GameCatalog.ALL.size)
    private val coverBorders = arrayOfNulls<View>(GameCatalog.ALL.size)

    private var storageRequested = false
    private var selectedIndex = 0
    private var lastLaunchedFolder = GameCatalog.FF1.folder
    private var tiltX = 0f
    private var tiltY = 0f
    private var baseShiftX = 0f

    override fun onAccuracyChanged(sensor: Sensor?, accuracy: Int) = Unit

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        CrashLogger.install(this, "Launcher")

        if (Build.VERSION.SDK_INT >= 30) {
            window.setDecorFitsSystemWindows(false)
        }
        window.addFlags(WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS)
        window.attributes = window.attributes.apply {
            layoutInDisplayCutoutMode = if (Build.VERSION.SDK_INT >= 30) {
                WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_ALWAYS
            } else {
                WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES
            }
        }

        sensorManager = (getSystemService(Context.SENSOR_SERVICE) as? SensorManager)?.also {
            accelSensor = it.getDefaultSensor(Sensor.TYPE_ACCELEROMETER)
        }

        setContentView(buildLauncherUi())
        hideSystemBars()
        applySelection(0, false)

        val prefs = getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
        if (!prefs.getBoolean(KEY_SEEN_GUIDE, false)) {
            prefs.edit().putBoolean(KEY_SEEN_GUIDE, true).apply()
            modals.showGuide()
        } else {
            requestStorageIfNeeded()
        }

        UpdateChecker.checkOnce(this) { info ->
            modals.showUpdate(info)
        }
    }

    override fun onResume() {
        super.onResume()
        hideSystemBars()
        CrashLogger.recordLastGameExit(this, lastLaunchedFolder)
        GameCatalog.ensureFoldersExist(this)
        refreshPlayButton()
        accelSensor?.let { sensor ->
            sensorManager?.registerListener(this, sensor, SensorManager.SENSOR_DELAY_GAME)
        }
    }

    override fun onPause() {
        super.onPause()
        sensorManager?.unregisterListener(this)
    }

    override fun onWindowFocusChanged(hasFocus: Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if (hasFocus) hideSystemBars()
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode == REQ_STORAGE) {
            GameCatalog.ensureFoldersExist(this)
            refreshPlayButton()
        }
    }

    override fun onKeyDown(keyCode: Int, event: KeyEvent): Boolean {
        if (::modals.isInitialized && modals.isOpen()) {
            if (keyCode == KeyEvent.KEYCODE_BACK || keyCode == KeyEvent.KEYCODE_ESCAPE || keyCode == KeyEvent.KEYCODE_BUTTON_B) {
                modals.dismiss()
            }
            return true
        }
        if (keyCode == KeyEvent.KEYCODE_DPAD_LEFT && selectedIndex > 0) {
            applySelection(selectedIndex - 1, true)
            return true
        }
        if (keyCode == KeyEvent.KEYCODE_DPAD_RIGHT && selectedIndex < GameCatalog.ALL.size - 1) {
            applySelection(selectedIndex + 1, true)
            return true
        }
        if (keyCode == KeyEvent.KEYCODE_BUTTON_A || keyCode == KeyEvent.KEYCODE_ENTER || keyCode == KeyEvent.KEYCODE_DPAD_CENTER) {
            launchSelected()
            return true
        }
        return super.onKeyDown(keyCode, event)
    }

    @Deprecated("Deprecated in Java")
    override fun onBackPressed() {
        if (::modals.isInitialized && modals.isOpen()) {
            modals.dismiss()
        } else {
            super.onBackPressed()
        }
    }

    override fun onSensorChanged(event: SensorEvent) {
        if (event.sensor.type != Sensor.TYPE_ACCELEROMETER) return
        val targetX = clamp(event.values[1] / 9.8f, -1f, 1f) * dp(18)
        val targetY = clamp((event.values[0] - 5f) / 9.8f, -1f, 1f) * dp(12)
        tiltX += (targetX - tiltX) * 0.08f
        tiltY += (targetY - tiltY) * 0.08f
        updateParallaxTransform()
    }

    private fun buildLauncherUi(): View {
        val dm = resources.displayMetrics
        val coverH = (min(dm.widthPixels, dm.heightPixels) * 0.68f).roundToInt()

        val root = FrameLayout(this).apply {
            setBackgroundColor(Color.parseColor("#08070B"))
        }

        for (i in GameCatalog.ALL.indices) {
            val bg = ImageView(this).apply {
                scaleType = ImageView.ScaleType.CENTER_CROP
                if (Build.VERSION.SDK_INT >= 31) {
                    setImageResource(GameCatalog.ALL[i].coverResId)
                    setRenderEffect(RenderEffect.createBlurEffect(18f, 18f, Shader.TileMode.CLAMP))
                } else {
                    setImageBitmap(createBlurredCover(GameCatalog.ALL[i].coverResId))
                }
                scaleX = 1.16f
                scaleY = 1.16f
                alpha = if (i == 0) 1f else 0f
            }
            root.addView(
                bg,
                FrameLayout.LayoutParams(
                    FrameLayout.LayoutParams.MATCH_PARENT,
                    FrameLayout.LayoutParams.MATCH_PARENT
                )
            )
            bgLayers[i] = bg
        }

        val scrim = View(this).apply {
            background = GradientDrawable(
                GradientDrawable.Orientation.TOP_BOTTOM,
                intArrayOf(1711670537, 939918601, -2012871415, -301595383)
            )
        }
        root.addView(
            scrim,
            FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT
            )
        )

        val content = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(36), dp(20), dp(36), dp(20))
        }

        val coversRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER
            clipChildren = false
            clipToPadding = false
        }

        for (i in GameCatalog.ALL.indices) {
            val coverW = (coverH * measureCoverAspect(GameCatalog.ALL[i].coverResId)).roundToInt()
            val frame = FrameLayout(this).apply {
                setBackgroundColor(Color.parseColor("#0B0A0E"))
                elevation = dp(8).toFloat()
            }
            frame.addView(
                ImageView(this).apply {
                    setImageResource(GameCatalog.ALL[i].coverResId)
                    scaleType = ImageView.ScaleType.FIT_XY
                },
                FrameLayout.LayoutParams(coverW, coverH)
            )
            val border = View(this).apply {
                background = GradientDrawable().apply {
                    setColor(0)
                    cornerRadius = 0f
                    setStroke(dp(2), Color.parseColor("#F0ECE6"))
                }
            }
            frame.addView(border, FrameLayout.LayoutParams(coverW, coverH))
            frame.setOnClickListener { applySelection(i, true) }

            val lp = LinearLayout.LayoutParams(coverW, coverH).apply {
                if (i > 0) leftMargin = dp(28)
            }
            coversRow.addView(frame, lp)
            coverFrames[i] = frame
            coverBorders[i] = border
        }

        content.addView(coversRow, LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f))

        val bottomBar = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
        }
        val bottomParams = LinearLayout.LayoutParams(
            LinearLayout.LayoutParams.MATCH_PARENT,
            LinearLayout.LayoutParams.WRAP_CONTENT
        ).apply { topMargin = dp(12) }

        titleView = TextView(this).apply {
            setTextColor(Color.parseColor("#F4F4F6"))
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 20f)
            typeface = Typeface.DEFAULT_BOLD
            isSingleLine = true
            setShadowLayer(8f, 0f, 2f, -16777216)
        }
        bottomBar.addView(titleView, LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f))

        playButton = Button(this).apply {
            text = "Play"
            isAllCaps = false
            typeface = Typeface.DEFAULT_BOLD
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 15f)
            setOnClickListener { launchSelected() }
        }
        bottomBar.addView(
            playButton,
            LinearLayout.LayoutParams(dp(156), dp(44)).apply { leftMargin = dp(16) }
        )
        content.addView(bottomBar, bottomParams)
        root.addView(
            content,
            FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT
            )
        )

        val cornerRow = LinearLayout(this).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            addView(makeCornerIconButton(R.drawable.ic_help) { modals.showGuide() })
            addView(View(this@LauncherActivity), LinearLayout.LayoutParams(dp(10), 1))
            addView(makeCornerIconButton(R.drawable.ic_info) { modals.showInfo() })
        }
        root.addView(
            cornerRow,
            FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.WRAP_CONTENT,
                FrameLayout.LayoutParams.WRAP_CONTENT
            ).apply {
                gravity = Gravity.TOP or Gravity.END
                topMargin = dp(18)
                rightMargin = dp(24)
            }
        )

        modals = LauncherModals(this, root) {
            hideSystemBars()
            requestStorageIfNeeded()
            refreshPlayButton()
        }
        return root
    }

    private fun makeCornerIconButton(resId: Int, onClick: View.OnClickListener): ImageView {
        return ImageView(this).apply {
            setImageResource(resId)
            scaleType = ImageView.ScaleType.FIT_CENTER
            val pad = dp(2)
            setPadding(pad, pad, pad, pad)
            setOnClickListener(onClick)
            layoutParams = LinearLayout.LayoutParams(dp(36), dp(36))
        }
    }

    private fun measureCoverAspect(resId: Int): Float {
        val opts = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        BitmapFactory.decodeResource(resources, resId, opts)
        return if (opts.outWidth <= 0 || opts.outHeight <= 0) {
            2f / 3f
        } else {
            opts.outWidth.toFloat() / opts.outHeight.toFloat()
        }
    }

    private fun applySelection(index: Int, animate: Boolean) {
        selectedIndex = index
        titleView.text = GameCatalog.ALL[selectedIndex].title
        refreshPlayButton()

        val targetShift = (if (index == 0) 1f else -1f) * dp(18)
        if (!animate) {
            baseShiftX = targetShift
            updateParallaxTransform()
        } else {
            val startShift = baseShiftX
            bgLayers[0]?.animate()?.setDuration(380L)?.setInterpolator(EASE)?.setUpdateListener { anim ->
                baseShiftX = startShift + (targetShift - startShift) * anim.animatedFraction
                updateParallaxTransform()
            }?.start()
        }

        for (i in GameCatalog.ALL.indices) {
            val selected = i == selectedIndex
            val bgAlpha = if (selected) 1f else 0f
            val scale = if (selected) 1.05f else 0.91f
            val coverAlpha = if (selected) 1f else 0.5f
            val borderAlpha = if (selected) 1f else 0f

            if (animate) {
                bgLayers[i]?.animate()?.alpha(bgAlpha)?.setDuration(380L)?.setInterpolator(EASE)?.start()
                coverFrames[i]?.animate()?.scaleX(scale)?.scaleY(scale)?.alpha(coverAlpha)?.setDuration(220L)?.setInterpolator(EASE)?.start()
                coverBorders[i]?.animate()?.alpha(borderAlpha)?.setDuration(200L)?.start()
            } else {
                bgLayers[i]?.alpha = bgAlpha
                coverFrames[i]?.scaleX = scale
                coverFrames[i]?.scaleY = scale
                coverFrames[i]?.alpha = coverAlpha
                coverBorders[i]?.alpha = borderAlpha
            }
            coverFrames[i]?.elevation = dp(if (selected) 14 else 3).toFloat()
        }
    }

    private fun updateParallaxTransform() {
        val tx = baseShiftX + tiltX
        val ty = tiltY
        for (bg in bgLayers) {
            bg?.translationX = tx
            bg?.translationY = ty
        }
    }

    private fun refreshPlayButton() {
        val status = GameCatalog.inspect(this, GameCatalog.ALL[selectedIndex])
        playButton.isEnabled = status.ready
        playButton.isClickable = status.ready
        playButton.background = GradientDrawable().apply {
            cornerRadius = 0f
            if (status.ready) {
                setColor(Color.parseColor("#9E1B24"))
                setStroke(dp(1), Color.parseColor("#D64B55"))
                playButton.setTextColor(-1)
            } else {
                setColor(Color.parseColor("#2A2830"))
                setStroke(dp(1), Color.parseColor("#3E3C47"))
                playButton.setTextColor(Color.parseColor("#6E6C78"))
            }
        }
    }

    private fun launchSelected() {
        val entry = GameCatalog.ALL[selectedIndex]
        val status = GameCatalog.inspect(this, entry)
        if (!status.ready) return
        lastLaunchedFolder = entry.folder
        startActivity(Intent(this, GameActivity::class.java).apply {
            putExtra(GameActivity.EXTRA_GAME_ID, entry.id)
            putExtra(GameActivity.EXTRA_GAME_DIR, status.directory.absolutePath)
        })
    }

    private fun createBlurredCover(resId: Int): Bitmap? {
        val opts = BitmapFactory.Options().apply {
            inSampleSize = 4
            inPreferredConfig = Bitmap.Config.ARGB_8888
        }
        val bmp = BitmapFactory.decodeResource(resources, resId, opts) ?: return null
        val w = bmp.width
        val h = bmp.height
        val pix = IntArray(w * h)
        val tmp = IntArray(w * h)
        bmp.getPixels(pix, 0, w, 0, 0, w, h)
        bmp.recycle()
        repeat(2) {
            boxBlurH(pix, tmp, w, h, 3)
            boxBlurV(tmp, pix, w, h, 3)
        }
        return Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888).apply {
            setPixels(pix, 0, w, 0, 0, w, h)
        }
    }

    private fun requestStorageIfNeeded() {
        if (storageRequested) return
        if (Build.VERSION.SDK_INT >= 30) {
            if (Environment.isExternalStorageManager()) return
            storageRequested = true
            startActivity(
                Intent(
                    Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,
                    Uri.parse("package:$packageName")
                )
            )
            return
        }
        if (checkSelfPermission("android.permission.READ_EXTERNAL_STORAGE") == 0 &&
            checkSelfPermission("android.permission.WRITE_EXTERNAL_STORAGE") == 0
        ) return
        storageRequested = true
        requestPermissions(
            arrayOf(
                "android.permission.READ_EXTERNAL_STORAGE",
                "android.permission.WRITE_EXTERNAL_STORAGE"
            ),
            REQ_STORAGE
        )
    }

    private fun hideSystemBars() {
        if (Build.VERSION.SDK_INT >= 30) {
            window.insetsController?.let { controller ->
                controller.hide(WindowInsets.Type.statusBars() or WindowInsets.Type.navigationBars())
                controller.systemBarsBehavior = WindowInsetsController.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE
            }
            return
        }
        @Suppress("DEPRECATION")
        window.decorView.systemUiVisibility = 5894
    }

    private fun dp(value: Int): Int =
        TypedValue.applyDimension(
            TypedValue.COMPLEX_UNIT_DIP,
            value.toFloat(),
            resources.displayMetrics
        ).roundToInt()

    companion object {
        private val EASE = DecelerateInterpolator(2f)
        private const val KEY_SEEN_GUIDE = "seen_install_guide"
        private const val PREFS_NAME = "ff_launcher_prefs"
        private const val REQ_STORAGE = 1001

        private fun clamp(v: Float, minV: Float, maxV: Float): Float =
            if (v < minV) minV else if (v > maxV) maxV else v

        private fun clampInt(v: Int, minV: Int, maxV: Int): Int =
            if (v < minV) minV else if (v > maxV) maxV else v

        private fun boxBlurH(src: IntArray, dst: IntArray, w: Int, h: Int, r: Int) {
            val div = r * 2 + 1
            for (y in 0 until h) {
                val off = y * w
                var sr = 0; var sg = 0; var sb = 0
                for (i in -r..r) {
                    val p = src[off + clampInt(i, 0, w - 1)]
                    sr += (p shr 16) and 255
                    sg += (p shr 8) and 255
                    sb += p and 255
                }
                for (x in 0 until w) {
                    dst[off + x] = -16777216 or ((sr / div) shl 16) or ((sg / div) shl 8) or (sb / div)
                    val p1 = src[off + clampInt(x + r + 1, 0, w - 1)]
                    val p2 = src[off + clampInt(x - r, 0, w - 1)]
                    sr += ((p1 shr 16) and 255) - ((p2 shr 16) and 255)
                    sg += ((p1 shr 8) and 255) - ((p2 shr 8) and 255)
                    sb += (p1 and 255) - (p2 and 255)
                }
            }
        }

        private fun boxBlurV(src: IntArray, dst: IntArray, w: Int, h: Int, r: Int) {
            val div = r * 2 + 1
            for (x in 0 until w) {
                var sr = 0; var sg = 0; var sb = 0
                for (i in -r..r) {
                    val p = src[clampInt(i, 0, h - 1) * w + x]
                    sr += (p shr 16) and 255
                    sg += (p shr 8) and 255
                    sb += p and 255
                }
                for (y in 0 until h) {
                    dst[y * w + x] = -16777216 or ((sr / div) shl 16) or ((sg / div) shl 8) or (sb / div)
                    val p1 = src[clampInt(y + r + 1, 0, h - 1) * w + x]
                    val p2 = src[clampInt(y - r, 0, h - 1) * w + x]
                    sr += ((p1 shr 16) and 255) - ((p2 shr 16) and 255)
                    sg += ((p1 shr 8) and 255) - ((p2 shr 8) and 255)
                    sb += (p1 and 255) - (p2 and 255)
                }
            }
        }
    }
}