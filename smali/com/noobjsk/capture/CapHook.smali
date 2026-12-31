.class public final Lcom/noobjsk/capture/CapHook;
.super Ljava/lang/Object;
.source "CapHook.java"


# static fields
.field private static final BIN_B64_CAP:I = 0x40000

.field private static final BRIDGED:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/webkit/WebView;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field static final CAPTURE_BODIES:Z = true

.field private static final FALLBACK:Ljava/lang/String; = "(function(){if(window.__njcap4)return;window.__njcap4=1;var B=window.NoobCap;if(!B)return;function p(m,u,b){try{if(u)B.req(String(m||\'GET\'),String(u),b==null?\'\':String(b),\'text\');}catch(e){}}var X=window.XMLHttpRequest&&window.XMLHttpRequest.prototype;if(X&&X.send){var os=X.send,oo=X.open;X.open=function(m,u){try{this.__njm=m;this.__nju=u;}catch(e){}return oo.apply(this,arguments);};X.send=function(b){try{p(this.__njm,this.__nju,typeof b===\'string\'?b:\'\');}catch(e){}return os.apply(this,arguments);};X.send.__njcap=1;}if(window.fetch){var of=window.fetch;window.fetch=function(i,o){try{var u=(typeof i===\'string\')?i:(i&&i.url)||\'\';var m=(o&&o.method)||(i&&i.method)||\'GET\';p(m,u,(o&&typeof o.body===\'string\')?o.body:\'\');}catch(e){}return of.apply(this,arguments);};window.fetch.__njcap=1;}})();"

