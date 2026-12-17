package dev.consoledeck.saves

import org.json.JSONObject
import java.io.File
import java.io.FileInputStream
import java.io.FileOutputStream
import java.io.InputStream
import java.io.OutputStream
import java.nio.charset.StandardCharsets
import java.time.Instant
import java.util.zip.ZipEntry
import java.util.zip.ZipInputStream
import java.util.zip.ZipOutputStream

sealed class ExportResult {
    data class Success(val fileCount: Int) : ExportResult()
    data object Empty : ExportResult()
    data class Error(val message: String, val cause: Throwable? = null) : ExportResult()
}

sealed class ImportResult {
    data class Success(val fileCount: Int, val backupFile: File?) : ImportResult()
    data class Error(val message: String, val cause: Throwable? = null) : ImportResult()
}

class SaveArchiveManager(
    private val stagingRootDir: File,
    private val backupDir: File
) {
    fun exportToZip(gameId: String, saveDir: File, outputStream: OutputStream): ExportResult {
        if (!saveDir.exists() || !saveDir.isDirectory) return ExportResult.Empty
        val files = saveDir.walkTopDown().filter { it.isFile }.toList()
        if (files.isEmpty()) return ExportResult.Empty

        return try {
            ZipOutputStream(outputStream.buffered()).use { zip ->
                val manifest = JSONObject()
                    .put("formatVersion", MANIFEST_VERSION)
                    .put("gameId", gameId)
                    .put("exportedAtUtc", Instant.now().toString())
                    .toString()
                    .toByteArray(StandardCharsets.UTF_8)

                zip.putNextEntry(ZipEntry(MANIFEST_NAME))
                zip.write(manifest)
                zip.closeEntry()

                val basePath = saveDir.canonicalPath
                for (file in files) {
                    val rel = file.canonicalPath.removePrefix(basePath).trimStart(File.separatorChar)
                        .replace(File.separatorChar, '/')
                    zip.putNextEntry(ZipEntry("saves/$rel"))
                    FileInputStream(file).use { it.copyTo(zip) }
                    zip.closeEntry()
                }
            }
            ExportResult.Success(files.size)
        } catch (e: Exception) {
            ExportResult.Error("Failed to export save archive", e)
        }
    }

    fun importFromZip(
        expectedGameId: String,
        targetSaveDir: File,
        inputStream: InputStream
    ): ImportResult {
        val stagingDir = File(stagingRootDir, ".import_${expectedGameId}_${System.currentTimeMillis()}")
        if (stagingDir.exists()) stagingDir.deleteRecursively()
        stagingDir.mkdirs()

        return try {
            val canonicalStaging = stagingDir.canonicalPath + File.separator
            var manifestJson: JSONObject? = null
            var extractedCount = 0

            ZipInputStream(inputStream.buffered()).use { zip ->
                var entry: ZipEntry? = zip.nextEntry
                while (entry != null) {
                    if (!entry.isDirectory) {
                        val dest = File(stagingDir, entry.name)
                        if (!dest.canonicalPath.startsWith(canonicalStaging)) {
                            throw SecurityException("Zip slip detected: ${entry.name}")
                        }
                        if (entry.name == MANIFEST_NAME) {
                            manifestJson = JSONObject(zip.readBytes().toString(StandardCharsets.UTF_8))
                        } else if (entry.name.startsWith("saves/")) {
                            dest.parentFile?.mkdirs()
                            FileOutputStream(dest).use { zip.copyTo(it) }
                            extractedCount++
                        }
                    }
                    zip.closeEntry()
                    entry = zip.nextEntry
                }
            }

            val manifest = manifestJson ?: return abort(stagingDir, "Missing $MANIFEST_NAME")
            val archiveGameId = manifest.optString("gameId", "")
            if (archiveGameId != expectedGameId) {
                return abort(stagingDir, "Archive gameId '$archiveGameId' does not match '$expectedGameId'")
            }

            val stagedSaves = File(stagingDir, "saves")
            if (extractedCount == 0 || !stagedSaves.isDirectory) {
                return abort(stagingDir, "Archive contains no save files")
            }

            // Atomic backup of existing live saves before swapping
            var backupFile: File? = null
            if (targetSaveDir.exists() && targetSaveDir.listFiles()?.isNotEmpty() == true) {
                backupDir.mkdirs()
                val backup = File(backupDir, "backup_before_import.zip")
                FileOutputStream(backup).use { out ->
                    exportToZip(expectedGameId, targetSaveDir, out)
                }
                backupFile = backup
            }

            targetSaveDir.deleteRecursively()
            targetSaveDir.mkdirs()
            stagedSaves.copyRecursively(targetSaveDir, overwrite = true)

            stagingDir.deleteRecursively()
            ImportResult.Success(extractedCount, backupFile)
        } catch (e: Exception) {
            stagingDir.deleteRecursively()
            ImportResult.Error(e.message ?: "Import failed", e)
        }
    }

    private fun abort(stagingDir: File, message: String): ImportResult.Error {
        stagingDir.deleteRecursively()
        return ImportResult.Error(message)
    }

    private companion object {
        const val MANIFEST_NAME = "manifest.json"
        const val MANIFEST_VERSION = 1
    }
}
