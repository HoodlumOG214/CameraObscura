package dev.consoledeck.update

import org.json.JSONObject
import java.io.ByteArrayOutputStream
import java.net.HttpURLConnection
import java.net.URL
import java.nio.charset.StandardCharsets

data class UpdateInfo(
    val versionCode: Long,
    val versionName: String,
    val httpsUrl: String,
    val notesEn: String,
    val notesId: String
)

class UpdateFeedClient(
    private val manifestUrl: String,
    private val fallbackDownloadUrl: String = ""
) {
    fun check(installedVersionCode: Long): UpdateInfo? {
        if (manifestUrl.isBlank() || !manifestUrl.startsWith("https://")) return null

        var conn: HttpURLConnection? = null
        return try {
            conn = (URL(manifestUrl).openConnection() as HttpURLConnection).apply {
                connectTimeout = 5000
                readTimeout = 5000
                useCaches = false
                setRequestProperty("Cache-Control", "no-cache")
            }
            if (conn.responseCode != HttpURLConnection.HTTP_OK) return null

            val out = ByteArrayOutputStream()
            conn.inputStream.use { input ->
                val buf = ByteArray(4096)
                var read: Int
                while (input.read(buf).also { read = it } != -1) {
                    if (out.size() + read > MAX_BYTES) return null
                    out.write(buf, 0, read)
                }
            }

            val json = JSONObject(out.toString(StandardCharsets.UTF_8.name()))
            val remoteCode = json.optLong("versionCode", -1L)
            if (remoteCode <= installedVersionCode) return null

            val rawUrl = json.optString("url", fallbackDownloadUrl)
            val safeUrl = if (rawUrl.startsWith("https://")) rawUrl else fallbackDownloadUrl
            if (safeUrl.isBlank()) return null

            val notes = json.optJSONObject("notes")
            val en = notes?.optString("en", "") ?: ""
            val id = notes?.optString("id", en) ?: en

            UpdateInfo(
                versionCode = remoteCode,
                versionName = json.optString("versionName", ""),
                httpsUrl = safeUrl,
                notesEn = en,
                notesId = id
            )
        } catch (_: Exception) {
            null
        } finally {
            conn?.disconnect()
        }
    }

    private companion object {
        const val MAX_BYTES = 65_536
    }
}
