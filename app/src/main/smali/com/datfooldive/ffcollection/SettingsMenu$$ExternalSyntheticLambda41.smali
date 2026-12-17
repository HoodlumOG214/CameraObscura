.class public final synthetic Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda41;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;

.field public final synthetic f$1:Lcom/datfooldive/ffcollection/SettingsMenu$IntFormatter;

.field public final synthetic f$2:Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Lcom/datfooldive/ffcollection/SettingsMenu$IntFormatter;Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda41;->f$0:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda41;->f$1:Lcom/datfooldive/ffcollection/SettingsMenu$IntFormatter;

    iput-object p3, p0, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda41;->f$2:Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda41;->f$0:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda41;->f$1:Lcom/datfooldive/ffcollection/SettingsMenu$IntFormatter;

    iget-object p0, p0, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda41;->f$2:Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;

    invoke-static {v0, v1, p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$addSliderRow$43(Landroid/widget/TextView;Lcom/datfooldive/ffcollection/SettingsMenu$IntFormatter;Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;I)V

    return-void
.end method
