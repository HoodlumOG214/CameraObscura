.class final Lcom/datfooldive/ffcollection/SettingsMenu;
.super Landroid/widget/FrameLayout;
.source "SettingsMenu.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/datfooldive/ffcollection/SettingsMenu$IntFormatter;,
        Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;,
        Lcom/datfooldive/ffcollection/SettingsMenu$StepConsumer;,
        Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;
    }
.end annotation


# static fields
.field private static final AA_MODES:[Ljava/lang/String;

.field static final ACCENT:I = -0x71e4dc

.field private static final ANISO_NAMES:[Ljava/lang/String;

.field private static final ANISO_VALUES:[I

.field private static final ASPECT_MODES:[Ljava/lang/String;

.field private static final AUDIO_MODES:[Ljava/lang/String;

.field static final BG_PANEL:I = -0x11efefec

.field static final BG_SCRIM:I = -0x48000000

.field static final BORDER:I = -0xc5c5bc

.field static final BTN_BG:I = -0xe0e0da

.field static final BTN_PRESSED:I = -0xcacac0

.field private static final CAMERA_MODES_FF1:[Ljava/lang/String;

.field private static final CAMERA_MODES_FF2:[Ljava/lang/String;

.field private static final FRAMESKIP_MODES:[Ljava/lang/String;

.field static final TEXT_MUTED:I = -0x5b5b50

.field static final TEXT_PRIMARY:I = -0xd0d0b

.field private static final TOUCH_MODES:[Ljava/lang/String;

.field private static final TOUCH_STYLES:[Ljava/lang/String;


# instance fields
.field private activeTab:I

.field private final activity:Lcom/datfooldive/ffcollection/GameActivity;

.field private aniso:I

.field private antiAliasing:I

.field private aspectMode:I

.field private audioOutput:I

.field private cameraMode:I

.field private final contentBox:Landroid/widget/LinearLayout;

.field private fps60:Z

.field private fpsCounter:Z

.field private frameskip:I

.field private gamma:F

.field private gyroEnabled:Z

.field private gyroSens:F

.field private isFF2:Z

.field private lookSens:F

.field private mute:Z

.field private open:Z

.field private renderPercent:I

.field private rumble:Z

.field private screenHeight:I

.field private sharpness:F

.field private stickFloating:Z

.field private final tabBar:Landroid/widget/LinearLayout;

.field private final tabButtons:[Landroid/widget/TextView;

.field private final titleView:Landroid/widget/TextView;

.field private toggleRun:Z

.field private touchMode:I

.field private touchOpacity:F

.field private touchStyle:I

.field private upscaler:Z

.field private volume:F

.field private vsync:Z


# direct methods
.method public static synthetic $r8$lambda$2G7910X9JMd-3Lk3VSlZzfuculU(Lcom/datfooldive/ffcollection/SettingsMenu;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildControlsTab$19(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$2WpmcbDfMqvbGE8bh51zHeRAnlo(Lcom/datfooldive/ffcollection/SettingsMenu;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildSystemTab$39(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$2b0tSG3zVdk88s0NtaMbyhqda3c(Lcom/datfooldive/ffcollection/SettingsMenu;)V
    .locals 0

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildAudioTab$34()V

    return-void
.end method

.method public static synthetic $r8$lambda$2i74mX59o9Rg9pyM5hb5S1SV65o(Lcom/datfooldive/ffcollection/SettingsMenu;)V
    .locals 0

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildGraphicsTab$7()V

    return-void
.end method

.method public static synthetic $r8$lambda$34h_B7BzL19t78y8oXpBVuq0R1Q(Lcom/datfooldive/ffcollection/SettingsMenu;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$new$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$3x_IRn5MjIvk2gZnsJ0NXF8YNQ0(Lcom/datfooldive/ffcollection/SettingsMenu;)V
    .locals 0

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildControlsTab$24()V

    return-void
.end method

.method public static synthetic $r8$lambda$5gL8G-CctVPaq9eESQsW_MsuoWw(Lcom/datfooldive/ffcollection/SettingsMenu;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildControlsTab$18(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6X8wD41A7L9C00Spb_iKsdPBvnU(Lcom/datfooldive/ffcollection/SettingsMenu;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildGraphicsTab$17(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$6_03HmBvEP61ZW2mQk0rQCWKP_k(Lcom/datfooldive/ffcollection/SettingsMenu;)V
    .locals 0

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildGraphicsTab$15()V

    return-void
.end method

.method public static synthetic $r8$lambda$9NNumwX2Ir_pMDF4PI7zaz5W3RQ(Lcom/datfooldive/ffcollection/SettingsMenu;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildControlsTab$20(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Erb7dVeMf4KgYC5nfXF4EcPJHDs(Lcom/datfooldive/ffcollection/SettingsMenu;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildSystemTab$38(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$EvdKwdj5aCWpPf9g0SZ_Grw_TdQ(Lcom/datfooldive/ffcollection/SettingsMenu;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildGraphicsTab$6(II)V

    return-void
.end method

.method public static synthetic $r8$lambda$F11INh8iBsdZyXZLNXpthQIcEpc(Lcom/datfooldive/ffcollection/SettingsMenu;)V
    .locals 0

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildGraphicsTab$14()V

    return-void
.end method

.method public static synthetic $r8$lambda$SNNKSrl_LiPJRaAUnNlfGQZMD7Q(Lcom/datfooldive/ffcollection/SettingsMenu;)V
    .locals 0

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildControlsTab$30()V

    return-void
.end method

.method public static synthetic $r8$lambda$V511E6p8zPt0P1fLJ1kPFRuiRNU(Lcom/datfooldive/ffcollection/SettingsMenu;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildSystemTab$35(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$VIBUsRZhTtyb8I7ZzPvtLfLoAMs(Lcom/datfooldive/ffcollection/SettingsMenu;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildControlsTab$29(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$WiC3EN1sgeUWbJPsP1FCgYP4dAw(Lcom/datfooldive/ffcollection/SettingsMenu;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildGraphicsTab$5(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$WziTgAwfGbJ16Lt-GRz9vRf8mWk(Lcom/datfooldive/ffcollection/SettingsMenu;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildControlsTab$23(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$a23Aqwd6xKOMjzdyX1eGVXMJIQo(Lcom/datfooldive/ffcollection/SettingsMenu;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildControlsTab$26(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$bwfawC-8f7zZqreFdcWm_SP4NA4(Lcom/datfooldive/ffcollection/SettingsMenu;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildGraphicsTab$4(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$d8xVyR-KOBMP711udBATEiebVXs(Lcom/datfooldive/ffcollection/SettingsMenu;I[Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildGraphicsTab$10(I[Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$dPVUnCAzwPmoc08dptKwfUFucnc(Lcom/datfooldive/ffcollection/SettingsMenu;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildGraphicsTab$11(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$dpp5guB1nUOO-IbEx8lBjp2-zpI(Lcom/datfooldive/ffcollection/SettingsMenu;ILandroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$new$2(ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$i-9tiOf0xpcJcu6Ba-gFMooV_VE(Lcom/datfooldive/ffcollection/SettingsMenu;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildSystemTab$36(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$iNjiQG7ZnumBef0qqXDbWavZ0zw(Lcom/datfooldive/ffcollection/SettingsMenu;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildGraphicsTab$9(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$igAzYIakUAdl8mXVvs6Tx1FQnI0(Lcom/datfooldive/ffcollection/SettingsMenu;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildAudioTab$33(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$kQwE7vVDex0PIjGsnPKiWLWSmj8(Lcom/datfooldive/ffcollection/SettingsMenu;)V
    .locals 0

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildControlsTab$27()V

    return-void
.end method

.method public static synthetic $r8$lambda$mcAyKRl5zkaP0Aqmc9PD0ecyAMc(Lcom/datfooldive/ffcollection/SettingsMenu;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildGraphicsTab$13(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$oC3vDrnCi4vVLrSRbnBZb-9u_JA(Lcom/datfooldive/ffcollection/SettingsMenu;)V
    .locals 0

    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildGraphicsTab$12()V

    return-void
.end method

.method public static synthetic $r8$lambda$vqsQ4MxdiPk7Zq6sScIR5sFqctQ(Lcom/datfooldive/ffcollection/SettingsMenu;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildAudioTab$32(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$yjYlCnWp8t_IGp2CxIp8RSd-tqU(Lcom/datfooldive/ffcollection/SettingsMenu;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildControlsTab$22(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$zDj3C7zfy1Nl52yyC7GfsAYROqw(Lcom/datfooldive/ffcollection/SettingsMenu;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$buildSystemTab$37(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zQyXbGfooHf6NjXRg9NN1VZD9Bo(Lcom/datfooldive/ffcollection/SettingsMenu;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->lambda$new$1(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdp(Lcom/datfooldive/ffcollection/SettingsMenu;F)I
    .locals 0

    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 9

    const/4 v0, 0x3

    .line 36
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "OFF"

    aput-object v3, v1, v2

    const-string v4, "FXAA"

    const/4 v5, 0x1

    aput-object v4, v1, v5

    const-string v4, "SSAA"

    const/4 v6, 0x2

    aput-object v4, v1, v6

    sput-object v1, Lcom/datfooldive/ffcollection/SettingsMenu;->AA_MODES:[Ljava/lang/String;

    .line 37
    new-array v1, v0, [Ljava/lang/String;

    const-string v4, "4:3"

    aput-object v4, v1, v2

    const-string v4, "16:9"

    aput-object v4, v1, v5

    const-string v4, "FULLSCREEN"

    aput-object v4, v1, v6

    sput-object v1, Lcom/datfooldive/ffcollection/SettingsMenu;->ASPECT_MODES:[Ljava/lang/String;

    .line 38
    new-array v1, v6, [Ljava/lang/String;

    const-string v4, "ORIGINAL"

    aput-object v4, v1, v2

    const-string v7, "TPS"

    aput-object v7, v1, v5

    sput-object v1, Lcom/datfooldive/ffcollection/SettingsMenu;->CAMERA_MODES_FF1:[Ljava/lang/String;

    .line 39
    new-array v1, v0, [Ljava/lang/String;

    aput-object v4, v1, v2

    aput-object v7, v1, v5

    const-string v4, "FPS"

    aput-object v4, v1, v6

    sput-object v1, Lcom/datfooldive/ffcollection/SettingsMenu;->CAMERA_MODES_FF2:[Ljava/lang/String;

    .line 40
    new-array v1, v6, [Ljava/lang/String;

    aput-object v3, v1, v2

    const-string v4, "AUTO"

    aput-object v4, v1, v5

    sput-object v1, Lcom/datfooldive/ffcollection/SettingsMenu;->FRAMESKIP_MODES:[Ljava/lang/String;

    const/16 v1, 0x8

    const/16 v7, 0x10

    const/4 v8, 0x4

    .line 41
    filled-new-array {v2, v6, v8, v1, v7}, [I

    move-result-object v1

    sput-object v1, Lcom/datfooldive/ffcollection/SettingsMenu;->ANISO_VALUES:[I

    const/4 v1, 0x5

    .line 42
    new-array v1, v1, [Ljava/lang/String;

    aput-object v3, v1, v2

    const-string v7, "2x"

    aput-object v7, v1, v5

    const-string v7, "4x"

    aput-object v7, v1, v6

    const-string v7, "8x"

    aput-object v7, v1, v0

    const-string v7, "16x"

    aput-object v7, v1, v8

    sput-object v1, Lcom/datfooldive/ffcollection/SettingsMenu;->ANISO_NAMES:[Ljava/lang/String;

    .line 43
    new-array v1, v0, [Ljava/lang/String;

    aput-object v4, v1, v2

    const-string v7, "ALWAYS ON"

    aput-object v7, v1, v5

    aput-object v3, v1, v6

    sput-object v1, Lcom/datfooldive/ffcollection/SettingsMenu;->TOUCH_MODES:[Ljava/lang/String;

    .line 44
    new-array v1, v6, [Ljava/lang/String;

    const-string v3, "RETROPAD"

    aput-object v3, v1, v2

    const-string v3, "ICONS"

    aput-object v3, v1, v5

    sput-object v1, Lcom/datfooldive/ffcollection/SettingsMenu;->TOUCH_STYLES:[Ljava/lang/String;

    .line 45
    new-array v0, v0, [Ljava/lang/String;

    aput-object v4, v0, v2

    const-string v1, "MONO"

    aput-object v1, v0, v5

    const-string v1, "STEREO"

    aput-object v1, v0, v6

    sput-object v0, Lcom/datfooldive/ffcollection/SettingsMenu;->AUDIO_MODES:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/datfooldive/ffcollection/GameActivity;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 98
    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x4

    .line 62
    new-array v3, v2, [Landroid/widget/TextView;

    iput-object v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->tabButtons:[Landroid/widget/TextView;

    const/4 v3, 0x0

    .line 64
    iput v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->activeTab:I

    const/16 v4, 0x46

    .line 68
    iput v4, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->renderPercent:I

    .line 69
    iput v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->antiAliasing:I

    .line 70
    iput v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->aniso:I

    .line 71
    iput-boolean v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->upscaler:Z

    const/high16 v4, 0x3f000000    # 0.5f

    .line 72
    iput v4, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->sharpness:F

    .line 73
    iput-boolean v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->fps60:Z

    .line 74
    iput v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->frameskip:I

    .line 75
    iput v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->cameraMode:I

    const/4 v4, 0x2

    .line 76
    iput v4, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->aspectMode:I

    .line 77
    iput-boolean v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->vsync:Z

    .line 78
    iput-boolean v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->fpsCounter:Z

    const/high16 v5, 0x3f800000    # 1.0f

    .line 79
    iput v5, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->gamma:F

    .line 81
    iput v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->touchMode:I

    const v6, 0x3f266666    # 0.65f

    .line 82
    iput v6, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->touchOpacity:F

    .line 83
    iput v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->touchStyle:I

    .line 84
    iput-boolean v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->stickFloating:Z

    .line 85
    iput-boolean v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->toggleRun:Z

    const v6, 0x3fa66666    # 1.3f

    .line 86
    iput v6, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->lookSens:F

    .line 87
    iput-boolean v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->gyroEnabled:Z

    const v6, 0x3f99999a    # 1.2f

    .line 88
    iput v6, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->gyroSens:F

    const/4 v6, 0x1

    .line 89
    iput-boolean v6, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->rumble:Z

    .line 91
    iput v5, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->volume:F

    .line 92
    iput v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->audioOutput:I

    .line 93
    iput-boolean v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->mute:Z

    const/16 v7, 0x438

    .line 94
    iput v7, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->screenHeight:I

    .line 95
    iput-boolean v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->isFF2:Z

    .line 99
    iput-object v1, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->activity:Lcom/datfooldive/ffcollection/GameActivity;

    const/16 v7, 0x8

    .line 100
    invoke-virtual {v0, v7}, Lcom/datfooldive/ffcollection/SettingsMenu;->setVisibility(I)V

    const/high16 v7, -0x48000000

    .line 101
    invoke-virtual {v0, v7}, Lcom/datfooldive/ffcollection/SettingsMenu;->setBackgroundColor(I)V

    .line 102
    invoke-virtual {v0, v6}, Lcom/datfooldive/ffcollection/SettingsMenu;->setClickable(Z)V

    .line 103
    new-instance v7, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda15;

    invoke-direct {v7, v0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda15;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    invoke-virtual {v0, v7}, Lcom/datfooldive/ffcollection/SettingsMenu;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 106
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v8, -0x11efefec

    const v9, -0xc5c5bc

    .line 107
    invoke-direct {v0, v8, v9}, Lcom/datfooldive/ffcollection/SettingsMenu;->box(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 108
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 111
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 112
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    .line 113
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v9, 0x41800000    # 16.0f

    .line 114
    invoke-direct {v0, v9}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v10

    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v0, v11}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v12

    invoke-direct {v0, v11}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v13

    invoke-direct {v0, v11}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v14

    invoke-virtual {v8, v10, v12, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v10, -0xe9e9e4

    .line 115
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v10, 0x41880000    # 17.0f

    const v12, -0xd0d0b

    .line 117
    const-string v13, "Settings"

    invoke-direct {v0, v13, v10, v12, v6}, Lcom/datfooldive/ffcollection/SettingsMenu;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->titleView:Landroid/widget/TextView;

    .line 118
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v12, v3, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    new-instance v10, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda16;

    invoke-direct {v10, v0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda16;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v12, "RESUME"

    invoke-direct {v0, v12, v6, v10}, Lcom/datfooldive/ffcollection/SettingsMenu;->makeActionButton(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v10

    .line 121
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42b80000    # 92.0f

    invoke-direct {v0, v14}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v14

    const/high16 v15, 0x42080000    # 34.0f

    invoke-direct {v0, v15}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v15

    invoke-direct {v12, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v10, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->tabBar:Landroid/widget/LinearLayout;

    .line 126
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v10, -0xebebe6

    .line 127
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 128
    new-array v8, v2, [Ljava/lang/String;

    const-string v10, "Graphics"

    aput-object v10, v8, v3

    const-string v10, "Controls"

    aput-object v10, v8, v6

    const-string v10, "Audio"

    aput-object v10, v8, v4

    const/4 v4, 0x3

    const-string v10, "System"

    aput-object v10, v8, v4

    move v4, v3

    :goto_0
    const/16 v10, 0x11

    if-ge v4, v2, :cond_0

    .line 131
    aget-object v14, v8, v4

    const/high16 v15, 0x41500000    # 13.0f

    const v2, -0x5b5b50

    invoke-direct {v0, v14, v15, v2, v6}, Lcom/datfooldive/ffcollection/SettingsMenu;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 132
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v10, 0x41000000    # 8.0f

    .line 133
    invoke-direct {v0, v10}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v14

    const/high16 v15, 0x41200000    # 10.0f

    invoke-direct {v0, v15}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v11

    invoke-direct {v0, v10}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v10

    invoke-direct {v0, v15}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v15

    invoke-virtual {v2, v14, v11, v10, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 134
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setClickable(Z)V

    .line 135
    new-instance v10, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda17;

    invoke-direct {v10, v0, v4}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda17;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;I)V

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    iget-object v10, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->tabButtons:[Landroid/widget/TextView;

    aput-object v2, v10, v4

    .line 140
    iget-object v10, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->tabBar:Landroid/widget/LinearLayout;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v3, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v2, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v4, 0x1

    const/4 v2, 0x4

    const/high16 v11, 0x41400000    # 12.0f

    goto :goto_0

    .line 142
    :cond_0
    iget-object v2, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->tabBar:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 146
    invoke-virtual {v2, v6}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 147
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->contentBox:Landroid/widget/LinearLayout;

    .line 148
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 149
    invoke-direct {v0, v9}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v1

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {v0, v6}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v6

    invoke-direct {v0, v9}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v8

    invoke-direct {v0, v9}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v11

    invoke-virtual {v4, v1, v6, v8, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 150
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v12, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v12, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v2, 0x43f50000    # 490.0f

    invoke-direct {v0, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v2

    invoke-direct {v1, v2, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 154
    iput v10, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 155
    invoke-direct {v0, v9}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 156
    invoke-direct {v0, v9}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 157
    invoke-virtual {v0, v7, v1}, Lcom/datfooldive/ffcollection/SettingsMenu;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addSliderRow(Ljava/lang/String;IIIILcom/datfooldive/ffcollection/SettingsMenu$IntFormatter;Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;)V
    .locals 11

    move-object/from16 v0, p6

    .line 516
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->activity:Lcom/datfooldive/ffcollection/GameActivity;

    invoke-direct {v8, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 517
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x40e00000    # 7.0f

    .line 518
    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v3

    const/4 v5, 0x0

    invoke-virtual {v8, v5, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 520
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->activity:Lcom/datfooldive/ffcollection/GameActivity;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 521
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41600000    # 14.0f

    const v6, -0xd0d0b

    .line 522
    invoke-direct {p0, p1, v4, v6, v5}, Lcom/datfooldive/ffcollection/SettingsMenu;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v7, v5, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move/from16 v4, p5

    .line 524
    invoke-interface {v0, v4}, Lcom/datfooldive/ffcollection/SettingsMenu$IntFormatter;->format(I)Ljava/lang/String;

    move-result-object v5

    const/high16 v7, 0x41500000    # 13.0f

    invoke-direct {p0, v5, v7, v6, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 525
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 526
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 528
    new-instance v3, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;

    iget-object v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->activity:Lcom/datfooldive/ffcollection/GameActivity;

    new-instance v7, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda41;

    move-object/from16 v6, p7

    invoke-direct {v7, v2, v0, v6}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda41;-><init>(Landroid/widget/TextView;Lcom/datfooldive/ffcollection/SettingsMenu$IntFormatter;Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;)V

    move-object v1, p0

    move-object v0, v3

    move v6, v4

    move-object v2, v5

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v7}, Lcom/datfooldive/ffcollection/SettingsMenu$FlatSlider;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;Landroid/content/Context;IIIILcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;)V

    .line 532
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42080000    # 34.0f

    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x40000000    # 2.0f

    .line 533
    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 534
    invoke-virtual {v8, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 535
    iget-object v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->contentBox:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addStepperRow(Ljava/lang/String;Ljava/lang/String;Lcom/datfooldive/ffcollection/SettingsMenu$StepConsumer;)V
    .locals 8

    .line 482
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->activity:Lcom/datfooldive/ffcollection/GameActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 483
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 484
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 485
    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v2, 0x41600000    # 14.0f

    const v3, -0xd0d0b

    .line 487
    invoke-direct {p0, p1, v2, v3, v1}, Lcom/datfooldive/ffcollection/SettingsMenu;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 488
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v2, v1, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 490
    new-instance p1, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda0;

    invoke-direct {p1, p3}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda0;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu$StepConsumer;)V

    const-string v2, "\u2039"

    invoke-direct {p0, v2, v1, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->makeActionButton(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    const/4 v2, 0x2

    const/high16 v4, 0x41800000    # 16.0f

    .line 491
    invoke-virtual {p1, v2, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 v6, 0x41400000    # 12.0f

    const/4 v7, 0x1

    .line 492
    invoke-direct {p0, p2, v6, v3, v7}, Lcom/datfooldive/ffcollection/SettingsMenu;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    const/16 v3, 0x11

    .line 493
    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setGravity(I)V

    const v3, -0xe8e8e2

    const v6, -0xc5c5bc

    .line 494
    invoke-direct {p0, v3, v6}, Lcom/datfooldive/ffcollection/SettingsMenu;->box(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 495
    new-instance v3, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda11;

    invoke-direct {v3, p3}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda11;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu$StepConsumer;)V

    const-string p3, "\u203a"

    invoke-direct {p0, p3, v1, v3}, Lcom/datfooldive/ffcollection/SettingsMenu;->makeActionButton(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p3

    .line 496
    invoke-virtual {p3, v2, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 498
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42080000    # 34.0f

    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v4

    invoke-direct {v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 499
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42c00000    # 96.0f

    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v1

    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v3

    invoke-direct {p1, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40000000    # 2.0f

    .line 500
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v3

    iput v3, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 501
    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 502
    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 503
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result p2

    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v1

    invoke-direct {p1, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 504
    iget-object p0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->contentBox:Landroid/widget/LinearLayout;

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    invoke-direct {p1, p2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addToggleRow(Ljava/lang/String;ZLjava/lang/Runnable;)V
    .locals 5

    .line 467
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->activity:Lcom/datfooldive/ffcollection/GameActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 468
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 469
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 470
    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v2, 0x41600000    # 14.0f

    const v3, -0xd0d0b

    .line 472
    invoke-direct {p0, p1, v2, v3, v1}, Lcom/datfooldive/ffcollection/SettingsMenu;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 473
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {v2, v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p2, :cond_0

    .line 475
    const-string p1, "ON"

    goto :goto_0

    :cond_0
    const-string p1, "OFF"

    :goto_0
    new-instance v1, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda22;

    invoke-direct {v1, p3}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda22;-><init>(Ljava/lang/Runnable;)V

    invoke-direct {p0, p1, p2, v1}, Lcom/datfooldive/ffcollection/SettingsMenu;->makeActionButton(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    .line 476
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x42d00000    # 104.0f

    invoke-direct {p0, p3}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result p3

    const/high16 v1, 0x42080000    # 34.0f

    invoke-direct {p0, v1}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v1

    invoke-direct {p2, p3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 477
    iget-object p0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->contentBox:Landroid/widget/LinearLayout;

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    invoke-direct {p1, p2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private box(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 645
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 646
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz p2, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    .line 647
    invoke-direct {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result p0

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method private buildAudioTab()V
    .locals 9

    .line 403
    iget v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->volume:F

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v6

    new-instance v7, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda33;

    invoke-direct {v7}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda33;-><init>()V

    new-instance v8, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda38;

    invoke-direct {v8, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda38;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v2, "Volume"

    const/4 v3, 0x0

    const/16 v4, 0x64

    const/4 v5, 0x5

    move-object v1, p0

    invoke-direct/range {v1 .. v8}, Lcom/datfooldive/ffcollection/SettingsMenu;->addSliderRow(Ljava/lang/String;IIIILcom/datfooldive/ffcollection/SettingsMenu$IntFormatter;Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;)V

    .line 410
    sget-object p0, Lcom/datfooldive/ffcollection/SettingsMenu;->AUDIO_MODES:[Ljava/lang/String;

    const/4 v0, 0x2

    iget v2, v1, Lcom/datfooldive/ffcollection/SettingsMenu;->audioOutput:I

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aget-object p0, p0, v0

    new-instance v0, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda39;

    invoke-direct {v0, v1}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda39;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v2, "Output"

    invoke-direct {v1, v2, p0, v0}, Lcom/datfooldive/ffcollection/SettingsMenu;->addStepperRow(Ljava/lang/String;Ljava/lang/String;Lcom/datfooldive/ffcollection/SettingsMenu$StepConsumer;)V

    .line 416
    iget-boolean p0, v1, Lcom/datfooldive/ffcollection/SettingsMenu;->mute:Z

    new-instance v0, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda40;

    invoke-direct {v0, v1}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda40;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v2, "Mute"

    invoke-direct {v1, v2, p0, v0}, Lcom/datfooldive/ffcollection/SettingsMenu;->addToggleRow(Ljava/lang/String;ZLjava/lang/Runnable;)V

    return-void
.end method

.method private buildControlsTab()V
    .locals 9

    .line 336
    new-instance v1, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda19;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v2, "EDIT LAYOUT"

    const/4 v3, 0x1

    invoke-direct {p0, v2, v3, v1}, Lcom/datfooldive/ffcollection/SettingsMenu;->makeActionButton(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    .line 340
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42200000    # 40.0f

    invoke-direct {p0, v4}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v2, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41400000    # 12.0f

    .line 341
    invoke-direct {p0, v4}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 342
    iget-object v4, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->contentBox:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 344
    sget-object v1, Lcom/datfooldive/ffcollection/SettingsMenu;->TOUCH_MODES:[Ljava/lang/String;

    const/4 v2, 0x2

    iget v4, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->touchMode:I

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v4, 0x0

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda24;

    invoke-direct {v2, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda24;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v5, "Touch"

    invoke-direct {p0, v5, v1, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->addStepperRow(Ljava/lang/String;Ljava/lang/String;Lcom/datfooldive/ffcollection/SettingsMenu$StepConsumer;)V

    .line 350
    sget-object v1, Lcom/datfooldive/ffcollection/SettingsMenu;->TOUCH_STYLES:[Ljava/lang/String;

    iget v2, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->touchStyle:I

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda25;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v3, "Button Style"

    invoke-direct {p0, v3, v1, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->addStepperRow(Ljava/lang/String;Ljava/lang/String;Lcom/datfooldive/ffcollection/SettingsMenu$StepConsumer;)V

    .line 356
    iget v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->touchOpacity:F

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v1, v8

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v5

    new-instance v6, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda26;

    invoke-direct {v6}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda26;-><init>()V

    new-instance v7, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda27;

    invoke-direct {v7, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda27;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v1, "Opacity"

    const/16 v2, 0xf

    const/16 v3, 0x64

    const/4 v4, 0x5

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/datfooldive/ffcollection/SettingsMenu;->addSliderRow(Ljava/lang/String;IIIILcom/datfooldive/ffcollection/SettingsMenu$IntFormatter;Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;)V

    .line 363
    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->stickFloating:Z

    if-eqz v1, :cond_0

    const-string v1, "FLOATING"

    goto :goto_0

    :cond_0
    const-string v1, "FIXED"

    :goto_0
    new-instance v2, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda28;

    invoke-direct {v2, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda28;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v3, "Left Stick"

    invoke-direct {p0, v3, v1, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->addStepperRow(Ljava/lang/String;Ljava/lang/String;Lcom/datfooldive/ffcollection/SettingsMenu$StepConsumer;)V

    .line 369
    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->toggleRun:Z

    new-instance v2, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda29;

    invoke-direct {v2, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda29;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v3, "Toggle Run"

    invoke-direct {p0, v3, v1, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->addToggleRow(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 375
    iget v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->lookSens:F

    mul-float/2addr v1, v8

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v5

    new-instance v6, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda30;

    invoke-direct {v6}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda30;-><init>()V

    new-instance v7, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda31;

    invoke-direct {v7, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda31;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v1, "Look Sensitivity"

    const/16 v2, 0x32

    const/16 v3, 0x12c

    const/4 v4, 0x5

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/datfooldive/ffcollection/SettingsMenu;->addSliderRow(Ljava/lang/String;IIIILcom/datfooldive/ffcollection/SettingsMenu$IntFormatter;Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;)V

    .line 382
    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->gyroEnabled:Z

    new-instance v2, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda32;

    invoke-direct {v2, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda32;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v3, "Gyro Aim"

    invoke-direct {p0, v3, v1, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->addToggleRow(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 388
    iget v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->gyroSens:F

    mul-float/2addr v1, v8

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v5

    new-instance v6, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda20;

    invoke-direct {v6}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda20;-><init>()V

    new-instance v7, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda21;

    invoke-direct {v7, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda21;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v1, "Gyro Sensitivity"

    const/16 v2, 0x32

    const/16 v3, 0x12c

    invoke-direct/range {v0 .. v7}, Lcom/datfooldive/ffcollection/SettingsMenu;->addSliderRow(Ljava/lang/String;IIIILcom/datfooldive/ffcollection/SettingsMenu$IntFormatter;Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;)V

    .line 395
    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->rumble:Z

    new-instance v2, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda23;

    invoke-direct {v2, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda23;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v3, "Rumble"

    invoke-direct {p0, v3, v1, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->addToggleRow(Ljava/lang/String;ZLjava/lang/Runnable;)V

    return-void
.end method

.method private buildGraphicsTab()V
    .locals 11

    .line 246
    iget v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->renderPercent:I

    new-instance v6, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda42;

    invoke-direct {v6}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda42;-><init>()V

    new-instance v7, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda5;

    invoke-direct {v7, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda5;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v1, "Resolution"

    const/16 v2, 0x19

    const/16 v3, 0x96

    const/4 v4, 0x5

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/datfooldive/ffcollection/SettingsMenu;->addSliderRow(Ljava/lang/String;IIIILcom/datfooldive/ffcollection/SettingsMenu$IntFormatter;Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;)V

    .line 253
    sget-object v1, Lcom/datfooldive/ffcollection/SettingsMenu;->AA_MODES:[Ljava/lang/String;

    iget v2, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->antiAliasing:I

    const/4 v8, 0x2

    invoke-static {v8, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v9, 0x0

    invoke-static {v9, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda6;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v3, "Anti-Aliasing"

    invoke-direct {p0, v3, v1, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->addStepperRow(Ljava/lang/String;Ljava/lang/String;Lcom/datfooldive/ffcollection/SettingsMenu$StepConsumer;)V

    move v1, v9

    .line 260
    :goto_0
    sget-object v2, Lcom/datfooldive/ffcollection/SettingsMenu;->ANISO_VALUES:[I

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 261
    aget v2, v2, v1

    iget v3, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->aniso:I

    if-ne v2, v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v9

    .line 267
    :goto_1
    sget-object v2, Lcom/datfooldive/ffcollection/SettingsMenu;->ANISO_NAMES:[Ljava/lang/String;

    aget-object v2, v2, v1

    new-instance v3, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0, v1}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda7;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;I)V

    const-string v1, "Anisotropic"

    invoke-direct {p0, v1, v2, v3}, Lcom/datfooldive/ffcollection/SettingsMenu;->addStepperRow(Ljava/lang/String;Ljava/lang/String;Lcom/datfooldive/ffcollection/SettingsMenu$StepConsumer;)V

    .line 274
    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->upscaler:Z

    new-instance v2, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda8;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v3, "Upscaler"

    invoke-direct {p0, v3, v1, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->addToggleRow(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 280
    iget v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->sharpness:F

    const/high16 v10, 0x42c80000    # 100.0f

    mul-float/2addr v1, v10

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v5

    new-instance v6, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda9;

    invoke-direct {v6}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda9;-><init>()V

    new-instance v7, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda10;

    invoke-direct {v7, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda10;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v1, "Sharpness"

    const/4 v2, 0x0

    const/16 v3, 0x64

    const/4 v4, 0x5

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/datfooldive/ffcollection/SettingsMenu;->addSliderRow(Ljava/lang/String;IIIILcom/datfooldive/ffcollection/SettingsMenu$IntFormatter;Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;)V

    .line 287
    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->isFF2:Z

    if-eqz v1, :cond_2

    sget-object v1, Lcom/datfooldive/ffcollection/SettingsMenu;->CAMERA_MODES_FF2:[Ljava/lang/String;

    goto :goto_2

    :cond_2
    sget-object v1, Lcom/datfooldive/ffcollection/SettingsMenu;->CAMERA_MODES_FF1:[Ljava/lang/String;

    .line 288
    :goto_2
    array-length v2, v1

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    iget v4, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->cameraMode:I

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v9, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 289
    aget-object v4, v1, v2

    new-instance v5, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda12;

    invoke-direct {v5, p0, v2, v1}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda12;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;I[Ljava/lang/String;)V

    const-string v1, "Camera Mode"

    invoke-direct {p0, v1, v4, v5}, Lcom/datfooldive/ffcollection/SettingsMenu;->addStepperRow(Ljava/lang/String;Ljava/lang/String;Lcom/datfooldive/ffcollection/SettingsMenu$StepConsumer;)V

    .line 295
    sget-object v1, Lcom/datfooldive/ffcollection/SettingsMenu;->ASPECT_MODES:[Ljava/lang/String;

    iget v2, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->aspectMode:I

    invoke-static {v8, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v9, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda13;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v4, "Aspect Ratio"

    invoke-direct {p0, v4, v1, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->addStepperRow(Ljava/lang/String;Ljava/lang/String;Lcom/datfooldive/ffcollection/SettingsMenu$StepConsumer;)V

    .line 301
    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->isFF2:Z

    if-eqz v1, :cond_3

    .line 302
    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->fps60:Z

    new-instance v2, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda14;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v4, "60 FPS"

    invoke-direct {p0, v4, v1, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->addToggleRow(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 309
    :cond_3
    sget-object v1, Lcom/datfooldive/ffcollection/SettingsMenu;->FRAMESKIP_MODES:[Ljava/lang/String;

    iget v2, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->frameskip:I

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v9, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    aget-object v1, v1, v2

    new-instance v2, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda43;

    invoke-direct {v2, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda43;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v3, "Frameskip"

    invoke-direct {p0, v3, v1, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->addStepperRow(Ljava/lang/String;Ljava/lang/String;Lcom/datfooldive/ffcollection/SettingsMenu$StepConsumer;)V

    .line 315
    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->vsync:Z

    new-instance v2, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda1;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v3, "VSync"

    invoke-direct {p0, v3, v1, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->addToggleRow(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 321
    iget-boolean v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->fpsCounter:Z

    new-instance v2, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda2;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v3, "FPS Counter"

    invoke-direct {p0, v3, v1, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->addToggleRow(Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 327
    iget v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->gamma:F

    mul-float/2addr v1, v10

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v5

    new-instance v6, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda3;

    invoke-direct {v6}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda3;-><init>()V

    new-instance v7, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda4;

    invoke-direct {v7, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda4;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v1, "Brightness"

    const/16 v2, 0x46

    const/16 v3, 0x96

    const/4 v4, 0x5

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/datfooldive/ffcollection/SettingsMenu;->addSliderRow(Ljava/lang/String;IIIILcom/datfooldive/ffcollection/SettingsMenu$IntFormatter;Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;)V

    return-void
.end method

.method private buildSystemTab()V
    .locals 8

    .line 424
    new-instance v0, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda34;

    invoke-direct {v0, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda34;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v1, "BACK TO LAUNCHER"

    const/4 v2, 0x1

    invoke-direct {p0, v1, v2, v0}, Lcom/datfooldive/ffcollection/SettingsMenu;->makeActionButton(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    .line 428
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42280000    # 42.0f

    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 429
    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 430
    iget-object v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->contentBox:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 432
    new-instance v0, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda35;

    invoke-direct {v0, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda35;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v1, "RESET SETTINGS"

    const/4 v5, 0x0

    invoke-direct {p0, v1, v5, v0}, Lcom/datfooldive/ffcollection/SettingsMenu;->makeActionButton(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    .line 437
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42200000    # 40.0f

    invoke-direct {p0, v6}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v7

    invoke-direct {v1, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41900000    # 18.0f

    .line 438
    invoke-direct {p0, v7}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v7

    iput v7, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 439
    iget-object v7, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->contentBox:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v0, 0x41500000    # 13.0f

    const v1, -0x5b5b50

    .line 441
    const-string v7, "Savedata"

    invoke-direct {p0, v7, v0, v1, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 442
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 443
    invoke-direct {p0, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 444
    iget-object v2, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->contentBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 446
    new-instance v0, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda36;

    invoke-direct {v0, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda36;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v1, "EXPORT SAVEDATA"

    invoke-direct {p0, v1, v5, v0}, Lcom/datfooldive/ffcollection/SettingsMenu;->makeActionButton(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    .line 447
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v6}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v2

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 448
    invoke-direct {p0, v3}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 449
    iget-object v2, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->contentBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 451
    new-instance v0, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda37;

    invoke-direct {v0, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda37;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    const-string v1, "IMPORT SAVEDATA"

    invoke-direct {p0, v1, v5, v0}, Lcom/datfooldive/ffcollection/SettingsMenu;->makeActionButton(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    .line 459
    iget-object v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->contentBox:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v6}, Lcom/datfooldive/ffcollection/SettingsMenu;->dp(F)I

    move-result p0

    invoke-direct {v2, v4, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private dp(F)I
    .locals 0

    .line 652
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method static synthetic lambda$addSliderRow$43(Landroid/widget/TextView;Lcom/datfooldive/ffcollection/SettingsMenu$IntFormatter;Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;I)V
    .locals 0

    .line 529
    invoke-interface {p1, p3}, Lcom/datfooldive/ffcollection/SettingsMenu$IntFormatter;->format(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 530
    invoke-interface {p2, p3}, Lcom/datfooldive/ffcollection/SettingsMenu$IntConsumer;->accept(I)V

    return-void
.end method

.method static synthetic lambda$addStepperRow$41(Lcom/datfooldive/ffcollection/SettingsMenu$StepConsumer;Landroid/view/View;)V
    .locals 0

    const/4 p1, -0x1

    .line 490
    invoke-interface {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu$StepConsumer;->step(I)V

    return-void
.end method

.method static synthetic lambda$addStepperRow$42(Lcom/datfooldive/ffcollection/SettingsMenu$StepConsumer;Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x1

    .line 495
    invoke-interface {p0, p1}, Lcom/datfooldive/ffcollection/SettingsMenu$StepConsumer;->step(I)V

    return-void
.end method

.method static synthetic lambda$addToggleRow$40(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 475
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$buildAudioTab$31(I)Ljava/lang/String;
    .locals 1

    .line 404
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "%"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$buildAudioTab$32(I)V
    .locals 1

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    .line 406
    iput p1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->volume:F

    .line 407
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    return-void
.end method

.method private synthetic lambda$buildAudioTab$33(I)V
    .locals 2

    .line 411
    iget v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->audioOutput:I

    add-int/2addr v0, p1

    sget-object p1, Lcom/datfooldive/ffcollection/SettingsMenu;->AUDIO_MODES:[Ljava/lang/String;

    array-length v1, p1

    add-int/2addr v0, v1

    array-length p1, p1

    rem-int/2addr v0, p1

    iput v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->audioOutput:I

    .line 412
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    .line 413
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method private synthetic lambda$buildAudioTab$34()V
    .locals 1

    .line 417
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->mute:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->mute:Z

    .line 418
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    .line 419
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method private synthetic lambda$buildControlsTab$18(Landroid/view/View;)V
    .locals 0

    .line 337
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->closeMenu()V

    .line 338
    invoke-static {}, Lcom/datfooldive/ffcollection/SettingsMenu;->nativeStartLayoutEdit()V

    return-void
.end method

.method private synthetic lambda$buildControlsTab$19(I)V
    .locals 2

    .line 345
    iget v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->touchMode:I

    add-int/2addr v0, p1

    sget-object p1, Lcom/datfooldive/ffcollection/SettingsMenu;->TOUCH_MODES:[Ljava/lang/String;

    array-length v1, p1

    add-int/2addr v0, v1

    array-length p1, p1

    rem-int/2addr v0, p1

    iput v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->touchMode:I

    .line 346
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    .line 347
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method private synthetic lambda$buildControlsTab$20(I)V
    .locals 2

    .line 351
    iget v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->touchStyle:I

    add-int/2addr v0, p1

    sget-object p1, Lcom/datfooldive/ffcollection/SettingsMenu;->TOUCH_STYLES:[Ljava/lang/String;

    array-length v1, p1

    add-int/2addr v0, v1

    array-length p1, p1

    rem-int/2addr v0, p1

    iput v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->touchStyle:I

    .line 352
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    .line 353
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method static synthetic lambda$buildControlsTab$21(I)Ljava/lang/String;
    .locals 1

    .line 357
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "%"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$buildControlsTab$22(I)V
    .locals 1

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    .line 359
    iput p1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->touchOpacity:F

    .line 360
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    return-void
.end method

.method private synthetic lambda$buildControlsTab$23(I)V
    .locals 0

    .line 364
    iget-boolean p1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->stickFloating:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->stickFloating:Z

    .line 365
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    .line 366
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method private synthetic lambda$buildControlsTab$24()V
    .locals 1

    .line 370
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->toggleRun:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->toggleRun:Z

    .line 371
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    .line 372
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method static synthetic lambda$buildControlsTab$25(I)Ljava/lang/String;
    .locals 2

    .line 376
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    int-to-float p0, p0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%.2fx"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$buildControlsTab$26(I)V
    .locals 1

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    .line 378
    iput p1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->lookSens:F

    .line 379
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    return-void
.end method

.method private synthetic lambda$buildControlsTab$27()V
    .locals 1

    .line 383
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->gyroEnabled:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->gyroEnabled:Z

    .line 384
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    .line 385
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method static synthetic lambda$buildControlsTab$28(I)Ljava/lang/String;
    .locals 2

    .line 389
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    int-to-float p0, p0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%.2fx"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$buildControlsTab$29(I)V
    .locals 1

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    .line 391
    iput p1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->gyroSens:F

    .line 392
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    return-void
.end method

.method private synthetic lambda$buildControlsTab$30()V
    .locals 1

    .line 396
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->rumble:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->rumble:Z

    .line 397
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    .line 398
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method private synthetic lambda$buildGraphicsTab$10(I[Ljava/lang/String;I)V
    .locals 0

    add-int/2addr p1, p3

    .line 290
    array-length p3, p2

    add-int/2addr p1, p3

    array-length p2, p2

    rem-int/2addr p1, p2

    iput p1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->cameraMode:I

    .line 291
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    .line 292
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method private synthetic lambda$buildGraphicsTab$11(I)V
    .locals 2

    .line 296
    iget v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->aspectMode:I

    add-int/2addr v0, p1

    sget-object p1, Lcom/datfooldive/ffcollection/SettingsMenu;->ASPECT_MODES:[Ljava/lang/String;

    array-length v1, p1

    add-int/2addr v0, v1

    array-length p1, p1

    rem-int/2addr v0, p1

    iput v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->aspectMode:I

    .line 297
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    .line 298
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method private synthetic lambda$buildGraphicsTab$12()V
    .locals 1

    .line 303
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->fps60:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->fps60:Z

    .line 304
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    .line 305
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method private synthetic lambda$buildGraphicsTab$13(I)V
    .locals 2

    .line 310
    iget v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->frameskip:I

    add-int/2addr v0, p1

    sget-object p1, Lcom/datfooldive/ffcollection/SettingsMenu;->FRAMESKIP_MODES:[Ljava/lang/String;

    array-length v1, p1

    add-int/2addr v0, v1

    array-length p1, p1

    rem-int/2addr v0, p1

    iput v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->frameskip:I

    .line 311
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    .line 312
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method private synthetic lambda$buildGraphicsTab$14()V
    .locals 1

    .line 316
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->vsync:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->vsync:Z

    .line 317
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    .line 318
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method private synthetic lambda$buildGraphicsTab$15()V
    .locals 1

    .line 322
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->fpsCounter:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->fpsCounter:Z

    .line 323
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    .line 324
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method static synthetic lambda$buildGraphicsTab$16(I)Ljava/lang/String;
    .locals 2

    .line 328
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    int-to-float p0, p0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%.2fx"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$buildGraphicsTab$17(I)V
    .locals 1

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    .line 330
    iput p1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->gamma:F

    .line 331
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    return-void
.end method

.method static synthetic lambda$buildGraphicsTab$3(I)Ljava/lang/String;
    .locals 1

    .line 247
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "%"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$buildGraphicsTab$4(I)V
    .locals 0

    .line 249
    iput p1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->renderPercent:I

    .line 250
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    return-void
.end method

.method private synthetic lambda$buildGraphicsTab$5(I)V
    .locals 2

    .line 254
    iget v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->antiAliasing:I

    add-int/2addr v0, p1

    sget-object p1, Lcom/datfooldive/ffcollection/SettingsMenu;->AA_MODES:[Ljava/lang/String;

    array-length v1, p1

    add-int/2addr v0, v1

    array-length p1, p1

    rem-int/2addr v0, p1

    iput v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->antiAliasing:I

    .line 255
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    .line 256
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method private synthetic lambda$buildGraphicsTab$6(II)V
    .locals 1

    add-int/2addr p1, p2

    .line 268
    sget-object p2, Lcom/datfooldive/ffcollection/SettingsMenu;->ANISO_VALUES:[I

    array-length v0, p2

    add-int/2addr p1, v0

    array-length v0, p2

    rem-int/2addr p1, v0

    .line 269
    aget p1, p2, p1

    iput p1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->aniso:I

    .line 270
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    .line 271
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method private synthetic lambda$buildGraphicsTab$7()V
    .locals 1

    .line 275
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->upscaler:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->upscaler:Z

    .line 276
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    .line 277
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method static synthetic lambda$buildGraphicsTab$8(I)Ljava/lang/String;
    .locals 1

    .line 281
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "%"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$buildGraphicsTab$9(I)V
    .locals 1

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    .line 283
    iput p1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->sharpness:F

    .line 284
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->pushToNative()V

    return-void
.end method

.method private synthetic lambda$buildSystemTab$35(Landroid/view/View;)V
    .locals 0

    .line 425
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->closeMenu()V

    .line 426
    iget-object p0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->activity:Lcom/datfooldive/ffcollection/GameActivity;

    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/GameActivity;->exitToLauncher()V

    return-void
.end method

.method private synthetic lambda$buildSystemTab$36(Landroid/view/View;)V
    .locals 0

    .line 433
    invoke-static {}, Lcom/datfooldive/ffcollection/SettingsMenu;->nativeResetSettings()V

    .line 434
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->syncFromNative()V

    .line 435
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method private synthetic lambda$buildSystemTab$37(Landroid/view/View;)V
    .locals 0

    .line 446
    iget-object p0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->activity:Lcom/datfooldive/ffcollection/GameActivity;

    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/GameActivity;->exportSaves()V

    return-void
.end method

.method private synthetic lambda$buildSystemTab$38(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 456
    iget-object p0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->activity:Lcom/datfooldive/ffcollection/GameActivity;

    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/GameActivity;->importSaves()V

    return-void
.end method

.method private synthetic lambda$buildSystemTab$39(Landroid/view/View;)V
    .locals 2

    .line 452
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->activity:Lcom/datfooldive/ffcollection/GameActivity;

    const v1, 0x10302d1

    invoke-direct {p1, v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v0, "Import savedata?"

    .line 453
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "This replaces the current savedata of "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->titleView:Landroid/widget/TextView;

    .line 454
    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (a backup is kept as backup_before_import.zip) and returns to the launcher."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0}, Lcom/datfooldive/ffcollection/SettingsMenu$$ExternalSyntheticLambda18;-><init>(Lcom/datfooldive/ffcollection/SettingsMenu;)V

    .line 456
    const-string p0, "IMPORT"

    invoke-virtual {p1, p0, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "CANCEL"

    const/4 v0, 0x0

    .line 457
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 458
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private synthetic lambda$new$0(Landroid/view/View;)V
    .locals 0

    .line 103
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->closeMenu()V

    return-void
.end method

.method private synthetic lambda$new$1(Landroid/view/View;)V
    .locals 0

    .line 120
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->closeMenu()V

    return-void
.end method

.method private synthetic lambda$new$2(ILandroid/view/View;)V
    .locals 0

    .line 136
    iput p1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->activeTab:I

    .line 137
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method private makeActionButton(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 6

    const/high16 v0, 0x41400000    # 12.0f

    const v1, -0xd0d0b

    const/4 v2, 0x1

    .line 624
    invoke-direct {p0, p1, v0, v1, v2}, Lcom/datfooldive/ffcollection/SettingsMenu;->makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x11

    .line 625
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 626
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v1, 0x10100a7

    .line 627
    filled-new-array {v1}, [I

    move-result-object v1

    const v3, -0xcacac0

    const v4, -0xc5c5bc

    invoke-direct {p0, v3, v4}, Lcom/datfooldive/ffcollection/SettingsMenu;->box(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    .line 628
    new-array v3, v1, [I

    if-eqz p2, :cond_0

    const v5, -0x71e4dc

    goto :goto_0

    :cond_0
    const v5, -0xe0e0da

    :goto_0
    if-eqz p2, :cond_1

    move v4, v1

    :cond_1
    invoke-direct {p0, v5, v4}, Lcom/datfooldive/ffcollection/SettingsMenu;->box(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, v3, p0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 629
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 630
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 631
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method private makeText(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    .line 636
    new-instance v0, Landroid/widget/TextView;

    iget-object p0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->activity:Lcom/datfooldive/ffcollection/GameActivity;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 637
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x2

    .line 638
    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 639
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 640
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    return-object v0
.end method

.method private static native nativeApplySettings(IIIZFZIIIZZFIFIZZFZFZFIZ)V
.end method

.method private static native nativeGetState()[F
.end method

.method private static native nativeResetSettings()V
.end method

.method private static native nativeSetOpen(Z)V
.end method

.method private static native nativeStartLayoutEdit()V
.end method

.method private pushToNative()V
    .locals 25

    move-object/from16 v0, p0

    .line 219
    iget v1, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->renderPercent:I

    move v2, v1

    iget v1, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->antiAliasing:I

    move v3, v2

    iget v2, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->aniso:I

    move v4, v3

    iget-boolean v3, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->upscaler:Z

    move v5, v4

    iget v4, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->sharpness:F

    move v6, v5

    iget-boolean v5, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->fps60:Z

    move v7, v6

    iget v6, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->frameskip:I

    move v8, v7

    iget v7, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->cameraMode:I

    move v9, v8

    iget v8, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->aspectMode:I

    move v10, v9

    iget-boolean v9, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->vsync:Z

    move v11, v10

    iget-boolean v10, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->fpsCounter:Z

    move v12, v11

    iget v11, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->gamma:F

    move v13, v12

    iget v12, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->touchMode:I

    move v14, v13

    iget v13, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->touchOpacity:F

    move v15, v14

    iget v14, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->touchStyle:I

    move/from16 v16, v15

    iget-boolean v15, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->stickFloating:Z

    move/from16 v17, v1

    iget-boolean v1, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->toggleRun:Z

    move/from16 v18, v1

    iget v1, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->lookSens:F

    move/from16 v19, v1

    iget-boolean v1, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->gyroEnabled:Z

    move/from16 v20, v1

    iget v1, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->gyroSens:F

    move/from16 v21, v1

    iget-boolean v1, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->rumble:Z

    move/from16 v22, v1

    iget v1, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->volume:F

    move/from16 v23, v1

    iget v1, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->audioOutput:I

    iget-boolean v0, v0, Lcom/datfooldive/ffcollection/SettingsMenu;->mute:Z

    move/from16 v24, v23

    move/from16 v23, v0

    move/from16 v0, v16

    move/from16 v16, v18

    move/from16 v18, v20

    move/from16 v20, v22

    move/from16 v22, v1

    move/from16 v1, v17

    move/from16 v17, v19

    move/from16 v19, v21

    move/from16 v21, v24

    invoke-static/range {v0 .. v23}, Lcom/datfooldive/ffcollection/SettingsMenu;->nativeApplySettings(IIIZFZIIIZZFIFIZZFZFZFIZ)V

    return-void
.end method

.method private rebuildContent()V
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    .line 227
    :goto_0
    iget-object v2, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->tabButtons:[Landroid/widget/TextView;

    array-length v3, v2

    const/4 v4, 0x1

    if-ge v1, v3, :cond_3

    .line 228
    iget v3, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->activeTab:I

    if-ne v1, v3, :cond_0

    goto :goto_1

    :cond_0
    move v4, v0

    .line 229
    :goto_1
    aget-object v2, v2, v1

    if-eqz v4, :cond_1

    const v3, -0xd0d0b

    goto :goto_2

    :cond_1
    const v3, -0x5b5b50

    :goto_2
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 230
    iget-object v2, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->tabButtons:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    if-eqz v4, :cond_2

    const v3, -0x71e4dc

    goto :goto_3

    :cond_2
    move v3, v0

    :goto_3
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackgroundColor(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 232
    :cond_3
    iget-object v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->contentBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 234
    iget v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->activeTab:I

    if-nez v0, :cond_4

    .line 235
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->buildGraphicsTab()V

    return-void

    :cond_4
    if-ne v0, v4, :cond_5

    .line 237
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->buildControlsTab()V

    return-void

    :cond_5
    const/4 v1, 0x2

    if-ne v0, v1, :cond_6

    .line 239
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->buildAudioTab()V

    return-void

    .line 241
    :cond_6
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->buildSystemTab()V

    return-void
.end method

.method private syncFromNative()V
    .locals 8

    .line 185
    invoke-static {}, Lcom/datfooldive/ffcollection/SettingsMenu;->nativeGetState()[F

    move-result-object v0

    if-eqz v0, :cond_e

    .line 186
    array-length v1, v0

    const/16 v2, 0x19

    if-ge v1, v2, :cond_0

    goto/16 :goto_c

    :cond_0
    const/4 v1, 0x0

    .line 187
    aget v3, v0, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->renderPercent:I

    const/4 v3, 0x1

    .line 188
    aget v4, v0, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    iput v4, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->antiAliasing:I

    const/4 v4, 0x2

    .line 189
    aget v5, v0, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->aniso:I

    const/4 v5, 0x3

    .line 190
    aget v5, v0, v5

    const/high16 v6, 0x3f000000    # 0.5f

    cmpl-float v5, v5, v6

    if-lez v5, :cond_1

    move v5, v3

    goto :goto_0

    :cond_1
    move v5, v1

    :goto_0
    iput-boolean v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->upscaler:Z

    const/4 v5, 0x4

    .line 191
    aget v5, v0, v5

    iput v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->sharpness:F

    const/4 v5, 0x5

    .line 192
    aget v5, v0, v5

    cmpl-float v5, v5, v6

    if-lez v5, :cond_2

    move v5, v3

    goto :goto_1

    :cond_2
    move v5, v1

    :goto_1
    iput-boolean v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->fps60:Z

    const/4 v5, 0x6

    .line 193
    aget v5, v0, v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    iput v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->aspectMode:I

    const/4 v5, 0x7

    .line 194
    aget v5, v0, v5

    cmpl-float v5, v5, v6

    if-lez v5, :cond_3

    move v5, v3

    goto :goto_2

    :cond_3
    move v5, v1

    :goto_2
    iput-boolean v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->vsync:Z

    const/16 v5, 0x8

    .line 195
    aget v5, v0, v5

    cmpl-float v5, v5, v6

    if-lez v5, :cond_4

    move v5, v3

    goto :goto_3

    :cond_4
    move v5, v1

    :goto_3
    iput-boolean v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->fpsCounter:Z

    const/16 v5, 0x9

    .line 196
    aget v5, v0, v5

    iput v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->gamma:F

    const/16 v5, 0xa

    .line 198
    aget v5, v0, v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->touchMode:I

    const/16 v5, 0xb

    .line 199
    aget v5, v0, v5

    iput v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->touchOpacity:F

    const/16 v5, 0xc

    .line 200
    aget v5, v0, v5

    cmpl-float v5, v5, v6

    if-lez v5, :cond_5

    move v5, v3

    goto :goto_4

    :cond_5
    move v5, v1

    :goto_4
    iput-boolean v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->stickFloating:Z

    const/16 v5, 0xd

    .line 201
    aget v5, v0, v5

    iput v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->lookSens:F

    const/16 v5, 0xe

    .line 202
    aget v5, v0, v5

    cmpl-float v5, v5, v6

    if-lez v5, :cond_6

    move v5, v3

    goto :goto_5

    :cond_6
    move v5, v1

    :goto_5
    iput-boolean v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->gyroEnabled:Z

    const/16 v5, 0xf

    .line 203
    aget v5, v0, v5

    iput v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->gyroSens:F

    const/16 v5, 0x10

    .line 204
    aget v5, v0, v5

    cmpl-float v5, v5, v6

    if-lez v5, :cond_7

    move v5, v3

    goto :goto_6

    :cond_7
    move v5, v1

    :goto_6
    iput-boolean v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->rumble:Z

    const/16 v5, 0x11

    .line 206
    aget v5, v0, v5

    iput v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->volume:F

    const/16 v5, 0x12

    .line 207
    aget v5, v0, v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    iput v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->audioOutput:I

    const/16 v5, 0x13

    .line 208
    aget v5, v0, v5

    cmpl-float v5, v5, v6

    if-lez v5, :cond_8

    move v5, v3

    goto :goto_7

    :cond_8
    move v5, v1

    :goto_7
    iput-boolean v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->mute:Z

    const/16 v5, 0x14

    .line 209
    aget v5, v0, v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/16 v7, 0x1e0

    invoke-static {v7, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    iput v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->screenHeight:I

    const/16 v5, 0x15

    .line 210
    aget v5, v0, v5

    cmpl-float v5, v5, v6

    if-lez v5, :cond_9

    move v5, v3

    goto :goto_8

    :cond_9
    move v5, v1

    :goto_8
    iput-boolean v5, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->isFF2:Z

    if-eqz v5, :cond_a

    goto :goto_9

    :cond_a
    move v4, v3

    :goto_9
    const/16 v5, 0x16

    .line 211
    aget v5, v0, v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->cameraMode:I

    const/16 v4, 0x17

    .line 212
    aget v4, v0, v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->frameskip:I

    const/16 v4, 0x18

    .line 213
    aget v4, v0, v4

    cmpl-float v4, v4, v6

    if-lez v4, :cond_b

    move v4, v3

    goto :goto_a

    :cond_b
    move v4, v1

    :goto_a
    iput-boolean v4, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->toggleRun:Z

    .line 214
    array-length v4, v0

    if-le v4, v2, :cond_c

    aget v0, v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    :cond_c
    iput v1, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->touchStyle:I

    .line 215
    iget-object v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->titleView:Landroid/widget/TextView;

    iget-boolean p0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->isFF2:Z

    if-eqz p0, :cond_d

    const-string p0, "Fatal Frame II"

    goto :goto_b

    :cond_d
    const-string p0, "Fatal Frame"

    :goto_b
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_e
    :goto_c
    return-void
.end method


# virtual methods
.method closeMenu()V
    .locals 1

    const/4 v0, 0x0

    .line 174
    iput-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->open:Z

    .line 175
    invoke-static {v0}, Lcom/datfooldive/ffcollection/SettingsMenu;->nativeSetOpen(Z)V

    const/16 v0, 0x8

    .line 176
    invoke-virtual {p0, v0}, Lcom/datfooldive/ffcollection/SettingsMenu;->setVisibility(I)V

    return-void
.end method

.method isOpen()Z
    .locals 0

    .line 161
    iget-boolean p0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->open:Z

    return p0
.end method

.method openMenu()V
    .locals 1

    .line 165
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->syncFromNative()V

    const/4 v0, 0x1

    .line 166
    iput-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->open:Z

    .line 167
    invoke-static {v0}, Lcom/datfooldive/ffcollection/SettingsMenu;->nativeSetOpen(Z)V

    const/4 v0, 0x0

    .line 168
    invoke-virtual {p0, v0}, Lcom/datfooldive/ffcollection/SettingsMenu;->setVisibility(I)V

    .line 169
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->bringToFront()V

    .line 170
    invoke-direct {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->rebuildContent()V

    return-void
.end method

.method toggleMenu()V
    .locals 1

    .line 180
    iget-boolean v0, p0, Lcom/datfooldive/ffcollection/SettingsMenu;->open:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->closeMenu()V

    return-void

    .line 181
    :cond_0
    invoke-virtual {p0}, Lcom/datfooldive/ffcollection/SettingsMenu;->openMenu()V

    return-void
.end method
