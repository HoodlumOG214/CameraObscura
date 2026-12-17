package com.datfooldive.ffcollection;

import android.app.Activity;
import android.content.Context;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
final class UpdateChecker {
    static final String DEFAULT_DOWNLOAD_URL = "https://github.com/PotatoRecomp/Fatal-Frame-Collection-Android/releases/latest";
    static final String UPDATE_URL = "https://raw.githubusercontent.com/PotatoRecomp/Fatal-Frame-Collection-Android/refs/heads/main/update.json";
    private static boolean checkedThisProcess;

    interface Callback {
        void onUpdateAvailable(Info info);
    }

    static final class Info {
        final String notesEn;
        final String notesId;
        final String url;
        final long versionCode;
        final String versionName;

        Info(long j, String str, String str2, String str3, String str4) {
            this.versionCode = j;
            this.versionName = str;
            this.url = str2;
            this.notesEn = str3;
            this.notesId = str4;
        }
    }

    private UpdateChecker() {
    }

    static void checkOnce(final Activity activity, final Callback callback) {
        if (checkedThisProcess) {
            return;
        }
        checkedThisProcess = true;
        Context applicationContext = activity.getApplicationContext();
        if (isOnline(applicationContext)) {
            final long jInstalledVersionCode = installedVersionCode(applicationContext);
            if (jInstalledVersionCode <= 0) {
                return;
            }
            Thread thread = new Thread(new Runnable() { // from class: com.datfooldive.ffcollection.UpdateChecker$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() throws Throwable {
                    UpdateChecker.lambda$checkOnce$1(jInstalledVersionCode, activity, callback);
                }
            }, "FF-UpdateCheck");
            thread.setDaemon(true);
            thread.start();
        }
    }

    static /* synthetic */ void lambda$checkOnce$1(long j, final Activity activity, final Callback callback) throws Throwable {
        final Info infoFetch = fetch();
        if (infoFetch == null || infoFetch.versionCode <= j) {
            return;
        }
        activity.runOnUiThread(new Runnable() { // from class: com.datfooldive.ffcollection.UpdateChecker$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                UpdateChecker.lambda$checkOnce$0(activity, callback, infoFetch);
            }
        });
    }

    static /* synthetic */ void lambda$checkOnce$0(Activity activity, Callback callback, Info info) {
        if (activity.isFinishing() || activity.isDestroyed()) {
            return;
        }
        callback.onUpdateAvailable(info);
    }

    private static boolean isOnline(Context context) {
        Network activeNetwork;
        NetworkCapabilities networkCapabilities;
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
            return (connectivityManager == null || (activeNetwork = connectivityManager.getActiveNetwork()) == null || (networkCapabilities = connectivityManager.getNetworkCapabilities(activeNetwork)) == null || !networkCapabilities.hasCapability(12)) ? false : true;
        } catch (Exception unused) {
        }
    }

    private static long installedVersionCode(Context context) {
        try {
            return context.getPackageManager().getPackageInfo(context.getPackageName(), 0).getLongVersionCode();
        } catch (Exception unused) {
            return -1L;
        }
    }

    private static Info fetch() throws Throwable {
        HttpURLConnection httpURLConnection;
        HttpURLConnection httpURLConnection2 = null;
        try {
            httpURLConnection = (HttpURLConnection) new URL(UPDATE_URL).openConnection();
            try {
                httpURLConnection.setConnectTimeout(5000);
                httpURLConnection.setReadTimeout(5000);
                httpURLConnection.setUseCaches(false);
                httpURLConnection.setRequestProperty("Cache-Control", "no-cache");
                if (httpURLConnection.getResponseCode() != 200) {
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                    return null;
                }
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                InputStream inputStream = httpURLConnection.getInputStream();
                try {
                    byte[] bArr = new byte[4096];
                    while (true) {
                        int i = inputStream.read(bArr);
                        if (i <= 0 || byteArrayOutputStream.size() >= 65536) {
                            break;
                        }
                        byteArrayOutputStream.write(bArr, 0, i);
                        if (httpURLConnection != null) {
                            httpURLConnection.disconnect();
                        }
                        return null;
                    }
                    if (inputStream != null) {
                        inputStream.close();
                    }
                    JSONObject jSONObject = new JSONObject(new String(byteArrayOutputStream.toByteArray(), StandardCharsets.UTF_8));
                    long jOptLong = jSONObject.optLong("versionCode", -1L);
                    if (jOptLong <= 0) {
                        if (httpURLConnection != null) {
                            httpURLConnection.disconnect();
                        }
                        return null;
                    }
                    String strOptString = jSONObject.optString("url", DEFAULT_DOWNLOAD_URL);
                    String str = !strOptString.startsWith("https://") ? DEFAULT_DOWNLOAD_URL : strOptString;
                    JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("notes");
                    String strOptString2 = jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optString("en", "") : "";
                    Info info = new Info(jOptLong, jSONObject.optString("versionName", ""), str, strOptString2, jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optString("id", strOptString2) : "");
                    if (httpURLConnection != null) {
                        httpURLConnection.disconnect();
                    }
                    return info;
                } catch (Throwable th) {
                    if (inputStream == null) {
                        throw th;
                    }
                    try {
                        inputStream.close();
                        throw th;
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                        throw th;
                    }
                }
            } catch (Exception unused) {
            } catch (Throwable th3) {
                th = th3;
                httpURLConnection2 = httpURLConnection;
                if (httpURLConnection2 != null) {
                    httpURLConnection2.disconnect();
                }
                throw th;
            }
        } catch (Exception unused2) {
            httpURLConnection = null;
        } catch (Throwable th4) {
            th = th4;
        }
    }
}
