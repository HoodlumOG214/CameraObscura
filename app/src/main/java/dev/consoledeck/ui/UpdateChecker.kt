package dev.consoledeck.ui

import android.app.Activity
import android.content.Context
import android.net.ConnectivityManager
import android.net.NetworkCapabilities
import org.json.JSONObject
import java.io.ByteArrayOutputStream
import java.net.HttpURLConnection
import java.net.URL
import java.nio.charset.StandardCharsets

internal object UpdateChecker {
    const val DEFAULT_DOWNLOAD_URL =
        "https://github.com/HoodlumOG214/CameraObscura/releases/latest"
    const val UPDATE_URL =
        "https://raw.githubusercontent.com/HoodlumOG214/CameraObscura/refs/heads/main/update.json"

    private var checkedThisProcess = false

    fun interface Callback {
        fun onUpdateAvailable(info: Info)
    }

    class Info(
        val versionCode: Long,
        val versionName: String,
        val url: String,
        val notesEn: String,
        val notesId: String
    )

    fun checkOnce(activity: Activity, callback: Callback) {
        if (checkedThisProcess) {
            return
        }
        checkedThisProcess = true
        val appContext = activity.applicationContext
        if (!isOnline(appContext)) {
            return
        }
        val installedVersion = installedVersionCode(appContext)
        if (installedVersion <= 0L) {
            return
        }
        Thread({
            val info = fetch() ?: return@Thread
            if (info.versionCode <= installedVersion) {
                return@Thread
            }
            activity.runOnUiThread {
                if (!activity.isFinishing && !activity.isDestroyed) {
                    callback.onUpdateAvailable(info)
                }
            }
        }, "FF-UpdateCheck").apply {
            isDaemon = true
            start()
        }
    }

    private fun isOnline(context: Context): Boolean {
        return try {
            val cm = context.getSystemService(Context.CONNECTIVITY_SERVICE) as? ConnectivityManager
                ?: return false
            val network = cm.activeNetwork ?: return false
            val caps = cm.getNetworkCapabilities(network) ?: return false
            caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
        } catch (_: Exception) {
            false
        }
    }

    private fun installedVersionCode(context: Context): Long {
        return try {
            context.packageManager.getPackageInfo(context.packageName, 0).longVersionCode
        } catch (_: Exception) {
            -1L
        }
    }

    private fun fetch(): Info? {
        var conn: HttpURLConnection? = null
        return try {
            conn = (URL(UPDATE_URL).openConnection() as HttpURLConnection).apply {
                connectTimeout = 5000
                readTimeout = 5000
                useCaches = false
                setRequestProperty("Cache-Control", "no-cache")
            }
            if (conn.responseCode != 200) {
                return null
            }
            val out = ByteArrayOutputStream()
            conn.inputStream.use { input ->
                val buffer = ByteArray(4096)
                while (true) {
                    val read = input.read(buffer)
                    if (read <= 0 || out.size() >= 65536) {
                        break
                    }
                    out.write(buffer, 0, read)
                }
            }
            val json = JSONObject(String(out.toByteArray(), StandardCharsets.UTF_8))
            val versionCode = json.optLong("versionCode", -1L)
            if (versionCode <= 0L) {
                return null
            }
            val rawUrl = json.optString("url", DEFAULT_DOWNLOAD_URL)
            val url = if (rawUrl.startsWith("https://")) rawUrl else DEFAULT_DOWNLOAD_URL
            val notes = json.optJSONObject("notes")
            val notesEn = notes?.optString("en", "") ?: ""
            val notesId = notes?.optString("id", notesEn) ?: ""
            Info(versionCode, json.optString("versionName", ""), url, notesEn, notesId)
        } catch (_: Exception) {
            null
        } finally {
            conn?.disconnect()
        }
    }
}
