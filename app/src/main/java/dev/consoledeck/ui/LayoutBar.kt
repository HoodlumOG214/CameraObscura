package dev.consoledeck.ui
import com.cameraobscura.R

import android.content.Context
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.StateListDrawable
import android.os.Handler
import android.os.Looper
import android.util.TypedValue
import android.view.Gravity
import android.view.View
import android.widget.LinearLayout
import android.widget.TextView

internal class LayoutBar(context: Context) : LinearLayout(context) {
    private val handler = Handler(Looper.getMainLooper())
    private val bigger: TextView
    private val hide: TextView
    private val picked: TextView
    private val smaller: TextView
    private var shown = false

    private val refresher = object : Runnable {
        override fun run() {
            if (shown) {
                refresh()
                handler.postDelayed(this, REFRESH_MS)
            }
        }
    }

    init {
        orientation = VERTICAL
        gravity = Gravity.CENTER_HORIZONTAL
        visibility = View.GONE

        val bar = LinearLayout(context).apply {
            orientation = HORIZONTAL
            isBaselineAligned = false
            gravity = Gravity.CENTER_VERTICAL
            setPadding(dp(6f), dp(6f), dp(6f), dp(6f))
            background = box(-300937196, -12961212)
            isClickable = true
        }

        bar.addView(makeButton("RESET", RESET, false), btnParams(68))
        smaller = makeButton("−", SMALLER, false).apply {
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 18f)
        }
        bigger = makeButton("+", BIGGER, false).apply {
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 18f)
        }
        bar.addView(smaller, btnParams(42))
        bar.addView(bigger, btnParams(42))
        hide = makeButton("HIDE", HIDE, false)
        bar.addView(hide, btnParams(68))
        bar.addView(makeButton("CANCEL", CANCEL, false), btnParams(72))
        bar.addView(makeButton("DONE", DONE, true), btnParams(68))
        addView(bar, LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT))

        picked = makeText("", 12f, -855307).apply {
            setShadowLayer(4f, 0f, 0f, -16777216)
            setPadding(0, dp(4f), 0, 0)
        }
        addView(picked)
    }

    fun showBar() {
        shown = true
        visibility = View.VISIBLE
        bringToFront()
        handler.removeCallbacks(refresher)
        handler.post(refresher)
    }

    fun hideBar() {
        shown = false
        handler.removeCallbacks(refresher)
        visibility = View.GONE
    }

    private fun refresh() {
        val state = nativeState()
        if (state == null || state.size < HIDE) {
            hideBar()
            return
        }
        val label = state[RESET]
        val hasSelection = !label.isNullOrEmpty()
        val canHide = state[SMALLER] == "1"
        val isHidden = state[BIGGER] == "1"

        picked.text = if (hasSelection) label else ""
        picked.visibility = if (hasSelection) View.VISIBLE else View.INVISIBLE
        smaller.alpha = if (hasSelection) 1.0f else 0.35f
        bigger.alpha = if (hasSelection) 1.0f else 0.35f
        hide.alpha = if (canHide) 1.0f else 0.35f
        hide.text = if (isHidden) "SHOW" else "HIDE"
    }

    private fun makeButton(label: String, action: Int, accent: Boolean): TextView {
        return makeText(label, 12f, -855307).apply {
            gravity = Gravity.CENTER
            includeFontPadding = false
            background = StateListDrawable().apply {
                addState(intArrayOf(android.R.attr.state_pressed), box(-13290176, -12961212))
                addState(intArrayOf(), box(if (accent) -7464156 else -14737626, 0))
            }
            isClickable = true
            setOnClickListener {
                nativeAction(action)
                if (shown) {
                    refresh()
                }
            }
        }
    }

    private fun btnParams(widthDp: Int): LayoutParams {
        return LayoutParams(dp(widthDp.toFloat()), dp(34f)).apply {
            val margin = dp(2f)
            leftMargin = margin
            rightMargin = margin
        }
    }

    private fun makeText(text: String, sizeSp: Float, color: Int): TextView {
        return TextView(context).apply {
            this.text = text
            setTextSize(TypedValue.COMPLEX_UNIT_SP, sizeSp)
            setTextColor(color)
        }
    }

    private fun box(fillColor: Int, strokeColor: Int): GradientDrawable {
        return GradientDrawable().apply {
            setColor(fillColor)
            if (strokeColor != 0) {
                setStroke(dp(1f), strokeColor)
            }
        }
    }

    private fun dp(value: Float): Int {
        return (value * resources.displayMetrics.density + 0.5f).toInt()
    }

    companion object {
        private const val RESET = 0
        private const val SMALLER = 1
        private const val BIGGER = 2
        private const val HIDE = 3
        private const val CANCEL = 4
        private const val DONE = 5
        private const val REFRESH_MS = 160L

        @JvmStatic
        private external fun nativeAction(action: Int)

        @JvmStatic
        private external fun nativeState(): Array<String>?
    }
}
