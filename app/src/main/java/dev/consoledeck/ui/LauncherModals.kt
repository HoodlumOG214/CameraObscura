package dev.consoledeck.ui

import android.app.Dialog
import android.content.Context
import android.graphics.Color
import android.graphics.drawable.ColorDrawable
import android.view.Gravity
import android.view.ViewGroup
import android.view.Window
import android.widget.Button
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView

class LauncherModals(
    private val context: Context,
    private val onPickFolder: () -> Unit,
    private val onGuideDismissed: () -> Unit
) {
    enum class Mode { GUIDE, INFO }

    private var langEn: Boolean = true

    fun show(mode: Mode) {
        val dialog = Dialog(context).apply {
            requestWindowFeature(Window.FEATURE_NO_TITLE)
            window?.setBackgroundDrawable(ColorDrawable(Color.parseColor("#CC0A0C10")))
        }

        val card = LinearLayout(context).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundColor(Color.parseColor("#181B22"))
            setPadding(48, 36, 48, 36)
        }

        val header = LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.CENTER_VERTICAL
        }

        val titleView = TextView(context).apply {
            textSize = 20f
            setTextColor(Color.WHITE)
        }
        val bodyView = TextView(context).apply {
            textSize = 14f
            setTextColor(Color.parseColor("#C7CEDB"))
            setLineSpacing(6f, 1.15f)
            setPadding(0, 20, 0, 20)
        }
        val langBtn = Button(context)

        fun renderCopy() {
            langBtn.text = if (langEn) "EN / ID" else "ID / EN"
            when (mode) {
                Mode.GUIDE -> {
                    titleView.text = if (langEn) "Setup & Storage Guide" else "Panduan Instalasi & Penyimpanan"
                    bodyView.text = if (langEn) {
                        "1. Place your Fatal Frame I or II folder containing default.xbe or a .iso image on your device (default: FF-Collection/FatalFrame or FF-Collection/FatalFrame2).\n\n" +
                        "2. Grant All-Files Access when prompted, or tap \"Select Folder\" to link either game directory (or the parent FF-Collection folder).\n\n" +
                        "3. Once media is detected, the Play button unlocks and launches the isolated :game runtime."
                    } else {
                        "1. Simpan folder Fatal Frame I atau II yang berisi default.xbe atau file .iso di perangkat Anda (default: FF-Collection/FatalFrame atau FF-Collection/FatalFrame2).\n\n" +
                        "2. Berikan izin Akses Semua File saat diminta, atau ketuk \"Pilih Folder\" untuk menautkan folder game (atau folder induk FF-Collection).\n\n" +
                        "3. Setelah media terdeteksi, tombol Main akan aktif dan menjalankan runtime :game terisolasi."
                    }
                }
                Mode.INFO -> {
                    titleView.text = if (langEn) "About CameraObscura" else "Tentang CameraObscura"
                    bodyView.text = if (langEn) {
                        "CameraObscura is an Android dual-process launcher and runtime shell for Fatal Frame I & II.\n\n" +
                        "• Isolated :game process host\n" +
                        "• Per-title graphics, controls, and audio profiles\n" +
                        "• SAF ZIP save export/import with path-traversal protection\n" +
                        "• ApplicationExitInfo crash logging"
                    } else {
                        "CameraObscura adalah launcher dua-proses Android dan shell runtime untuk Fatal Frame I & II.\n\n" +
                        "• Host proses :game terisolasi\n" +
                        "• Profil grafis, kontrol, dan audio per-judul\n" +
                        "• Ekspor/impor save ZIP via SAF dengan proteksi path-traversal\n" +
                        "• Pencatatan crash ApplicationExitInfo"
                    }
                }
            }
        }

        langBtn.setOnClickListener {
            langEn = !langEn
            renderCopy()
        }

        header.addView(titleView, LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
        header.addView(langBtn)
        card.addView(header)

        val scroll = ScrollView(context).apply {
            addView(bodyView)
        }
        card.addView(scroll, LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f))

        val footer = LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.END
        }

        if (mode == Mode.GUIDE) {
            footer.addView(Button(context).apply {
                text = if (langEn) "Select Folder" else "Pilih Folder"
                setOnClickListener {
                    dialog.dismiss()
                    onGuideDismissed()
                    onPickFolder()
                }
            })
        }

        footer.addView(Button(context).apply {
            text = if (mode == Mode.GUIDE) "GOT IT" else "CLOSE"
            setOnClickListener {
                dialog.dismiss()
                if (mode == Mode.GUIDE) onGuideDismissed()
            }
        })

        card.addView(footer)
        renderCopy()

        dialog.setContentView(
            card,
            ViewGroup.LayoutParams(
                (context.resources.displayMetrics.widthPixels * 0.78).toInt(),
                (context.resources.displayMetrics.heightPixels * 0.78).toInt()
            )
        )
        dialog.show()
    }
}
