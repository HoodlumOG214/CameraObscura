package dev.consoledeck.ui

import android.content.Context
import android.content.res.AssetManager
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.util.Log
import java.io.IOException
import java.nio.ByteBuffer

internal object ControlAtlasLoader {
    private const val CAMERA_BASE = 38
    private const val STYLE_BASE = 19
    private const val STYLE_DIR = "controls/common/ffstyle/"
    private const val TAG = "FF-Collection"

    private val ICON_FILES = arrayOf(
        "touch_stick_base.png",
        "touch_stick_cap.png",
        "retropad/dpad_up.png",
        "retropad/dpad_down.png",
        "retropad/dpad_left.png",
        "retropad/dpad_right.png",
        "retropad/button_a.png",
        "retropad/button_b.png",
        "retropad/button_x.png",
        "retropad/button_y.png",
        "retropad/button_l1.png",
        "retropad/button_r1.png",
        "retropad/button_l2.png",
        "retropad/button_r2.png",
        "retropad/button_l3.png",
        "retropad/button_r3.png",
        "retropad/button_start.png",
        "retropad/button_select.png",
        "retropad/hotkey_menu.png"
    )

    private val FF1_ICONS: Array<Array<String?>> = arrayOf(
        arrayOf("0", "stick_base", null),
        arrayOf("1", "stick_cap", null),
        arrayOf("6", "hand", "shutter"),
        arrayOf("7", "camera", "camera"),
        arrayOf("8", "run", "quickaim"),
        arrayOf("9", "menu", "quickturn"),
        arrayOf("10", "zoomin", "zoomin"),
        arrayOf("11", "zoomout", "zoomout"),
        arrayOf("12", "special", "special"),
        arrayOf("13", "shutter", "shutter"),
        arrayOf("16", "pause", "pause"),
        arrayOf("17", "map", "map")
    )

    private val FF2_ICONS: Array<Array<String?>> = arrayOf(
        arrayOf("0", "stick_base", null),
        arrayOf("1", "stick_cap", null),
        arrayOf("6", "hand", "switchlens"),
        arrayOf("7", "camera", "camera"),
        arrayOf("8", "run", "quickaim"),
        arrayOf("9", "menu", "special"),
        arrayOf("12", "film", "film"),
        arrayOf("13", "shutter", "shutter"),
        arrayOf("15", "quickturn", "quickturn"),
        arrayOf("16", "pause", "pause"),
        arrayOf("17", "map", "map")
    )

    @JvmStatic
    private external fun nativeUploadControlIcon(id: Int, width: Int, height: Int, pixels: ByteArray)

    fun loadAll(context: Context, gameFolder: String) {
        val assets = context.assets
        val options = BitmapFactory.Options().apply {
            inPreferredConfig = Bitmap.Config.ARGB_8888
            inPremultiplied = true
        }

        var retropadCount = 0
        for (i in ICON_FILES.indices) {
            val file = ICON_FILES[i]
            if (upload(assets, options, i, "controls/$gameFolder/$file", "controls/common/$file")) {
                retropadCount++
            } else {
                Log.w(TAG, "ControlAtlasLoader: missing icon $file")
            }
        }

        val styleIcons = if (gameFolder == "FatalFrame2") FF2_ICONS else FF1_ICONS
        var styleCount = 0
        for (row in styleIcons) {
            val baseIndex = row[0]!!.toInt()
            val normalName = row[1]
            if (normalName != null) {
                if (upload(assets, options, baseIndex + STYLE_BASE, "$STYLE_DIR$normalName.png")) {
                    styleCount++
                }
            }
            val cameraName = row[2]
            if (cameraName != null) {
                if (upload(assets, options, baseIndex + CAMERA_BASE, "$STYLE_DIR$cameraName.png")) {
                    styleCount++
                }
            }
        }

        Log.i(
            TAG,
            "ControlAtlasLoader: uploaded $retropadCount/${ICON_FILES.size} retropad and $styleCount icon-style PNGs for $gameFolder"
        )
    }

    private fun upload(
        assets: AssetManager,
        options: BitmapFactory.Options,
        id: Int,
        vararg paths: String
    ): Boolean {
        var bitmap = decodeFirst(assets, options, *paths) ?: return false
        if (bitmap.config != Bitmap.Config.ARGB_8888) {
            val copy = bitmap.copy(Bitmap.Config.ARGB_8888, false)
            bitmap.recycle()
            bitmap = copy ?: return false
        }
        val width = bitmap.width
        val height = bitmap.height
        val buffer = ByteBuffer.allocate(width * height * 4)
        bitmap.copyPixelsToBuffer(buffer)
        bitmap.recycle()
        nativeUploadControlIcon(id, width, height, buffer.array())
        return true
    }

    private fun decodeFirst(
        assets: AssetManager,
        options: BitmapFactory.Options,
        vararg paths: String
    ): Bitmap? {
        for (path in paths) {
            try {
                assets.open(path).use { input ->
                    val decoded = BitmapFactory.decodeStream(input, null, options)
                    if (decoded != null) {
                        return decoded
                    }
                }
            } catch (_: IOException) {
            }
        }
        return null
    }
}
