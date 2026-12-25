package com.hoodlumogxx.ffcollection

object GameActivity {
    @JvmStatic
    external fun nativeFlushPgo()

    @JvmStatic
    external fun nativeSetLoosePad(
        buttonsMask: Int,
        analog: ByteArray,
        lx: Int,
        ly: Int,
        rx: Int,
        ry: Int,
        active: Boolean
    )
}