.field private static final FORWARD:[Ljava/lang/String;

.field private static final HOP_HEADERS:Ljava/lang/String; = "|host|content-length|connection|keep-alive|transfer-encoding|accept-encoding|upgrade|proxy-connection|te|trailer|"

.field private static final PERMISSIVE_HOSTS:Ljavax/net/ssl/HostnameVerifier;

.field private static final POOL:Ljava/util/concurrent/ExecutorService;

.field private static final REQ_BODY_CAP:I = 0x40000

.field private static final TIMEOUT_MS:I = 0x1194

.field private static volatile prefs:Lcom/noobjsk/capture/CapPrefs;

.field private static volatile script:Ljava/lang/String;

.field private static volatile store:Lcom/noobjsk/capture/CapStore;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 80
    new-instance v0, Lcom/noobjsk/capture/CapHook$1;

    invoke-direct {v0}, Lcom/noobjsk/capture/CapHook$1;-><init>()V

    const/4 v1, 0x4

    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/noobjsk/capture/CapHook;->POOL:Ljava/util/concurrent/ExecutorService;

    .line 90
    const-string v0, "User-Agent"

    const-string v1, "Accept"

    const-string v2, "Accept-Language"

    const-string v3, "Cookie"

    const-string v4, "Authorization"

    const-string v5, "Referer"

    const-string v6, "Origin"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/noobjsk/capture/CapHook;->FORWARD:[Ljava/lang/String;

    .line 95
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 96
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/noobjsk/capture/CapHook;->BRIDGED:Ljava/util/Map;

    .line 277
    new-instance v0, Lcom/noobjsk/capture/CapHook$3;

    invoke-direct {v0}, Lcom/noobjsk/capture/CapHook$3;-><init>()V

    sput-object v0, Lcom/noobjsk/capture/CapHook;->PERMISSIVE_HOSTS:Ljavax/net/ssl/HostnameVerifier;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 104
    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)[Ljava/lang/Object;
    .locals 0

    .line 63
    invoke-static {p0, p1, p2}, Lcom/noobjsk/capture/CapHook;->doFetch(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static armBridge(Landroid/webkit/WebView;)V
    .locals 2

    .line 483
    if-nez p0, :cond_0

    return-void

    .line 485
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/noobjsk/capture/CapHook;->init(Landroid/webkit/WebView;)V

    .line 486
    sget-object v0, Lcom/noobjsk/capture/CapHook;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v0}, Lcom/noobjsk/capture/CapPrefs;->enabled()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 487
    :cond_1
    invoke-static {p0}, Lcom/noobjsk/capture/CapHook;->injectBridge(Landroid/webkit/WebView;)V

    .line 488
    invoke-static {}, Lcom/noobjsk/capture/CapBridge;->resetState()V

    .line 489
    invoke-virtual {p0}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/noobjsk/capture/CapHook;->script(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 491
    goto :goto_0

    .line 490
    :catchall_0
    move-exception p0

    .line 492
    :goto_0
    return-void
.end method

.method public static armBridgeAfterLoad(Landroid/webkit/WebView;)V
    .locals 2

    .line 508
    if-nez p0, :cond_0

    return-void

    .line 510
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/noobjsk/capture/CapHook;->init(Landroid/webkit/WebView;)V

    .line 511
    sget-object v0, Lcom/noobjsk/capture/CapHook;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v0}, Lcom/noobjsk/capture/CapPrefs;->enabled()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 512
    :cond_1
    invoke-static {p0}, Lcom/noobjsk/capture/CapHook;->injectBridge(Landroid/webkit/WebView;)V

    .line 513
    invoke-virtual {p0}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/noobjsk/capture/CapHook;->script(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 515
    goto :goto_0

    .line 514
    :catchall_0
    move-exception p0

    .line 516
    :goto_0
    return-void
.end method

.method private static b64([B)Ljava/lang/String;
    .locals 1

    .line 420
    const/4 v0, 0x2

    invoke-static {p0, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static castMap(Ljava/lang/Object;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 989
    instance-of v0, p0, Ljava/util/Map;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/util/Map;

    return-object p0

    .line 990
    :cond_0
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    return-object p0
.end method

.method private static classify(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 4

    .line 964
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 965
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 966
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 967
    const-string v2, "sslhandshake"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    const-string v3, "): "

    if-gez v2, :cond_7

    const-string v2, "certificate"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_7

    .line 968
    const-string v2, "certpath"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_1

    goto/16 :goto_2

    .line 972
    :cond_1
    const-string v2, "unknownhost"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_2

    .line 973
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DNS failed ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " - the host did not resolve"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 975
    :cond_2
    const-string v2, "cleartext"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_3

    .line 976
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "blocked by cleartext policy ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 978
    :cond_3
    const-string v2, "sockettimeout"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_6

    const-string v2, "timeout"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_4

    goto :goto_1

    .line 981
    :cond_4
    const-string v2, "connect"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_5

    .line 982
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "connection failed ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 984
    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 979
    :cond_6
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "timed out ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 969
    :cond_7
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TLS handshake failed ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " - the host\'s certificate was rejected"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static describeRequest(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 946
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 947
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v1, 0x20

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 948
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    .line 949
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 950
    goto :goto_0

    .line 951
    :cond_0
    if-eqz p3, :cond_1

    .line 952
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 954
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static doFetch(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)[Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)[",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 996
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/noobjsk/capture/CapHook;->doFetch(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static doFetch(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)[Ljava/lang/Object;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")[",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1013
    nop

    .line 1015
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    .line 1031
    :try_start_1
    instance-of v1, p0, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v1, :cond_0

    .line 1032
    move-object v1, p0

    check-cast v1, Ljavax/net/ssl/HttpsURLConnection;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_9

    .line 1035
    :try_start_2
    invoke-static {}, Lcom/noobjsk/capture/CapHook;->permissiveFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 1036
    sget-object v2, Lcom/noobjsk/capture/CapHook;->PERMISSIVE_HOSTS:Ljavax/net/ssl/HostnameVerifier;

    invoke-virtual {v1, v2}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1038
    goto :goto_0

    .line 1037
    :catchall_0
    move-exception v1

    .line 1040
    :cond_0
    :goto_0
    const/16 v1, 0xdac

    :try_start_3
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1041
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1042
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_9

    .line 1043
    const-string v2, "GET"

    if-eqz p1, :cond_2

    :try_start_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_9

    goto :goto_2

    :cond_2
    :goto_1
    move-object p1, v2

    .line 1047
    :goto_2
    const-string v3, "POST"

    const/4 v4, 0x0

    if-eqz p3, :cond_4

    .line 1048
    :try_start_5
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "PUT"

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "PATCH"

    .line 1049
    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "DELETE"

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_9

    if-eqz v5, :cond_4

    :cond_3
    const/4 v5, 0x1

    goto :goto_3

    :cond_4
    const/4 v5, 0x0

    .line 1051
    :goto_3
    :try_start_6
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 1059
    goto :goto_4

    .line 1052
    :catchall_1
    move-exception p1

    .line 1056
    if-eqz v5, :cond_5

    move-object v2, v3

    :cond_5
    :try_start_7
    invoke-virtual {p0, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 1058
    goto :goto_4

    .line 1057
    :catchall_2
    move-exception p1

    .line 1060
    :goto_4
    :try_start_8
    const-string p1, "Accept-Encoding"

    const-string v2, "identity"

    invoke-virtual {p0, p1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1061
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_9

    .line 1063
    :try_start_9
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, v2, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 1065
    goto :goto_6

    .line 1064
    :catchall_3
    move-exception p2

    .line 1066
    :goto_6
    goto :goto_5

    .line 1067
    :cond_6
    const-string p1, "UTF-8"

    if-eqz v5, :cond_7

    .line 1069
    :try_start_a
    invoke-virtual {p3, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    .line 1070
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 1071
    array-length p3, p2

    invoke-virtual {p0, p3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 1072
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3

    .line 1073
    invoke-virtual {p3, p2}, Ljava/io/OutputStream;->write([B)V

    .line 1074
    invoke-virtual {p3}, Ljava/io/OutputStream;->flush()V

    .line 1075
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 1077
    goto :goto_7

    .line 1076
    :catchall_4
    move-exception p2

    .line 1079
    :cond_7
    :goto_7
    :try_start_b
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2

    .line 1080
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object p3

    .line 1081
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v2

    .line 1082
    nop

    .line 1083
    if-eqz v2, :cond_8

    .line 1084
    const/16 v3, 0x3b

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 1085
    if-lez v5, :cond_8

    .line 1086
    add-int/lit8 v6, v5, 0x1

    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 1087
    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 1088
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    const-string v7, "charset="

    invoke-virtual {v5, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    .line 1089
    if-ltz v5, :cond_8

    .line 1090
    add-int/lit8 v5, v5, 0x8

    invoke-virtual {v6, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1091
    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 1092
    if-lez v3, :cond_8

    invoke-virtual {p1, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 1097
    :cond_8
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 1098
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_9
    :goto_8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 1099
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_a

    goto :goto_8

    .line 1100
    :cond_a
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    .line 1101
    if-eqz v7, :cond_9

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_b

    goto :goto_8

    .line 1102
    :cond_b
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 1103
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_c
    :goto_9
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_d

    .line 1104
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1105
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_c

    const-string v9, ", "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9

    .line 1107
    :cond_d
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v3, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1108
    goto :goto_8

    .line 1110
    :cond_e
    new-array v5, v4, [B
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_9

    .line 1111
    nop

    .line 1113
    const/16 v6, 0x190

    if-lt p2, v6, :cond_f

    :try_start_c
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v6

    goto :goto_a

    :cond_f
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v6
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    .line 1114
    :goto_a
    if-eqz v6, :cond_12

    .line 1115
    :try_start_d
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    const/16 v8, 0x2000

    invoke-direct {v7, v8}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 1116
    new-array v8, v8, [B

    .line 1117
    const/4 v9, 0x0

    .line 1119
    :cond_10
    invoke-virtual {v6, v8}, Ljava/io/InputStream;->read([B)I

    move-result v10

    if-lez v10, :cond_11

    .line 1120
    invoke-virtual {v7, v8, v4, v10}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 1121
    add-int/2addr v9, v10

    .line 1122
    const/high16 v10, 0x600000

    if-le v9, v10, :cond_10

    .line 1124
    :cond_11
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_b

    .line 1126
    :catchall_5
    move-exception v7

    goto :goto_d

    .line 1128
    :cond_12
    :goto_b
    if-eqz v6, :cond_13

    .line 1130
    :try_start_e
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 1132
    :goto_c
    goto :goto_e

    .line 1131
    :catchall_6
    move-exception v6

    goto :goto_c

    .line 1126
    :catchall_7
    move-exception v6

    move-object v6, v0

    .line 1128
    :goto_d
    if-eqz v6, :cond_13

    .line 1130
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    goto :goto_c

    .line 1135
    :cond_13
    :goto_e
    if-eqz v2, :cond_14

    :try_start_f
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_15

    :cond_14
    const-string v2, "application/octet-stream"

    .line 1136
    :cond_15
    const/4 v6, 0x6

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v6, v4

    aput-object p3, v6, v1

    const/4 p2, 0x2

    aput-object v3, v6, p2

    const/4 p2, 0x3

    aput-object v5, v6, p2

    const/4 p2, 0x4

    aput-object v2, v6, p2

    const/4 p2, 0x5

    aput-object p1, v6, p2
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    .line 1140
    if-eqz p0, :cond_16

    .line 1142
    :try_start_10
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    .line 1144
    goto :goto_f

    .line 1143
    :catchall_8
    move-exception p0

    .line 1136
    :cond_16
    :goto_f
    return-object v6

    .line 1137
    :catchall_9
    move-exception p1

    goto :goto_10

    :catchall_a
    move-exception p0

    move-object p0, v0

    .line 1138
    :goto_10
    nop

    .line 1140
    if-eqz p0, :cond_17

    .line 1142
    :try_start_11
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_b

    .line 1144
    goto :goto_11

    .line 1143
    :catchall_b
    move-exception p0

    .line 1138
    :cond_17
    :goto_11
    return-object v0
.end method

.method private static forwardHeaders(Landroid/webkit/WebResourceRequest;)Ljava/util/Map;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebResourceRequest;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 208
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 210
    :try_start_0
    invoke-interface {p0}, Landroid/webkit/WebResourceRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object p0

    .line 211
    if-nez p0, :cond_0

    return-object v0

    .line 212
    :cond_0
    sget-object v1, Lcom/noobjsk/capture/CapHook;->FORWARD:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 213
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 214
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 215
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v0, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 217
    :cond_1
    goto :goto_1

    .line 212
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 220
    :cond_3
    goto :goto_2

    .line 219
    :catchall_0
    move-exception p0

    .line 221
    :goto_2
    return-object v0
.end method

.method private static headersToText(Ljava/util/Map;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 199
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 200
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 201
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 202
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 203
    goto :goto_0

    .line 204
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static hostOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 163
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 165
    :cond_0
    :try_start_0
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v1

    .line 166
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v2, :cond_1

    return-object v1

    .line 168
    :cond_1
    goto :goto_0

    .line 167
    :catchall_0
    move-exception v1

    .line 170
    :goto_0
    :try_start_1
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    .line 171
    :catchall_1
    move-exception p0

    .line 172
    return-object v0
.end method

.method static init(Landroid/webkit/WebView;)V
    .locals 3

    .line 107
    sget-object v0, Lcom/noobjsk/capture/CapHook;->prefs:Lcom/noobjsk/capture/CapPrefs;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/noobjsk/capture/CapHook;->store:Lcom/noobjsk/capture/CapStore;

    if-nez v0, :cond_3

    .line 108
    :cond_0
    const-class v0, Lcom/noobjsk/capture/CapHook;

    monitor-enter v0

    .line 109
    :try_start_0
    sget-object v1, Lcom/noobjsk/capture/CapHook;->prefs:Lcom/noobjsk/capture/CapPrefs;

    if-nez v1, :cond_1

    .line 110
    new-instance v1, Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {p0}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/noobjsk/capture/CapHook;->prefs:Lcom/noobjsk/capture/CapPrefs;

    .line 112
    :cond_1
    sget-object v1, Lcom/noobjsk/capture/CapHook;->store:Lcom/noobjsk/capture/CapStore;

    if-nez v1, :cond_2

    .line 113
    invoke-virtual {p0}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/noobjsk/capture/CapStore;->get(Landroid/content/Context;)Lcom/noobjsk/capture/CapStore;

    move-result-object p0

    sput-object p0, Lcom/noobjsk/capture/CapHook;->store:Lcom/noobjsk/capture/CapStore;

    .line 115
    :cond_2
    monitor-exit v0

    .line 117
    :cond_3
    return-void

    .line 115
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static injectBridge(Landroid/webkit/WebView;)V
    .locals 3

    .line 441
    if-nez p0, :cond_0

    return-void

    .line 443
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/noobjsk/capture/CapHook;->init(Landroid/webkit/WebView;)V

    .line 444
    sget-object v0, Lcom/noobjsk/capture/CapHook;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v0}, Lcom/noobjsk/capture/CapPrefs;->enabled()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 445
    :cond_1
    sget-object v0, Lcom/noobjsk/capture/CapHook;->BRIDGED:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 448
    return-void

    .line 450
    :cond_2
    nop

    .line 451
    new-instance v1, Lcom/noobjsk/capture/CapBridge;

    invoke-direct {v1}, Lcom/noobjsk/capture/CapBridge;-><init>()V

    const-string v2, "NoobCap"

    invoke-virtual {p0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_no_docstart

    invoke-virtual {p0}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/noobjsk/capture/CapHook;->script(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/webkit/WebView;->addDocumentStartJavaScript(Ljava/lang/String;Ljava/util/Set;)V

    :cond_no_docstart
    .line 452
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 454
    goto :goto_0

    .line 453
    :catchall_0
    move-exception p0

    .line 455
    :goto_0
    return-void
.end method

.method public static injectForTest(Landroid/webkit/WebView;)Z
    .locals 3

    .line 534
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 536
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/noobjsk/capture/CapHook;->init(Landroid/webkit/WebView;)V

    .line 537
    invoke-static {p0}, Lcom/noobjsk/capture/CapHook;->injectBridge(Landroid/webkit/WebView;)V

    .line 538
    invoke-static {}, Lcom/noobjsk/capture/CapBridge;->resetState()V

    .line 539
    invoke-virtual {p0}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/noobjsk/capture/CapHook;->script(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 540
    const/4 p0, 0x1

    return p0

    .line 541
    :catchall_0
    move-exception p0

    .line 542
    return v0
.end method

.method public static isEnabled(Landroid/webkit/WebView;)Z
    .locals 0

    .line 129
    :try_start_0
    invoke-static {p0}, Lcom/noobjsk/capture/CapHook;->init(Landroid/webkit/WebView;)V

    .line 130
    sget-object p0, Lcom/noobjsk/capture/CapHook;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {p0}, Lcom/noobjsk/capture/CapPrefs;->enabled()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 131
    :catchall_0
    move-exception p0

    .line 132
    const/4 p0, 0x0

    return p0
.end method

.method private static isHttp(Ljava/lang/String;)Z
    .locals 2

    .line 137
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 138
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 139
    const-string v1, "http://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "https://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private static looksTextual(Ljava/lang/String;)Z
    .locals 2

    .line 375
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 376
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 377
    const-string v1, "text/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 378
    const-string v1, "json"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 379
    const-string v1, "xml"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 380
    const-string v1, "javascript"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 381
    const-string v1, "ecmascript"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 382
    const-string v1, "x-www-form-urlencoded"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 383
    const-string v1, "graphql"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    .line 377
    :cond_2
    return v0
.end method

.method private static looseProbe(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 349
    nop

    .line 351
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 352
    :try_start_1
    instance-of v0, p0, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v0, :cond_0

    .line 353
    move-object v0, p0

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    .line 355
    invoke-static {}, Lcom/noobjsk/capture/CapHook;->permissiveFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 356
    sget-object v1, Lcom/noobjsk/capture/CapHook;->PERMISSIVE_HOSTS:Ljavax/net/ssl/HostnameVerifier;

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    .line 358
    :cond_0
    const/16 v0, 0xfa0

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 359
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 360
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 361
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OK "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 365
    if-eqz p0, :cond_1

    .line 367
    :try_start_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 369
    goto :goto_0

    .line 368
    :catchall_0
    move-exception p0

    .line 361
    :cond_1
    :goto_0
    return-object v0

    .line 362
    :catchall_1
    move-exception v0

    goto :goto_1

    :catchall_2
    move-exception p0

    move-object v3, v0

    move-object v0, p0

    move-object p0, v3

    .line 363
    :goto_1
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FAIL "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/noobjsk/capture/CapHook;->classify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 365
    if-eqz p0, :cond_2

    .line 367
    :try_start_4
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 369
    goto :goto_2

    .line 368
    :catchall_3
    move-exception p0

    .line 363
    :cond_2
    :goto_2
    return-object v0

    .line 365
    :catchall_4
    move-exception v0

    if-eqz p0, :cond_3

    .line 367
    :try_start_5
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 369
    goto :goto_3

    .line 368
    :catchall_5
    move-exception p0

    .line 371
    :cond_3
    :goto_3
    throw v0
.end method

.method static pathOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 177
    const-string v0, "?"

    const-string v1, "/"

    const-string v2, ""

    if-nez p0, :cond_0

    return-object v2

    .line 179
    :cond_0
    :try_start_0
    new-instance v3, Ljava/net/URI;

    invoke-direct {v3, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 180
    invoke-virtual {v3}, Ljava/net/URI;->getRawPath()Ljava/lang/String;

    move-result-object v4

    .line 181
    if-eqz v4, :cond_1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_2

    :cond_1
    move-object v4, v1

    .line 182
    :cond_2
    invoke-virtual {v3}, Ljava/net/URI;->getRawQuery()Ljava/lang/String;

    move-result-object v3

    .line 183
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 184
    :cond_3
    return-object v4

    .line 185
    :catchall_0
    move-exception v3

    .line 188
    :try_start_1
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 189
    invoke-virtual {v3}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object p0

    .line 190
    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_4

    goto :goto_0

    :cond_4
    move-object v1, p0

    .line 191
    :cond_5
    :goto_0
    invoke-virtual {v3}, Ljava/net/URL;->getQuery()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_6

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v3}, Ljava/net/URL;->getQuery()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 192
    :cond_6
    return-object v1

    .line 193
    :catchall_1
    move-exception p0

    .line 194
    return-object v2
.end method

.method private static permissiveFactory()Ljavax/net/ssl/SSLSocketFactory;
    .locals 5

    .line 254
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "TLS"

    invoke-static {v1}, Ljavax/net/ssl/SSLContext;->getInstance(Ljava/lang/String;)Ljavax/net/ssl/SSLContext;

    move-result-object v1

    .line 255
    const/4 v2, 0x1

    new-array v2, v2, [Ljavax/net/ssl/TrustManager;

    new-instance v3, Lcom/noobjsk/capture/CapHook$2;

    invoke-direct {v3}, Lcom/noobjsk/capture/CapHook$2;-><init>()V

    const/4 v4, 0x0

    aput-object v3, v2, v4

    new-instance v3, Ljava/security/SecureRandom;

    invoke-direct {v3}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v1, v0, v2, v3}, Ljavax/net/ssl/SSLContext;->init([Ljavax/net/ssl/KeyManager;[Ljavax/net/ssl/TrustManager;Ljava/security/SecureRandom;)V

    .line 270
    invoke-virtual {v1}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 271
    :catchall_0
    move-exception v1

    .line 272
    return-object v0
.end method

.method static prefs()Lcom/noobjsk/capture/CapPrefs;
    .locals 1

    .line 120
    sget-object v0, Lcom/noobjsk/capture/CapHook;->prefs:Lcom/noobjsk/capture/CapPrefs;

    return-object v0
.end method

.method public static prepare(Landroid/webkit/WebView;)V
    .locals 0

    .line 466
    if-nez p0, :cond_0

    return-void

    .line 468
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/noobjsk/capture/CapHook;->init(Landroid/webkit/WebView;)V

    .line 469
    invoke-static {p0}, Lcom/noobjsk/capture/CapHook;->injectBridge(Landroid/webkit/WebView;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 471
    goto :goto_0

    .line 470
    :catchall_0
    move-exception p0

    .line 472
    :goto_0
    return-void
.end method

.method public static record(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 19

    .line 622
    move-object/from16 v1, p2

    const/4 v2, 0x0

    if-eqz p0, :cond_13

    if-nez v1, :cond_0

    goto/16 :goto_a

    .line 623
    :cond_0
    const/4 v3, 0x4

    :try_start_0
    invoke-static/range {p2 .. p2}, Lcom/noobjsk/capture/CapHook;->isHttp(Ljava/lang/String;)Z

    move-result v0

    const/4 v4, 0x1

    if-nez v0, :cond_1

    .line 625
    invoke-static {v4}, Lcom/noobjsk/capture/CapDrops;->hit(I)V

    .line 626
    return-object v2

    .line 628
    :cond_1
    invoke-static/range {p0 .. p0}, Lcom/noobjsk/capture/CapHook;->init(Landroid/webkit/WebView;)V

    .line 629
    sget-object v0, Lcom/noobjsk/capture/CapHook;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v0}, Lcom/noobjsk/capture/CapPrefs;->enabled()Z

    move-result v0

    const/4 v5, 0x0

    if-nez v0, :cond_2

    .line 630
    invoke-static {v5}, Lcom/noobjsk/capture/CapDrops;->hit(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 631
    return-object v2

    .line 634
    :cond_2
    const-string v6, "GET"

    if-eqz p1, :cond_3

    :try_start_1
    invoke-interface/range {p1 .. p1}, Landroid/webkit/WebResourceRequest;->getMethod()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 635
    invoke-interface/range {p1 .. p1}, Landroid/webkit/WebResourceRequest;->getMethod()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move-object v7, v0

    goto :goto_0

    :cond_3
    move-object v7, v6

    .line 637
    :goto_0
    nop

    .line 638
    if-eqz p1, :cond_4

    .line 640
    :try_start_2
    invoke-interface/range {p1 .. p1}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 642
    goto :goto_1

    .line 641
    :catchall_0
    move-exception v0

    .line 646
    :cond_4
    const/4 v0, 0x0

    :goto_1
    const/4 v8, 0x2

    if-eqz v0, :cond_6

    .line 647
    :try_start_3
    new-instance v0, Lcom/noobjsk/capture/CapStore$Entry;

    invoke-direct {v0}, Lcom/noobjsk/capture/CapStore$Entry;-><init>()V

    .line 648
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    iput-wide v9, v0, Lcom/noobjsk/capture/CapStore$Entry;->ts:J

    .line 649
    iput-object v7, v0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    .line 650
    iput-object v1, v0, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    .line 651
    invoke-static/range {p2 .. p2}, Lcom/noobjsk/capture/CapHook;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    .line 652
    invoke-static/range {p2 .. p2}, Lcom/noobjsk/capture/CapHook;->pathOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/noobjsk/capture/CapStore$Entry;->path:Ljava/lang/String;

    .line 653
    if-eqz p1, :cond_5

    invoke-interface/range {p1 .. p1}, Landroid/webkit/WebResourceRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object v1

    goto :goto_2

    :cond_5
    move-object v1, v2

    :goto_2
    invoke-static {v1}, Lcom/noobjsk/capture/CapHook;->headersToText(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    .line 654
    iput v5, v0, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    .line 655
    const-string v1, "document"

    iput-object v1, v0, Lcom/noobjsk/capture/CapStore$Entry;->rtype:Ljava/lang/String;

    .line 656
    iput v8, v0, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    .line 657
    const-string v1, "main-frame navigation: metadata only (loaded by WebView); body arrives as a post-render DOM snapshot"

    iput-object v1, v0, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    .line 659
    sget-object v1, Lcom/noobjsk/capture/CapHook;->store:Lcom/noobjsk/capture/CapStore;

    invoke-virtual {v1, v0}, Lcom/noobjsk/capture/CapStore;->insert(Lcom/noobjsk/capture/CapStore$Entry;)J

    .line 660
    return-object v2

    .line 664
    :cond_6
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "HEAD"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 665
    new-instance v0, Lcom/noobjsk/capture/CapStore$Entry;

    invoke-direct {v0}, Lcom/noobjsk/capture/CapStore$Entry;-><init>()V

    .line 666
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    iput-wide v8, v0, Lcom/noobjsk/capture/CapStore$Entry;->ts:J

    .line 667
    iput-object v7, v0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    .line 668
    iput-object v1, v0, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    .line 669
    invoke-static/range {p2 .. p2}, Lcom/noobjsk/capture/CapHook;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    .line 670
    invoke-static/range {p2 .. p2}, Lcom/noobjsk/capture/CapHook;->pathOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/noobjsk/capture/CapStore$Entry;->path:Ljava/lang/String;

    .line 671
    invoke-interface/range {p1 .. p1}, Landroid/webkit/WebResourceRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object v4

    invoke-static {v4}, Lcom/noobjsk/capture/CapHook;->headersToText(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    .line 672
    iput v5, v0, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    .line 673
    invoke-static {v5, v2, v1}, Lcom/noobjsk/capture/CapHook;->resourceType(ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/noobjsk/capture/CapStore$Entry;->rtype:Ljava/lang/String;

    .line 674
    iput v5, v0, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    .line 675
    const-string v1, "non-GET: body captured if the JS bridge saw it; request not replayed"

    iput-object v1, v0, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    .line 676
    sget-object v1, Lcom/noobjsk/capture/CapHook;->store:Lcom/noobjsk/capture/CapStore;

    invoke-virtual {v1, v0}, Lcom/noobjsk/capture/CapStore;->insert(Lcom/noobjsk/capture/CapStore$Entry;)J

    .line 677
    return-object v2

    .line 680
    :cond_7
    invoke-static/range {p1 .. p1}, Lcom/noobjsk/capture/CapHook;->forwardHeaders(Landroid/webkit/WebResourceRequest;)Ljava/util/Map;

    move-result-object v0

    .line 681
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 683
    new-instance v6, Ljava/util/concurrent/FutureTask;

    new-instance v11, Lcom/noobjsk/capture/CapHook$4;

    invoke-direct {v11, v1, v7, v0}, Lcom/noobjsk/capture/CapHook$4;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    invoke-direct {v6, v11}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 689
    sget-object v0, Lcom/noobjsk/capture/CapHook;->POOL:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, v6}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 693
    const/4 v11, 0x5

    :try_start_4
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v12, 0x7d0

    invoke-virtual {v6, v12, v13, v0}, Ljava/util/concurrent/FutureTask;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 698
    goto :goto_3

    .line 694
    :catchall_1
    move-exception v0

    .line 695
    :try_start_5
    invoke-virtual {v6, v4}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    .line 696
    nop

    .line 697
    invoke-static {v11}, Lcom/noobjsk/capture/CapDrops;->hit(I)V

    move-object v0, v2

    .line 699
    :goto_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sub-long/2addr v12, v9

    .line 701
    new-instance v6, Lcom/noobjsk/capture/CapStore$Entry;

    invoke-direct {v6}, Lcom/noobjsk/capture/CapStore$Entry;-><init>()V

    .line 702
    iput-wide v9, v6, Lcom/noobjsk/capture/CapStore$Entry;->ts:J

    .line 703
    iput-object v7, v6, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    .line 704
    iput-object v1, v6, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    .line 705
    invoke-static/range {p2 .. p2}, Lcom/noobjsk/capture/CapHook;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    .line 706
    invoke-static/range {p2 .. p2}, Lcom/noobjsk/capture/CapHook;->pathOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/noobjsk/capture/CapStore$Entry;->path:Ljava/lang/String;

    .line 707
    if-eqz p1, :cond_8

    invoke-interface/range {p1 .. p1}, Landroid/webkit/WebResourceRequest;->getRequestHeaders()Ljava/util/Map;

    move-result-object v7

    goto :goto_4

    :cond_8
    move-object v7, v2

    :goto_4
    invoke-static {v7}, Lcom/noobjsk/capture/CapHook;->headersToText(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    .line 708
    iput-wide v12, v6, Lcom/noobjsk/capture/CapStore$Entry;->duration:J

    .line 709
    iput v5, v6, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    .line 711
    if-nez v0, :cond_9

    .line 712
    iput v5, v6, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    .line 713
    invoke-static {v5, v2, v1}, Lcom/noobjsk/capture/CapHook;->resourceType(ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/noobjsk/capture/CapStore$Entry;->rtype:Ljava/lang/String;

    .line 714
    const-string v0, "re-fetch timed out or failed; page used its own load"

    iput-object v0, v6, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    .line 715
    sget-object v0, Lcom/noobjsk/capture/CapHook;->store:Lcom/noobjsk/capture/CapStore;

    invoke-virtual {v0, v6}, Lcom/noobjsk/capture/CapStore;->insert(Lcom/noobjsk/capture/CapStore$Entry;)J

    .line 716
    return-object v2

    .line 719
    :cond_9
    aget-object v7, v0, v5

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v15

    .line 720
    aget-object v7, v0, v4

    move-object/from16 v16, v7

    check-cast v16, Ljava/lang/String;

    .line 721
    aget-object v7, v0, v8

    invoke-static {v7}, Lcom/noobjsk/capture/CapHook;->castMap(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v17

    .line 722
    const/4 v7, 0x3

    aget-object v8, v0, v7

    check-cast v8, [B

    .line 723
    aget-object v9, v0, v3

    move-object v13, v9

    check-cast v13, Ljava/lang/String;

    .line 724
    aget-object v0, v0, v11

    move-object v14, v0

    check-cast v14, Ljava/lang/String;

    .line 726
    iput v15, v6, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    .line 727
    invoke-static/range {v17 .. v17}, Lcom/noobjsk/capture/CapHook;->headersToText(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/noobjsk/capture/CapStore$Entry;->respHeaders:Ljava/lang/String;

    .line 728
    iput-object v13, v6, Lcom/noobjsk/capture/CapStore$Entry;->contentType:Ljava/lang/String;

    .line 729
    iput-object v13, v6, Lcom/noobjsk/capture/CapStore$Entry;->mime:Ljava/lang/String;

    .line 730
    invoke-static {v5, v13, v1}, Lcom/noobjsk/capture/CapHook;->resourceType(ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/noobjsk/capture/CapStore$Entry;->rtype:Ljava/lang/String;

    .line 731
    const-wide/16 v0, 0x0

    if-nez v8, :cond_a

    move-wide v9, v0

    goto :goto_5

    :cond_a
    array-length v9, v8

    int-to-long v9, v9

    :goto_5
    iput-wide v9, v6, Lcom/noobjsk/capture/CapStore$Entry;->origSize:J

    .line 732
    iput v4, v6, Lcom/noobjsk/capture/CapStore$Entry;->respSrc:I

    .line 734
    invoke-static {v13}, Lcom/noobjsk/capture/CapHook;->looksTextual(Ljava/lang/String;)Z

    move-result v9

    .line 735
    if-nez v8, :cond_b

    .line 736
    iput-wide v0, v6, Lcom/noobjsk/capture/CapStore$Entry;->size:J

    goto :goto_7

    .line 737
    :cond_b
    if-eqz v9, :cond_d

    .line 738
    array-length v0, v8

    const/high16 v1, 0x100000

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 739
    new-instance v1, Ljava/lang/String;

    const-string v7, "UTF-8"

    invoke-direct {v1, v8, v5, v0, v7}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    iput-object v1, v6, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    .line 740
    int-to-long v9, v0

    iput-wide v9, v6, Lcom/noobjsk/capture/CapStore$Entry;->size:J

    .line 741
    array-length v1, v8

    if-le v1, v0, :cond_c

    const/4 v0, 0x1

    goto :goto_6

    :cond_c
    const/4 v0, 0x0

    :goto_6
    iput-boolean v0, v6, Lcom/noobjsk/capture/CapStore$Entry;->truncated:Z

    .line 742
    goto :goto_7

    :cond_d
    array-length v9, v8

    const/high16 v10, 0x40000

    if-gt v9, v10, :cond_e

    .line 743
    invoke-static {v8}, Lcom/noobjsk/capture/CapHook;->b64([B)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    .line 744
    array-length v0, v8

    int-to-long v0, v0

    iput-wide v0, v6, Lcom/noobjsk/capture/CapStore$Entry;->size:J

    .line 745
    iput-boolean v4, v6, Lcom/noobjsk/capture/CapStore$Entry;->isBinary:Z

    goto :goto_7

    .line 747
    :cond_e
    iput-wide v0, v6, Lcom/noobjsk/capture/CapStore$Entry;->size:J

    .line 748
    iput-boolean v4, v6, Lcom/noobjsk/capture/CapStore$Entry;->isBinary:Z

    .line 749
    const-string v0, "binary body over 256KB: size recorded only"

    iput-object v0, v6, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    .line 750
    invoke-static {v7}, Lcom/noobjsk/capture/CapDrops;->hit(I)V

    .line 753
    :goto_7
    const/16 v0, 0xc8

    if-lt v15, v0, :cond_f

    const/16 v0, 0x12c

    if-ge v15, v0, :cond_f

    if-eqz v8, :cond_f

    goto :goto_8

    :cond_f
    const/4 v4, 0x0

    .line 754
    :goto_8
    if-nez v4, :cond_10

    .line 755
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "re-fetch returned "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; body not substituted (page used its own load)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    .line 758
    :cond_10
    sget-object v0, Lcom/noobjsk/capture/CapHook;->store:Lcom/noobjsk/capture/CapStore;

    invoke-virtual {v0, v6}, Lcom/noobjsk/capture/CapStore;->insert(Lcom/noobjsk/capture/CapStore$Entry;)J

    .line 760
    if-eqz v4, :cond_12

    goto :goto_9

    if-nez v8, :cond_11

    .line 763
    :cond_11
    new-instance v0, Landroid/webkit/WebResourceResponse;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, v8}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    move-object v12, v0

    move-object/from16 v18, v1

    invoke-direct/range {v12 .. v18}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    return-object v0

    .line 760
    :cond_12
    :goto_9
    return-object v2

    .line 766
    :catchall_2
    move-exception v0

    .line 768
    invoke-static {v3}, Lcom/noobjsk/capture/CapDrops;->hit(I)V

    .line 769
    return-object v2

    .line 622
    :cond_13
    :goto_a
    return-object v2
.end method

.method public static recordLegacy(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 4

    .line 781
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 782
    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/noobjsk/capture/CapHook;->isHttp(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 783
    const/4 p0, 0x1

    invoke-static {p0}, Lcom/noobjsk/capture/CapDrops;->hit(I)V

    .line 784
    return-object v0

    .line 786
    :cond_1
    invoke-static {p0}, Lcom/noobjsk/capture/CapHook;->init(Landroid/webkit/WebView;)V

    .line 787
    sget-object p0, Lcom/noobjsk/capture/CapHook;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {p0}, Lcom/noobjsk/capture/CapPrefs;->enabled()Z

    move-result p0

    const/4 v1, 0x0

    if-nez p0, :cond_2

    .line 788
    invoke-static {v1}, Lcom/noobjsk/capture/CapDrops;->hit(I)V

    .line 789
    return-object v0

    .line 792
    :cond_2
    new-instance p0, Lcom/noobjsk/capture/CapStore$Entry;

    invoke-direct {p0}, Lcom/noobjsk/capture/CapStore$Entry;-><init>()V

    .line 793
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->ts:J

    .line 794
    const-string v2, "GET"

    iput-object v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    .line 795
    iput-object p1, p0, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    .line 796
    invoke-static {p1}, Lcom/noobjsk/capture/CapHook;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    .line 797
    invoke-static {p1}, Lcom/noobjsk/capture/CapHook;->pathOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->path:Ljava/lang/String;

    .line 798
    iput v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    .line 799
    invoke-static {v1, v0, p1}, Lcom/noobjsk/capture/CapHook;->resourceType(ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/noobjsk/capture/CapStore$Entry;->rtype:Ljava/lang/String;

    .line 800
    const/4 p1, 0x2

    iput p1, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    .line 801
    const-string p1, "legacy API (<21): metadata only, no substitution"

    iput-object p1, p0, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    .line 802
    sget-object p1, Lcom/noobjsk/capture/CapHook;->store:Lcom/noobjsk/capture/CapStore;

    invoke-virtual {p1, p0}, Lcom/noobjsk/capture/CapStore;->insert(Lcom/noobjsk/capture/CapStore$Entry;)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 803
    return-object v0

    .line 804
    :catchall_0
    move-exception p0

    .line 805
    return-object v0

    .line 781
    :cond_3
    :goto_0
    return-object v0
.end method

.method public static replay(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/Object;
    .locals 6

    .line 832
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lcom/noobjsk/capture/CapHook;->replay(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static replay(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)[Ljava/lang/Object;
    .locals 6

    .line 837
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    invoke-static/range {v0 .. v5}, Lcom/noobjsk/capture/CapHook;->replay(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static replay(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)[Ljava/lang/Object;
    .locals 21

    .line 862
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p5

    const-string v3, "|"

    const-string v4, "User-Agent"

    const-string v5, ""

    const/4 v7, 0x6

    const/4 v8, 0x5

    const-wide/16 v9, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x4

    const/4 v13, 0x3

    const/4 v14, 0x2

    const/4 v15, 0x0

    const/16 v16, 0x1

    const/4 v6, 0x0

    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/noobjsk/capture/CapHook;->isHttp(Ljava/lang/String;)Z

    move-result v17

    if-nez v17, :cond_0

    .line 863
    new-array v0, v11, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v6

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, v0, v16

    aput-object v5, v0, v14

    const-string v1, "not an http(s) url"

    aput-object v1, v0, v13

    aput-object v15, v0, v12

    aput-object v5, v0, v8

    aput-object v5, v0, v7

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v2, 0x7

    aput-object v1, v0, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 866
    :cond_0
    const-string v7, "GET"

    if-nez p1, :cond_1

    move-object v8, v7

    goto :goto_0

    :cond_1
    :try_start_1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v18

    move-object/from16 v8, v18

    .line 867
    :goto_0
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    const-string v7, "HEAD"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    const-string v7, "OPTIONS"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_1

    :cond_2
    const/4 v7, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v7, 0x1

    .line 868
    :goto_2
    if-nez v7, :cond_4

    if-nez p4, :cond_4

    .line 869
    new-array v0, v11, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v6

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    aput-object v1, v0, v16

    aput-object v5, v0, v14

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "refused: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is not idempotent - replay needs explicit confirmation"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v13

    aput-object v15, v0, v12

    const/4 v1, 0x5

    aput-object v5, v0, v1

    const/4 v1, 0x6

    aput-object v5, v0, v1

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    return-object v0

    .line 873
    :cond_4
    new-instance v12, Ljava/util/HashMap;

    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    .line 879
    if-eqz v2, :cond_9

    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    move-result v19

    if-lez v19, :cond_9

    .line 880
    const-string v15, "\n"

    invoke-virtual {v2, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 881
    const/4 v15, 0x0

    :goto_3
    array-length v13, v2

    if-ge v15, v13, :cond_9

    .line 882
    aget-object v13, v2, v15

    .line 883
    const/16 v14, 0x3a

    invoke-virtual {v13, v14}, Ljava/lang/String;->indexOf(I)I

    move-result v14

    .line 884
    if-gtz v14, :cond_5

    goto :goto_4

    .line 885
    :cond_5
    invoke-virtual {v13, v6, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 886
    add-int/lit8 v14, v14, 0x1

    invoke-virtual {v13, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 887
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v13

    if-eqz v13, :cond_8

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v13

    if-nez v13, :cond_6

    goto :goto_4

    .line 888
    :cond_6
    const-string v13, "|host|content-length|connection|keep-alive|transfer-encoding|accept-encoding|upgrade|proxy-connection|te|trailer|"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v13, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-ltz v6, :cond_7

    goto :goto_4

    .line 889
    :cond_7
    invoke-interface {v12, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 881
    :cond_8
    :goto_4
    add-int/lit8 v15, v15, 0x1

    const/4 v6, 0x0

    const-wide/16 v9, 0x0

    const/4 v13, 0x3

    const/4 v14, 0x2

    goto :goto_3

    .line 892
    :cond_9
    invoke-interface {v12, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    .line 893
    const-string v2, "Mozilla/5.0 (Linux; Android) Noob_JSK-Capture/11"

    invoke-interface {v12, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 895
    :cond_a
    if-eqz v1, :cond_b

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_b

    .line 896
    const-string v2, "Content-Type"

    invoke-interface {v12, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 898
    :cond_b
    if-eqz v7, :cond_c

    const/4 v1, 0x0

    goto :goto_5

    :cond_c
    move-object/from16 v1, p2

    :goto_5
    invoke-static {v0, v8, v12, v1}, Lcom/noobjsk/capture/CapHook;->doFetch(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v1

    .line 899
    if-nez v1, :cond_e

    .line 900
    new-array v1, v11, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    aput-object v4, v1, v16

    const/4 v2, 0x2

    aput-object v5, v1, v2

    const-string v2, "request failed before a response was read"

    const/4 v3, 0x3

    aput-object v2, v1, v3

    const/4 v2, 0x4

    const/4 v3, 0x0

    aput-object v3, v1, v2

    const/4 v2, 0x5

    aput-object v5, v1, v2

    .line 901
    if-eqz v7, :cond_d

    const/4 v2, 0x0

    goto :goto_6

    :cond_d
    move-object/from16 v2, p2

    :goto_6
    invoke-static {v8, v0, v12, v2}, Lcom/noobjsk/capture/CapHook;->describeRequest(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    aput-object v0, v1, v2

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v2, 0x7

    aput-object v0, v1, v2

    .line 900
    return-object v1

    .line 904
    :cond_e
    const/4 v2, 0x0

    aget-object v3, v1, v2

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 905
    const/4 v3, 0x3

    aget-object v4, v1, v3

    check-cast v4, [B

    .line 906
    const/4 v3, 0x4

    aget-object v6, v1, v3

    check-cast v6, Ljava/lang/String;

    .line 907
    nop

    .line 908
    nop

    .line 909
    if-eqz v4, :cond_10

    invoke-static {v6}, Lcom/noobjsk/capture/CapHook;->looksTextual(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 915
    array-length v3, v4

    const/high16 v6, 0x200000

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 916
    array-length v6, v4

    if-le v6, v3, :cond_f

    const/4 v6, 0x1

    goto :goto_7

    :cond_f
    const/4 v6, 0x0

    .line 917
    :goto_7
    new-instance v9, Ljava/lang/String;

    const-string v10, "UTF-8"

    const/4 v13, 0x0

    invoke-direct {v9, v4, v13, v3, v10}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 918
    goto :goto_8

    :cond_10
    if-eqz v4, :cond_11

    array-length v3, v4

    if-lez v3, :cond_11

    .line 919
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "[binary "

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, ", "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    array-length v6, v4

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " bytes]"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/4 v6, 0x0

    goto :goto_8

    .line 921
    :cond_11
    move-object v9, v5

    const/4 v6, 0x0

    :goto_8
    new-array v3, v11, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v10, 0x0

    aput-object v2, v3, v10

    if-nez v4, :cond_12

    const-wide/16 v13, 0x0

    goto :goto_9

    :cond_12
    array-length v2, v4

    int-to-long v13, v2

    :goto_9
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v3, v16

    const/4 v2, 0x2

    aput-object v9, v3, v2

    const/4 v4, 0x3

    aput-object v5, v3, v4

    aget-object v4, v1, v2

    .line 922
    invoke-static {v4}, Lcom/noobjsk/capture/CapHook;->castMap(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    const/4 v4, 0x4

    aput-object v2, v3, v4

    aget-object v1, v1, v16

    if-nez v1, :cond_13

    move-object v1, v5

    goto :goto_a

    :cond_13
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_a
    const/4 v2, 0x5

    aput-object v1, v3, v2

    .line 923
    if-eqz v7, :cond_14

    const/4 v1, 0x0

    goto :goto_b

    :cond_14
    move-object/from16 v1, p2

    :goto_b
    invoke-static {v8, v0, v12, v1}, Lcom/noobjsk/capture/CapHook;->describeRequest(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    aput-object v0, v3, v1

    .line 924
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x7

    aput-object v0, v3, v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 921
    return-object v3

    .line 925
    :catchall_0
    move-exception v0

    .line 926
    new-array v1, v11, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v1, v16

    const/4 v2, 0x2

    aput-object v5, v1, v2

    invoke-static {v0}, Lcom/noobjsk/capture/CapHook;->classify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x3

    aput-object v0, v1, v2

    const/4 v2, 0x4

    const/4 v3, 0x0

    aput-object v3, v1, v2

    const/4 v2, 0x5

    aput-object v5, v1, v2

    const/4 v2, 0x6

    aput-object v5, v1, v2

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v2, 0x7

    aput-object v0, v1, v2

    return-object v1
.end method

.method static resourceType(ZLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 392
    const-string v0, "document"

    if-eqz p0, :cond_0

    return-object v0

    .line 393
    :cond_0
    const-string p0, ""

    if-nez p1, :cond_1

    move-object p1, p0

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 394
    :goto_0
    const-string v1, "json"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "xhr"

    if-eqz v1, :cond_2

    return-object v2

    .line 395
    :cond_2
    const-string v1, "javascript"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v3, "script"

    if-nez v1, :cond_19

    const-string v1, "ecmascript"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto/16 :goto_9

    .line 396
    :cond_3
    const-string v1, "css"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v4, "stylesheet"

    if-eqz v1, :cond_4

    return-object v4

    .line 397
    :cond_4
    const-string v1, "image/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v5, "image"

    if-eqz v1, :cond_5

    return-object v5

    .line 398
    :cond_5
    const-string v1, "font/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v6, "font"

    if-nez v1, :cond_18

    const-string v1, "woff"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_18

    const-string v1, "ttf"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto/16 :goto_8

    .line 399
    :cond_6
    const-string v1, "audio/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v7, "media"

    if-nez v1, :cond_17

    const-string v1, "video/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    goto/16 :goto_7

    .line 400
    :cond_7
    const-string v1, "text/html"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_8

    return-object v0

    .line 402
    :cond_8
    if-nez p2, :cond_9

    goto :goto_1

    :cond_9
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 403
    :goto_1
    const/16 p1, 0x3f

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    .line 404
    if-lez p1, :cond_a

    const/4 p2, 0x0

    invoke-virtual {p0, p2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 405
    :cond_a
    const-string p1, ".js"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_16

    const-string p1, ".mjs"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b

    goto/16 :goto_6

    .line 406
    :cond_b
    const-string p1, ".css"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_c

    return-object v4

    .line 407
    :cond_c
    const-string p1, ".json"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_d

    return-object v2

    .line 408
    :cond_d
    const-string p1, ".png"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_15

    const-string p1, ".jpg"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_15

    const-string p1, ".jpeg"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_15

    .line 409
    const-string p1, ".gif"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_15

    const-string p1, ".webp"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_15

    const-string p1, ".svg"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_15

    .line 410
    const-string p1, ".ico"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_15

    const-string p1, ".avif"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_e

    goto :goto_5

    .line 411
    :cond_e
    const-string p1, ".woff"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_14

    const-string p1, ".woff2"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_14

    const-string p1, ".ttf"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_14

    .line 412
    const-string p1, ".otf"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_f

    goto :goto_4

    .line 413
    :cond_f
    const-string p1, ".mp4"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_13

    const-string p1, ".webm"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_13

    const-string p1, ".mp3"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_13

    .line 414
    const-string p1, ".m4a"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_13

    const-string p1, ".ogg"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_10

    goto :goto_3

    .line 415
    :cond_10
    const-string p1, ".html"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_12

    const-string p1, ".htm"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_2

    .line 416
    :cond_11
    const-string p0, "other"

    return-object p0

    .line 415
    :cond_12
    :goto_2
    return-object v0

    .line 414
    :cond_13
    :goto_3
    return-object v7

    .line 412
    :cond_14
    :goto_4
    return-object v6

    .line 410
    :cond_15
    :goto_5
    return-object v5

    .line 405
    :cond_16
    :goto_6
    return-object v3

    .line 399
    :cond_17
    :goto_7
    return-object v7

    .line 398
    :cond_18
    :goto_8
    return-object v6

    .line 395
    :cond_19
    :goto_9
    return-object v3
.end method

.method static script(Landroid/content/Context;)Ljava/lang/String;
    .locals 6

    .line 554
    sget-object v0, Lcom/noobjsk/capture/CapHook;->script:Ljava/lang/String;

    .line 555
    if-eqz v0, :cond_0

    return-object v0

    .line 556
    :cond_0
    const-class v0, Lcom/noobjsk/capture/CapHook;

    monitor-enter v0

    .line 557
    :try_start_0
    sget-object v1, Lcom/noobjsk/capture/CapHook;->script:Ljava/lang/String;

    if-eqz v1, :cond_1

    sget-object p0, Lcom/noobjsk/capture/CapHook;->script:Ljava/lang/String;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    return-object p0

    .line 558
    :cond_1
    nop

    .line 559
    nop

    .line 561
    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v3, "njcap.js"

    invoke-virtual {p0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 562
    :try_start_2
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    const/16 v4, 0x4000

    invoke-direct {v3, v4}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 563
    const/16 v4, 0x2000

    new-array v4, v4, [B

    .line 565
    :goto_0
    invoke-virtual {p0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_2

    invoke-virtual {v3, v4, v1, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 566
    :cond_2
    new-instance v4, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    const-string v5, "UTF-8"

    invoke-direct {v4, v3, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 569
    if-eqz p0, :cond_3

    .line 571
    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 573
    :goto_1
    goto :goto_2

    .line 572
    :catchall_0
    move-exception p0

    goto :goto_1

    .line 576
    :cond_3
    :goto_2
    move-object v2, v4

    goto :goto_5

    .line 567
    :catchall_1
    move-exception v3

    goto :goto_3

    :catchall_2
    move-exception p0

    move-object p0, v2

    .line 569
    :goto_3
    if-eqz p0, :cond_4

    .line 571
    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 573
    :goto_4
    goto :goto_5

    .line 572
    :catchall_3
    move-exception p0

    goto :goto_4

    .line 576
    :cond_4
    :goto_5
    if-eqz v2, :cond_5

    :try_start_5
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_6

    :cond_5
    const-string v2, "(function(){if(window.__njcap4)return;window.__njcap4=1;var B=window.NoobCap;if(!B)return;function p(m,u,b){try{if(u)B.req(String(m||\'GET\'),String(u),b==null?\'\':String(b),\'text\');}catch(e){}}var X=window.XMLHttpRequest&&window.XMLHttpRequest.prototype;if(X&&X.send){var os=X.send,oo=X.open;X.open=function(m,u){try{this.__njm=m;this.__nju=u;}catch(e){}return oo.apply(this,arguments);};X.send=function(b){try{p(this.__njm,this.__nju,typeof b===\'string\'?b:\'\');}catch(e){}return os.apply(this,arguments);};X.send.__njcap=1;}if(window.fetch){var of=window.fetch;window.fetch=function(i,o){try{var u=(typeof i===\'string\')?i:(i&&i.url)||\'\';var m=(o&&o.method)||(i&&i.method)||\'GET\';p(m,u,(o&&typeof o.body===\'string\')?o.body:\'\');}catch(e){}return of.apply(this,arguments);};window.fetch.__njcap=1;}})();"

    .line 577
    :cond_6
    sput-object v2, Lcom/noobjsk/capture/CapHook;->script:Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 582
    :try_start_6
    const-string p0, "UTF-8"

    invoke-virtual {v2, p0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    .line 583
    array-length v2, p0

    sput v2, Lcom/noobjsk/capture/CapBridge;->scriptLen:I

    .line 584
    const-string v2, "SHA-256"

    .line 585
    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    .line 586
    invoke-virtual {v2, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 587
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 588
    nop

    :goto_6
    const/4 v3, 0x4

    if-ge v1, v3, :cond_7

    .line 589
    aget-byte v4, p0, v1

    shr-int/lit8 v3, v4, 0x4

    and-int/lit8 v3, v3, 0xf

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 590
    aget-byte v3, p0, v1

    and-int/lit8 v3, v3, 0xf

    invoke-static {v3, v4}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 588
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 592
    :cond_7
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/noobjsk/capture/CapBridge;->scriptHash:Ljava/lang/String;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 594
    goto :goto_7

    .line 593
    :catchall_4
    move-exception p0

    .line 595
    :goto_7
    :try_start_7
    sget-object p0, Lcom/noobjsk/capture/CapHook;->script:Ljava/lang/String;

    monitor-exit v0

    return-object p0

    .line 596
    :catchall_5
    move-exception p0

    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    goto :goto_9

    :goto_8
    throw p0

    :goto_9
    goto :goto_8
.end method

.method public static sslProbe()[Ljava/lang/Object;
    .locals 12

    .line 305
    const-string v0, "https://self-signed.badssl.com/"

    const-string v1, "https://expired.badssl.com/"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 306
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 307
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x1

    const/4 v5, 0x2

    if-ge v3, v5, :cond_1

    .line 308
    aget-object v6, v0, v3

    .line 309
    invoke-static {v6}, Lcom/noobjsk/capture/CapHook;->strictProbe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 310
    invoke-static {v6}, Lcom/noobjsk/capture/CapHook;->looseProbe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 311
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const/16 v10, 0xa

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 312
    const-string v11, "  strict: "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 313
    const-string v11, "  replay: "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 314
    const-string v9, "FAIL"

    invoke-virtual {v7, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    .line 315
    const-string v9, "OK"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    .line 316
    if-eqz v7, :cond_0

    if-eqz v8, :cond_0

    .line 317
    new-array v0, v5, [Ljava/lang/Object;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v3, v0, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bypass PROVEN on "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " (strict rejected, replay accepted)\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    return-object v0

    .line 307
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 322
    :cond_1
    new-array v0, v5, [Ljava/lang/Object;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v3, v0, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "could not prove the bypass: no host where strict failed and replay succeeded. Either the network blocks badssl.com, or this device already trusts those certificates.\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    return-object v0
.end method

.method static store()Lcom/noobjsk/capture/CapStore;
    .locals 1

    .line 124
    sget-object v0, Lcom/noobjsk/capture/CapHook;->store:Lcom/noobjsk/capture/CapStore;

    return-object v0
.end method

.method private static strictProbe(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 329
    nop

    .line 331
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 332
    const/16 v0, 0xfa0

    :try_start_1
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 333
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 334
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 335
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OK "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (platform trust ACCEPTED this certificate)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 339
    if-eqz p0, :cond_0

    .line 341
    :try_start_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 343
    goto :goto_0

    .line 342
    :catchall_0
    move-exception p0

    .line 335
    :cond_0
    :goto_0
    return-object v0

    .line 336
    :catchall_1
    move-exception v0

    goto :goto_1

    :catchall_2
    move-exception p0

    move-object v3, v0

    move-object v0, p0

    move-object p0, v3

    .line 337
    :goto_1
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FAIL "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/noobjsk/capture/CapHook;->classify(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 339
    if-eqz p0, :cond_1

    .line 341
    :try_start_4
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 343
    goto :goto_2

    .line 342
    :catchall_3
    move-exception p0

    .line 337
    :cond_1
    :goto_2
    return-object v0

    .line 339
    :catchall_4
    move-exception v0

    if-eqz p0, :cond_2

    .line 341
    :try_start_5
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 343
    goto :goto_3

    .line 342
    :catchall_5
    move-exception p0

    .line 345
    :cond_2
    :goto_3
    throw v0
.end method
