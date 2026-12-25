package com.datfooldive.ffcollection

import android.app.Activity
import android.content.Intent
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.widget.Toast
import java.io.BufferedReader
import java.io.File
import java.io.FileInputStream
import java.io.FileOutputStream
import java.io.IOException
import java.io.InputStream
import java.io.InputStreamReader
import java.io.OutputStream
import java.nio.charset.StandardCharsets
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale
import java.util.zip.ZipEntry
import java.util.zip.ZipInputStream
import java.util.zip.ZipOutputStream

internal object SaveTransfer {
    private const val DRIVE = "E"
    private const val MARKER = "ffcollection-save.txt"
    private val PARTS = arrayOf("UDATA", "TDATA")
    const val REQ_EXPORT = 23265
    const val REQ_IMPORT = 23266

    fun saveRoot(activity: Activity, gameFolder: String): File =
        File(File(activity.getExternalFilesDir(null), "saves"), gameFolder)

    fun requestExport(activity: Activity, gameFolder: String) {
        val stamp = SimpleDateFormat("yyyyMMdd_HHmm", Locale.US).format(Date())
        val intent = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "application/zip"
            putExtra(Intent.EXTRA_TITLE, "${gameFolder}_save_$stamp.zip")
        }
        start(activity, intent, REQ_EXPORT)
    }

    fun requestImport(activity: Activity) {
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "*/*"
            putExtra(
                Intent.EXTRA_MIME_TYPES,
                arrayOf("application/zip", "application/x-zip-compressed", "application/octet-stream")
            )
        }
        start(activity, intent, REQ_IMPORT)
    }

    private fun start(activity: Activity, intent: Intent, requestCode: Int) {
        try {
            activity.startActivityForResult(intent, requestCode)
        } catch (_: Exception) {
            toast(activity, "No file picker available")
        }
    }

    fun export(activity: Activity, gameFolder: String, uri: Uri) {
        Thread({
            try {
                val msg = activity.contentResolver.openOutputStream(uri, "w")?.use { out ->
                    val count = writeZip(saveRoot(activity, gameFolder), gameFolder, out)
                    if (count > 0) "Savedata exported ($count files)" else "No savedata to export yet"
                } ?: throw IOException("cannot open destination")
                toast(activity, msg)
            } catch (e: Exception) {
                toast(activity, "Export failed: ${e.message}")
            }
        }, "save-export").start()
    }

    fun importFrom(activity: Activity, gameFolder: String, uri: Uri, onComplete: Runnable) {
        Thread({
            val root = saveRoot(activity, gameFolder)
            val tempDir = File(root, ".import")
            try {
                deleteTree(tempDir)
                val marker = unzip(activity, uri, tempDir)
                if (marker != null && marker != gameFolder) {
                    throw IOException("this savedata is for $marker, not $gameFolder")
                }
                val extractedDrive = File(tempDir, DRIVE)
                if (!File(extractedDrive, "UDATA").isDirectory) {
                    throw IOException("no savedata in this file")
                }
                FileOutputStream(File(root, "backup_before_import.zip")).use { backupOut ->
                    writeZip(root, gameFolder, backupOut)
                }
                val targetDrive = File(root, DRIVE)
                for (part in PARTS) {
                    val src = File(extractedDrive, part)
                    if (src.isDirectory) {
                        val dst = File(targetDrive, part)
                        deleteTree(dst)
                        dst.parentFile?.mkdirs()
                        if (!src.renameTo(dst)) {
                            throw IOException("cannot move $part")
                        }
                    }
                }
                deleteTree(tempDir)
                activity.runOnUiThread {
                    Toast.makeText(activity, "Savedata imported, returning to launcher", Toast.LENGTH_LONG).show()
                    Handler(Looper.getMainLooper()).postDelayed(onComplete, 1500L)
                }
            } catch (e: Exception) {
                deleteTree(tempDir)
                toast(activity, "Import failed: ${e.message}")
            }
        }, "save-import").start()
    }

    @Throws(IOException::class)
    private fun writeZip(root: File, gameFolder: String, outputStream: OutputStream): Int {
        val zos = ZipOutputStream(outputStream)
        zos.putNextEntry(ZipEntry(MARKER))
        zos.write(gameFolder.toByteArray(StandardCharsets.UTF_8))
        zos.closeEntry()
        var count = 0
        for (part in PARTS) {
            count += addTree(zos, File(File(root, DRIVE), part), "E/$part")
        }
        zos.finish()
        return count
    }

    @Throws(IOException::class)
    private fun addTree(zos: ZipOutputStream, file: File, entryPath: String): Int {
        if (file.isDirectory) {
            val children = file.listFiles()
            if (children.isNullOrEmpty()) {
                zos.putNextEntry(ZipEntry("$entryPath/"))
                zos.closeEntry()
                return 0
            }
            var count = 0
            for (child in children) {
                count += addTree(zos, child, "$entryPath/${child.name}")
            }
            return count
        }
        if (!file.isFile) return 0
        zos.putNextEntry(ZipEntry(entryPath))
        FileInputStream(file).use { input ->
            copy(input, zos)
        }
        zos.closeEntry()
        return 1
    }

    @Throws(IOException::class)
    private fun unzip(activity: Activity, uri: Uri, destDir: File): String? {
        val canonicalPrefix = destDir.canonicalPath + File.separator
        activity.contentResolver.openInputStream(uri)?.use { input ->
            val zis = ZipInputStream(input)
            var markerValue: String? = null
            var hasEntries = false
            while (true) {
                val entry = zis.nextEntry ?: break
                if (entry.name == MARKER) {
                    val line = BufferedReader(InputStreamReader(zis, StandardCharsets.UTF_8)).readLine()
                    markerValue = line?.trim() ?: ""
                } else {
                    val target = File(destDir, entry.name)
                    if (!target.canonicalPath.startsWith(canonicalPrefix)) {
                        throw IOException("bad entry ${entry.name}")
                    }
                    if (entry.isDirectory) {
                        target.mkdirs()
                    } else {
                        target.parentFile?.mkdirs()
                        FileOutputStream(target).use { out ->
                            copy(zis, out)
                        }
                    }
                }
                hasEntries = true
            }
            if (!hasEntries) {
                throw IOException("not a zip file")
            }
            return markerValue
        } ?: throw IOException("cannot open file")
    }

    @Throws(IOException::class)
    private fun copy(input: InputStream, output: OutputStream) {
        val buffer = ByteArray(65536)
        while (true) {
            val read = input.read(buffer)
            if (read <= 0) return
            output.write(buffer, 0, read)
        }
    }

    private fun deleteTree(file: File) {
        file.listFiles()?.forEach { child ->
            deleteTree(child)
        }
        file.delete()
    }

    private fun toast(activity: Activity, message: String) {
        activity.runOnUiThread {
            Toast.makeText(activity, message, Toast.LENGTH_LONG).show()
        }
    }
}