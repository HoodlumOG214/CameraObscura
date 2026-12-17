.class final Lcom/datfooldive/ffcollection/GameCatalog$Entry;
.super Ljava/lang/Object;
.source "GameCatalog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/datfooldive/ffcollection/GameCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field final coverResId:I

.field final folder:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field final sha1:Ljava/lang/String;

.field final subtitle:Ljava/lang/String;

.field final title:Ljava/lang/String;

.field final xdkBuild:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->id:Ljava/lang/String;

    .line 25
    iput-object p2, p0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->title:Ljava/lang/String;

    .line 26
    iput-object p3, p0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->subtitle:Ljava/lang/String;

    .line 27
    iput-object p4, p0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->folder:Ljava/lang/String;

    .line 28
    iput-object p5, p0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->sha1:Ljava/lang/String;

    .line 29
    iput p6, p0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->xdkBuild:I

    .line 30
    iput p7, p0, Lcom/datfooldive/ffcollection/GameCatalog$Entry;->coverResId:I

    return-void
.end method
