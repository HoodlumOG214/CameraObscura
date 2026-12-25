package com.datfooldive.ffcollection

import android.app.ActivityManager
import android.content.Context
import android.os.Build
import android.os.Environment
import android.util.Log
import java.io.BufferedReader
import java.io.File
import java.io.FileOutputStream
import java.io.InputStreamReader
import java.io.PrintWriter
import java.io.StringWriter
import java.nio.charset.StandardCharsets
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

internal object CrashLogger {
    private const val KEY_LAST_EXIT_TS = "last_exit_ts"
    private const val PREFS = "ff_crash_meta"
    private const val TAG = "FF-Collection"

    fun install(context: Context, game: String) {
        val appContext = context.applicationContext
        val defaultHandler = Thread.getDefaultUncaughtExceptionHandler()
        Thread.setDefaultUncaughtExceptionHandler { thread, throwable ->
            try {
                val sw = StringWriter()
                PrintWriter(sw).use { pw ->
                    pw.println()
                    pw.println("================ JAVA CRASH ================")
                    pw.println("time: ${nowStamp()}")
                    pw.println("device: ${Build.MANUFACTURER} ${Build.MODEL}, Android ${Build.VERSION.RELEASE} (API ${Build.VERSION.SDK_INT})")
                    pw.println("game: $game  thread: ${thread.name}")
                    throwable.printStackTrace(pw)
                    pw.println("============================================")
                    pw.flush()
                }
                val text = sw.toString()
                Log.e(TAG, text)
                appendToFile(logFile(appContext, "$game.log"), text)
                writeFile(logFile(appContext, "crash_java.log"), text)
            } catch (_: Throwable) {
            }
            defaultHandler?.uncaughtException(thread, throwable)
        }
    }

    fun logEvent(context: Context, game: String, message: String) {
        try {
            val line = "[${nowStamp()}] java: $message\n"
            Log.w(TAG, message)
            appendToFile(logFile(context.applicationContext, "$game.log"), line)
        } catch (_: Throwable) {
        }
    }

    fun recordLastGameExit(context: Context, game: String?) {
        if (Build.VERSION.SDK_INT < 30) return
        try {
            val appContext = context.applicationContext
            val am = appContext.getSystemService(Context.ACTIVITY_SERVICE) as? ActivityManager ?: return
            val reasons = am.getHistoricalProcessExitReasons(appContext.packageName, 0, 8)
            if (reasons.isNullOrEmpty()) return

            val targetProcess = "${appContext.packageName}:game"
            val exitInfo = reasons.firstOrNull { it.processName == targetProcess } ?: return

            val prefs = appContext.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
            if (exitInfo.timestamp <= prefs.getLong(KEY_LAST_EXIT_TS, 0L)) return
            prefs.edit().putLong(KEY_LAST_EXIT_TS, exitInfo.timestamp).apply()

            val reason = exitInfo.reason
            if (reason == 1 && exitInfo.status == 0) return

            val sb = StringBuilder().apply {
                append("\n================ OS PROCESS EXIT (:game) ================\n")
                append("time: ").append(formatStamp(exitInfo.timestamp)).append('\n')
                append("device: ").append(Build.MANUFACTURER).append(' ').append(Build.MODEL)
                    .append(", Android ").append(Build.VERSION.RELEASE)
                    .append(" (API ").append(Build.VERSION.SDK_INT).append(")\n")
                append("reason: ").append(reasonName(reason)).append(" (").append(reason).append(")")
                    .append("  status=").append(exitInfo.status)
                    .append("  importance=").append(exitInfo.importance).append('\n')
                append(String.format(Locale.US, "memory: pss=%.1f MB, rss=%.1f MB\n", exitInfo.pss / 1024.0, exitInfo.rss / 1024.0))
                val desc = exitInfo.description
                if (!desc.isNullOrEmpty()) {
                    append("description: ").append(desc).append('\n')
                }
                if (reason == 6) {
                    try {
                        exitInfo.traceInputStream?.use { trace ->
                            append("os_trace:\n")
                            BufferedReader(InputStreamReader(trace, StandardCharsets.UTF_8)).useLines { lines ->
                                lines.take(40).forEach { line ->
                                    append("  ").append(line).append('\n')
                                }
                            }
                        }
                    } catch (_: Throwable) {
                    }
                }
                append("=========================================================\n")
            }

            val text = sb.toString()
            Log.w(TAG, text)
            writeFile(logFile(appContext, "last_exit.log"), text)
            if (!game.isNullOrEmpty()) {
                appendToFile(logFile(appContext, "$game.log"), text)
            }
        } catch (_: Throwable) {
        }
    }

    private fun reasonName(reason: Int): String {
        if (Build.VERSION.SDK_INT < 30) return reason.toString()
        return when (reason) {
            1 -> "EXIT_SELF"
            2 -> "SIGNALED"
            3 -> "LOW_MEMORY (LMK/OOM)"
            4 -> "JAVA_CRASH"
            5 -> "NATIVE_CRASH"
            6 -> "ANR"
            7 -> "INIT_FAILURE"
            8 -> "PERMISSION_CHANGE"
            9 -> "EXCESSIVE_RESOURCE"
            10 -> "USER_REQUESTED"
            11 -> "USER_STOPPED"
            13 -> "OTHER"
            else -> "REASON_$reason"
        }
    }

    private fun logFile(context: Context, name: String): File {
        val shared = File(File(Environment.getExternalStorageDirectory(), TAG), "logs")
        if (!shared.exists()) shared.mkdirs()
        if (shared.isDirectory && shared.canWrite()) {
            return File(shared, name)
        }
        val base = context.getExternalFilesDir(null) ?: context.filesDir
        val fallback = File(base, "logs")
        if (!fallback.exists()) fallback.mkdirs()
        return File(fallback, name)
    }

    private fun appendToFile(file: File, content: String) {
        try {
            FileOutputStream(file, true).use { fos ->
                fos.write(content.toByteArray(StandardCharsets.UTF_8))
                fos.flush()
                fos.fd.sync()
            }
        } catch (_: Throwable) {
        }
    }

    private fun writeFile(file: File, content: String) {
        try {
            FileOutputStream(file, false).use { fos ->
                fos.write(content.toByteArray(StandardCharsets.UTF_8))
                fos.flush()
                fos.fd.sync()
            }
        } catch (_: Throwable) {
        }
    }

    private fun nowStamp(): String = formatStamp(System.currentTimeMillis())

    private fun formatStamp(timeMs: Long): String =
        SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.US).format(Date(timeMs))
}