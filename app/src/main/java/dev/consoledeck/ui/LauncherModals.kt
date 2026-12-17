package dev.consoledeck.ui

import android.app.AlertDialog
import android.content.Context
import android.graphics.Color
import android.view.Gravity
import android.view.ViewGroup
import android.widget.Button
import android.widget.LinearLayout
import android.widget.ScrollView
import android.widget.TextView

enum class LauncherModalMode { GUIDE, INFO }

class LauncherModals(private val context: Context) {
    private var indonesian = false

    fun show(mode: LauncherModalMode, onDismiss: () -> Unit = {}, onPickFolder: (() -> Unit)? = null) {
        val dialog = AlertDialog.Builder(context).create()
        val root = LinearLayout(context).apply {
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
        val langBtn = Button(context).apply {
            text = if (indonesian) "ID" else "EN"
        }
        header.addView(titleView, LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
        header.addView(langBtn)
        root.addView(header)

        val bodyView = TextView(context).apply {
            textSize = 14f
            setTextColor(Color.parseColor("#CBD2DE"))
            setPadding(0, 24, 0, 24)
            setLineSpacing(6f, 1.15f)
        }
        val scroll = ScrollView(context).apply { addView(bodyView) }
        root.addView(scroll, LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f))

        val footer = LinearLayout(context).apply {
            orientation = LinearLayout.HORIZONTAL
            gravity = Gravity.END
        }
        if (mode == LauncherModalMode.GUIDE && onPickFolder != null) {
            footer.addView(Button(context).apply {
                text = "Pick Folder"
                setOnClickListener {
                    dialog.dismiss()
                    onPickFolder()
                }
            })
        }
        val closeBtn = Button(context).apply {
            setOnClickListener {
                dialog.dismiss()
                onDismiss()
            }
        }
        footer.addView(closeBtn)
        root.addView(footer)

        fun renderText() {
            langBtn.text = if (indonesian) "ID" else "EN"
            if (mode == LauncherModalMode.GUIDE) {
                titleView.text = if (indonesian) "Panduan Setup" else "Setup & Media Guide"
                bodyView.text = if (indonesian) {
                    "1. Pilih folder koleksi yang berisi default.xbe atau file .iso menggunakan SAF.\n\n" +
                    "2. ConsoleDeck hanya menyimpan izin baca folder secara lokal.\n\n" +
                    "3. Setelah media terdeteksi, tombol Play akan aktif."
                } else {
                    "1. Tap 'Pick Folder' and select a directory containing default.xbe or an .iso file.\n\n" +
                    "2. ConsoleDeck uses Android's Storage Access Framework (no broad all-files permission needed).\n\n" +
                    "3. Once supported media is detected, the Play button turns active."
                }
                closeBtn.text = if (indonesian) "MENGERTI" else "GOT IT"
            } else {
                titleView.text = if (indonesian) "Tentang ConsoleDeck" else "About ConsoleDeck"
                bodyView.text = if (indonesian) {
                    "ConsoleDeck adalah shell launcher Android clean-room dengan proses runtime :game terisolasi, Room SQLite, SAF ZIP backup, dan logging ApplicationExitInfo."
                } else {
                    "ConsoleDeck is a clean-room Android game launcher & isolated :game runtime shell using Room SQLite, SAF ZIP save archives, and ApplicationExitInfo diagnostics."
                }
                closeBtn.text = if (indonesian) "TUTUP" else "CLOSE"
            }
        }

        langBtn.setOnClickListener {
            indonesian = !indonesian
            renderText()
        }

        renderText()
        dialog.setView(root)
        dialog.show()
    }
}
