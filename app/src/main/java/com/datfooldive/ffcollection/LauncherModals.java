package com.datfooldive.ffcollection;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Typeface;
import android.net.Uri;
import android.util.TypedValue;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
final class LauncherModals {
    private static final int COL_ACCENT = -6415580;
    private static final int COL_BACKDROP = -872086520;
    private static final int COL_CARD = -200274411;
    private static final int COL_DIM = -8554358;
    private static final int COL_DIVIDER = 536870911;
    private static final int COL_LINK = -1545613;
    private static final int COL_MUTED = -4672572;
    private static final int COL_TEXT = -723722;
    private final Activity activity;
    private final LinearLayout card;
    private boolean indonesian;
    private Mode mode = Mode.NONE;
    private final Runnable onDismiss;
    private final FrameLayout overlay;
    private UpdateChecker.Info pendingUpdate;
    private UpdateChecker.Info update;

    enum Mode {
        NONE,
        GUIDE,
        INFO,
        UPDATE
    }

    LauncherModals(Activity activity, FrameLayout frameLayout, Runnable runnable) {
        this.activity = activity;
        this.onDismiss = runnable;
        String language = Locale.getDefault().getLanguage();
        this.indonesian = "id".equalsIgnoreCase(language) || "in".equalsIgnoreCase(language);
        FrameLayout frameLayout2 = new FrameLayout(activity);
        this.overlay = frameLayout2;
        frameLayout2.setBackgroundColor(COL_BACKDROP);
        frameLayout2.setVisibility(8);
        frameLayout2.setClickable(true);
        frameLayout2.setFocusable(true);
        frameLayout2.setOnClickListener(new View.OnClickListener() { // from class: com.datfooldive.ffcollection.LauncherModals$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$new$0(view);
            }
        });
        LinearLayout linearLayout = new LinearLayout(activity);
        this.card = linearLayout;
        linearLayout.setOrientation(1);
        linearLayout.setClickable(true);
        linearLayout.setBackgroundColor(COL_CARD);
        linearLayout.setElevation(dp(18));
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(Math.min(dp(540), Math.round(activity.getResources().getDisplayMetrics().widthPixels * 0.84f)), Math.min(dp(340), Math.round(activity.getResources().getDisplayMetrics().heightPixels * 0.84f)));
        layoutParams.gravity = 17;
        frameLayout2.addView(linearLayout, layoutParams);
        frameLayout.addView(frameLayout2, new FrameLayout.LayoutParams(-1, -1));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$new$0(View view) {
        dismiss();
    }

    boolean isOpen() {
        return this.mode != Mode.NONE;
    }

    void showGuide() {
        this.mode = Mode.GUIDE;
        rebuild();
        openOverlay();
    }

    void showInfo() {
        this.mode = Mode.INFO;
        rebuild();
        openOverlay();
    }

    void showUpdate(UpdateChecker.Info info) {
        if (this.mode != Mode.NONE) {
            this.pendingUpdate = info;
            return;
        }
        this.update = info;
        this.mode = Mode.UPDATE;
        rebuild();
        openOverlay();
    }

