package com.datfooldive.ffcollection;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;

/* JADX INFO: loaded from: classes.dex */
final class SaveTransfer {
    private static final String DRIVE = "E";
    private static final String MARKER = "ffcollection-save.txt";
    private static final String[] PARTS = {"UDATA", "TDATA"};
    static final int REQ_EXPORT = 23265;
    static final int REQ_IMPORT = 23266;

    private SaveTransfer() {
    }

    static File saveRoot(Activity activity, String str) {
        return new File(new File(activity.getExternalFilesDir(null), "saves"), str);
    }

    static void requestExport(Activity activity, String str) {
        String str2 = new SimpleDateFormat("yyyyMMdd_HHmm", Locale.US).format(new Date());
        Intent intent = new Intent("android.intent.action.CREATE_DOCUMENT");
        intent.addCategory("android.intent.category.OPENABLE");
        intent.setType("application/zip");
        intent.putExtra("android.intent.extra.TITLE", str + "_save_" + str2 + ".zip");
        start(activity, intent, REQ_EXPORT);
    }

    static void requestImport(Activity activity) {
        Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT");
        intent.addCategory("android.intent.category.OPENABLE");
        intent.setType("*/*");
        intent.putExtra("android.intent.extra.MIME_TYPES", new String[]{"application/zip", "application/x-zip-compressed", "application/octet-stream"});
        start(activity, intent, REQ_IMPORT);
    }

    private static void start(Activity activity, Intent intent, int i) {
        try {
            activity.startActivityForResult(intent, i);
        } catch (Exception unused) {
            toast(activity, "No file picker available");
        }
    }

