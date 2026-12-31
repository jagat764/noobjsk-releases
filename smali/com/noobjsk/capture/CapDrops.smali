.class public final Lcom/noobjsk/capture/CapDrops;
.super Ljava/lang/Object;
.source "CapDrops.java"


# static fields
.field public static final ERROR:I = 0x4

.field public static final FILTERED:I = 0x2

.field public static final LABELS:[Ljava/lang/String;

.field private static final N:[I

.field public static final NON_HTTP:I = 0x1

.field public static final PAUSED:I = 0x0

.field public static final TIMEOUT:I = 0x5

.field public static final TOO_LARGE:I = 0x3


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 36
    const-string v0, "paused"

    const-string v1, "non-http"

    const-string v2, "filtered"

    const-string v3, "too-large"

    const-string v4, "error"

    const-string v5, "timeout"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/noobjsk/capture/CapDrops;->LABELS:[Ljava/lang/String;

    .line 40
    const/4 v0, 0x6

    new-array v0, v0, [I

    sput-object v0, Lcom/noobjsk/capture/CapDrops;->N:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    return-void
.end method

.method public static addFiltered(I)V
    .locals 2

    .line 55
    if-gtz p0, :cond_0

    return-void

    .line 56
    :cond_0
    sget-object v0, Lcom/noobjsk/capture/CapDrops;->N:[I

    monitor-enter v0

    .line 57
    const/4 v1, 0x2

    :try_start_0
    aput p0, v0, v1

    .line 58
    monitor-exit v0

    .line 59
    return-void

    .line 58
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static get(I)I
    .locals 2

    .line 72
    if-ltz p0, :cond_1

    sget-object v0, Lcom/noobjsk/capture/CapDrops;->N:[I

    array-length v1, v0

    if-lt p0, v1, :cond_0

    goto :goto_0

    .line 73
    :cond_0
    monitor-enter v0

    .line 74
    :try_start_0
    aget p0, v0, p0

    monitor-exit v0

    return p0

    .line 75
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 72
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static hit(I)V
    .locals 2

    .line 65
    if-ltz p0, :cond_1

    sget-object v0, Lcom/noobjsk/capture/CapDrops;->N:[I

    array-length v1, v0

    if-lt p0, v1, :cond_0

    goto :goto_0

    .line 66
    :cond_0
    monitor-enter v0

    .line 67
    :try_start_0
    aget v1, v0, p0

    add-int/lit8 v1, v1, 0x1

    aput v1, v0, p0

    .line 68
    monitor-exit v0

    .line 69
    return-void

    .line 68
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 65
    :cond_1
    :goto_0
    return-void
.end method

.method public static reset()V
    .locals 5

    .line 86
    sget-object v0, Lcom/noobjsk/capture/CapDrops;->N:[I

    monitor-enter v0

    .line 87
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    :try_start_0
    sget-object v3, Lcom/noobjsk/capture/CapDrops;->N:[I

    array-length v4, v3

    if-ge v2, v4, :cond_0

    aput v1, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 88
    :cond_0
    monitor-exit v0

    .line 89
    return-void

    .line 88
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw v1

    :goto_2
    goto :goto_1
.end method

.method public static resetFiltered()V
    .locals 3

    .line 49
    sget-object v0, Lcom/noobjsk/capture/CapDrops;->N:[I

    monitor-enter v0

    .line 50
    const/4 v1, 0x2

    const/4 v2, 0x0

    :try_start_0
    aput v2, v0, v1

    .line 51
    monitor-exit v0

    .line 52
    return-void

    .line 51
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static snapshot()[I
    .locals 4

    .line 80
    sget-object v0, Lcom/noobjsk/capture/CapDrops;->N:[I

    monitor-enter v0

    .line 81
    const/4 v1, 0x6

    :try_start_0
    new-array v1, v1, [I

    const/4 v2, 0x0

    aget v3, v0, v2

    aput v3, v1, v2

    const/4 v2, 0x1

    aget v3, v0, v2

    aput v3, v1, v2

    const/4 v2, 0x2

    aget v3, v0, v2

    aput v3, v1, v2

    const/4 v2, 0x3

    aget v3, v0, v2

    aput v3, v1, v2

    const/4 v2, 0x4

    aget v3, v0, v2

    aput v3, v1, v2

    const/4 v2, 0x5

    aget v3, v0, v2

    aput v3, v1, v2

    monitor-exit v0

    return-object v1

    .line 82
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static summary()Ljava/lang/String;
    .locals 9

    .line 96
    invoke-static {}, Lcom/noobjsk/capture/CapDrops;->snapshot()[I

    move-result-object v0

    .line 97
    nop

    .line 98
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget v5, v0, v3

    add-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 99
    :cond_0
    if-nez v4, :cond_1

    const-string v0, ""

    return-object v0

    .line 101
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 102
    const-string v3, "dropped:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    nop

    .line 106
    const/4 v3, 0x6

    new-array v4, v3, [I

    fill-array-data v4, :array_0

    .line 107
    const/4 v5, 0x1

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v3, :cond_4

    aget v7, v4, v6

    .line 108
    aget v8, v0, v7

    if-nez v8, :cond_2

    goto :goto_2

    .line 109
    :cond_2
    if-nez v5, :cond_3

    const-string v5, " "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    :cond_3
    sget-object v5, Lcom/noobjsk/capture/CapDrops;->LABELS:[Ljava/lang/String;

    aget-object v5, v5, v7

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, ":"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget v7, v0, v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 111
    const/4 v5, 0x0

    .line 107
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 113
    :cond_4
    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :array_0
    .array-data 4
        0x0
        0x1
        0x3
        0x5
        0x4
        0x2
    .end array-data
.end method
