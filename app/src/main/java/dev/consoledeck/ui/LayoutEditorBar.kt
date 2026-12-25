package dev.consoledeck.ui

import android.content.Context
import android.graphics.Color
import android.os.Handler
import android.os.Looper
import android.view.Gravity
import android.view.View
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView
import dev.consoledeck.bridge.LayoutAction
import dev.consoledeck.bridge.LayoutSelectionState
import dev.consoledeck.bridge.RuntimeEngineBridge

class LayoutEditorBar(
    context: Context,
    private val bridge: RuntimeEngineBridge,
    private val onFinished: () -> Unit
) : LinearLayout(context) {

    private val handler = Handler(Looper.getMainLooper())
    private val selectionLabel: TextView
    private val smallerButton: Button
    private val biggerButton: Button
    private val hideButton: Button
    private var shown: Boolean = false

    private val refresher = object : Runnable {
        override fun run() {
            if (shown) {
                refresh()
                handler.postDelayed(this, REFRESH_MS)
            }
        }
    }

    init {
        orientation = HORIZONTAL
        gravity = Gravity.CENTER_VERTICAL
        setBackgroundColor(Color.parseColor("#DD181B22"))
        setPadding(24, 12, 24, 12)
        isClickable = true

        selectionLabel = TextView(context).apply {
            text = "Selected: None"
            setTextColor(Color.WHITE)
            setPadding(0, 0, 24, 0)
        }
        addView(selectionLabel)

        addActionButton("Reset", LayoutAction.RESET)
        smallerButton = addActionButton("-", LayoutAction.SMALLER)
        biggerButton = addActionButton("+", LayoutAction.BIGGER)

        hideButton = Button(context).apply {
            text = "Hide"
            setOnClickListener {
                renderState(bridge.sendLayoutAction(LayoutAction.TOGGLE_HIDE))
            }
        }
        addView(hideButton)

        addView(Button(context).apply {
            text = "Cancel"
            setOnClickListener {
                bridge.sendLayoutAction(LayoutAction.CANCEL)
                hideBar()
                onFinished()
            }
        })

        addView(Button(context).apply {
            text = "Done"
            setOnClickListener {
                bridge.sendLayoutAction(LayoutAction.DONE)
                hideBar()
                onFinished()
            }
        })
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

    fun refresh() {
        renderState(bridge.pollLayoutState())
    }

    override fun onDetachedFromWindow() {
        hideBar()
        super.onDetachedFromWindow()
    }

    private fun addActionButton(label: String, action: LayoutAction): Button {
        val btn = Button(context).apply {
            text = label
            setOnClickListener { renderState(bridge.sendLayoutAction(action)) }
        }
        addView(btn)
        return btn
    }

    private fun renderState(state: LayoutSelectionState) {
        val hasSelection = state.label.isNotBlank() && state.label != "None"
        selectionLabel.text = "Selected: ${state.label.ifBlank { "None" }}"
        smallerButton.alpha = if (hasSelection) 1.0f else 0.35f
        biggerButton.alpha = if (hasSelection) 1.0f else 0.35f
        hideButton.isEnabled = state.canHide
        hideButton.alpha = if (state.canHide) 1.0f else 0.35f
        hideButton.text = if (state.isHidden) "Show" else "Hide"
    }

    private companion object {
        const val REFRESH_MS = 160L
    }
}
