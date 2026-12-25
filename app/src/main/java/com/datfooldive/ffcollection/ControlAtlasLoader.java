package com.datfooldive.ffcollection;

import android.content.Context;
import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.util.Log;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public final class ControlAtlasLoader {
    private static final int CAMERA_BASE = 38;
    private static final int STYLE_BASE = 19;
    private static final String STYLE_DIR = "controls/common/ffstyle/";
    private static final String TAG = "FF-Collection";
    private static final String[] ICON_FILES = {"touch_stick_base.png", "touch_stick_cap.png", "retropad/dpad_up.png", "retropad/dpad_down.png", "retropad/dpad_left.png", "retropad/dpad_right.png", "retropad/button_a.png", "retropad/button_b.png", "retropad/button_x.png", "retropad/button_y.png", "retropad/button_l1.png", "retropad/button_r1.png", "retropad/button_l2.png", "retropad/button_r2.png", "retropad/button_l3.png", "retropad/button_r3.png", "retropad/button_start.png", "retropad/button_select.png", "retropad/hotkey_menu.png"};
    private static final String[][] FF1_ICONS = {new String[]{"0", "stick_base", null}, new String[]{"1", "stick_cap", null}, new String[]{"6", "hand", "shutter"}, new String[]{"7", "camera", "camera"}, new String[]{"8", "run", "quickaim"}, new String[]{"9", "menu", "quickturn"}, new String[]{"10", "zoomin", "zoomin"}, new String[]{"11", "zoomout", "zoomout"}, new String[]{"12", "special", "special"}, new String[]{"13", "shutter", "shutter"}, new String[]{"16", "pause", "pause"}, new String[]{"17", "map", "map"}};
    private static final String[][] FF2_ICONS = {new String[]{"0", "stick_base", null}, new String[]{"1", "stick_cap", null}, new String[]{"6", "hand", "switchlens"}, new String[]{"7", "camera", "camera"}, new String[]{"8", "run", "quickaim"}, new String[]{"9", "menu", "special"}, new String[]{"12", "film", "film"}, new String[]{"13", "shutter", "shutter"}, new String[]{"15", "quickturn", "quickturn"}, new String[]{"16", "pause", "pause"}, new String[]{"17", "map", "map"}};

    public static native void nativeUploadControlIcon(int i, int i2, int i3, byte[] bArr);

    ControlAtlasLoader() {
    }

    static void loadAll(Context context, String str) {
        char c;
        int i;
        String[][] strArr;
        int i2;
        AssetManager assets = context.getAssets();
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inPreferredConfig = Bitmap.Config.ARGB_8888;
        int i3 = 1;
        options.inPremultiplied = true;
        char c2 = 0;
        int i4 = 0;
        int i5 = 0;
        while (true) {
            String[] strArr2 = ICON_FILES;
            c = 2;
            if (i4 >= strArr2.length) {
                break;
            }
            String str2 = strArr2[i4];
            if (upload(assets, options, i4, "controls/" + str + "/" + str2, "controls/common/" + str2)) {
                i5++;
            } else {
                Log.w(TAG, "ControlAtlasLoader: missing icon " + str2);
            }
            i4++;
        }
        String[][] strArr3 = "FatalFrame2".equals(str) ? FF2_ICONS : FF1_ICONS;
        int i6 = 0;
        int i7 = 0;
        for (int length = strArr3.length; i6 < length; length = i2) {
            String[] strArr4 = strArr3[i6];
            int i8 = Integer.parseInt(strArr4[c2]);
            char c3 = c2;
            char c4 = c;
            if (strArr4[i3] != null) {
                int i9 = i8 + STYLE_BASE;
                strArr = strArr3;
                String[] strArr5 = new String[i3];
                i = i3;
                i2 = length;
                strArr5[c3] = STYLE_DIR + strArr4[i] + ".png";
                if (upload(assets, options, i9, strArr5)) {
                    i7++;
                }
            } else {
                i = i3;
                strArr = strArr3;
                i2 = length;
            }
            if (strArr4[c4] != null) {
                int i10 = i8 + CAMERA_BASE;
                i3 = i;
                String[] strArr6 = new String[i3];
                strArr6[c3] = STYLE_DIR + strArr4[c4] + ".png";
                if (upload(assets, options, i10, strArr6)) {
                    i7++;
                }
            } else {
                i3 = i;
            }
            i6++;
            c2 = c3;
            c = c4;
            strArr3 = strArr;
        }
        Log.i(TAG, "ControlAtlasLoader: uploaded " + i5 + "/" + ICON_FILES.length + " retropad and " + i7 + " icon-style PNGs for " + str);
    }

    private static boolean upload(AssetManager assetManager, BitmapFactory.Options options, int i, String... strArr) {
        Bitmap bitmapDecodeFirst = decodeFirst(assetManager, options, strArr);
        if (bitmapDecodeFirst == null) {
            return false;
        }
        if (bitmapDecodeFirst.getConfig() != Bitmap.Config.ARGB_8888) {
            Bitmap bitmapCopy = bitmapDecodeFirst.copy(Bitmap.Config.ARGB_8888, false);
            bitmapDecodeFirst.recycle();
            if (bitmapCopy == null) {
                return false;
            }
            bitmapDecodeFirst = bitmapCopy;
        }
        int width = bitmapDecodeFirst.getWidth();
        int height = bitmapDecodeFirst.getHeight();
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(width * height * 4);
        bitmapDecodeFirst.copyPixelsToBuffer(byteBufferAllocate);
        bitmapDecodeFirst.recycle();
        nativeUploadControlIcon(i, width, height, byteBufferAllocate.array());
        return true;
    }

    private static Bitmap decodeFirst(AssetManager assetManager, BitmapFactory.Options options, String... strArr) {
        for (String str : strArr) {
            try {
                InputStream inputStreamOpen = assetManager.open(str);
                try {
                    Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStreamOpen, null, options);
                    if (bitmapDecodeStream != null) {
                        if (inputStreamOpen != null) {
                            inputStreamOpen.close();
                        }
                        return bitmapDecodeStream;
                    }
                    if (inputStreamOpen != null) {
                        inputStreamOpen.close();
                    }
                } catch (Throwable th) {
                    if (inputStreamOpen != null) {
                        try {
                            inputStreamOpen.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    }
                    throw th;
                }
            } catch (IOException unused) {
            }
        }
        return null;
    }
}
