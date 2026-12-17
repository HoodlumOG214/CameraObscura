.class public final synthetic Lcom/datfooldive/ffcollection/UpdateChecker$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Lcom/datfooldive/ffcollection/UpdateChecker$Callback;


# direct methods
.method public synthetic constructor <init>(JLandroid/app/Activity;Lcom/datfooldive/ffcollection/UpdateChecker$Callback;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/datfooldive/ffcollection/UpdateChecker$$ExternalSyntheticLambda1;->f$0:J

    iput-object p3, p0, Lcom/datfooldive/ffcollection/UpdateChecker$$ExternalSyntheticLambda1;->f$1:Landroid/app/Activity;

    iput-object p4, p0, Lcom/datfooldive/ffcollection/UpdateChecker$$ExternalSyntheticLambda1;->f$2:Lcom/datfooldive/ffcollection/UpdateChecker$Callback;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-wide v0, p0, Lcom/datfooldive/ffcollection/UpdateChecker$$ExternalSyntheticLambda1;->f$0:J

    iget-object v2, p0, Lcom/datfooldive/ffcollection/UpdateChecker$$ExternalSyntheticLambda1;->f$1:Landroid/app/Activity;

    iget-object p0, p0, Lcom/datfooldive/ffcollection/UpdateChecker$$ExternalSyntheticLambda1;->f$2:Lcom/datfooldive/ffcollection/UpdateChecker$Callback;

    invoke-static {v0, v1, v2, p0}, Lcom/datfooldive/ffcollection/UpdateChecker;->lambda$checkOnce$1(JLandroid/app/Activity;Lcom/datfooldive/ffcollection/UpdateChecker$Callback;)V

    return-void
.end method
