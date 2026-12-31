.class public Lcom/noobjsk/capture/CapSelfTestActivity;
.super Landroid/app/Activity;
.source "CapSelfTestActivity.java"


# instance fields
.field private T0A_PROBED:Z

.field private cfgHttp:Landroid/widget/EditText;

.field private cfgWs:Landroid/widget/EditText;

.field private fallback:Ljava/lang/String;

.field private fallbackAsked:Z

.field private httpBase:Ljava/lang/String;

.field private lastBridgeCall:Ljava/lang/String;

.field private pageErr:Ljava/lang/String;

.field private polls:I

.field private results:Landroid/widget/LinearLayout;

.field private resultsScroll:Landroid/widget/ScrollView;

.field private final rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private sendLog:Ljava/lang/String;

.field private sink:Lcom/noobjsk/capture/CapSelfTest$Sink;

.field private summary:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;

.field private web:Landroid/webkit/WebView;

.field private wsBase:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 42
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->ui:Landroid/os/Handler;

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->rows:Ljava/util/List;

    .line 68
    const-string v0, ""

    iput-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->lastBridgeCall:Ljava/lang/String;

    .line 75
    const-string v0, "https://httpbin.org"

    iput-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->httpBase:Ljava/lang/String;

    .line 76
    const-string v0, "wss://echo.websocket.events"

    iput-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->wsBase:Ljava/lang/String;

    .line 569
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->T0A_PROBED:Z

    return-void
.end method

