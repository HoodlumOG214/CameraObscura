package com.datfooldive.ffcollection;

import android.content.Context;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class LayoutBar extends LinearLayout {
    private static final int BIGGER = 2;
    private static final int CANCEL = 4;
    private static final int DONE = 5;
    private static final int HIDE = 3;
    private static final long REFRESH_MS = 160;
    private static final int RESET = 0;
    private static final int SMALLER = 1;
    private final TextView bigger;
    private final Handler handler;
    private final TextView hide;
    private final TextView picked;
    private final Runnable refresher;
    private boolean shown;
    private final TextView smaller;

    public static native void nativeAction(int i);

    public static native String[] nativeState();

    LayoutBar(Context context) {
        super(context);
        this.handler = new Handler(Looper.getMainLooper());
        this.refresher = new Runnable() { // from class: com.datfooldive.ffcollection.LayoutBar.1
            @Override // java.lang.Runnable
            public void run() {
                if (LayoutBar.this.shown) {
                    LayoutBar.this.refresh();
                    LayoutBar.this.handler.postDelayed(this, LayoutBar.REFRESH_MS);
                }
            }
        };
        setOrientation(SMALLER);
        setGravity(SMALLER);
        setVisibility(8);
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(RESET);
        linearLayout.setBaselineAligned(false);
        linearLayout.setGravity(16);
        linearLayout.setPadding(dp(6.0f), dp(6.0f), dp(6.0f), dp(6.0f));
        linearLayout.setBackground(box(-300937196, -12961212));
        linearLayout.setClickable(true);
        linearLayout.addView(makeButton("RESET", RESET, false), btnParams(68));
        TextView textViewMakeButton = makeButton("−", SMALLER, false);
        this.smaller = textViewMakeButton;
        TextView textViewMakeButton2 = makeButton("+", BIGGER, false);
        this.bigger = textViewMakeButton2;
        textViewMakeButton.setTextSize(BIGGER, 18.0f);
        textViewMakeButton2.setTextSize(BIGGER, 18.0f);
        linearLayout.addView(textViewMakeButton, btnParams(42));
        linearLayout.addView(textViewMakeButton2, btnParams(42));
        TextView textViewMakeButton3 = makeButton("HIDE", HIDE, false);
        this.hide = textViewMakeButton3;
        linearLayout.addView(textViewMakeButton3, btnParams(68));
        linearLayout.addView(makeButton("CANCEL", CANCEL, false), btnParams(72));
        linearLayout.addView(makeButton("DONE", DONE, true), btnParams(68));
        addView(linearLayout, new LinearLayout.LayoutParams(-2, -2));
        TextView textViewMakeText = makeText("", 12.0f, -855307);
        this.picked = textViewMakeText;
        textViewMakeText.setShadowLayer(4.0f, 0.0f, 0.0f, -16777216);
        textViewMakeText.setPadding(RESET, dp(4.0f), RESET, RESET);
        addView(textViewMakeText);
    }

    void showBar() {
        this.shown = true;
        setVisibility(RESET);
        bringToFront();
        this.handler.removeCallbacks(this.refresher);
        this.handler.post(this.refresher);
    }

    void hideBar() {
        this.shown = false;
        this.handler.removeCallbacks(this.refresher);
        setVisibility(8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refresh() {
        String[] strArrNativeState = nativeState();
        if (strArrNativeState == null || strArrNativeState.length < HIDE) {
            hideBar();
            return;
        }
        int i = RESET;
        String str = strArrNativeState[RESET];
        boolean z = (str == null || str.isEmpty()) ? RESET : SMALLER;
        boolean zEquals = "1".equals(strArrNativeState[SMALLER]);
        boolean zEquals2 = "1".equals(strArrNativeState[BIGGER]);
        this.picked.setText(z ? strArrNativeState[RESET] : "");
        TextView textView = this.picked;
        if (!z) {
            i = CANCEL;
        }
        textView.setVisibility(i);
        this.smaller.setAlpha(z ? 1.0f : 0.35f);
        this.bigger.setAlpha(z ? 1.0f : 0.35f);
        this.hide.setAlpha(zEquals ? 1.0f : 0.35f);
        this.hide.setText(zEquals2 ? "SHOW" : "HIDE");
    }

    private TextView makeButton(String str, final int i, boolean z) {
        TextView textViewMakeText = makeText(str, 12.0f, -855307);
        textViewMakeText.setGravity(17);
        textViewMakeText.setIncludeFontPadding(false);
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{android.R.attr.state_pressed}, box(-13290176, -12961212));
        stateListDrawable.addState(new int[RESET], box(z ? -7464156 : -14737626, RESET));
        textViewMakeText.setBackground(stateListDrawable);
        textViewMakeText.setClickable(true);
        textViewMakeText.setOnClickListener(new View.OnClickListener() { // from class: com.datfooldive.ffcollection.LayoutBar$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.lambda$makeButton$0(i, view);
            }
        });
        return textViewMakeText;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$makeButton$0(int i, View view) {
        nativeAction(i);
        if (this.shown) {
            refresh();
        }
    }

    private LinearLayout.LayoutParams btnParams(int i) {
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dp(i), dp(34.0f));
        int iDp = dp(2.0f);
        layoutParams.rightMargin = iDp;
        layoutParams.leftMargin = iDp;
        return layoutParams;
    }

    private TextView makeText(String str, float f, int i) {
        TextView textView = new TextView(getContext());
        textView.setText(str);
        textView.setTextSize(BIGGER, f);
        textView.setTextColor(i);
        return textView;
    }

    private GradientDrawable box(int i, int i2) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        if (i2 != 0) {
            gradientDrawable.setStroke(dp(1.0f), i2);
        }
        return gradientDrawable;
    }

    private int dp(float f) {
        return (int) ((f * getResources().getDisplayMetrics().density) + 0.5f);
    }
}
