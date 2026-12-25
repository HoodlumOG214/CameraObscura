package com.datfooldive.ffcollection

import android.app.Activity
import android.content.Intent
import android.graphics.Paint
import android.graphics.Typeface
import android.net.Uri
import android.util.TypedValue
import android.view.Gravity
import android.view.View
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView
import java.util.Locale
import kotlin.math.min
import kotlin.math.roundToInt

internal class LauncherModals(
    private val activity: Activity,
    root: FrameLayout,
    private val onDismiss: Runnable?
) {
    enum class Mode { NONE, GUIDE, INFO, UPDATE }

    private val overlay: FrameLayout
    private val card: LinearLayout
    private var indonesian: Boolean
    private var mode = Mode.NONE
    private var pendingUpdate: UpdateChecker.Info? = null
    private var update: UpdateChecker.Info? = null

    init {
        val lang = Locale.getDefault().language
        indonesian = lang.equals("id", ignoreCase = true) || lang.equals("in", ignoreCase = true)

        overlay = FrameLayout(activity).apply {
            setBackgroundColor(COL_BACKDROP)
            visibility = View.GONE
            isClickable = true
            isFocusable = true
            setOnClickListener { dismiss() }
        }

        card = LinearLayout(activity).apply {
            orientation = LinearLayout.VERTICAL
            isClickable = true
            setBackgroundColor(COL_CARD)
            elevation = dp(18).toFloat()
        }

        val dm = activity.resources.displayMetrics
        val cardParams = FrameLayout.LayoutParams(
            min(dp(540), (dm.widthPixels * 0.84f).roundToInt()),
            min(dp(340), (dm.heightPixels * 0.84f).roundToInt())
        ).apply {
            gravity = Gravity.CENTER
        }
        overlay.addView(card, cardParams)
        root.addView(
            overlay,
            FrameLayout.LayoutParams(
                FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT
            )
        )
    }

    fun isOpen(): Boolean = mode != Mode.NONE

    fun showGuide() {
        mode = Mode.GUIDE
        rebuild()
        openOverlay()
    }

    fun showInfo() {
        mode = Mode.INFO
        rebuild()
        openOverlay()
    }

    fun showUpdate(info: UpdateChecker.Info) {
        if (mode != Mode.NONE) {
            pendingUpdate = info
            return
        }
        update = info
        mode = Mode.UPDATE
        rebuild()
        openOverlay()
    }

    fun dismiss() {
        if (mode == Mode.NONE) return
        mode = Mode.NONE
        overlay.animate().alpha(0f).setDuration(140L).withEndAction {
            overlay.visibility = View.GONE
            onDismiss?.run()
            pendingUpdate?.let {
                pendingUpdate = null
                showUpdate(it)
            }
        }.start()
    }

    private fun openOverlay() {
        overlay.animate().cancel()
        overlay.visibility = View.VISIBLE
        overlay.alpha = 0f
        overlay.animate().alpha(1f).setDuration(160L).start()
    }

    private fun rebuild() {
        card.removeAllViews()
        when (mode) {
            Mode.GUIDE -> buildGuideContent()
            Mode.INFO -> buildInfoContent()
            Mode.UPDATE -> if (update != null) buildUpdateContent()
            Mode.NONE -> Unit
        }
    }

    private fun buildUpdateContent() {
        val info = update ?: return
        card.addView(makeHeader(if (indonesian) "UPDATE TERSEDIA" else "UPDATE AVAILABLE"))
        card.addView(makeDivider())

        val scroll = ScrollView(activity).apply { isVerticalScrollBarEnabled = true }
        val body = LinearLayout(activity).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(22), dp(16), dp(22), dp(14))
        }

        val currentVersion = try {
            activity.packageManager.getPackageInfo(activity.packageName, 0).versionName ?: ""
        } catch (_: Exception) {
            ""
        }

        val heading = (if (indonesian) "Versi baru" else "New version") +
            if (info.versionName.isEmpty()) "" else " ${info.versionName}"
        val desc = if (indonesian) {
            "Versi terpasang: $currentVersion. Update bersifat opsional, kamu bisa tetap bermain."
        } else {
            "Installed: $currentVersion. Updating is optional, you can keep playing."
        }
        body.addView(makeStep(heading, desc))

        val notes = if (indonesian) info.notesId else info.notesEn
        if (notes.isNotEmpty()) {
            body.addView(makeStep(if (indonesian) "Yang baru" else "What's new", notes))
        }

        scroll.addView(body)
        card.addView(scroll, LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f))
        card.addView(makeDivider())

        val footer = makeFooter(if (indonesian) "NANTI" else "LATER")
        val laterBtn = footer.getChildAt(0) as TextView
        laterBtn.setBackgroundColor(-14014416)
        laterBtn.setTextColor(COL_MUTED)

        val downloadBtn = TextView(activity).apply {
            text = "DOWNLOAD"
            setTextColor(-1)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f)
            typeface = Typeface.DEFAULT_BOLD
            letterSpacing = 0.08f
            gravity = Gravity.CENTER
            setPadding(dp(22), dp(9), dp(22), dp(9))
            setBackgroundColor(COL_ACCENT)
            setOnClickListener {
                try {
                    activity.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(info.url)))
                } catch (_: Exception) {
                }
                dismiss()
            }
        }
        footer.addView(
            downloadBtn,
            LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply { leftMargin = dp(10) }
        )
        card.addView(footer)
    }

    private fun buildGuideContent() {
        card.addView(makeHeader(if (indonesian) "PANDUAN INSTALL" else "INSTALL GUIDE"))
        card.addView(makeDivider())

        val scroll = ScrollView(activity).apply { isVerticalScrollBarEnabled = true }
        val body = LinearLayout(activity).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(22), dp(16), dp(22), dp(14))
        }

        if (indonesian) {
            body.addView(makeStep("1. Izinkan Akses Penyimpanan", "Aktifkan izin Akses Semua File agar folder game bisa terbaca."))
            body.addView(makeStep("2. Siapkan File Game", "Siapkan file ISO atau hasil ekstrak game Xbox Original. File game tidak termasuk dalam aplikasi ini."))
            body.addView(makeStep("3. Salin ke Folder", "Fatal Frame: /FF-Collection/FatalFrame/\nFatal Frame II: /FF-Collection/FatalFrame2/"))
            body.addView(makeStep("4. Mainkan", "Pilih game lalu tekan Play."))
        } else {
            body.addView(makeStep("1. Grant Storage Permission", "Allow All Files Access so the app can read your game folders."))
            body.addView(makeStep("2. Prepare Game Files", "Use your own Original Xbox ISO or extracted game files. No game files are included."))
            body.addView(makeStep("3. Copy to Folder", "Fatal Frame: /FF-Collection/FatalFrame/\nFatal Frame II: /FF-Collection/FatalFrame2/"))
            body.addView(makeStep("4. Play", "Select a game and tap Play."))
        }

        scroll.addView(body)
        card.addView(scroll, LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f))
        card.addView(makeDivider())
        card.addView(makeFooter(if (indonesian) "MENGERTI" else "GOT IT"))
    }

    private fun buildInfoContent() {
        card.addView(makeHeader(if (indonesian) "TENTANG & KREDIT" else "ABOUT & CREDITS"))
        card.addView(makeDivider())

        val scroll = ScrollView(activity).apply { isVerticalScrollBarEnabled = true }
        val body = LinearLayout(activity).apply {
            orientation = LinearLayout.VERTICAL
            setPadding(dp(22), dp(16), dp(22), dp(14))
        }

        val desc = if (indonesian) {
            "Port native Android untuk Fatal Frame dan Fatal Frame II versi Original Xbox."
        } else {
            "Native Android port of Original Xbox Fatal Frame and Fatal Frame II."
        }
        body.addView(makeStep("Fatal Frame", desc))
        body.addView(makeSectionTitle(if (indonesian) "Game" else "Games"))
        body.addView(makeGameRow("Fatal Frame", dp(4)))
        body.addView(makeGameRow("Fatal Frame II: Crimson Butterfly", dp(12)))
        body.addView(makeSectionTitle(if (indonesian) "Kredit" else "Credits"))
        body.addView(makeCreditRow("datfooldive", "github.com/datfooldive", "https://github.com/datfooldive"))
        body.addView(makeCreditRow("PotatoRecomp", "github.com/PotatoRecomp", "https://github.com/PotatoRecomp"))

        scroll.addView(body)
        card.addView(scroll, LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f))
        card.addView(makeDivider())
        card.addView(makeFooter(if (indonesian) "TUTUP" else "CLOSE"))
    }

    private fun makeHeader(title: String): LinearLayout {
        return LinearLayout(activity).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            setPadding(dp(22), dp(14), dp(16), dp(14))

            addView(TextView(activity).apply {
                text = title
                setTextColor(COL_TEXT)
                setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f)
                typeface = Typeface.DEFAULT_BOLD
                letterSpacing = 0.1f
            }, LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f))

            val langBox = LinearLayout(activity).apply {
                orientation = LinearLayout.HORIZONTAL
                gravity = Gravity.CENTER_VERTICAL
                setPadding(dp(2), dp(2), dp(2), dp(2))
                setBackgroundColor(-15001564)
                addView(makeLangButton("EN", !indonesian) {
                    if (indonesian) {
                        indonesian = false
                        rebuild()
                    }
                })
                addView(makeLangButton("ID", indonesian) {
                    if (!indonesian) {
                        indonesian = true
                        rebuild()
                    }
                })
            }
            addView(
                langBox,
                LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.WRAP_CONTENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT
                ).apply { rightMargin = dp(10) }
            )

            addView(TextView(activity).apply {
                text = "✕"
                setTextColor(COL_MUTED)
                setTextSize(TypedValue.COMPLEX_UNIT_SP, 15f)
                gravity = Gravity.CENTER
                setPadding(dp(6), dp(2), dp(4), dp(2))
                setOnClickListener { dismiss() }
            })
        }
    }

    private fun makeLangButton(label: String, active: Boolean, onClick: () -> Unit): TextView {
        return TextView(activity).apply {
            text = label
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f)
            typeface = Typeface.DEFAULT_BOLD
            letterSpacing = 0.06f
            gravity = Gravity.CENTER
            setTextColor(if (active) -1 else -6909788)
            setPadding(dp(11), dp(4), dp(11), dp(4))
            if (active) setBackgroundColor(COL_ACCENT)
            setOnClickListener { onClick() }
        }
    }

    private fun makeStep(title: String, body: String): LinearLayout {
        return LinearLayout(activity).apply {
            orientation = LinearLayout.VERTICAL
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply { bottomMargin = dp(12) }

            addView(TextView(activity).apply {
                text = title
                setTextColor(COL_TEXT)
                setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f)
                typeface = Typeface.DEFAULT_BOLD
            })
            addView(
                TextView(activity).apply {
                    text = body
                    setTextColor(COL_MUTED)
                    setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f)
                    setLineSpacing(dp(2).toFloat(), 1f)
                },
                LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT
                ).apply { topMargin = dp(3) }
            )
        }
    }

    private fun makeSectionTitle(title: String): TextView {
        return TextView(activity).apply {
            text = title
            setTextColor(COL_TEXT)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f)
            typeface = Typeface.DEFAULT_BOLD
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply {
                topMargin = dp(2)
                bottomMargin = dp(6)
            }
        }
    }

    private fun makeGameRow(name: String, bottomMarginPx: Int): TextView {
        return TextView(activity).apply {
            text = name
            setTextColor(COL_MUTED)
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f)
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply { bottomMargin = bottomMarginPx }
        }
    }

    private fun makeCreditRow(name: String, label: String, url: String): LinearLayout {
        return LinearLayout(activity).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT
            ).apply { bottomMargin = dp(6) }

            addView(TextView(activity).apply {
                text = name
                setTextColor(COL_MUTED)
                setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f)
            }, LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f))

            addView(TextView(activity).apply {
                text = label
                setTextColor(COL_LINK)
                setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f)
                typeface = Typeface.DEFAULT_BOLD
                paintFlags = paintFlags or Paint.UNDERLINE_TEXT_FLAG
                setPadding(dp(8), dp(2), 0, dp(2))
                setOnClickListener {
                    try {
                        activity.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(url)))
                    } catch (_: Exception) {
                    }
                }
            })
        }
    }

    private fun makeFooter(buttonText: String): LinearLayout {
        return LinearLayout(activity).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.END
            setPadding(dp(20), dp(10), dp(20), dp(10))

            addView(TextView(activity).apply {
                text = buttonText
                setTextColor(-1)
                setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f)
                typeface = Typeface.DEFAULT_BOLD
                letterSpacing = 0.08f
                gravity = Gravity.CENTER
                setPadding(dp(22), dp(9), dp(22), dp(9))
                setBackgroundColor(COL_ACCENT)
                setOnClickListener { dismiss() }
            })
        }
    }

    private fun makeDivider(): View {
        return View(activity).apply {
            setBackgroundColor(COL_DIVIDER)
            layoutParams = LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, dp(1))
        }
    }

    private fun dp(value: Int): Int =
        TypedValue.applyDimension(
            TypedValue.COMPLEX_UNIT_DIP,
            value.toFloat(),
            activity.resources.displayMetrics
        ).roundToInt()

    companion object {
        private const val COL_ACCENT = -6415580
        private const val COL_BACKDROP = -872086520
        private const val COL_CARD = -200274411
        private const val COL_DIM = -8554358
        private const val COL_DIVIDER = 536870911
        private const val COL_LINK = -1545613
        private const val COL_MUTED = -4672572
        private const val COL_TEXT = -723722
    }
}