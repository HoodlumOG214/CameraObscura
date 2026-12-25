package dev.consoledeck.ui
import com.cameraobscura.R

import android.content.Context
import android.os.Environment
import java.io.File

internal object GameCatalog {
    const val ROOT_FOLDER: String = "FF-Collection"

    class Entry(
        val id: String,
        val title: String,
        val subtitle: String,
        val folder: String,
        val sha1: String,
        val xdkBuild: Int,
        val coverResId: Int
    )

    class Status(
        val ready: Boolean,
        val directory: File,
        val isoFile: File?,
        val xbeFile: File?
    ) {
        fun summary(): String {
            return if (ready) {
                if (isoFile != null) {
                    "Ready (ISO): ${isoFile.name}"
                } else {
                    "Ready (XBE): ${xbeFile?.name}"
                }
            } else {
                "Missing — taruh .iso atau default.xbe di ${directory.absolutePath}"
            }
        }
    }

    val FF1: Entry = Entry(
        id = "ff1",
        title = "Fatal Frame",
        subtitle = "NTSC-U • XDK 4721 • 60 FPS",
        folder = "FatalFrame",
        sha1 = "25FAC3933C4F82E59A55AE05546FCB8189BD34B0",
        xdkBuild = 4721,
        coverResId = R.drawable.cover_ff1
    )

    val FF2: Entry = Entry(
        id = "ff2",
        title = "Fatal Frame II: Crimson Butterfly",
        subtitle = "Director's Cut • XDK 5849 • 60 FPS",
        folder = "FatalFrame2",
        sha1 = "6CB979016DDCA280F5B50EE255B28A4728B83FC2",
        xdkBuild = 5849,
        coverResId = R.drawable.cover_ff2
    )

    val ALL: Array<Entry> = arrayOf(FF1, FF2)

    fun sharedFolder(entry: Entry): File {
        return File(File(Environment.getExternalStorageDirectory(), ROOT_FOLDER), entry.folder)
    }

    fun appFolder(context: Context, entry: Entry): File {
        val base = context.getExternalFilesDir(null) ?: context.filesDir
        return File(base, entry.folder)
    }

    fun ensureFoldersExist(context: Context) {
        for (entry in ALL) {
            sharedFolder(entry).mkdirs()
            appFolder(context, entry).mkdirs()
        }
    }

    fun inspect(context: Context, entry: Entry): Status {
        val candidates = arrayOf(sharedFolder(entry), appFolder(context, entry))
        for (dir in candidates) {
            val status = inspectDir(dir)
            if (status.ready) {
                return status
            }
        }
        return Status(false, sharedFolder(entry), null, null)
    }

    private fun inspectDir(file: File?): Status {
        if (file == null || !file.isDirectory) {
            return Status(false, file ?: File(""), null, null)
        }
        val xbe = File(file, "default.xbe")
        if (xbe.isFile && xbe.length() > 0L) {
            return Status(true, file, null, xbe)
        }
        val children = file.listFiles()
        if (children != null) {
            for (child in children) {
                if (child.isFile && child.name.lowercase().endsWith(".iso") && child.length() > 0L) {
                    return Status(true, file, child, null)
                }
            }
        }
        return Status(false, file, null, null)
    }

    fun byId(id: String?): Entry {
        return if (FF2.id == id) FF2 else FF1
    }
}
