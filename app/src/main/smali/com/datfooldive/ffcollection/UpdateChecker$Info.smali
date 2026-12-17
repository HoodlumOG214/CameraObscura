.class final Lcom/datfooldive/ffcollection/UpdateChecker$Info;
.super Ljava/lang/Object;
.source "UpdateChecker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/datfooldive/ffcollection/UpdateChecker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Info"
.end annotation


# instance fields
.field final notesEn:Ljava/lang/String;

.field final notesId:Ljava/lang/String;

.field final url:Ljava/lang/String;

.field final versionCode:J

.field final versionName:Ljava/lang/String;


# direct methods
.method constructor <init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-wide p1, p0, Lcom/datfooldive/ffcollection/UpdateChecker$Info;->versionCode:J

    .line 42
    iput-object p3, p0, Lcom/datfooldive/ffcollection/UpdateChecker$Info;->versionName:Ljava/lang/String;

    .line 43
    iput-object p4, p0, Lcom/datfooldive/ffcollection/UpdateChecker$Info;->url:Ljava/lang/String;

    .line 44
    iput-object p5, p0, Lcom/datfooldive/ffcollection/UpdateChecker$Info;->notesEn:Ljava/lang/String;

    .line 45
    iput-object p6, p0, Lcom/datfooldive/ffcollection/UpdateChecker$Info;->notesId:Ljava/lang/String;

    return-void
.end method
