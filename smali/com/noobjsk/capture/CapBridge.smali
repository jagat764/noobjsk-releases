.class public final Lcom/noobjsk/capture/CapBridge;
.super Ljava/lang/Object;
.source "CapBridge.java"


# static fields
.field private static final MAX_BODY:I = 0x40000

.field private static final MAX_WS:I = 0x10000

.field public static final VERSION:Ljava/lang/String; = "12"

.field public static volatile calls:I

.field public static volatile installed:Z

.field public static volatile lastCall:Ljava/lang/String;

.field public static volatile lastError:Ljava/lang/String;

.field public static volatile lastNote:Ljava/lang/String;

.field public static volatile reinjected:I

.field public static volatile scriptHash:Ljava/lang/String;

.field public static volatile scriptInst:Ljava/lang/String;

.field public static volatile scriptLen:I

.field public static volatile scriptVer:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static clip(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 47
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 48
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, p1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method private static http(Ljava/lang/String;)Z
    .locals 1

    .line 52
    if-eqz p0, :cond_1

    const-string v0, "http://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "https://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static resetState()V
    .locals 2

    .line 248
    const/4 v0, 0x0

    sput-object v0, Lcom/noobjsk/capture/CapBridge;->lastError:Ljava/lang/String;

    .line 249
    const/4 v1, 0x0

    sput-boolean v1, Lcom/noobjsk/capture/CapBridge;->installed:Z

    .line 250
    sput-object v0, Lcom/noobjsk/capture/CapBridge;->lastCall:Ljava/lang/String;

    .line 251
    sput v1, Lcom/noobjsk/capture/CapBridge;->calls:I

    .line 252
    sput-object v0, Lcom/noobjsk/capture/CapBridge;->lastNote:Ljava/lang/String;

    .line 253
    sput v1, Lcom/noobjsk/capture/CapBridge;->reinjected:I

    .line 254
    return-void
.end method


# virtual methods
.method public beat(Ljava/lang/String;)V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 191
    if-nez p1, :cond_0

    :try_start_0
    const-string p1, "?"

    goto :goto_0

    .line 193
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 191
    :cond_0
    :goto_0
    sput-object p1, Lcom/noobjsk/capture/CapBridge;->lastCall:Ljava/lang/String;

    .line 192
    sget p1, Lcom/noobjsk/capture/CapBridge;->calls:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lcom/noobjsk/capture/CapBridge;->calls:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 194
    nop

    .line 195
    :goto_1
    return-void
.end method

.method public doc(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 110
    :try_start_0
    invoke-static {p1}, Lcom/noobjsk/capture/CapBridge;->http(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 111
    :cond_0
    invoke-static {}, Lcom/noobjsk/capture/CapHook;->store()Lcom/noobjsk/capture/CapStore;

    move-result-object v0

    .line 112
    if-nez v0, :cond_1

    return-void

    .line 113
    :cond_1
    const/high16 v1, 0x100000

    invoke-static {p2, v1}, Lcom/noobjsk/capture/CapBridge;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/noobjsk/capture/CapStore;->attachDom(Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 115
    goto :goto_0

    .line 114
    :catchall_0
    move-exception p1

    .line 116
    :goto_0
    return-void
.end method

.method public err(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 176
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p1, :cond_0

    const-string p1, "unknown"

    :cond_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 177
    if-eqz p2, :cond_2

    const-string v0, "0"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " @line "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_2
    :goto_0
    const-string p2, ""

    :goto_1
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/noobjsk/capture/CapBridge;->lastError:Ljava/lang/String;

    .line 178
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "err("

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object p2, Lcom/noobjsk/capture/CapBridge;->lastError:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/noobjsk/capture/CapBridge;->lastCall:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 180
    goto :goto_2

    .line 179
    :catchall_0
    move-exception p1

    .line 181
    :goto_2
    return-void
.end method

.method public note(Ljava/lang/String;)V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 201
    if-nez p1, :cond_0

    :try_start_0
    const-string p1, ""

    goto :goto_0

    .line 202
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 201
    :cond_0
    :goto_0
    sput-object p1, Lcom/noobjsk/capture/CapBridge;->lastNote:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 203
    nop

    .line 204
    :goto_1
    return-void
.end method

.method public ready()V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 210
    const/4 v0, 0x1

    :try_start_0
    sput-boolean v0, Lcom/noobjsk/capture/CapBridge;->installed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 212
    goto :goto_0

    .line 211
    :catchall_0
    move-exception v0

    .line 213
    :goto_0
    return-void
.end method

.method public reinst(I)V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 227
    :try_start_0
    sput p1, Lcom/noobjsk/capture/CapBridge;->reinjected:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 229
    goto :goto_0

    .line 228
    :catchall_0
    move-exception p1

    .line 230
    :goto_0
    return-void
.end method

.method public req(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 88
    const-string v0, "text"

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/noobjsk/capture/CapBridge;->req(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public req(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 70
    :try_start_0
    invoke-static {p2}, Lcom/noobjsk/capture/CapBridge;->http(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "bad-url"

    return-object p1

    .line 71
    :cond_0
    invoke-static {}, Lcom/noobjsk/capture/CapHook;->store()Lcom/noobjsk/capture/CapStore;

    move-result-object v0

    .line 72
    if-nez v0, :cond_1

    const-string p1, "no-store"

    return-object p1

    .line 73
    :cond_1
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string p4, "text"

    :cond_2
    move-object v5, p4

    .line 74
    const-string p4, "base64"

    invoke-virtual {p4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 75
    const/high16 p4, 0x40000

    invoke-static {p3, p4}, Lcom/noobjsk/capture/CapBridge;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    move-object v1, p1

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/noobjsk/capture/CapStore;->attachRequestBody2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)I

    move-result p1

    .line 76
    const/4 p2, 0x1

    if-ne p1, p2, :cond_3

    const-string p1, "stored"

    return-object p1

    .line 77
    :cond_3
    const/4 p2, 0x2

    if-ne p1, p2, :cond_4

    const-string p1, "parked"

    return-object p1

    .line 78
    :cond_4
    const-string p1, "no-row"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 79
    :catchall_0
    move-exception p1

    .line 81
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "err:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public resp(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 96
    :try_start_0
    invoke-static {p2}, Lcom/noobjsk/capture/CapBridge;->http(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 97
    :cond_0
    invoke-static {}, Lcom/noobjsk/capture/CapHook;->store()Lcom/noobjsk/capture/CapStore;

    move-result-object v1

    .line 98
    if-nez v1, :cond_1

    return-void

    .line 99
    :cond_1
    const-string v0, "base64"

    invoke-virtual {v0, p6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 100
    const p6, 0x8000

    invoke-static {p4, p6}, Lcom/noobjsk/capture/CapBridge;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    .line 101
    const/high16 p4, 0x40000

    invoke-static {p5, p4}, Lcom/noobjsk/capture/CapBridge;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    .line 100
    move-object v2, p1

    move-object v3, p2

    move v4, p3

    invoke-virtual/range {v1 .. v7}, Lcom/noobjsk/capture/CapStore;->attachResponse(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 103
    goto :goto_0

    .line 102
    :catchall_0
    move-exception p1

    .line 104
    :goto_0
    return-void
.end method

.method public v()Ljava/lang/String;
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 141
    const-string v0, "12"

    return-object v0
.end method

.method public ws(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 122
    if-eqz p1, :cond_2

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 123
    :cond_0
    invoke-static {}, Lcom/noobjsk/capture/CapHook;->store()Lcom/noobjsk/capture/CapStore;

    move-result-object v1

    .line 124
    if-nez v1, :cond_1

    return-void

    .line 125
    :cond_1
    const/high16 v0, 0x10000

    invoke-static {p2, v0}, Lcom/noobjsk/capture/CapBridge;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 126
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 125
    move-object v2, p1

    move v4, p3

    invoke-virtual/range {v1 .. v6}, Lcom/noobjsk/capture/CapStore;->insertWebSocket(Ljava/lang/String;Ljava/lang/String;IJ)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 128
    goto :goto_0

    .line 127
    :catchall_0
    move-exception p1

    .line 129
    :goto_0
    return-void

    .line 122
    :cond_2
    :goto_1
    return-void
.end method
