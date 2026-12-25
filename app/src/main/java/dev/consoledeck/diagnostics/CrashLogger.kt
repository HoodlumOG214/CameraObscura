package dev.consoledeck.diagnostics

import android.app.ActivityManager
import android.content.Context
import android.os.Build
import dev.consoledeck.data.ExitLogDao
import dev.consoledeck.data.ExitLogEntity
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import java.io.File
import java.time.Instant

class CrashLogger(
    private val context: Context,
    private val exitLogDao: ExitLogDao,
    private val logDir: File = File(context.filesDir, "logs")
) {
    suspend fun recordRecentGameExits(
        gameProcessSuffix: String = ":game",
        gameId: String? = null,
        maxEntries: Int = 5
    ) = withContext(Dispatchers.IO) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.R) return@withContext
        val am = context.getSystemService(Context.ACTIVITY_SERVICE) as? ActivityManager ?: return@withContext
        val exits = am.getHistoricalProcessExitReasons(context.packageName, 0, maxEntries)

        for (info in exits) {
            if (!info.processName.endsWith(gameProcessSuffix)) continue
            val logFile = writeRotatingLog(
                "exit_${info.timestamp}.log",
                "process=${info.processName} reason=${info.reason} status=${info.status} " +
                    "importance=${info.importance} pss=${info.pss} rss=${info.rss} desc=${info.description}"
            )
            exitLogDao.insert(
                ExitLogEntity(
                    gameId = gameId,
                    processName = info.processName,
                    exitReason = info.reason,
                    exitStatus = info.status,
                    importance = info.importance,
                    pssMb = info.pss / 1024f,
                    rssMb = info.rss / 1024f,
                    description = info.description,
                    logFilePath = logFile?.absolutePath,
                    occurredAt = info.timestamp
                )
            )
        }
    }

    fun logMemoryEvent(level: Int, tag: String = "trim_memory") {
        writeRotatingLog(
            "memory.log",
            "${Instant.now()} [$tag] level=$level"
        )
    }

    private fun writeRotatingLog(name: String, line: String): File? {
        return try {
            logDir.mkdirs()
            val file = File(logDir, name)
            if (file.exists() && file.length() > MAX_LOG_BYTES) {
                val backup = File(logDir, "$name.old")
                if (backup.exists()) backup.delete()
                file.renameTo(backup)
            }
            file.appendText("$line\n")
            file
        } catch (_: Exception) {
            null
        }
    }

    private companion object {
        const val MAX_LOG_BYTES = 256L * 1024L
    }
}
