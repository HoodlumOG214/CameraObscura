.class final Lcom/datfooldive/ffcollection/GameCatalog$Status;
.super Ljava/lang/Object;
.source "GameCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/datfooldive/ffcollection/GameCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Status"
.end annotation


# instance fields
.field final directory:Ljava/io/File;

.field final isoFile:Ljava/io/File;

.field final ready:Z

.field final xbeFile:Ljava/io/File;


# direct methods
.method constructor <init>(ZLjava/io/File;Ljava/io/File;Ljava/io/File;)V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput-boolean p1, p0, Lcom/datfooldive/ffcollection/GameCatalog$Status;->ready:Z

    .line 62
    iput-object p2, p0, Lcom/datfooldive/ffcollection/GameCatalog$Status;->directory:Ljava/io/File;

    .line 63
    iput-object p3, p0, Lcom/datfooldive/ffcollection/GameCatalog$Status;->isoFile:Ljava/io/File;

    .line 64
    iput-object p4, p0, Lcom/datfooldive/ffcollection/GameCatalog$Status;->xbeFile:Ljava/io/File;

    return-void
.end method


# virtual methods
.method summary()Ljava/lang/String;
    .locals 2

    .line 68
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/GameCatalog$Status;->ready:Z

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Missing \u2014 taruh .iso atau default.xbe di "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/datfooldive/ffcollection/GameCatalog$Status;->directory:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 69
    :cond_0
    iget-object v0, p0, Lcom/datfooldive/ffcollection/GameCatalog$Status;->isoFile:Ljava/io/File;

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ready (ISO): "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/datfooldive/ffcollection/GameCatalog$Status;->isoFile:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 70
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ready (XBE): "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/datfooldive/ffcollection/GameCatalog$Status;->xbeFile:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
