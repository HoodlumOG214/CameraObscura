.class final Lcom/datfooldive/ffcollection/GameCatalog;
.super Ljava/lang/Object;
.source "GameCatalog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/datfooldive/ffcollection/GameCatalog$Entry;,
        Lcom/datfooldive/ffcollection/GameCatalog$Status;
    }
.end annotation


# static fields
.field static final ALL:[Lcom/datfooldive/ffcollection/GameCatalog$Entry;

.field static final FF1:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

.field static final FF2:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

.field static final ROOT_FOLDER:Ljava/lang/String; = "FF-Collection"


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 34
    new-instance v0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    const/16 v6, 0x1271

    sget v7, Lcom/datfooldive/ffcollection/R$drawable;->cover_ff1:I

    const-string v1, "ff1"

    const-string v2, "Fatal Frame"

    const-string v3, "NTSC-U \u2022 XDK 4721 \u2022 60 FPS"

    const-string v4, "FatalFrame"

    const-string v5, "25FAC3933C4F82E59A55AE05546FCB8189BD34B0"

    invoke-direct/range {v0 .. v7}, Lcom/datfooldive/ffcollection/GameCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    sput-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->FF1:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    .line 43
    new-instance v1, Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    const/16 v7, 0x16d9

    sget v8, Lcom/datfooldive/ffcollection/R$drawable;->cover_ff2:I

    const-string v2, "ff2"

    const-string v3, "Fatal Frame II: Crimson Butterfly"

    const-string v4, "Director\'s Cut \u2022 XDK 5849 \u2022 60 FPS"

    const-string v5, "FatalFrame2"

    const-string v6, "6CB979016DDCA280F5B50EE255B28A4728B83FC2"

    invoke-direct/range {v1 .. v8}, Lcom/datfooldive/ffcollection/GameCatalog$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    sput-object v1, Lcom/datfooldive/ffcollection/GameCatalog;->FF2:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    const/4 v2, 0x2

    .line 52
    new-array v2, v2, [Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    sput-object v2, Lcom/datfooldive/ffcollection/GameCatalog;->ALL:[Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static appFolder(Landroid/content/Context;Lcom/datfooldive/ffcollection/GameCatalog$Entry;)Ljava/io/File;
    .locals 1

    const/4 v0, 0x0

    .line 79
    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    .line 80
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    .line 81
    :cond_0
    new-instance p0, Ljava/io/File;

    iget-object p1, p1, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->folder:Ljava/lang/String;

    invoke-direct {p0, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0
.end method

.method static byId(Ljava/lang/String;)Lcom/datfooldive/ffcollection/GameCatalog$Entry;
    .locals 2

    .line 116
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->FF2:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    iget-object v1, v0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->id:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-object v0

    .line 117
    :cond_0
    sget-object p0, Lcom/datfooldive/ffcollection/GameCatalog;->FF1:Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    return-object p0
.end method

.method static ensureFoldersExist(Landroid/content/Context;)V
    .locals 5

    .line 85
    sget-object v0, Lcom/datfooldive/ffcollection/GameCatalog;->ALL:[Lcom/datfooldive/ffcollection/GameCatalog$Entry;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 86
    invoke-static {v3}, Lcom/datfooldive/ffcollection/GameCatalog;->sharedFolder(Lcom/datfooldive/ffcollection/GameCatalog$Entry;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 87
    invoke-static {p0, v3}, Lcom/datfooldive/ffcollection/GameCatalog;->appFolder(Landroid/content/Context;Lcom/datfooldive/ffcollection/GameCatalog$Entry;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static inspect(Landroid/content/Context;Lcom/datfooldive/ffcollection/GameCatalog$Entry;)Lcom/datfooldive/ffcollection/GameCatalog$Status;
    .locals 5

    const/4 v0, 0x2

    .line 92
    new-array v1, v0, [Ljava/io/File;

    invoke-static {p1}, Lcom/datfooldive/ffcollection/GameCatalog;->sharedFolder(Lcom/datfooldive/ffcollection/GameCatalog$Entry;)Ljava/io/File;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    invoke-static {p0, p1}, Lcom/datfooldive/ffcollection/GameCatalog;->appFolder(Landroid/content/Context;Lcom/datfooldive/ffcollection/GameCatalog$Entry;)Ljava/io/File;

    move-result-object p0

    aput-object p0, v1, v2

    move p0, v3

    :goto_0
    if-ge p0, v0, :cond_1

    .line 93
    aget-object v2, v1, p0

    .line 94
    invoke-static {v2}, Lcom/datfooldive/ffcollection/GameCatalog;->inspectDir(Ljava/io/File;)Lcom/datfooldive/ffcollection/GameCatalog$Status;

    move-result-object v2

    .line 95
    iget-boolean v4, v2, Lcom/datfooldive/ffcollection/GameCatalog$Status;->ready:Z

    if-eqz v4, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 97
    :cond_1
    new-instance p0, Lcom/datfooldive/ffcollection/GameCatalog$Status;

    invoke-static {p1}, Lcom/datfooldive/ffcollection/GameCatalog;->sharedFolder(Lcom/datfooldive/ffcollection/GameCatalog$Entry;)Ljava/io/File;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, v3, p1, v0, v0}, Lcom/datfooldive/ffcollection/GameCatalog$Status;-><init>(ZLjava/io/File;Ljava/io/File;Ljava/io/File;)V

    return-object p0
.end method

.method private static inspectDir(Ljava/io/File;)Lcom/datfooldive/ffcollection/GameCatalog$Status;
    .locals 11

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p0, :cond_4

    .line 101
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 102
    :cond_0
    new-instance v2, Ljava/io/File;

    const-string v3, "default.xbe"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 103
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    const-wide/16 v4, 0x0

    const/4 v6, 0x1

    if-eqz v3, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v7

    cmp-long v3, v7, v4

    if-lez v3, :cond_1

    new-instance v0, Lcom/datfooldive/ffcollection/GameCatalog$Status;

    invoke-direct {v0, v6, p0, v1, v2}, Lcom/datfooldive/ffcollection/GameCatalog$Status;-><init>(ZLjava/io/File;Ljava/io/File;Ljava/io/File;)V

    return-object v0

    .line 104
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 106
    array-length v3, v2

    move v7, v0

    :goto_0
    if-ge v7, v3, :cond_3

    aget-object v8, v2, v7

    .line 107
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    const-string v10, ".iso"

    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v9

    cmp-long v9, v9, v4

    if-lez v9, :cond_2

    .line 108
    new-instance v0, Lcom/datfooldive/ffcollection/GameCatalog$Status;

    invoke-direct {v0, v6, p0, v8, v1}, Lcom/datfooldive/ffcollection/GameCatalog$Status;-><init>(ZLjava/io/File;Ljava/io/File;Ljava/io/File;)V

    return-object v0

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 112
    :cond_3
    new-instance v2, Lcom/datfooldive/ffcollection/GameCatalog$Status;

    invoke-direct {v2, v0, p0, v1, v1}, Lcom/datfooldive/ffcollection/GameCatalog$Status;-><init>(ZLjava/io/File;Ljava/io/File;Ljava/io/File;)V

    return-object v2

    .line 101
    :cond_4
    :goto_1
    new-instance v2, Lcom/datfooldive/ffcollection/GameCatalog$Status;

    invoke-direct {v2, v0, p0, v1, v1}, Lcom/datfooldive/ffcollection/GameCatalog$Status;-><init>(ZLjava/io/File;Ljava/io/File;Ljava/io/File;)V

    return-object v2
.end method

.method static sharedFolder(Lcom/datfooldive/ffcollection/GameCatalog$Entry;)Ljava/io/File;
    .locals 4

    .line 75
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "FF-Collection"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->folder:Ljava/lang/String;

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method
