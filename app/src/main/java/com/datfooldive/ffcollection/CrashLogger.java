package com.datfooldive.ffcollection;

import android.app.ActivityManager;
import android.app.ApplicationExitInfo;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Environment;
import android.util.Log;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
final class CrashLogger {
    private static final String KEY_LAST_EXIT_TS = "last_exit_ts";
    private static final String PREFS = "ff_crash_meta";
    private static final String TAG = "FF-Collection";

    private CrashLogger() {
    }

    static void install(Context context, final String str) {
        final Context applicationContext = context.getApplicationContext();
        final Thread.UncaughtExceptionHandler defaultUncaughtExceptionHandler = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() { // from class: com.datfooldive.ffcollection.CrashLogger$$ExternalSyntheticLambda0
            @Override // java.lang.Thread.UncaughtExceptionHandler
            public final void uncaughtException(Thread thread, Throwable th) {
                CrashLogger.lambda$install$0(str, applicationContext, defaultUncaughtExceptionHandler, thread, th);
            }
        });
    }

    static /* synthetic */ void lambda$install$0(String str, Context context, Thread.UncaughtExceptionHandler uncaughtExceptionHandler, Thread thread, Throwable th) {
        try {
            StringWriter stringWriter = new StringWriter();
            PrintWriter printWriter = new PrintWriter(stringWriter);
            printWriter.println();
            printWriter.println("================ JAVA CRASH ================");
            printWriter.println("time: " + nowStamp());
            printWriter.println("device: " + Build.MANUFACTURER + " " + Build.MODEL + ", Android " + Build.VERSION.RELEASE + " (API " + Build.VERSION.SDK_INT + ")");
            printWriter.println("game: " + str + "  thread: " + thread.getName());
            th.printStackTrace(printWriter);
            printWriter.println("============================================");
            printWriter.flush();
            String string = stringWriter.toString();
            Log.e(TAG, string);
            appendToFile(logFile(context, str + ".log"), string);
            writeFile(logFile(context, "crash_java.log"), string);
        } catch (Throwable unused) {
        }
        if (uncaughtExceptionHandler != null) {
            uncaughtExceptionHandler.uncaughtException(thread, th);
        }
    }

    static void logEvent(Context context, String str, String str2) {
        try {
            String str3 = "[" + nowStamp() + "] java: " + str2 + "\n";
            Log.w(TAG, str2);
            appendToFile(logFile(context.getApplicationContext(), str + ".log"), str3);
        } catch (Throwable unused) {
        }
    }

    static void recordLastGameExit(Context context, String str) {
        ApplicationExitInfo next;
        if (Build.VERSION.SDK_INT < 30) {
            return;
        }
        try {
            Context applicationContext = context.getApplicationContext();
            ActivityManager activityManager = (ActivityManager) applicationContext.getSystemService("activity");
            if (activityManager == null) {
                return;
            }
            int i = 0;
            List<ApplicationExitInfo> historicalProcessExitReasons = activityManager.getHistoricalProcessExitReasons(applicationContext.getPackageName(), 0, 8);
            if (historicalProcessExitReasons != null && !historicalProcessExitReasons.isEmpty()) {
                String str2 = applicationContext.getPackageName() + ":game";
                Iterator<ApplicationExitInfo> it = historicalProcessExitReasons.iterator();
                do {
                    if (!it.hasNext()) {
                        next = null;
                        break;
                    }
                    next = it.next();
                } while (!str2.equals(next.getProcessName()));
                if (next == null) {
                    return;
                }
                SharedPreferences sharedPreferences = applicationContext.getSharedPreferences(PREFS, 0);
                if (next.getTimestamp() <= sharedPreferences.getLong(KEY_LAST_EXIT_TS, 0L)) {
                    return;
                }
                sharedPreferences.edit().putLong(KEY_LAST_EXIT_TS, next.getTimestamp()).apply();
                int reason = next.getReason();
                if (reason == 1 && next.getStatus() == 0) {
                    return;
                }
                StringBuilder sb = new StringBuilder();
                sb.append("\n================ OS PROCESS EXIT (:game) ================\n");
                sb.append("time: ").append(formatStamp(next.getTimestamp())).append('\n');
                sb.append("device: ").append(Build.MANUFACTURER).append(' ').append(Build.MODEL).append(", Android ").append(Build.VERSION.RELEASE).append(" (API ").append(Build.VERSION.SDK_INT).append(")\n");
                sb.append("reason: ").append(reasonName(reason)).append(" (").append(reason).append(")").append("  status=").append(next.getStatus()).append("  importance=").append(next.getImportance()).append('\n');
                sb.append(String.format(Locale.US, "memory: pss=%.1f MB, rss=%.1f MB\n", Double.valueOf(next.getPss() / 1024.0d), Double.valueOf(next.getRss() / 1024.0d)));
                String description = next.getDescription();
                if (description != null && !description.isEmpty()) {
                    sb.append("description: ").append(description).append('\n');
                }
                if (reason == 6) {
                    try {
                        InputStream traceInputStream = next.getTraceInputStream();
                        if (traceInputStream != null) {
                            try {
                                sb.append("os_trace:\n");
                                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(traceInputStream, StandardCharsets.UTF_8));
                                while (true) {
                                    String line = bufferedReader.readLine();
                                    if (line == null || i >= 40) {
                                        break;
                                    }
                                    sb.append("  ").append(line).append('\n');
                                    i++;
                                }
                            } catch (Throwable th) {
                                if (traceInputStream != null) {
                                    try {
                                        traceInputStream.close();
                                    } catch (Throwable th2) {
                                        th.addSuppressed(th2);
                                    }
                                }
                                throw th;
                            }
                        }
                        if (traceInputStream != null) {
                            traceInputStream.close();
                        }
                    } catch (Throwable unused) {
                    }
                }
                sb.append("=========================================================\n");
                String string = sb.toString();
                Log.w(TAG, string);
                writeFile(logFile(applicationContext, "last_exit.log"), string);
                if (str == null || str.isEmpty()) {
                    return;
                }
                appendToFile(logFile(applicationContext, str + ".log"), string);
            }
        } catch (Throwable unused2) {
        }
    }

    private static String reasonName(int i) {
        if (Build.VERSION.SDK_INT < 30) {
            return String.valueOf(i);
        }
        switch (i) {
            case 1:
                return "EXIT_SELF";
            case 2:
                return "SIGNALED";
            case 3:
                return "LOW_MEMORY (LMK/OOM)";
            case 4:
                return "JAVA_CRASH";
            case 5:
                return "NATIVE_CRASH";
            case 6:
                return "ANR";
            case 7:
                return "INIT_FAILURE";
            case 8:
                return "PERMISSION_CHANGE";
            case 9:
                return "EXCESSIVE_RESOURCE";
            case 10:
                return "USER_REQUESTED";
            case 11:
                return "USER_STOPPED";
            case 12:
            default:
                return "REASON_" + i;
            case 13:
                return "OTHER";
        }
    }

    private static File logFile(Context context, String str) {
        File file = new File(new File(Environment.getExternalStorageDirectory(), TAG), "logs");
        if (!file.exists()) {
            file.mkdirs();
        }
        if (file.isDirectory() && file.canWrite()) {
            return new File(file, str);
        }
        File externalFilesDir = context.getExternalFilesDir(null);
        if (externalFilesDir == null) {
            externalFilesDir = context.getFilesDir();
        }
        File file2 = new File(externalFilesDir, "logs");
        if (!file2.exists()) {
            file2.mkdirs();
        }
        return new File(file2, str);
    }

    private static void appendToFile(File file, String str) {
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file, true);
            try {
                fileOutputStream.write(str.getBytes(StandardCharsets.UTF_8));
                fileOutputStream.flush();
                fileOutputStream.getFD().sync();
                fileOutputStream.close();
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Throwable unused) {
        }
    }

    private static void writeFile(File file, String str) {
        try {
            FileOutputStream fileOutputStream = new FileOutputStream(file, false);
            try {
                fileOutputStream.write(str.getBytes(StandardCharsets.UTF_8));
                fileOutputStream.flush();
                fileOutputStream.getFD().sync();
                fileOutputStream.close();
            } catch (Throwable th) {
                try {
                    fileOutputStream.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        } catch (Throwable unused) {
        }
    }

    private static String nowStamp() {
        return formatStamp(System.currentTimeMillis());
    }

    private static String formatStamp(long j) {
        return new SimpleDateFormat("yyyy-MM-dd HH:mm:ss", Locale.US).format(new Date(j));
    }
}