    void dismiss() {
        if (this.mode == Mode.NONE) {
            return;
        }
        this.mode = Mode.NONE;
        this.overlay.animate().alpha(0.0f).setDuration(140L).withEndAction(new Runnable() { // from class: com.datfooldive.ffcollection.LauncherModals$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$dismiss$1();
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$dismiss$1() {
        this.overlay.setVisibility(8);
        Runnable runnable = this.onDismiss;
        if (runnable != null) {
            runnable.run();
        }
        UpdateChecker.Info info = this.pendingUpdate;
        if (info != null) {
            this.pendingUpdate = null;
            showUpdate(info);
        }
    }

    private void openOverlay() {
        this.overlay.animate().cancel();
        this.overlay.setVisibility(0);
        this.overlay.setAlpha(0.0f);
        this.overlay.animate().alpha(1.0f).setDuration(160L).start();
    }

    private void rebuild() {
        this.card.removeAllViews();
        if (this.mode == Mode.GUIDE) {
            buildGuideContent();
            return;
        }
        if (this.mode == Mode.INFO) {
            buildInfoContent();
        } else {
            if (this.mode != Mode.UPDATE || this.update == null) {
                return;
            }
            buildUpdateContent();
        }
    }

    private void buildUpdateContent() {
        String str;
        String str2;
        this.card.addView(makeHeader(this.indonesian ? "UPDATE TERSEDIA" : "UPDATE AVAILABLE"));
        this.card.addView(makeDivider());
        ScrollView scrollView = new ScrollView(this.activity);
        scrollView.setVerticalScrollBarEnabled(true);
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(22), dp(16), dp(22), dp(14));
        try {
            str = this.activity.getPackageManager().getPackageInfo(this.activity.getPackageName(), 0).versionName;
        } catch (Exception unused) {
            str = "";
        }
        String str3 = (this.indonesian ? "Versi baru" : "New version") + (this.update.versionName.isEmpty() ? "" : " " + this.update.versionName);
        if (this.indonesian) {
            str2 = "Versi terpasang: " + str + ". Update bersifat opsional, kamu bisa tetap bermain.";
        } else {
            str2 = "Installed: " + str + ". Updating is optional, you can keep playing.";
        }
        linearLayout.addView(makeStep(str3, str2));
        String str4 = this.indonesian ? this.update.notesId : this.update.notesEn;
        if (str4 != null && !str4.isEmpty()) {
            linearLayout.addView(makeStep(this.indonesian ? "Yang baru" : "What's new", str4));
        }
        scrollView.addView(linearLayout);
        this.card.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        this.card.addView(makeDivider());
        LinearLayout linearLayoutMakeFooter = makeFooter(this.indonesian ? "NANTI" : "LATER");
        TextView textView = (TextView) linearLayoutMakeFooter.getChildAt(0);
        textView.setBackgroundColor(-14014416);
        textView.setTextColor(COL_MUTED);
        TextView textView2 = new TextView(this.activity);
        textView2.setText("DOWNLOAD");
        textView2.setTextColor(-1);
        textView2.setTextSize(2, 12.0f);
        textView2.setTypeface(Typeface.DEFAULT_BOLD);
        textView2.setLetterSpacing(0.08f);
        textView2.setGravity(17);
        textView2.setPadding(dp(22), dp(9), dp(22), dp(9));
        textView2.setBackgroundColor(COL_ACCENT);
        final String str5 = this.update.url;
        textView2.setOnClickListener(new View.OnClickListener() { // from class: com.datfooldive.ffcollection.LauncherModals$$ExternalSyntheticLambda7
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$buildUpdateContent$2(str5, view);
            }
        });
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.leftMargin = dp(10);
        linearLayoutMakeFooter.addView(textView2, layoutParams);
        this.card.addView(linearLayoutMakeFooter);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$buildUpdateContent$2(String str, View view) {
        try {
            this.activity.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)));
        } catch (Exception unused) {
        }
        dismiss();
    }

    private void buildGuideContent() {
        this.card.addView(makeHeader(this.indonesian ? "PANDUAN INSTALL" : "INSTALL GUIDE"));
        this.card.addView(makeDivider());
        ScrollView scrollView = new ScrollView(this.activity);
        scrollView.setVerticalScrollBarEnabled(true);
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(22), dp(16), dp(22), dp(14));
        if (this.indonesian) {
            linearLayout.addView(makeStep("1. Izinkan Akses Penyimpanan", "Aktifkan izin Akses Semua File agar folder game bisa terbaca."));
            linearLayout.addView(makeStep("2. Siapkan File Game", "Siapkan file ISO atau hasil ekstrak game Xbox Original. File game tidak termasuk dalam aplikasi ini."));
            linearLayout.addView(makeStep("3. Salin ke Folder", "Fatal Frame: /FF-Collection/FatalFrame/\nFatal Frame II: /FF-Collection/FatalFrame2/"));
            linearLayout.addView(makeStep("4. Mainkan", "Pilih game lalu tekan Play."));
        } else {
            linearLayout.addView(makeStep("1. Grant Storage Permission", "Allow All Files Access so the app can read your game folders."));
            linearLayout.addView(makeStep("2. Prepare Game Files", "Use your own Original Xbox ISO or extracted game files. No game files are included."));
            linearLayout.addView(makeStep("3. Copy to Folder", "Fatal Frame: /FF-Collection/FatalFrame/\nFatal Frame II: /FF-Collection/FatalFrame2/"));
            linearLayout.addView(makeStep("4. Play", "Select a game and tap Play."));
        }
        scrollView.addView(linearLayout);
        this.card.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        this.card.addView(makeDivider());
        this.card.addView(makeFooter(this.indonesian ? "MENGERTI" : "GOT IT"));
    }

    private void buildInfoContent() {
        String str;
        this.card.addView(makeHeader(this.indonesian ? "TENTANG & KREDIT" : "ABOUT & CREDITS"));
        this.card.addView(makeDivider());
        ScrollView scrollView = new ScrollView(this.activity);
        scrollView.setVerticalScrollBarEnabled(true);
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(1);
        linearLayout.setPadding(dp(22), dp(16), dp(22), dp(14));
        if (this.indonesian) {
            str = "Port native Android untuk Fatal Frame dan Fatal Frame II versi Original Xbox.";
        } else {
            str = "Native Android port of Original Xbox Fatal Frame and Fatal Frame II.";
        }
        linearLayout.addView(makeStep("Fatal Frame", str));
        linearLayout.addView(makeSectionTitle(this.indonesian ? "Game" : "Games"));
        linearLayout.addView(makeGameRow("Fatal Frame", dp(4)));
        linearLayout.addView(makeGameRow("Fatal Frame II: Crimson Butterfly", dp(12)));
        linearLayout.addView(makeSectionTitle(this.indonesian ? "Kredit" : "Credits"));
        linearLayout.addView(makeCreditRow("datfooldive", "github.com/datfooldive", "https://github.com/datfooldive"));
        linearLayout.addView(makeCreditRow("PotatoRecomp", "github.com/PotatoRecomp", "https://github.com/PotatoRecomp"));
        scrollView.addView(linearLayout);
        this.card.addView(scrollView, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        this.card.addView(makeDivider());
        this.card.addView(makeFooter(this.indonesian ? "TUTUP" : "CLOSE"));
    }

    private LinearLayout makeHeader(String str) {
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(22), dp(14), dp(16), dp(14));
        TextView textView = new TextView(this.activity);
        textView.setText(str);
        textView.setTextColor(COL_TEXT);
        textView.setTextSize(2, 13.5f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setLetterSpacing(0.1f);
        linearLayout.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        LinearLayout linearLayout2 = new LinearLayout(this.activity);
        linearLayout2.setOrientation(0);
        linearLayout2.setGravity(16);
        linearLayout2.setPadding(dp(2), dp(2), dp(2), dp(2));
        linearLayout2.setBackgroundColor(-15001564);
        linearLayout2.addView(makeLangButton("EN", !this.indonesian, new Runnable() { // from class: com.datfooldive.ffcollection.LauncherModals$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$makeHeader$3();
            }
        }));
        linearLayout2.addView(makeLangButton("ID", this.indonesian, new Runnable() { // from class: com.datfooldive.ffcollection.LauncherModals$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                this.f$0.lambda$makeHeader$4();
            }
        }));
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.rightMargin = dp(10);
        linearLayout.addView(linearLayout2, layoutParams);
        TextView textView2 = new TextView(this.activity);
        textView2.setText("✕");
        textView2.setTextColor(COL_MUTED);
        textView2.setTextSize(2, 15.0f);
        textView2.setGravity(17);
        textView2.setPadding(dp(6), dp(2), dp(4), dp(2));
        textView2.setOnClickListener(new View.OnClickListener() { // from class: com.datfooldive.ffcollection.LauncherModals$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$makeHeader$5(view);
            }
        });
        linearLayout.addView(textView2);
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$makeHeader$3() {
        if (this.indonesian) {
            this.indonesian = false;
            rebuild();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$makeHeader$4() {
        if (this.indonesian) {
            return;
        }
        this.indonesian = true;
        rebuild();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$makeHeader$5(View view) {
        dismiss();
    }

    private TextView makeLangButton(String str, boolean z, final Runnable runnable) {
        TextView textView = new TextView(this.activity);
        textView.setText(str);
        textView.setTextSize(2, 11.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setLetterSpacing(0.06f);
        textView.setGravity(17);
        textView.setTextColor(z ? -1 : -6909788);
        textView.setPadding(dp(11), dp(4), dp(11), dp(4));
        if (z) {
            textView.setBackgroundColor(COL_ACCENT);
        }
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.datfooldive.ffcollection.LauncherModals$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                runnable.run();
            }
        });
        return textView;
    }

    private LinearLayout makeStep(String str, String str2) {
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(1);
        TextView textView = new TextView(this.activity);
        textView.setText(str);
        textView.setTextColor(COL_TEXT);
        textView.setTextSize(2, 13.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        linearLayout.addView(textView);
        TextView textView2 = new TextView(this.activity);
        textView2.setText(str2);
        textView2.setTextColor(COL_MUTED);
        textView2.setTextSize(2, 11.5f);
        textView2.setLineSpacing(dp(2), 1.0f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(3);
        linearLayout.addView(textView2, layoutParams);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-1, -2);
        layoutParams2.bottomMargin = dp(12);
        linearLayout.setLayoutParams(layoutParams2);
        return linearLayout;
    }

    private TextView makeSectionTitle(String str) {
        TextView textView = new TextView(this.activity);
        textView.setText(str);
        textView.setTextColor(COL_TEXT);
        textView.setTextSize(2, 13.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.topMargin = dp(2);
        layoutParams.bottomMargin = dp(6);
        textView.setLayoutParams(layoutParams);
        return textView;
    }

    private TextView makeGameRow(String str, int i) {
        TextView textView = new TextView(this.activity);
        textView.setText(str);
        textView.setTextColor(COL_MUTED);
        textView.setTextSize(2, 11.5f);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = i;
        textView.setLayoutParams(layoutParams);
        return textView;
    }

    private LinearLayout makeCreditRow(String str, String str2, final String str3) {
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(16);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.bottomMargin = dp(6);
        linearLayout.setLayoutParams(layoutParams);
        TextView textView = new TextView(this.activity);
        textView.setText(str);
        textView.setTextColor(COL_MUTED);
        textView.setTextSize(2, 11.5f);
        linearLayout.addView(textView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView textView2 = new TextView(this.activity);
        textView2.setText(str2);
        textView2.setTextColor(COL_LINK);
        textView2.setTextSize(2, 11.5f);
        textView2.setTypeface(Typeface.DEFAULT_BOLD);
        textView2.setPaintFlags(textView2.getPaintFlags() | 8);
        textView2.setPadding(dp(8), dp(2), 0, dp(2));
        textView2.setOnClickListener(new View.OnClickListener() { // from class: com.datfooldive.ffcollection.LauncherModals$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$makeCreditRow$7(str3, view);
            }
        });
        linearLayout.addView(textView2);
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$makeCreditRow$7(String str, View view) {
        try {
            this.activity.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(str)));
        } catch (Exception unused) {
        }
    }

    private LinearLayout makeFooter(String str) {
        LinearLayout linearLayout = new LinearLayout(this.activity);
        linearLayout.setOrientation(0);
        linearLayout.setGravity(8388629);
        linearLayout.setPadding(dp(20), dp(10), dp(20), dp(10));
        TextView textView = new TextView(this.activity);
        textView.setText(str);
        textView.setTextColor(-1);
        textView.setTextSize(2, 12.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        textView.setLetterSpacing(0.08f);
        textView.setGravity(17);
        textView.setPadding(dp(22), dp(9), dp(22), dp(9));
        textView.setBackgroundColor(COL_ACCENT);
        textView.setOnClickListener(new View.OnClickListener() { // from class: com.datfooldive.ffcollection.LauncherModals$$ExternalSyntheticLambda8
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$makeFooter$8(view);
            }
        });
        linearLayout.addView(textView);
        return linearLayout;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$makeFooter$8(View view) {
        dismiss();
    }

    private View makeDivider() {
        View view = new View(this.activity);
        view.setBackgroundColor(COL_DIVIDER);
        view.setLayoutParams(new LinearLayout.LayoutParams(-1, dp(1)));
        return view;
    }

    private int dp(int i) {
        return Math.round(TypedValue.applyDimension(1, i, this.activity.getResources().getDisplayMetrics()));
    }
}
