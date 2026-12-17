.class public final synthetic Lcom/datfooldive/ffcollection/UpdateChecker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Lcom/datfooldive/ffcollection/UpdateChecker$Callback;

.field public final synthetic f$2:Lcom/datfooldive/ffcollection/UpdateChecker$Info;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lcom/datfooldive/ffcollection/UpdateChecker$Callback;Lcom/datfooldive/ffcollection/UpdateChecker$Info;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/datfooldive/ffcollection/UpdateChecker$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/datfooldive/ffcollection/UpdateChecker$$ExternalSyntheticLambda0;->f$1:Lcom/datfooldive/ffcollection/UpdateChecker$Callback;

    iput-object p3, p0, Lcom/datfooldive/ffcollection/UpdateChecker$$ExternalSyntheticLambda0;->f$2:Lcom/datfooldive/ffcollection/UpdateChecker$Info;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/datfooldive/ffcollection/UpdateChecker$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/UpdateChecker$$ExternalSyntheticLambda0;->f$1:Lcom/datfooldive/ffcollection/UpdateChecker$Callback;

    iget-object p0, p0, Lcom/datfooldive/ffcollection/UpdateChecker$$ExternalSyntheticLambda0;->f$2:Lcom/datfooldive/ffcollection/UpdateChecker$Info;

    invoke-static {v0, v1, p0}, Lcom/datfooldive/ffcollection/UpdateChecker;->lambda$checkOnce$0(Landroid/app/Activity;Lcom/datfooldive/ffcollection/UpdateChecker$Callback;Lcom/datfooldive/ffcollection/UpdateChecker$Info;)V

    return-void
.end method
