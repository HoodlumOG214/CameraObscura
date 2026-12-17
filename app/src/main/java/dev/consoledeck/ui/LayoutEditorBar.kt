package dev.consoledeck.ui

import android.content.Context
import android.graphics.Color
import android.view.Gravity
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

    private val selectionLabel: TextView
    private val hideButton: Button

    init {
        orientation = HORIZONTAL
        gravity = Gravity.CENTER_VERTICAL
        setBackgroundColor(Color.parseColor("#DD181B22"))
        setPadding(24, 12, 24, 12)

        selectionLabel = TextView(context).apply {
            text = "Selected: None"
            setTextColor(Color.WHITE)
            setPadding(0, 0, 24, 0)
        }
        addView(selectionLabel)

        addActionButton("Reset", LayoutAction.RESET)
        addActionButton("-", LayoutAction.SMALLER)
        addActionButton("+", LayoutAction.BIGGER)

        hideButton = Button(context).apply {
            text = "Hide"
            setOnClickListener {
                val state = bridge.sendLayoutAction(LayoutAction.TOGGLE_HIDE)
                renderState(state)
            }
        }
        addView(hideButton)

        addView(Button(context).apply {
            text = "Cancel"
            setOnClickListener {
                bridge.sendLayoutAction(LayoutAction.CANCEL)
                onFinished()
            }
        })

        addView(Button(context).apply {
            text = "Done"
            setOnClickListener {
                bridge.sendLayoutAction(LayoutAction.DONE)
                onFinished()
            }
        })

        renderState(bridge.pollLayoutState())
    }

    fun refresh() {
        renderState(bridge.pollLayoutState())
    }

    private fun addActionButton(label: String, action: LayoutAction) {
        addView(Button(context).apply {
            text = label
            setOnClickListener { renderState(bridge.sendLayoutAction(action)) }
        })
    }

    private fun renderState(state: LayoutSelectionState) {
        selectionLabel.text = "Selected: ${state.label.ifBlank { "None" }}"
        hideButton.isEnabled = state.canHide
        hideButton.text = if (state.isHidden) "Show" else "Hide"
    }
}
