package com.datfooldive.ffcollection;

import android.content.Context;
import android.os.Environment;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
final class GameCatalog {
    static final Entry[] ALL;
    static final Entry FF1;
    static final Entry FF2;
    static final String ROOT_FOLDER = "FF-Collection";

    GameCatalog() {
    }

    static final class Entry {
        final int coverResId;
        final String folder;
        final String id;
        final String sha1;
        final String subtitle;
        final String title;
        final int xdkBuild;

        Entry(String str, String str2, String str3, String str4, String str5, int i, int i2) {
            this.id = str;
            this.title = str2;
            this.subtitle = str3;
            this.folder = str4;
            this.sha1 = str5;
            this.xdkBuild = i;
            this.coverResId = i2;
        }
    }

    static {
        Entry entry = new Entry("ff1", "Fatal Frame", "NTSC-U • XDK 4721 • 60 FPS", "FatalFrame", "25FAC3933C4F82E59A55AE05546FCB8189BD34B0", 4721, R.drawable.cover_ff1);
        FF1 = entry;
        Entry entry2 = new Entry("ff2", "Fatal Frame II: Crimson Butterfly", "Director's Cut • XDK 5849 • 60 FPS", "FatalFrame2", "6CB979016DDCA280F5B50EE255B28A4728B83FC2", 5849, R.drawable.cover_ff2);
        FF2 = entry2;
        ALL = new Entry[]{entry, entry2};
    }

    static final class Status {
        final File directory;
        final File isoFile;
        final boolean ready;
        final File xbeFile;

        Status(boolean z, File file, File file2, File file3) {
            this.ready = z;
            this.directory = file;
            this.isoFile = file2;
            this.xbeFile = file3;
        }

        String summary() {
            if (this.ready) {
                return this.isoFile != null ? "Ready (ISO): " + this.isoFile.getName() : "Ready (XBE): " + this.xbeFile.getName();
            }
            return "Missing — taruh .iso atau default.xbe di " + this.directory.getAbsolutePath();
        }
    }

    static File sharedFolder(Entry entry) {
        return new File(new File(Environment.getExternalStorageDirectory(), ROOT_FOLDER), entry.folder);
    }

    static File appFolder(Context context, Entry entry) {
        File externalFilesDir = context.getExternalFilesDir(null);
        if (externalFilesDir == null) {
            externalFilesDir = context.getFilesDir();
        }
        return new File(externalFilesDir, entry.folder);
    }

    static void ensureFoldersExist(Context context) {
        for (Entry entry : ALL) {
            sharedFolder(entry).mkdirs();
            appFolder(context, entry).mkdirs();
        }
    }

    static Status inspect(Context context, Entry entry) {
        File[] fileArr = {sharedFolder(entry), appFolder(context, entry)};
        for (int i = 0; i < 2; i++) {
            Status statusInspectDir = inspectDir(fileArr[i]);
            if (statusInspectDir.ready) {
                return statusInspectDir;
            }
        }
        return new Status(false, sharedFolder(entry), null, null);
    }

    private static Status inspectDir(File file) {
        if (file == null || !file.isDirectory()) {
            return new Status(false, file, null, null);
        }
        File file2 = new File(file, "default.xbe");
        if (file2.isFile() && file2.length() > 0) {
            return new Status(true, file, null, file2);
        }
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles != null) {
            for (File file3 : fileArrListFiles) {
                if (file3.isFile() && file3.getName().toLowerCase().endsWith(".iso") && file3.length() > 0) {
                    return new Status(true, file, file3, null);
                }
            }
        }
        return new Status(false, file, null, null);
    }

    static Entry byId(String str) {
        Entry entry = FF2;
        return entry.id.equals(str) ? entry : FF1;
    }
}
