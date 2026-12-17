.class Lcom/datfooldive/ffcollection/LayoutBar$1;
.super Ljava/lang/Object;
.source "LayoutBar.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/datfooldive/ffcollection/LayoutBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/datfooldive/ffcollection/LayoutBar;


# direct methods
.method constructor <init>(Lcom/datfooldive/ffcollection/LayoutBar;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 35
    iput-object p1, p0, Lcom/datfooldive/ffcollection/LayoutBar$1;->this$0:Lcom/datfooldive/ffcollection/LayoutBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 38
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LayoutBar$1;->this$0:Lcom/datfooldive/ffcollection/LayoutBar;

    invoke-static {v0}, Lcom/datfooldive/ffcollection/LayoutBar;->-$$Nest$fgetshown(Lcom/datfooldive/ffcollection/LayoutBar;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 39
    :cond_0
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LayoutBar$1;->this$0:Lcom/datfooldive/ffcollection/LayoutBar;

    invoke-static {v0}, Lcom/datfooldive/ffcollection/LayoutBar;->-$$Nest$mrefresh(Lcom/datfooldive/ffcollection/LayoutBar;)V

    .line 40
    iget-object v0, p0, Lcom/datfooldive/ffcollection/LayoutBar$1;->this$0:Lcom/datfooldive/ffcollection/LayoutBar;

    invoke-static {v0}, Lcom/datfooldive/ffcollection/LayoutBar;->-$$Nest$fgethandler(Lcom/datfooldive/ffcollection/LayoutBar;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xa0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
