.class final Lcom/datfooldive/ffcollection/UpdateChecker;
.super Ljava/lang/Object;
.source "UpdateChecker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/datfooldive/ffcollection/UpdateChecker$Callback;,
        Lcom/datfooldive/ffcollection/UpdateChecker$Info;
    }
.end annotation


# static fields
.field static final DEFAULT_DOWNLOAD_URL:Ljava/lang/String; = "https://github.com/PotatoRecomp/Fatal-Frame-Collection-Android/releases/latest"

.field static final UPDATE_URL:Ljava/lang/String; = "https://raw.githubusercontent.com/PotatoRecomp/Fatal-Frame-Collection-Android/refs/heads/main/update.json"

.field private static checkedThisProcess:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static checkOnce(Landroid/app/Activity;Lcom/datfooldive/ffcollection/UpdateChecker$Callback;)V
    .locals 5

    .line 58
    sget-boolean v0, Lcom/datfooldive/ffcollection/UpdateChecker;->checkedThisProcess:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 59
    sput-boolean v0, Lcom/datfooldive/ffcollection/UpdateChecker;->checkedThisProcess:Z

    .line 60
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 61
    invoke-static {v1}, Lcom/datfooldive/ffcollection/UpdateChecker;->isOnline(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 62
    :cond_1
    invoke-static {v1}, Lcom/datfooldive/ffcollection/UpdateChecker;->installedVersionCode(Landroid/content/Context;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-gtz v3, :cond_2

    :goto_0
    return-void

    .line 64
    :cond_2
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/datfooldive/ffcollection/UpdateChecker$$ExternalSyntheticLambda1;

    invoke-direct {v4, v1, v2, p0, p1}, Lcom/datfooldive/ffcollection/UpdateChecker$$ExternalSyntheticLambda1;-><init>(JLandroid/app/Activity;Lcom/datfooldive/ffcollection/UpdateChecker$Callback;)V

    const-string p0, "FF-UpdateCheck"

    invoke-direct {v3, v4, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 71
    invoke-virtual {v3, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 72
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static fetch()Lcom/datfooldive/ffcollection/UpdateChecker$Info;
    .locals 14

    .line 98
    const-string v0, "https://github.com/PotatoRecomp/Fatal-Frame-Collection-Android/releases/latest"

    const/4 v1, 0x0

    .line 100
    :try_start_0
    new-instance v2, Ljava/net/URL;

    const-string v3, "https://raw.githubusercontent.com/PotatoRecomp/Fatal-Frame-Collection-Android/refs/heads/main/update.json"

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/16 v3, 0x1388

    .line 101
    :try_start_1
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 102
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v3, 0x0

    .line 103
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 104
    const-string v4, "Cache-Control"

    const-string v5, "no-cache"

    invoke-virtual {v2, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/16 v5, 0xc8

    if-eq v4, v5, :cond_1

    if-eqz v2, :cond_0

    .line 124
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    return-object v1

    .line 106
    :cond_1
    :try_start_2
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 107
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const/16 v6, 0x1000

    .line 108
    :try_start_3
    new-array v6, v6, [B

    .line 110
    :goto_0
    invoke-virtual {v5, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    if-lez v7, :cond_2

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v8

    const/high16 v9, 0x10000

    if-ge v8, v9, :cond_2

    invoke-virtual {v4, v6, v3, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :cond_2
    if-eqz v5, :cond_3

    .line 111
    :try_start_4
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 112
    :cond_3
    new-instance v3, Lorg/json/JSONObject;

    new-instance v5, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v4, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v3, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 113
    const-string v4, "versionCode"

    const-wide/16 v5, -0x1

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    const-wide/16 v4, 0x0

    cmp-long v4, v8, v4

    if-gtz v4, :cond_5

    if-eqz v2, :cond_4

    .line 124
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_4
    return-object v1

    .line 115
    :cond_5
    :try_start_5
    const-string v4, "url"

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 116
    const-string v5, "https://"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_6

    move-object v11, v0

    goto :goto_1

    :cond_6
    move-object v11, v4

    .line 117
    :goto_1
    const-string v0, "notes"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 118
    const-string v4, ""

    if-eqz v0, :cond_7

    :try_start_6
    const-string v5, "en"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v12, v5

    goto :goto_2

    :cond_7
    move-object v12, v4

    :goto_2
    if-eqz v0, :cond_8

    .line 119
    const-string v5, "id"

    invoke-virtual {v0, v5, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v13, v0

    goto :goto_3

    :cond_8
    move-object v13, v4

    .line 120
    :goto_3
    new-instance v7, Lcom/datfooldive/ffcollection/UpdateChecker$Info;

    const-string v0, "versionName"

    invoke-virtual {v3, v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct/range {v7 .. v13}, Lcom/datfooldive/ffcollection/UpdateChecker$Info;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    if-eqz v2, :cond_9

    .line 124
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_9
    return-object v7

    :catchall_0
    move-exception v0

    move-object v3, v0

    if-eqz v5, :cond_a

    .line 107
    :try_start_7
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    :try_start_8
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    :goto_4
    throw v3
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :catchall_2
    move-exception v0

    move-object v1, v2

    goto :goto_5

    :catchall_3
    move-exception v0

    :goto_5
    if-eqz v1, :cond_b

    .line 124
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 125
    :cond_b
    throw v0

    :catch_0
    move-object v2, v1

    :catch_1
    if-eqz v2, :cond_c

    .line 124
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_c
    return-object v1
.end method

.method private static installedVersionCode(Landroid/content/Context;)J
    .locals 2

    .line 90
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 91
    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method private static isOnline(Landroid/content/Context;)Z
    .locals 2

    const/4 v0, 0x0

    .line 77
    :try_start_0
    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    if-nez p0, :cond_0

    return v0

    .line 79
    :cond_0
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v1

    if-nez v1, :cond_1

    return v0

    .line 81
    :cond_1
    invoke-virtual {p0, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object p0

    if-eqz p0, :cond_2

    const/16 v1, 0xc

    .line 82
    invoke-virtual {p0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_2

    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_2
    return v0
.end method

.method static synthetic lambda$checkOnce$0(Landroid/app/Activity;Lcom/datfooldive/ffcollection/UpdateChecker$Callback;Lcom/datfooldive/ffcollection/UpdateChecker$Info;)V
    .locals 1

    .line 68
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-interface {p1, p2}, Lcom/datfooldive/ffcollection/UpdateChecker$Callback;->onUpdateAvailable(Lcom/datfooldive/ffcollection/UpdateChecker$Info;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$checkOnce$1(JLandroid/app/Activity;Lcom/datfooldive/ffcollection/UpdateChecker$Callback;)V
    .locals 3

    .line 65
    invoke-static {}, Lcom/datfooldive/ffcollection/UpdateChecker;->fetch()Lcom/datfooldive/ffcollection/UpdateChecker$Info;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 66
    iget-wide v1, v0, Lcom/datfooldive/ffcollection/UpdateChecker$Info;->versionCode:J

    cmp-long p0, v1, p0

    if-gtz p0, :cond_0

    goto :goto_0

    .line 67
    :cond_0
    new-instance p0, Lcom/datfooldive/ffcollection/UpdateChecker$$ExternalSyntheticLambda0;

    invoke-direct {p0, p2, p3, v0}, Lcom/datfooldive/ffcollection/UpdateChecker$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Lcom/datfooldive/ffcollection/UpdateChecker$Callback;Lcom/datfooldive/ffcollection/UpdateChecker$Info;)V

    invoke-virtual {p2, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method
