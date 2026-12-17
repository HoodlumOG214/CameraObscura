.class final enum Lcom/datfooldive/ffcollection/LauncherModals$Mode;
.super Ljava/lang/Enum;
.source "LauncherModals.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/datfooldive/ffcollection/LauncherModals;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "Mode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/datfooldive/ffcollection/LauncherModals$Mode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/datfooldive/ffcollection/LauncherModals$Mode;

.field public static final enum GUIDE:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

.field public static final enum INFO:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

.field public static final enum NONE:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

.field public static final enum UPDATE:Lcom/datfooldive/ffcollection/LauncherModals$Mode;


# direct methods
.method private static synthetic $values()[Lcom/datfooldive/ffcollection/LauncherModals$Mode;
    .locals 4

    .line 23
    sget-object v0, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->NONE:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    sget-object v1, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->GUIDE:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    sget-object v2, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->INFO:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    sget-object v3, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->UPDATE:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    filled-new-array {v0, v1, v2, v3}, [Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 23
    new-instance v0, Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/datfooldive/ffcollection/LauncherModals$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->NONE:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    new-instance v0, Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    const-string v1, "GUIDE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/datfooldive/ffcollection/LauncherModals$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->GUIDE:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    new-instance v0, Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    const-string v1, "INFO"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/datfooldive/ffcollection/LauncherModals$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->INFO:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    new-instance v0, Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    const-string v1, "UPDATE"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/datfooldive/ffcollection/LauncherModals$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->UPDATE:Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    invoke-static {}, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->$values()[Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    move-result-object v0

    sput-object v0, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->$VALUES:[Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 23
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/datfooldive/ffcollection/LauncherModals$Mode;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 23
    const-class v0, Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    return-object p0
.end method

.method public static values()[Lcom/datfooldive/ffcollection/LauncherModals$Mode;
    .locals 1

    .line 23
    sget-object v0, Lcom/datfooldive/ffcollection/LauncherModals$Mode;->$VALUES:[Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    invoke-virtual {v0}, [Lcom/datfooldive/ffcollection/LauncherModals$Mode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/datfooldive/ffcollection/LauncherModals$Mode;

    return-object v0
.end method
