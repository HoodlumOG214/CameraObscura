.class final Lcom/datfooldive/ffcollection/ControlAtlasLoader;
.super Ljava/lang/Object;
.source "ControlAtlasLoader.java"


# static fields
.field private static final CAMERA_BASE:I = 0x26

.field private static final FF1_ICONS:[[Ljava/lang/String;

.field private static final FF2_ICONS:[[Ljava/lang/String;

.field private static final ICON_FILES:[Ljava/lang/String;

.field private static final STYLE_BASE:I = 0x13

.field private static final STYLE_DIR:Ljava/lang/String; = "controls/common/ffstyle/"

.field private static final TAG:Ljava/lang/String; = "FF-Collection"


# direct methods
.method static constructor <clinit>()V
    .locals 23

    const/16 v0, 0x13

    .line 20
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "touch_stick_base.png"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "touch_stick_cap.png"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "retropad/dpad_up.png"

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const-string v1, "retropad/dpad_down.png"

    const/4 v5, 0x3

    aput-object v1, v0, v5

    const-string v1, "retropad/dpad_left.png"

    const/4 v6, 0x4

    aput-object v1, v0, v6

    const-string v1, "retropad/dpad_right.png"

    const/4 v7, 0x5

    aput-object v1, v0, v7

    const-string v1, "retropad/button_a.png"

    const/4 v8, 0x6

    aput-object v1, v0, v8

    const-string v1, "retropad/button_b.png"

    const/4 v9, 0x7

    aput-object v1, v0, v9

    const-string v1, "retropad/button_x.png"

    const/16 v10, 0x8

    aput-object v1, v0, v10

    const-string v1, "retropad/button_y.png"

    const/16 v11, 0x9

    aput-object v1, v0, v11

    const-string v1, "retropad/button_l1.png"

    const/16 v12, 0xa

    aput-object v1, v0, v12

    const-string v1, "retropad/button_r1.png"

    const/16 v13, 0xb

    aput-object v1, v0, v13

    const-string v1, "retropad/button_l2.png"

    const/16 v14, 0xc

    aput-object v1, v0, v14

    const/16 v1, 0xd

    const-string v15, "retropad/button_r2.png"

    aput-object v15, v0, v1

    const/16 v1, 0xe

    const-string v15, "retropad/button_l3.png"

    aput-object v15, v0, v1

    const/16 v1, 0xf

    const-string v15, "retropad/button_r3.png"

    aput-object v15, v0, v1

    const/16 v1, 0x10

    const-string v15, "retropad/button_start.png"

    aput-object v15, v0, v1

    const/16 v1, 0x11

    const-string v15, "retropad/button_select.png"

    aput-object v15, v0, v1

    const/16 v1, 0x12

    const-string v15, "retropad/hotkey_menu.png"

    aput-object v15, v0, v1

    sput-object v0, Lcom/datfooldive/ffcollection/ControlAtlasLoader;->ICON_FILES:[Ljava/lang/String;

    .line 51
    new-array v0, v14, [[Ljava/lang/String;

    new-array v1, v5, [Ljava/lang/String;

    const-string v14, "0"

    aput-object v14, v1, v2

    const-string v15, "stick_base"

    aput-object v15, v1, v3

    const/16 v16, 0x0

    aput-object v16, v1, v4

    aput-object v1, v0, v2

    new-array v1, v5, [Ljava/lang/String;

    const-string v17, "1"

    aput-object v17, v1, v2

    const-string v17, "stick_cap"

    aput-object v17, v1, v3

    aput-object v16, v1, v4

    aput-object v1, v0, v3

    new-array v1, v5, [Ljava/lang/String;

    const-string v17, "6"

    aput-object v17, v1, v2

    const-string v17, "hand"

    aput-object v17, v1, v3

    const-string v17, "shutter"

    aput-object v17, v1, v4

    aput-object v1, v0, v4

    new-array v1, v5, [Ljava/lang/String;

    const-string v18, "7"

    aput-object v18, v1, v2

    const-string v18, "camera"

    aput-object v18, v1, v3

    aput-object v18, v1, v4

    aput-object v1, v0, v5

    new-array v1, v5, [Ljava/lang/String;

    const-string v19, "8"

    aput-object v19, v1, v2

    const-string v19, "run"

    aput-object v19, v1, v3

    const-string v19, "quickaim"

    aput-object v19, v1, v4

    aput-object v1, v0, v6

    new-array v1, v5, [Ljava/lang/String;

    const-string v19, "9"

    aput-object v19, v1, v2

    const-string v19, "menu"

    aput-object v19, v1, v3

    const-string v19, "quickturn"

    aput-object v19, v1, v4

    aput-object v1, v0, v7

    new-array v1, v5, [Ljava/lang/String;

    const-string v20, "10"

    aput-object v20, v1, v2

    const-string v20, "zoomin"

    aput-object v20, v1, v3

    const-string v20, "zoomin"

    aput-object v20, v1, v4

    aput-object v1, v0, v8

    new-array v1, v5, [Ljava/lang/String;

    const-string v20, "11"

    aput-object v20, v1, v2

    const-string v20, "zoomout"

    aput-object v20, v1, v3

    const-string v20, "zoomout"

    aput-object v20, v1, v4

    aput-object v1, v0, v9

    new-array v1, v5, [Ljava/lang/String;

    const-string v20, "12"

    aput-object v20, v1, v2

    const-string v20, "special"

    aput-object v20, v1, v3

    aput-object v20, v1, v4

    aput-object v1, v0, v10

    new-array v1, v5, [Ljava/lang/String;

    const-string v21, "13"

    aput-object v21, v1, v2

    aput-object v17, v1, v3

    aput-object v17, v1, v4

    aput-object v1, v0, v11

    new-array v1, v5, [Ljava/lang/String;

    const-string v21, "16"

    aput-object v21, v1, v2

    const-string v21, "pause"

    aput-object v21, v1, v3

    aput-object v21, v1, v4

    aput-object v1, v0, v12

    new-array v1, v5, [Ljava/lang/String;

    const-string v22, "17"

    aput-object v22, v1, v2

    const-string v22, "map"

    aput-object v22, v1, v3

    aput-object v22, v1, v4

    aput-object v1, v0, v13

    sput-object v0, Lcom/datfooldive/ffcollection/ControlAtlasLoader;->FF1_ICONS:[[Ljava/lang/String;

    .line 64
    new-array v0, v13, [[Ljava/lang/String;

    new-array v1, v5, [Ljava/lang/String;

    aput-object v14, v1, v2

    aput-object v15, v1, v3

    aput-object v16, v1, v4

    aput-object v1, v0, v2

    new-array v1, v5, [Ljava/lang/String;

    const-string v13, "1"

    aput-object v13, v1, v2

    const-string v13, "stick_cap"

    aput-object v13, v1, v3

    aput-object v16, v1, v4

    aput-object v1, v0, v3

    new-array v1, v5, [Ljava/lang/String;

    const-string v13, "6"

    aput-object v13, v1, v2

    const-string v13, "hand"

    aput-object v13, v1, v3

    const-string v13, "switchlens"

    aput-object v13, v1, v4

    aput-object v1, v0, v4

    new-array v1, v5, [Ljava/lang/String;

    const-string v13, "7"

    aput-object v13, v1, v2

    aput-object v18, v1, v3

    aput-object v18, v1, v4

    aput-object v1, v0, v5

    new-array v1, v5, [Ljava/lang/String;

    const-string v13, "8"

    aput-object v13, v1, v2

    const-string v13, "run"

    aput-object v13, v1, v3

    const-string v13, "quickaim"

    aput-object v13, v1, v4

    aput-object v1, v0, v6

    new-array v1, v5, [Ljava/lang/String;

    const-string v6, "9"

    aput-object v6, v1, v2

    const-string v6, "menu"

    aput-object v6, v1, v3

    aput-object v20, v1, v4

    aput-object v1, v0, v7

    new-array v1, v5, [Ljava/lang/String;

    const-string v6, "12"

    aput-object v6, v1, v2

    const-string v6, "film"

    aput-object v6, v1, v3

    const-string v6, "film"

    aput-object v6, v1, v4

    aput-object v1, v0, v8

    new-array v1, v5, [Ljava/lang/String;

    const-string v6, "13"

    aput-object v6, v1, v2

    aput-object v17, v1, v3

    aput-object v17, v1, v4

    aput-object v1, v0, v9

    new-array v1, v5, [Ljava/lang/String;

    const-string v6, "15"

    aput-object v6, v1, v2

    aput-object v19, v1, v3

    aput-object v19, v1, v4

    aput-object v1, v0, v10

    new-array v1, v5, [Ljava/lang/String;

    const-string v6, "16"

    aput-object v6, v1, v2

    aput-object v21, v1, v3

    aput-object v21, v1, v4

    aput-object v1, v0, v11

    new-array v1, v5, [Ljava/lang/String;

    const-string v5, "17"

    aput-object v5, v1, v2

    aput-object v22, v1, v3

    aput-object v22, v1, v4

    aput-object v1, v0, v12

    sput-object v0, Lcom/datfooldive/ffcollection/ControlAtlasLoader;->FF2_ICONS:[[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static varargs decodeFirst(Landroid/content/res/AssetManager;Landroid/graphics/BitmapFactory$Options;[Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 4

    .line 121
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x0

    if-ge v1, v0, :cond_4

    aget-object v3, p2, v1

    .line 122
    :try_start_0
    invoke-virtual {p0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 123
    :try_start_1
    invoke-static {v3, v2, p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_1

    if-eqz v3, :cond_0

    .line 125
    :try_start_2
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    :cond_0
    return-object v2

    :cond_1
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catchall_0
    move-exception v2

    if-eqz v3, :cond_2

    .line 122
    :try_start_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    :try_start_4
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v2
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :cond_3
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-object v2
.end method

.method static loadAll(Landroid/content/Context;Ljava/lang/String;)V
    .locals 20

    move-object/from16 v0, p1

    .line 81
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    .line 82
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 83
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v3, v2, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    const/4 v3, 0x1

    .line 84
    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inPremultiplied:Z

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    .line 87
    :goto_0
    sget-object v7, Lcom/datfooldive/ffcollection/ControlAtlasLoader;->ICON_FILES:[Ljava/lang/String;

    array-length v8, v7

    const-string v9, "FF-Collection"

    const-string v10, "/"

    const/4 v11, 0x2

    if-ge v5, v8, :cond_1

    .line 88
    aget-object v7, v7, v5

    .line 89
    new-array v8, v11, [Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "controls/"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v4

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "controls/common/"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v8, v3

    invoke-static {v1, v2, v5, v8}, Lcom/datfooldive/ffcollection/ControlAtlasLoader;->upload(Landroid/content/res/AssetManager;Landroid/graphics/BitmapFactory$Options;I[Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 90
    :cond_0
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "ControlAtlasLoader: missing icon "

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v9, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 93
    :cond_1
    const-string v5, "FatalFrame2"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    sget-object v5, Lcom/datfooldive/ffcollection/ControlAtlasLoader;->FF2_ICONS:[[Ljava/lang/String;

    goto :goto_2

    :cond_2
    sget-object v5, Lcom/datfooldive/ffcollection/ControlAtlasLoader;->FF1_ICONS:[[Ljava/lang/String;

    :goto_2
    array-length v7, v5

    move v8, v4

    move v12, v8

    :goto_3
    if-ge v8, v7, :cond_7

    aget-object v13, v5, v8

    .line 94
    aget-object v14, v13, v4

    invoke-static {v14}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    .line 95
    aget-object v15, v13, v3

    move/from16 p0, v4

    const-string v4, ".png"

    move/from16 v16, v11

    const-string v11, "controls/common/ffstyle/"

    if-eqz v15, :cond_3

    add-int/lit8 v15, v14, 0x13

    move-object/from16 v17, v5

    new-array v5, v3, [Ljava/lang/String;

    move/from16 v18, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v19, v7

    aget-object v7, v13, v18

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v5, p0

    invoke-static {v1, v2, v15, v5}, Lcom/datfooldive/ffcollection/ControlAtlasLoader;->upload(Landroid/content/res/AssetManager;Landroid/graphics/BitmapFactory$Options;I[Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    :cond_3
    move/from16 v18, v3

    move-object/from16 v17, v5

    move/from16 v19, v7

    .line 96
    :cond_4
    :goto_4
    aget-object v3, v13, v16

    if-eqz v3, :cond_5

    add-int/lit8 v14, v14, 0x26

    move/from16 v3, v18

    new-array v5, v3, [Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v11, v13, v16

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v5, p0

    invoke-static {v1, v2, v14, v5}, Lcom/datfooldive/ffcollection/ControlAtlasLoader;->upload(Landroid/content/res/AssetManager;Landroid/graphics/BitmapFactory$Options;I[Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    add-int/lit8 v12, v12, 0x1

    goto :goto_5

    :cond_5
    move/from16 v3, v18

    :cond_6
    :goto_5
    add-int/lit8 v8, v8, 0x1

    move/from16 v4, p0

    move/from16 v11, v16

    move-object/from16 v5, v17

    move/from16 v7, v19

    goto :goto_3

    .line 98
    :cond_7
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ControlAtlasLoader: uploaded "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/datfooldive/ffcollection/ControlAtlasLoader;->ICON_FILES:[Ljava/lang/String;

    array-length v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " retropad and "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " icon-style PNGs for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static native nativeUploadControlIcon(III[B)V
.end method

.method private static varargs upload(Landroid/content/res/AssetManager;Landroid/graphics/BitmapFactory$Options;I[Ljava/lang/String;)Z
    .locals 1

    .line 103
    invoke-static {p0, p1, p3}, Lcom/datfooldive/ffcollection/ControlAtlasLoader;->decodeFirst(Landroid/content/res/AssetManager;Landroid/graphics/BitmapFactory$Options;[Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return p1

    .line 105
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p3

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    if-eq p3, v0, :cond_2

    .line 106
    sget-object p3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p0, p3, p1}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p3

    .line 107
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    if-nez p3, :cond_1

    return p1

    :cond_1
    move-object p0, p3

    .line 111
    :cond_2
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    .line 112
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    mul-int v0, p1, p3

    mul-int/lit8 v0, v0, 0x4

    .line 113
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 114
    invoke-virtual {p0, v0}, Landroid/graphics/Bitmap;->copyPixelsToBuffer(Ljava/nio/Buffer;)V

    .line 115
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 116
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    invoke-static {p2, p1, p3, p0}, Lcom/datfooldive/ffcollection/ControlAtlasLoader;->nativeUploadControlIcon(III[B)V

    const/4 p0, 0x1

    return p0
.end method
