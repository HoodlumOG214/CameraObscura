.class public final synthetic Lcom/datfooldive/ffcollection/SaveTransfer$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/net/Uri;

.field public final synthetic f$3:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/datfooldive/ffcollection/SaveTransfer$$ExternalSyntheticLambda1;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/datfooldive/ffcollection/SaveTransfer$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/datfooldive/ffcollection/SaveTransfer$$ExternalSyntheticLambda1;->f$2:Landroid/net/Uri;

    iput-object p4, p0, Lcom/datfooldive/ffcollection/SaveTransfer$$ExternalSyntheticLambda1;->f$3:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/datfooldive/ffcollection/SaveTransfer$$ExternalSyntheticLambda1;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/SaveTransfer$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/datfooldive/ffcollection/SaveTransfer$$ExternalSyntheticLambda1;->f$2:Landroid/net/Uri;

    iget-object p0, p0, Lcom/datfooldive/ffcollection/SaveTransfer$$ExternalSyntheticLambda1;->f$3:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, p0}, Lcom/datfooldive/ffcollection/SaveTransfer;->lambda$importFrom$2(Landroid/app/Activity;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/Runnable;)V

    return-void
.end method