    static void export(final Activity activity, final String str, final Uri uri) {
        new Thread(new Runnable() { // from class: com.datfooldive.ffcollection.SaveTransfer$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                SaveTransfer.lambda$export$0(activity, uri, str);
            }
        }, "save-export").start();
    }

    static /* synthetic */ void lambda$export$0(Activity activity, Uri uri, String str) {
        String str2;
        try {
            OutputStream outputStreamOpenOutputStream = activity.getContentResolver().openOutputStream(uri, "w");
            try {
                if (outputStreamOpenOutputStream == null) {
                    throw new IOException("cannot open destination");
                }
                int iWriteZip = writeZip(saveRoot(activity, str), str, outputStreamOpenOutputStream);
                str2 = iWriteZip > 0 ? "Savedata exported (" + iWriteZip + " files)" : "No savedata to export yet";
                if (outputStreamOpenOutputStream != null) {
                    outputStreamOpenOutputStream.close();
                }
                toast(activity, str2);
            } catch (Throwable th) {
                if (outputStreamOpenOutputStream != null) {
                    try {
                        outputStreamOpenOutputStream.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Exception e) {
            str2 = "Export failed: " + e.getMessage();
        }
    }

    static void importFrom(final Activity activity, final String str, final Uri uri, final Runnable runnable) {
        new Thread(new Runnable() { // from class: com.datfooldive.ffcollection.SaveTransfer$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                SaveTransfer.lambda$importFrom$2(activity, str, uri, runnable);
            }
        }, "save-import").start();
    }

    static /* synthetic */ void lambda$importFrom$2(final Activity activity, String str, Uri uri, final Runnable runnable) {
        File fileSaveRoot = saveRoot(activity, str);
        File file = new File(fileSaveRoot, ".import");
        try {
            deleteTree(file);
            String strUnzip = unzip(activity, uri, file);
            if (strUnzip != null && !strUnzip.equals(str)) {
                throw new IOException("this savedata is for " + strUnzip + ", not " + str);
            }
            File file2 = new File(file, DRIVE);
            if (!new File(file2, "UDATA").isDirectory()) {
                throw new IOException("no savedata in this file");
            }
            FileOutputStream fileOutputStream = new FileOutputStream(new File(fileSaveRoot, "backup_before_import.zip"));
            try {
                writeZip(fileSaveRoot, str, fileOutputStream);
                fileOutputStream.close();
                File file3 = new File(fileSaveRoot, DRIVE);
                for (String str2 : PARTS) {
                    File file4 = new File(file2, str2);
                    if (file4.isDirectory()) {
                        File file5 = new File(file3, str2);
                        deleteTree(file5);
                        file5.getParentFile().mkdirs();
                        if (!file4.renameTo(file5)) {
                            throw new IOException("cannot move " + str2);
                        }
                    }
                }
                deleteTree(file);
                activity.runOnUiThread(new Runnable() { // from class: com.datfooldive.ffcollection.SaveTransfer$$ExternalSyntheticLambda2
                    @Override // java.lang.Runnable
                    public final void run() {
                        SaveTransfer.lambda$importFrom$1(activity, runnable);
                    }
                });
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Exception e) {
            deleteTree(file);
            toast(activity, "Import failed: " + e.getMessage());
        }
    }

    static /* synthetic */ void lambda$importFrom$1(Activity activity, Runnable runnable) {
        Toast.makeText(activity, "Savedata imported, returning to launcher", 1).show();
        new Handler(Looper.getMainLooper()).postDelayed(runnable, 1500L);
    }

    private static int writeZip(File file, String str, OutputStream outputStream) throws IOException {
        ZipOutputStream zipOutputStream = new ZipOutputStream(outputStream);
        zipOutputStream.putNextEntry(new ZipEntry(MARKER));
        zipOutputStream.write(str.getBytes(StandardCharsets.UTF_8));
        zipOutputStream.closeEntry();
        int iAddTree = 0;
        for (String str2 : PARTS) {
            iAddTree += addTree(zipOutputStream, new File(new File(file, DRIVE), str2), "E/" + str2);
        }
        zipOutputStream.finish();
        return iAddTree;
    }

    private static int addTree(ZipOutputStream zipOutputStream, File file, String str) throws IOException {
        if (file.isDirectory()) {
            File[] fileArrListFiles = file.listFiles();
            if (fileArrListFiles == null || fileArrListFiles.length == 0) {
                zipOutputStream.putNextEntry(new ZipEntry(str + "/"));
                zipOutputStream.closeEntry();
                return 0;
            }
            int iAddTree = 0;
            for (File file2 : fileArrListFiles) {
                iAddTree += addTree(zipOutputStream, file2, str + "/" + file2.getName());
            }
            return iAddTree;
        }
        if (!file.isFile()) {
            return 0;
        }
        zipOutputStream.putNextEntry(new ZipEntry(str));
        FileInputStream fileInputStream = new FileInputStream(file);
        try {
            copy(fileInputStream, zipOutputStream);
            fileInputStream.close();
            zipOutputStream.closeEntry();
            return 1;
        } catch (Throwable th) {
            try {
                fileInputStream.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private static String unzip(Activity activity, Uri uri, File file) throws IOException {
        String str = file.getCanonicalPath() + File.separator;
        InputStream inputStreamOpenInputStream = activity.getContentResolver().openInputStream(uri);
        try {
            if (inputStreamOpenInputStream == null) {
                throw new IOException("cannot open file");
            }
            ZipInputStream zipInputStream = new ZipInputStream(inputStreamOpenInputStream);
            String strTrim = null;
            boolean z = false;
            while (true) {
                ZipEntry nextEntry = zipInputStream.getNextEntry();
                if (nextEntry == null) {
                    if (!z) {
                        throw new IOException("not a zip file");
                    }
                    if (inputStreamOpenInputStream != null) {
                        inputStreamOpenInputStream.close();
                    }
                    return strTrim;
                }
                if (nextEntry.getName().equals(MARKER)) {
                    String line = new BufferedReader(new InputStreamReader(zipInputStream, StandardCharsets.UTF_8)).readLine();
                    strTrim = line == null ? "" : line.trim();
                } else {
                    File file2 = new File(file, nextEntry.getName());
                    if (!file2.getCanonicalPath().startsWith(str)) {
                        throw new IOException("bad entry " + nextEntry.getName());
                    }
                    if (nextEntry.isDirectory()) {
                        file2.mkdirs();
                    } else {
                        file2.getParentFile().mkdirs();
                        FileOutputStream fileOutputStream = new FileOutputStream(file2);
                        try {
                            copy(zipInputStream, fileOutputStream);
                            fileOutputStream.close();
                        } catch (Throwable th) {
                            try {
                                fileOutputStream.close();
                            } catch (Throwable th2) {
                                th.addSuppressed(th2);
                            }
                            throw th;
                        }
                    }
                }
                z = true;
            }
        } catch (Throwable th3) {
            if (inputStreamOpenInputStream != null) {
                try {
                    inputStreamOpenInputStream.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
            }
            throw th3;
        }
    }

    private static void copy(InputStream inputStream, OutputStream outputStream) throws IOException {
        byte[] bArr = new byte[65536];
        while (true) {
            int i = inputStream.read(bArr);
            if (i <= 0) {
                return;
            } else {
                outputStream.write(bArr, 0, i);
            }
        }
    }

    private static void deleteTree(File file) {
        File[] fileArrListFiles = file.listFiles();
        if (fileArrListFiles != null) {
            for (File file2 : fileArrListFiles) {
                deleteTree(file2);
            }
        }
        file.delete();
    }

    private static void toast(final Activity activity, final String str) {
        activity.runOnUiThread(new Runnable() { // from class: com.datfooldive.ffcollection.SaveTransfer$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                Toast.makeText(activity, str, 1).show();
            }
        });
    }
}