.method static synthetic access$000(Lcom/noobjsk/capture/CapSelfTestActivity;)Landroid/widget/EditText;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->cfgHttp:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$100(Landroid/widget/EditText;)Ljava/lang/String;
    .locals 0

    .line 42
    invoke-static {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->text(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1002(Lcom/noobjsk/capture/CapSelfTestActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->fallback:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1102(Lcom/noobjsk/capture/CapSelfTestActivity;Z)Z
    .locals 0

    .line 42
    iput-boolean p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->T0A_PROBED:Z

    return p1
.end method

.method static synthetic access$1200(Lcom/noobjsk/capture/CapSelfTestActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->pullPageError()V

    return-void
.end method

.method static synthetic access$1300(Ljava/lang/String;)Z
    .locals 0

    .line 42
    invoke-static {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->looksLikeSendLog(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1402(Lcom/noobjsk/capture/CapSelfTestActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->sendLog:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1502(Lcom/noobjsk/capture/CapSelfTestActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->pageErr:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1600(Lcom/noobjsk/capture/CapSelfTestActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->pullScriptInfo()V

    return-void
.end method

.method static synthetic access$1700(Lcom/noobjsk/capture/CapSelfTestActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->evaluate()V

    return-void
.end method

.method static synthetic access$200(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 42
    invoke-static {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->trimSlash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/noobjsk/capture/CapSelfTestActivity;)Landroid/widget/EditText;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->cfgWs:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$400(Lcom/noobjsk/capture/CapSelfTestActivity;)Ljava/lang/String;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->httpBase:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$402(Lcom/noobjsk/capture/CapSelfTestActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->httpBase:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$502(Lcom/noobjsk/capture/CapSelfTestActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->wsBase:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$600(Lcom/noobjsk/capture/CapSelfTestActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->explain()V

    return-void
.end method

.method static synthetic access$700(Lcom/noobjsk/capture/CapSelfTestActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->start()V

    return-void
.end method

.method static synthetic access$800(Lcom/noobjsk/capture/CapSelfTestActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->copyReport()V

    return-void
.end method

.method static synthetic access$900(Lcom/noobjsk/capture/CapSelfTestActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->poll()V

    return-void
.end method

.method private addSslCase()V
    .locals 8

    .line 582
    const-string v0, "FAIL"

    const-string v1, "T12_ssl"

    :try_start_0
    invoke-static {}, Lcom/noobjsk/capture/CapHook;->sslProbe()[Ljava/lang/Object;

    move-result-object v2

    .line 583
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aget-object v6, v2, v4

    invoke-virtual {v5, v6}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 584
    :goto_0
    if-nez v2, :cond_1

    const-string v2, "probe unavailable"

    goto :goto_1

    .line 585
    :cond_1
    aget-object v2, v2, v3

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 586
    :goto_1
    iget-object v6, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->rows:Ljava/util/List;

    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/String;

    aput-object v1, v7, v4

    if-eqz v5, :cond_2

    const-string v4, "PASS"

    goto :goto_2

    :cond_2
    move-object v4, v0

    :goto_2
    aput-object v4, v7, v3

    const/4 v3, 0x2

    aput-object v2, v7, v3

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 590
    goto :goto_3

    .line 587
    :catchall_0
    move-exception v2

    .line 588
    iget-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->rows:Ljava/util/List;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "probe threw: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 589
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v0, v2}, [Ljava/lang/String;

    move-result-object v0

    .line 588
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 591
    :goto_3
    return-void
.end method

.method private assetHash()Ljava/lang/String;
    .locals 5

    .line 611
    :try_start_0
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "njcap.js"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 612
    const-string v1, "SHA-256"

    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v1

    .line 613
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 615
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, 0x0

    if-lez v3, :cond_0

    invoke-virtual {v1, v2, v4, v3}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_0

    .line 616
    :cond_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 617
    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    .line 618
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 619
    nop

    :goto_1
    const/4 v2, 0x4

    if-ge v4, v2, :cond_1

    .line 620
    aget-byte v3, v0, v4

    shr-int/lit8 v2, v3, 0x4

    and-int/lit8 v2, v2, 0xf

    const/16 v3, 0x10

    invoke-static {v2, v3}, Ljava/lang/Character;->forDigit(II)C

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 621
    aget-byte v2, v0, v4

    and-int/lit8 v2, v2, 0xf

    invoke-static {v2, v3}, Ljava/lang/Character;->forDigit(II)C

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 619
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 623
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 624
    :catchall_0
    move-exception v0

    .line 625
    const-string v0, "?"

    return-object v0
.end method

.method private assetLen()I
    .locals 4

    .line 596
    :try_start_0
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "njcap.js"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 597
    nop

    .line 598
    const/16 v1, 0x2000

    new-array v1, v1, [B

    const/4 v2, 0x0

    .line 600
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    add-int/2addr v2, v3

    goto :goto_0

    .line 601
    :cond_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 602
    return v2

    .line 603
    :catchall_0
    move-exception v0

    .line 604
    const/4 v0, -0x1

    return v0
.end method

.method private copyReport()V
    .locals 6

    .line 824
    const-string v0, " B sha256:"

    const-string v1, "\n"

    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 825
    const-string v3, "Noob_JSK capture selftest"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\nandroid "

    .line 826
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " (api "

    .line 827
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x29

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 828
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {p0}, Lcom/noobjsk/capture/CapPerms;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\nlast bridge call: "

    .line 829
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->lastBridgeCall:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\nscript installed: "

    .line 830
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-boolean v4, Lcom/noobjsk/capture/CapBridge;->installed:Z

    if-eqz v4, :cond_0

    const-string v4, "yes"

    goto :goto_0

    :cond_0
    const-string v4, "no"

    :goto_0
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\nscript error: "

    .line 831
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 832
    sget-object v4, Lcom/noobjsk/capture/CapBridge;->lastError:Ljava/lang/String;

    if-eqz v4, :cond_2

    sget-object v4, Lcom/noobjsk/capture/CapBridge;->lastError:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 833
    :cond_1
    sget-object v4, Lcom/noobjsk/capture/CapBridge;->lastError:Ljava/lang/String;

    goto :goto_2

    :cond_2
    :goto_1
    const-string v4, "(none)"

    .line 831
    :goto_2
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\nscript injected: "

    .line 834
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v4, Lcom/noobjsk/capture/CapBridge;->scriptLen:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 835
    sget-object v4, Lcom/noobjsk/capture/CapBridge;->scriptHash:Ljava/lang/String;

    if-nez v4, :cond_3

    const-string v4, "?"

    goto :goto_3

    :cond_3
    sget-object v4, Lcom/noobjsk/capture/CapBridge;->scriptHash:Ljava/lang/String;

    :goto_3
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\nscript asset: "

    .line 836
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->assetLen()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 837
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->assetHash()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\nscript version: "

    .line 838
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lcom/noobjsk/capture/CapBridge;->scriptVer:Ljava/lang/String;

    if-nez v3, :cond_4

    .line 839
    const-string v3, "(not reported)"

    goto :goto_4

    :cond_4
    sget-object v3, Lcom/noobjsk/capture/CapBridge;->scriptVer:Ljava/lang/String;

    .line 838
    :goto_4
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "  contract: v"

    .line 840
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "12"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 841
    sget-object v3, Lcom/noobjsk/capture/CapBridge;->scriptInst:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, ""

    if-eqz v3, :cond_6

    :try_start_1
    sget-object v3, Lcom/noobjsk/capture/CapBridge;->scriptInst:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_5

    goto :goto_5

    .line 842
    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\nwrappers: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v5, Lcom/noobjsk/capture/CapBridge;->scriptInst:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_6

    :cond_6
    :goto_5
    move-object v3, v4

    .line 841
    :goto_6
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 844
    iget-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->pageErr:Ljava/lang/String;

    if-eqz v3, :cond_7

    .line 843
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_7

    iget-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->pageErr:Ljava/lang/String;

    .line 844
    invoke-static {v3}, Lcom/noobjsk/capture/CapSelfTestActivity;->looksLikeSendLog(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 845
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\nraw js error: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->pageErr:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_7

    :cond_7
    move-object v3, v4

    .line 843
    :goto_7
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 846
    iget-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->sendLog:Ljava/lang/String;

    if-eqz v3, :cond_8

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_8

    .line 847
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\nsend log: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->sendLog:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_8

    :cond_8
    nop

    .line 846
    :goto_8
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 848
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 849
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->rows:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/noobjsk/capture/CapSelfTest;->asText(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 850
    const-string v1, "clipboard"

    .line 851
    invoke-virtual {p0, v1}, Lcom/noobjsk/capture/CapSelfTestActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    .line 852
    const-string v2, "noobjsk-selftest"

    invoke-static {v2, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 853
    const-string v0, "self-test report copied"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 856
    goto :goto_9

    .line 854
    :catchall_0
    move-exception v0

    .line 855
    const-string v0, "clipboard unavailable"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 857
    :goto_9
    return-void
.end method

.method private evaluate()V
    .locals 12

    .line 474
    :try_start_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->sink:Lcom/noobjsk/capture/CapSelfTest$Sink;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/noobjsk/capture/CapSelfTest$Sink;->result()Ljava/lang/String;

    move-result-object v0

    .line 475
    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->fallback:Ljava/lang/String;

    .line 476
    :cond_2
    const/4 v2, 0x1

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_4

    .line 482
    :cond_3
    iget v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->polls:I

    const/16 v4, 0x28

    if-ge v3, v4, :cond_4

    .line 483
    add-int/2addr v3, v2

    iput v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->polls:I

    .line 484
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/noobjsk/capture/CapSelfTestActivity$9;

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapSelfTestActivity$9;-><init>(Lcom/noobjsk/capture/CapSelfTestActivity;)V

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 490
    return-void

    .line 494
    :cond_4
    iget-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->rows:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 495
    iget-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->sink:Lcom/noobjsk/capture/CapSelfTest$Sink;

    if-nez v3, :cond_5

    :goto_1
    goto :goto_2

    :cond_5
    invoke-virtual {v3}, Lcom/noobjsk/capture/CapSelfTest$Sink;->err()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 496
    :goto_2
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_7

    :cond_6
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->pageErr:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 498
    :cond_7
    const/4 v3, 0x2

    const-string v4, "FAIL"

    const/4 v5, 0x3

    const/4 v6, 0x0

    if-eqz v0, :cond_d

    :try_start_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_8

    goto/16 :goto_6

    .line 535
    :cond_8
    iget-object v7, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->rows:Ljava/util/List;

    invoke-static {v0}, Lcom/noobjsk/capture/CapSelfTest;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v7, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 548
    if-eqz v1, :cond_9

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_9

    invoke-static {v1}, Lcom/noobjsk/capture/CapSelfTestActivity;->looksLikeSendLog(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 549
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->rows:Ljava/util/List;

    new-array v5, v5, [Ljava/lang/String;

    const-string v7, "T0_err"

    aput-object v7, v5, v6

    aput-object v4, v5, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "raw JS: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v5, v3

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 557
    :cond_9
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->addSslCase()V

    .line 558
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->sink:Lcom/noobjsk/capture/CapSelfTest$Sink;

    if-nez v1, :cond_a

    const-string v1, "?"

    goto :goto_3

    :cond_a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->sink:Lcom/noobjsk/capture/CapSelfTest$Sink;

    invoke-virtual {v2}, Lcom/noobjsk/capture/CapSelfTest$Sink;->reports()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " report(s) via bridge"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_3
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", fallback "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 559
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->fallback:Ljava/lang/String;

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_b

    goto :goto_4

    .line 560
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->fallback:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "B"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    :cond_c
    :goto_4
    const-string v1, "empty"

    :goto_5
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->lastBridgeCall:Ljava/lang/String;

    goto/16 :goto_13

    .line 502
    :cond_d
    :goto_6
    sget-boolean v0, Lcom/noobjsk/capture/CapBridge;->installed:Z

    .line 503
    sget-object v7, Lcom/noobjsk/capture/CapBridge;->lastError:Ljava/lang/String;

    .line 504
    if-eqz v7, :cond_f

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_e

    goto :goto_7

    :cond_e
    move-object v1, v7

    .line 511
    :cond_f
    :goto_7
    if-nez v0, :cond_11

    iget-boolean v7, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->T0A_PROBED:Z

    if-eqz v7, :cond_10

    goto :goto_8

    :cond_10
    const/4 v7, 0x0

    goto :goto_9

    :cond_11
    :goto_8
    const/4 v7, 0x1

    .line 512
    :goto_9
    iget-object v8, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->rows:Ljava/util/List;

    new-array v9, v5, [Ljava/lang/String;

    const-string v10, "T0_boot"

    aput-object v10, v9, v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v10, "PASS"

    if-eqz v7, :cond_12

    move-object v11, v10

    goto :goto_a

    :cond_12
    move-object v11, v4

    :goto_a
    :try_start_2
    aput-object v11, v9, v2

    .line 513
    if-eqz v7, :cond_13

    .line 514
    const-string v7, "page script executed; it reported through neither channel"

    goto :goto_b

    .line 515
    :cond_13
    const-string v7, "the page\'s own script did not execute - JS may be disabled"

    :goto_b
    aput-object v7, v9, v3

    .line 512
    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 516
    iget-object v7, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->rows:Ljava/util/List;

    new-array v8, v5, [Ljava/lang/String;

    const-string v9, "T0a_bridge"

    aput-object v9, v8, v6

    .line 517
    if-eqz v0, :cond_14

    if-nez v1, :cond_14

    goto :goto_c

    :cond_14
    move-object v10, v4

    :goto_c
    aput-object v10, v8, v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 518
    const-string v9, "script threw: "

    if-eqz v0, :cond_15

    if-nez v1, :cond_15

    .line 519
    :try_start_3
    const-string v0, "bridge object reachable (the page simply never reported)"

    goto :goto_d

    .line 520
    :cond_15
    if-eqz v1, :cond_16

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    .line 521
    :cond_16
    const-string v0, "bridge object not reachable - addJavascriptInterface did not run on this WebView"

    :goto_d
    aput-object v0, v8, v3

    .line 516
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 522
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->rows:Ljava/util/List;

    new-array v5, v5, [Ljava/lang/String;

    const-string v7, "T0_script"

    aput-object v7, v5, v6

    aput-object v4, v5, v2

    .line 523
    if-eqz v1, :cond_17

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_10

    .line 527
    :cond_17
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "no report on either channel: the bridge is installed but neither NoobCapTest.report() nor window.__njcapLastReport carried a result"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->sendLog:Ljava/lang/String;

    if-eqz v2, :cond_19

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_18

    goto :goto_e

    .line 529
    :cond_18
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " | send log: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->sendLog:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_f

    .line 528
    :cond_19
    :goto_e
    const-string v2, " | send log: EMPTY - the page never reached send()"

    .line 529
    :goto_f
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_10
    aput-object v1, v5, v3

    .line 522
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 530
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "no bridge call received"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 531
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->sendLog:Ljava/lang/String;

    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1a

    goto :goto_11

    .line 533
    :cond_1a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " (page did call send: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->sendLog:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_12

    .line 532
    :cond_1b
    :goto_11
    const-string v1, " (page never called send())"

    .line 533
    :goto_12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->lastBridgeCall:Ljava/lang/String;

    .line 534
    nop

    .line 562
    :goto_13
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->render()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 565
    goto :goto_14

    .line 563
    :catchall_0
    move-exception v0

    .line 564
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->summary:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "poll failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 566
    :goto_14
    return-void
.end method

.method private explain()V
    .locals 4

    .line 232
    :try_start_0
    new-instance v0, Lcom/noobjsk/capture/CapPrefs;

    invoke-direct {v0, p0}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    .line 233
    invoke-virtual {v0}, Lcom/noobjsk/capture/CapPrefs;->testHttp()Ljava/lang/String;

    move-result-object v1

    .line 234
    invoke-virtual {v0}, Lcom/noobjsk/capture/CapPrefs;->testWs()Ljava/lang/String;

    move-result-object v0

    .line 235
    const/16 v2, 0x8

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v2, :cond_0

    invoke-static {v1}, Lcom/noobjsk/capture/CapSelfTestActivity;->trimSlash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->httpBase:Ljava/lang/String;

    .line 236
    :cond_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v2, :cond_1

    iput-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->wsBase:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 238
    :cond_1
    goto :goto_0

    .line 237
    :catchall_0
    move-exception v0

    .line 239
    :goto_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->results:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 240
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->results:Landroid/widget/LinearLayout;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "This runs the whole capture chain against a page the app builds\nitself - page JS -> bridge -> store -> hook - and reports\npass or fail for each case.\n\nProbes go to REAL endpoints, so a failure is attributable:\n  \"request never left the device\" = the endpoint is blocked\n  \"no row stored\"                 = the hook did not record it\n  \"row stored but body state=0\"    = the body did not reach the\n                                     row; the body log names it\n\nhttp: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->httpBase:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\nws:   "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->wsBase:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\nThe websocket probe tries your endpoint FIRST, then these\npublic echoes in order, and reports which one answered:\n  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 256
    invoke-static {}, Lcom/noobjsk/capture/CapSelfTestActivity;->wsListText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\nIf httpbin.org is unreachable from your network, put any\nhttps endpoint that echoes JSON in the field above - the\npaths /get and /post are appended automatically."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 240
    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 260
    return-void
.end method

.method private static looksLikeSendLog(Ljava/lang/String;)Z
    .locals 2

    .line 695
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 696
    :cond_0
    const-string v1, "pull-ok"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_1

    const-string v1, "bridge-ok"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_1

    .line 697
    const-string v1, "bridge-threw"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_1

    const-string v1, "no-sink"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_1

    .line 698
    const-string v1, "skipped-empty"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    .line 696
    :cond_2
    return v0
.end method

.method private poll()V
    .locals 3

    .line 440
    :try_start_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->web:Landroid/webkit/WebView;

    const-string v1, "(function(){try{return window.__njcapLastReport||(document.getElementById(\'njrep\')&&document.getElementById(\'njrep\').textContent)||\'\';}catch(e){return \'\';}})()"

    new-instance v2, Lcom/noobjsk/capture/CapSelfTestActivity$8;

    invoke-direct {v2, p0}, Lcom/noobjsk/capture/CapSelfTestActivity$8;-><init>(Lcom/noobjsk/capture/CapSelfTestActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 462
    goto :goto_0

    .line 459
    :catchall_0
    move-exception v0

    .line 461
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->evaluate()V

    .line 463
    :goto_0
    return-void
.end method

.method private pullPageError()V
    .locals 3

    .line 638
    :try_start_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->web:Landroid/webkit/WebView;

    const-string v1, "(function(){try{return String(window.__njcapLastErr||\'\')+\'\\u0001\'+String(window.__njcapSendLog||\'\');}catch(e){return \'\';}})()"

    new-instance v2, Lcom/noobjsk/capture/CapSelfTestActivity$10;

    invoke-direct {v2, p0}, Lcom/noobjsk/capture/CapSelfTestActivity$10;-><init>(Lcom/noobjsk/capture/CapSelfTestActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 683
    goto :goto_0

    .line 681
    :catchall_0
    move-exception v0

    .line 682
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->pullScriptInfo()V

    .line 684
    :goto_0
    return-void
.end method

.method private pullScriptInfo()V
    .locals 3

    .line 710
    :try_start_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->web:Landroid/webkit/WebView;

    const-string v1, "(function(){try{var i=window.__njcapInst||null;return JSON.stringify({v:String(window.__njcapVer||\'\'),i:i?(\'xhr=\'+i.xhr+\' fetch=\'+i.fetch+\' form=\'+i.form+\' beacon=\'+i.beacon+\' ws=\'+i.ws):\'\'});}catch(e){return \'\';}})()"

    new-instance v2, Lcom/noobjsk/capture/CapSelfTestActivity$11;

    invoke-direct {v2, p0}, Lcom/noobjsk/capture/CapSelfTestActivity$11;-><init>(Lcom/noobjsk/capture/CapSelfTestActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 735
    goto :goto_0

    .line 733
    :catchall_0
    move-exception v0

    .line 734
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->evaluate()V

    .line 736
    :goto_0
    return-void
.end method

.method private render()V
    .locals 11

    .line 739
    const-string v0, " B  sha256:"

    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->results:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 740
    nop

    .line 741
    nop

    .line 742
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->rows:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, "PASS"

    const/4 v7, 0x1

    if-eqz v5, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    .line 743
    aget-object v5, v5, v7

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 744
    :cond_0
    add-int/lit8 v4, v4, 0x1

    .line 745
    :goto_1
    goto :goto_0

    .line 746
    :cond_1
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->summary:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " pass / "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " fail"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 747
    if-nez v4, :cond_2

    const-string v4, "   - capture chain OK"

    goto :goto_2

    :cond_2
    const-string v4, "   - see the failing cases"

    :goto_2
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 746
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 749
    const/4 v1, 0x0

    :goto_3
    iget-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->rows:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/16 v4, 0x9

    if-ge v1, v3, :cond_8

    .line 750
    iget-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->rows:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 751
    aget-object v5, v3, v7

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 752
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 753
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 754
    const/4 v9, 0x5

    invoke-static {p0, v9}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {p0, v9}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v8, v2, v10, v2, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 756
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v5, :cond_3

    const-string v10, "[PASS] "

    goto :goto_4

    :cond_3
    const-string v10, "[FAIL] "

    :goto_4
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    aget-object v10, v3, v2

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 757
    if-eqz v5, :cond_4

    sget v5, Lcom/noobjsk/capture/Ui;->GREEN:I

    goto :goto_5

    :cond_4
    sget v5, Lcom/noobjsk/capture/Ui;->RED:I

    .line 756
    :goto_5
    const/16 v10, 0xb

    invoke-static {p0, v9, v10, v5, v7}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 758
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 760
    const/4 v5, 0x0

    :goto_6
    sget-object v9, Lcom/noobjsk/capture/CapSelfTest;->CASE_IDS:[Ljava/lang/String;

    array-length v9, v9

    if-ge v5, v9, :cond_6

    .line 761
    sget-object v9, Lcom/noobjsk/capture/CapSelfTest;->CASE_IDS:[Ljava/lang/String;

    aget-object v9, v9, v5

    aget-object v10, v3, v2

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 762
    sget-object v9, Lcom/noobjsk/capture/CapSelfTest;->CASE_TITLES:[Ljava/lang/String;

    aget-object v5, v9, v5

    sget v9, Lcom/noobjsk/capture/Ui;->TEXT:I

    invoke-static {p0, v5, v4, v9, v2}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 763
    goto :goto_7

    .line 760
    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 766
    :cond_6
    :goto_7
    const/4 v5, 0x2

    aget-object v9, v3, v5

    if-eqz v9, :cond_7

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_7

    .line 767
    aget-object v3, v3, v5

    sget v5, Lcom/noobjsk/capture/Ui;->AMBER:I

    invoke-static {p0, v3, v4, v5, v2}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 768
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 769
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 771
    :cond_7
    iget-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->results:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 749
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3

    .line 776
    :cond_8
    :try_start_0
    invoke-static {p0}, Lcom/noobjsk/capture/CapStore;->get(Landroid/content/Context;)Lcom/noobjsk/capture/CapStore;

    move-result-object v1

    .line 777
    iget-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->results:Landroid/widget/LinearLayout;

    const-string v5, "STORE AFTER TEST"

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->section(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 778
    iget-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->results:Landroid/widget/LinearLayout;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "entries in db: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 779
    invoke-virtual {v1}, Lcom/noobjsk/capture/CapStore;->countAll()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "   db size: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 780
    invoke-virtual {v1}, Lcom/noobjsk/capture/CapStore;->dbSize()J

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/noobjsk/capture/Ui;->bytes(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "\nprobe rows live under "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 781
    invoke-static {}, Lcom/noobjsk/capture/CapSelfTest;->probeHost()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " - filter to that host to see them, then clear."

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget v5, Lcom/noobjsk/capture/Ui;->DIM:I

    .line 778
    invoke-static {p0, v1, v4, v5, v2}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 784
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->results:Landroid/widget/LinearLayout;

    invoke-static {}, Lcom/noobjsk/capture/CapDrops;->summary()Ljava/lang/String;

    move-result-object v3

    sget v5, Lcom/noobjsk/capture/Ui;->AMBER:I

    invoke-static {p0, v3, v4, v5, v2}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 787
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->results:Landroid/widget/LinearLayout;

    const-string v3, "BRIDGE"

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->section(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 788
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 789
    const-string v3, "script installed: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-boolean v5, Lcom/noobjsk/capture/CapBridge;->installed:Z

    if-eqz v5, :cond_9

    const-string v5, "yes"

    goto :goto_8

    :cond_9
    const-string v5, "no"

    :goto_8
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v5, 0xa

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 790
    const-string v3, "script error:     "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 791
    sget-object v6, Lcom/noobjsk/capture/CapBridge;->lastError:Ljava/lang/String;

    if-eqz v6, :cond_b

    sget-object v6, Lcom/noobjsk/capture/CapBridge;->lastError:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_a

    goto :goto_9

    .line 792
    :cond_a
    sget-object v6, Lcom/noobjsk/capture/CapBridge;->lastError:Ljava/lang/String;

    goto :goto_a

    :cond_b
    :goto_9
    const-string v6, "(none)"

    .line 791
    :goto_a
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 792
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 796
    const-string v3, "script injected:  "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v6, Lcom/noobjsk/capture/CapBridge;->scriptLen:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 797
    sget-object v6, Lcom/noobjsk/capture/CapBridge;->scriptHash:Ljava/lang/String;

    if-nez v6, :cond_c

    const-string v6, "?"

    goto :goto_b

    :cond_c
    sget-object v6, Lcom/noobjsk/capture/CapBridge;->scriptHash:Ljava/lang/String;

    :goto_b
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 798
    const-string v3, "script asset:     "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-direct {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->assetLen()I

    move-result v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 799
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->assetHash()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 800
    const-string v0, "script version:   "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lcom/noobjsk/capture/CapBridge;->scriptVer:Ljava/lang/String;

    if-nez v3, :cond_d

    .line 801
    const-string v3, "(not reported)"

    goto :goto_c

    :cond_d
    sget-object v3, Lcom/noobjsk/capture/CapBridge;->scriptVer:Ljava/lang/String;

    .line 800
    :goto_c
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "   contract: v"

    .line 802
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "12"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 803
    sget-object v0, Lcom/noobjsk/capture/CapBridge;->scriptInst:Ljava/lang/String;

    if-eqz v0, :cond_e

    sget-object v0, Lcom/noobjsk/capture/CapBridge;->scriptInst:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_e

    .line 804
    const-string v0, "wrappers:         "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lcom/noobjsk/capture/CapBridge;->scriptInst:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 806
    :cond_e
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->pageErr:Ljava/lang/String;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_f

    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->pageErr:Ljava/lang/String;

    invoke-static {v0}, Lcom/noobjsk/capture/CapSelfTestActivity;->looksLikeSendLog(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    .line 807
    const-string v0, "raw js error:     "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->pageErr:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 809
    :cond_f
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->sendLog:Ljava/lang/String;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_10

    .line 810
    const-string v0, "send log:         "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->sendLog:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 812
    :cond_10
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->lastBridgeCall:Ljava/lang/String;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_11

    .line 813
    const-string v0, "last call:        "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->lastBridgeCall:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 815
    :cond_11
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-static {p0, v0, v4, v1, v2}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 816
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 817
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->results:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 819
    goto :goto_d

    .line 818
    :catchall_0
    move-exception v0

    .line 820
    :goto_d
    return-void
.end method

.method private start()V
    .locals 8

    .line 289
    :try_start_0
    new-instance v0, Lcom/noobjsk/capture/CapPrefs;

    invoke-direct {v0, p0}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    .line 290
    invoke-virtual {v0}, Lcom/noobjsk/capture/CapPrefs;->enabled()Z

    move-result v1

    if-nez v1, :cond_0

    .line 291
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/noobjsk/capture/CapPrefs;->setEnabled(Z)V

    .line 292
    invoke-static {p0}, Lcom/noobjsk/capture/CapInit;->notifyChanged(Landroid/content/Context;)V

    .line 294
    :cond_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 295
    const/4 v0, 0x0

    iput v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->polls:I

    .line 296
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->fallback:Ljava/lang/String;

    .line 297
    iput-boolean v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->fallbackAsked:Z

    .line 298
    iput-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->pageErr:Ljava/lang/String;

    .line 299
    const-string v1, ""

    iput-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->lastBridgeCall:Ljava/lang/String;

    .line 300
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->results:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 301
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->results:Landroid/widget/LinearLayout;

    const-string v2, "running..."

    sget v3, Lcom/noobjsk/capture/Ui;->AMBER:I

    const/16 v4, 0xb

    invoke-static {p0, v2, v4, v3, v0}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 302
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->summary:Landroid/widget/TextView;

    const-string v1, "running: injecting bridge + firing probes"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 304
    new-instance v0, Lcom/noobjsk/capture/CapSelfTest$Sink;

    invoke-direct {v0, p0}, Lcom/noobjsk/capture/CapSelfTest$Sink;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->sink:Lcom/noobjsk/capture/CapSelfTest$Sink;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 307
    :try_start_1
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->web:Landroid/webkit/WebView;

    const-string v2, "NoobCapTest"

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 309
    goto :goto_0

    .line 308
    :catchall_0
    move-exception v0

    .line 313
    :goto_0
    :try_start_2
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->web:Landroid/webkit/WebView;

    invoke-static {v0}, Lcom/noobjsk/capture/CapHook;->prepare(Landroid/webkit/WebView;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 315
    goto :goto_1

    .line 314
    :catchall_1
    move-exception v0

    .line 322
    :goto_1
    :try_start_3
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->web:Landroid/webkit/WebView;

    invoke-static {v0}, Lcom/noobjsk/capture/CapHook;->injectForTest(Landroid/webkit/WebView;)Z

    move-result v0

    .line 323
    if-nez v0, :cond_1

    .line 324
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->summary:Landroid/widget/TextView;

    const-string v1, "could not inject: CAPTURE_BODIES is off"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 327
    :cond_1
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/noobjsk/capture/CapSelfTestActivity$6;

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapSelfTestActivity$6;-><init>(Lcom/noobjsk/capture/CapSelfTestActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 372
    iget-object v2, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->httpBase:Ljava/lang/String;

    invoke-static {v1}, Lcom/noobjsk/capture/CapSelfTestActivity;->trimSlash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->httpBase:Ljava/lang/String;

    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->wsBase:Ljava/lang/String;

    .line 373
    invoke-static {v0, v1}, Lcom/noobjsk/capture/CapSelfTest;->html(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "text/html"

    const-string v6, "utf-8"

    const/4 v7, 0x0

    .line 372
    invoke-virtual/range {v2 .. v7}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 380
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/noobjsk/capture/CapSelfTestActivity$7;

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapSelfTestActivity$7;-><init>(Lcom/noobjsk/capture/CapSelfTestActivity;)V

    const-wide/16 v2, 0x2328

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 388
    goto :goto_2

    .line 386
    :catchall_2
    move-exception v0

    .line 387
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->summary:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "could not run: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 389
    :goto_2
    return-void
.end method

.method private static text(Landroid/widget/EditText;)Ljava/lang/String;
    .locals 2

    .line 281
    const-string v0, ""

    if-eqz p0, :cond_1

    :try_start_0
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 282
    :catchall_0
    move-exception p0

    .line 283
    return-object v0

    .line 281
    :cond_1
    :goto_0
    return-object v0
.end method

.method private static trimSlash(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 273
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 274
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 275
    :goto_0
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 276
    :cond_1
    return-object p0
.end method

.method private static wsListText()Ljava/lang/String;
    .locals 3

    .line 264
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 265
    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/noobjsk/capture/CapSelfTest;->DEF_WS_LIST:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 266
    if-lez v1, :cond_0

    const-string v2, "\n  "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 267
    :cond_0
    sget-object v2, Lcom/noobjsk/capture/CapSelfTest;->DEF_WS_LIST:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 265
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 269
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 13

    .line 82
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 84
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 85
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 86
    sget v1, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 88
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 89
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 90
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 91
    sget v3, Lcom/noobjsk/capture/Ui;->PANEL:I

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 92
    const/16 v3, 0x8

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v1, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 94
    const-string v4, "< back"

    invoke-static {p0, v4}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    .line 95
    new-instance v5, Lcom/noobjsk/capture/CapSelfTestActivity$1;

    invoke-direct {v5, p0}, Lcom/noobjsk/capture/CapSelfTestActivity$1;-><init>(Lcom/noobjsk/capture/CapSelfTestActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 103
    sget v4, Lcom/noobjsk/capture/Ui;->GREEN:I

    const-string v5, "root@noobjsk:~$ capture --selftest"

    const/16 v6, 0xc

    invoke-static {p0, v5, v6, v4, v0}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 104
    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v4, v5, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 105
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 109
    sget v1, Lcom/noobjsk/capture/Ui;->DIM:I

    const-string v4, "ready"

    const/16 v5, 0xa

    invoke-static {p0, v4, v5, v1, v2}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->summary:Landroid/widget/TextView;

    .line 110
    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    const/4 v7, 0x6

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v10

    const/4 v11, 0x4

    invoke-static {p0, v11}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-virtual {v1, v4, v9, v10, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 111
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->summary:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 115
    :try_start_0
    new-instance v1, Lcom/noobjsk/capture/CapPrefs;

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    .line 116
    invoke-virtual {v1}, Lcom/noobjsk/capture/CapPrefs;->testHttp()Ljava/lang/String;

    move-result-object v4

    .line 117
    invoke-virtual {v1}, Lcom/noobjsk/capture/CapPrefs;->testWs()Ljava/lang/String;

    move-result-object v1

    .line 118
    if-eqz v4, :cond_0

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v3, :cond_0

    invoke-static {v4}, Lcom/noobjsk/capture/CapSelfTestActivity;->trimSlash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->httpBase:Ljava/lang/String;

    .line 119
    :cond_0
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v3, :cond_1

    iput-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->wsBase:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 121
    :cond_1
    goto :goto_0

    .line 120
    :catchall_0
    move-exception v1

    .line 123
    :goto_0
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 124
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 125
    sget v3, Lcom/noobjsk/capture/Ui;->PANEL:I

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 126
    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v11}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v1, v3, v4, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 128
    const/16 v3, 0x9

    sget v4, Lcom/noobjsk/capture/Ui;->DIM:I

    const-string v9, "probe endpoints (editable)"

    invoke-static {p0, v9, v3, v4, v2}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 129
    iget-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->httpBase:Ljava/lang/String;

    const/16 v4, 0xb

    invoke-static {p0, v3, v4}, Lcom/noobjsk/capture/Ui;->field(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v3

    iput-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->cfgHttp:Landroid/widget/EditText;

    .line 130
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 131
    iget-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->wsBase:Ljava/lang/String;

    invoke-static {p0, v3, v4}, Lcom/noobjsk/capture/Ui;->field(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v3

    iput-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->cfgWs:Landroid/widget/EditText;

    .line 132
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    const-string v3, "[ save endpoints ]"

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 135
    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setTextSize(F)V

    .line 136
    new-instance v4, Lcom/noobjsk/capture/CapSelfTestActivity$2;

    invoke-direct {v4, p0}, Lcom/noobjsk/capture/CapSelfTestActivity$2;-><init>(Lcom/noobjsk/capture/CapSelfTestActivity;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 159
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 160
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 162
    const-string v1, "[ RUN SELF-TEST ]"

    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v1

    .line 163
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setTextSize(F)V

    .line 164
    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v1, v3, v4, v9, v10}, Landroid/widget/Button;->setPadding(IIII)V

    .line 165
    new-instance v3, Lcom/noobjsk/capture/CapSelfTestActivity$3;

    invoke-direct {v3, p0}, Lcom/noobjsk/capture/CapSelfTestActivity$3;-><init>(Lcom/noobjsk/capture/CapSelfTestActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 171
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 173
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->resultsScroll:Landroid/widget/ScrollView;

    .line 174
    sget v3, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 175
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->results:Landroid/widget/LinearLayout;

    .line 176
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 177
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->results:Landroid/widget/LinearLayout;

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v1, v3, v4, v7, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 178
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->resultsScroll:Landroid/widget/ScrollView;

    iget-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->results:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 179
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->resultsScroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    new-instance v1, Landroid/webkit/WebView;

    invoke-direct {v1, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->web:Landroid/webkit/WebView;

    .line 185
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->web:Landroid/webkit/WebView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setAlpha(F)V

    .line 188
    :try_start_1
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    .line 189
    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 190
    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 191
    const/4 v0, 0x2

    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setCacheMode(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 193
    goto :goto_1

    .line 192
    :catchall_1
    move-exception v0

    .line 194
    :goto_1
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 196
    const-string v0, "[ copy report ]"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 197
    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 198
    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v0, v2, v3, v4, v7}, Landroid/widget/Button;->setPadding(IIII)V

    .line 199
    new-instance v2, Lcom/noobjsk/capture/CapSelfTestActivity$4;

    invoke-direct {v2, p0}, Lcom/noobjsk/capture/CapSelfTestActivity$4;-><init>(Lcom/noobjsk/capture/CapSelfTestActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 205
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 210
    const-string v0, "[ grant all-files access ]"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 211
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 212
    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 213
    new-instance v1, Lcom/noobjsk/capture/CapSelfTestActivity$5;

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapSelfTestActivity$5;-><init>(Lcom/noobjsk/capture/CapSelfTestActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 223
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 225
    invoke-static {p0, p1}, Lcom/noobjsk/capture/Ui;->addCredit(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    .line 226
    invoke-static {p0, p1}, Lcom/noobjsk/capture/CapInsets;->setContent(Landroid/app/Activity;Landroid/view/View;)V

    .line 227
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSelfTestActivity;->explain()V

    .line 228
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 862
    :try_start_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 863
    const-string v1, "NoobCapTest"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    .line 864
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->web:Landroid/webkit/WebView;

    const-string v1, "about:blank"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 865
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 868
    :cond_0
    goto :goto_0

    .line 867
    :catchall_0
    move-exception v0

    .line 869
    :goto_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity;->ui:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 870
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 871
    return-void
.end method
