.class public Lcom/noobjsk/capture/CapStore;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "CapStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/noobjsk/capture/CapStore$Entry;
    }
.end annotation


# static fields
.field public static final ATTACH_FAILED:I = 0x0

.field public static final ATTACH_PARKED:I = 0x2

.field public static final ATTACH_STORED:I = 0x1

.field public static final BODY_CAP:I = 0x100000

.field public static final DB_NAME:Ljava/lang/String; = "noobjsk_capture.db"

.field public static final DB_VERSION:I = 0x4

.field private static INSTANCE:Lcom/noobjsk/capture/CapStore; = null

.field private static final PEND_MAX:I = 0x40

.field private static final PEND_TTL_MS:J = 0x7530L

.field public static final RB_CAPTURED:I = 0x1

.field public static final RB_NONE:I = 0x0

.field public static final RB_UNAVAILABLE:I = 0x2

.field public static final RS_BRIDGE:I = 0x2

.field public static final RS_DOM:I = 0x3

.field public static final RS_NONE:I = 0x0

.field public static final RS_WIRE:I = 0x1

.field public static final STORE_CAP:J = 0xc800000L

.field public static final T_ENTRY:Ljava/lang/String; = "entries"

.field public static final T_HOST:Ljava/lang/String; = "hosts"

.field public static volatile attachMiss:I

.field public static volatile insertsFailed:I

.field public static volatile lastError:Ljava/lang/String;

.field public static volatile pendingDrained:I

.field public static volatile pendingParked:I


# instance fields
.field private final pending:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 94
    const-string v0, ""

    sput-object v0, Lcom/noobjsk/capture/CapStore;->lastError:Ljava/lang/String;

    .line 95
    const/4 v0, 0x0

    sput v0, Lcom/noobjsk/capture/CapStore;->insertsFailed:I

    .line 96
    sput v0, Lcom/noobjsk/capture/CapStore;->attachMiss:I

    .line 98
    sput v0, Lcom/noobjsk/capture/CapStore;->pendingParked:I

    .line 100
    sput v0, Lcom/noobjsk/capture/CapStore;->pendingDrained:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 199
    const/4 v0, 0x0

    const/4 v1, 0x4

    const-string v2, "noobjsk_capture.db"

    invoke-direct {p0, p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 132
    new-instance p1, Lcom/noobjsk/capture/CapStore$1;

    invoke-direct {p1, p0}, Lcom/noobjsk/capture/CapStore$1;-><init>(Lcom/noobjsk/capture/CapStore;)V

    iput-object p1, p0, Lcom/noobjsk/capture/CapStore;->pending:Ljava/util/LinkedHashMap;

    .line 200
    return-void
.end method

.method private static addCol(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 359
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ALTER TABLE entries ADD COLUMN "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 362
    goto :goto_0

    .line 360
    :catchall_0
    move-exception p0

    .line 363
    :goto_0
    return-void
.end method

.method private static canonHost(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1119
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 1120
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1121
    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 1122
    if-lez v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 1123
    :cond_1
    const-string v0, "www."

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 1124
    :cond_2
    return-object p0
.end method

.method private drainPending(Landroid/database/sqlite/SQLiteDatabase;JLcom/noobjsk/capture/CapStore$Entry;)Z
    .locals 6

    .line 164
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    cmp-long v3, p2, v0

    if-gtz v3, :cond_0

    return v2

    .line 167
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapStore;->pending:Ljava/util/LinkedHashMap;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 168
    :try_start_1
    iget-object v1, p0, Lcom/noobjsk/capture/CapStore;->pending:Ljava/util/LinkedHashMap;

    iget-object v3, p4, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    iget-object p4, p4, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    invoke-static {v3, p4}, Lcom/noobjsk/capture/CapStore;->pendKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, [Ljava/lang/Object;

    .line 169
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 172
    nop

    .line 173
    if-nez p4, :cond_1

    return v2

    .line 175
    :cond_1
    :try_start_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v3, 0x3

    aget-object v3, p4, v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    sub-long/2addr v0, v3

    .line 176
    const-wide/16 v3, 0x7530

    cmp-long v5, v0, v3

    if-lez v5, :cond_2

    return v2

    .line 177
    :cond_2
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 178
    const-string v1, "req_body"

    aget-object v3, p4, v2

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    const-string v1, "req_body_b64"

    const/4 v3, 0x1

    aget-object v4, p4, v3

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_3

    const/4 v4, 0x1

    goto :goto_0

    :cond_3
    const/4 v4, 0x0

    :goto_0
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 180
    const-string v1, "req_body_state"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 181
    const-string v1, "req_body_enc"

    const/4 v4, 0x2

    aget-object p4, p4, v4

    check-cast p4, Ljava/lang/String;

    invoke-virtual {v0, v1, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    const-string p4, "entries"

    const-string v1, "id=?"

    new-array v4, v3, [Ljava/lang/String;

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v4, v2

    invoke-virtual {p1, p4, v0, v1, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 183
    sget p1, Lcom/noobjsk/capture/CapStore;->pendingDrained:I

    add-int/2addr p1, v3

    sput p1, Lcom/noobjsk/capture/CapStore;->pendingDrained:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 184
    return v3

    .line 185
    :catchall_0
    move-exception p1

    .line 186
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "drainPending: "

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

    sput-object p1, Lcom/noobjsk/capture/CapStore;->lastError:Ljava/lang/String;

    .line 187
    return v2

    .line 169
    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 170
    :catchall_2
    move-exception p1

    .line 171
    return v2
.end method

.method private enforceCap(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 7

    .line 685
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 686
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0xc800000

    cmp-long v5, v1, v3

    if-gtz v5, :cond_0

    return-void

    .line 687
    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0xc8

    if-ge v1, v2, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    cmp-long v0, v5, v3

    if-lez v0, :cond_1

    .line 689
    const-string v0, "DELETE FROM entries WHERE id IN (SELECT id FROM entries WHERE bookmark=0 ORDER BY id ASC LIMIT 200)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 692
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/database/sqlite/SQLiteDatabase;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 687
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 695
    :cond_1
    :try_start_0
    const-string v0, "VACUUM"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 697
    goto :goto_1

    .line 696
    :catchall_0
    move-exception p1

    .line 698
    :goto_1
    return-void
.end method

.method private static ensureColumns(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 3

    .line 335
    const-string v0, "rtype"

    const-string v1, "TEXT"

    invoke-static {p0, v0, v1}, Lcom/noobjsk/capture/CapStore;->addCol(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    const-string v0, "req_body_state"

    const-string v2, "INTEGER DEFAULT 0"

    invoke-static {p0, v0, v2}, Lcom/noobjsk/capture/CapStore;->addCol(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    const-string v0, "req_body_enc"

    invoke-static {p0, v0, v1}, Lcom/noobjsk/capture/CapStore;->addCol(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    const-string v0, "resp_src"

    invoke-static {p0, v0, v2}, Lcom/noobjsk/capture/CapStore;->addCol(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    const-string v0, "bookmark"

    invoke-static {p0, v0, v2}, Lcom/noobjsk/capture/CapStore;->addCol(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    const-string v0, "ws_frames"

    invoke-static {p0, v0, v1}, Lcom/noobjsk/capture/CapStore;->addCol(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V

    .line 341
    const-string v0, "close_code"

    invoke-static {p0, v0, v2}, Lcom/noobjsk/capture/CapStore;->addCol(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    const-string v0, "content_encoding"

    invoke-static {p0, v0, v1}, Lcom/noobjsk/capture/CapStore;->addCol(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V

    .line 344
    :try_start_0
    const-string v0, "CREATE INDEX IF NOT EXISTS idx_bm ON entries (bookmark)"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 346
    goto :goto_0

    .line 345
    :catchall_0
    move-exception v0

    .line 348
    :goto_0
    :try_start_1
    const-string v0, "CREATE INDEX IF NOT EXISTS idx_ts ON entries (ts DESC)"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 350
    goto :goto_1

    .line 349
    :catchall_1
    move-exception v0

    .line 352
    :goto_1
    :try_start_2
    const-string v0, "CREATE INDEX IF NOT EXISTS idx_host ON entries (host)"

    invoke-virtual {p0, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 354
    goto :goto_2

    .line 353
    :catchall_2
    move-exception p0

    .line 355
    :goto_2
    return-void
.end method

.method private static filterClause(Ljava/util/Set;ILjava/lang/StringBuilder;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/StringBuilder;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 755
    if-eqz p0, :cond_6

    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 763
    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 764
    const-string p1, " AND LOWER(host) IN ("

    goto :goto_0

    :cond_1
    const-string p1, " AND LOWER(host) NOT IN ("

    .line 763
    :goto_0
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 765
    nop

    .line 766
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 767
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    .line 768
    :cond_3
    if-nez v0, :cond_4

    const-string v0, ","

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 769
    :cond_4
    const-string v0, "?"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 770
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 771
    nop

    .line 772
    const/4 v0, 0x0

    goto :goto_1

    .line 773
    :cond_5
    const-string p0, ")"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 774
    return-void

    .line 755
    :cond_6
    :goto_2
    return-void
.end method

.method public static declared-synchronized get(Landroid/content/Context;)Lcom/noobjsk/capture/CapStore;
    .locals 2

    const-class v0, Lcom/noobjsk/capture/CapStore;

    monitor-enter v0

    .line 192
    :try_start_0
    sget-object v1, Lcom/noobjsk/capture/CapStore;->INSTANCE:Lcom/noobjsk/capture/CapStore;

    if-nez v1, :cond_0

    .line 193
    new-instance v1, Lcom/noobjsk/capture/CapStore;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapStore;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/noobjsk/capture/CapStore;->INSTANCE:Lcom/noobjsk/capture/CapStore;

    .line 195
    :cond_0
    sget-object p0, Lcom/noobjsk/capture/CapStore;->INSTANCE:Lcom/noobjsk/capture/CapStore;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 191
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static hostAllowed(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 1089
    const/4 v0, 0x0

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_3

    .line 1097
    :cond_0
    const/4 v1, 0x0

    .line 1098
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v1, v2, :cond_4

    .line 1099
    const/16 v2, 0x2c

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    .line 1100
    if-gez v2, :cond_1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 1101
    :cond_1
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 1102
    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/noobjsk/capture/CapStore;->oneHostAllowed(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 p0, 0x1

    return p0

    .line 1103
    :cond_2
    if-gez v2, :cond_3

    goto :goto_2

    .line 1104
    :cond_3
    add-int/lit8 v1, v2, 0x1

    .line 1105
    goto :goto_0

    .line 1106
    :cond_4
    :goto_2
    return v0

    .line 1089
    :cond_5
    :goto_3
    return v0
.end method

.method private static intOf(Landroid/database/Cursor;Ljava/lang/String;)I
    .locals 1

    .line 943
    const/4 v0, 0x0

    :try_start_0
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    .line 944
    if-gez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    return v0

    .line 945
    :catchall_0
    move-exception p0

    .line 946
    return v0
.end method

.method static norm(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1146
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 1147
    :cond_0
    nop

    .line 1148
    const/16 v0, 0x23

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 1149
    if-ltz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 1150
    :cond_1
    return-object p0
.end method

.method public static now()J
    .locals 2

    .line 1020
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    return-wide v0
.end method

.method private static oneHostAllowed(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    .line 1110
    const/4 v0, 0x0

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 1111
    :cond_0
    invoke-static {p0}, Lcom/noobjsk/capture/CapStore;->canonHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1112
    invoke-static {p1}, Lcom/noobjsk/capture/CapStore;->canonHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1113
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 1114
    :cond_1
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    return v2

    .line 1115
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    const/4 v0, 0x1

    :cond_4
    return v0

    .line 1113
    :cond_5
    :goto_0
    return v0

    .line 1110
    :cond_6
    :goto_1
    return v0
.end method

.method private static orderBy(I)Ljava/lang/String;
    .locals 1

    .line 828
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, " ORDER BY orig_size DESC, id DESC"

    return-object p0

    .line 829
    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string p0, " ORDER BY duration DESC, id DESC"

    return-object p0

    .line 833
    :cond_1
    const/4 v0, 0x3

    if-ne p0, v0, :cond_2

    .line 834
    const-string p0, " ORDER BY CASE WHEN status = 0 THEN 1 ELSE 0 END ASC, status DESC, id DESC"

    return-object p0

    .line 837
    :cond_2
    const-string p0, " ORDER BY id DESC"

    return-object p0
.end method

.method private park(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 4

    .line 148
    :try_start_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapStore;->pending:Ljava/util/LinkedHashMap;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 149
    :try_start_1
    iget-object v1, p0, Lcom/noobjsk/capture/CapStore;->pending:Ljava/util/LinkedHashMap;

    invoke-static {p1, p2}, Lcom/noobjsk/capture/CapStore;->pendKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x4

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p3, p2, v2

    .line 150
    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    const/4 p4, 0x1

    aput-object p3, p2, p4

    .line 151
    if-nez p5, :cond_0

    const-string p5, "text"

    :cond_0
    const/4 p3, 0x2

    aput-object p5, p2, p3

    .line 152
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    const/4 p5, 0x3

    aput-object p3, p2, p5

    .line 149
    invoke-virtual {v1, p1, p2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_prune
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result p1

    const/16 p2, 0x40

    if-le p1, p2, :goto_done

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_prune

    :goto_done
    .line 153
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 154
    :try_start_2
    sget p1, Lcom/noobjsk/capture/CapStore;->pendingParked:I

    add-int/2addr p1, p4

    sput p1, Lcom/noobjsk/capture/CapStore;->pendingParked:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 156
    goto :goto_0

    .line 153
    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 155
    :catchall_1
    move-exception p1

    .line 157
    :goto_0
    return-void
.end method

.method private static pendKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p0, :cond_0

    const-string p0, "GET"

    goto :goto_0

    :cond_0
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 142
    invoke-static {p1}, Lcom/noobjsk/capture/CapStore;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 141
    return-object p0
.end method

.method private static repairEmptyHosts(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 11

    .line 307
    nop

    .line 309
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "SELECT id,url FROM entries WHERE host IS NULL OR host=\'\' LIMIT 500"

    invoke-virtual {p0, v1, v0}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 311
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 312
    :cond_0
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_2

    .line 313
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    .line 314
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 315
    invoke-static {v2}, Lcom/noobjsk/capture/CapHook;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 316
    if-eqz v9, :cond_0

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_1

    goto :goto_0

    .line 317
    :cond_1
    new-array v3, v3, [Ljava/lang/Object;

    aput-object v9, v3, v6

    invoke-static {v2}, Lcom/noobjsk/capture/CapHook;->pathOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v5

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v3, v4

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 318
    goto :goto_0

    .line 319
    :cond_2
    const/4 v2, 0x0

    :goto_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v2, v7, :cond_3

    .line 320
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 322
    :try_start_1
    const-string v8, "UPDATE entries SET host=?, path=? WHERE id=?"

    new-array v9, v3, [Ljava/lang/Object;

    aget-object v10, v7, v6

    aput-object v10, v9, v6

    aget-object v10, v7, v5

    aput-object v10, v9, v5

    aget-object v7, v7, v4

    aput-object v7, v9, v4

    invoke-virtual {p0, v8, v9}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 325
    goto :goto_2

    .line 324
    :catchall_0
    move-exception v7

    .line 319
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 329
    :cond_3
    if-eqz v0, :cond_4

    goto :goto_3

    .line 327
    :catchall_1
    move-exception p0

    .line 329
    if-eqz v0, :cond_4

    :goto_3
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 331
    :cond_4
    return-void
.end method

.method private static searchClause(Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/StringBuilder;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 785
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 786
    :cond_0
    const-string v0, " AND (url LIKE ? OR path LIKE ? OR host LIKE ? OR resp_body LIKE ? OR req_body LIKE ?)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 788
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "%"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 789
    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 790
    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 791
    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 792
    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 793
    invoke-interface {p2, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 794
    return-void
.end method

.method private static str(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 934
    const-string v0, ""

    :try_start_0
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    .line 935
    if-gez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    return-object v0

    .line 936
    :catchall_0
    move-exception p0

    .line 937
    return-object v0
.end method

.method private static urlMatch()Ljava/lang/String;
    .locals 1

    .line 1141
    const-string v0, "url=? OR LOWER(url)=LOWER(?)"

    return-object v0
.end method


# virtual methods
.method public attachDom(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 9

    .line 598
    const-string v0, "text/html"

    const/4 v1, 0x0

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_6

    if-nez p2, :cond_0

    goto/16 :goto_2

    .line 599
    :cond_0
    nop

    .line 601
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SELECT id FROM entries WHERE ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 603
    invoke-static {}, Lcom/noobjsk/capture/CapStore;->urlMatch()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " OR url=?) AND rtype=\'document\' ORDER BY (resp_body IS NULL OR resp_body=\'\') DESC, id DESC LIMIT 1"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/String;

    .line 605
    invoke-static {p1}, Lcom/noobjsk/capture/CapStore;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v1

    const/4 v6, 0x1

    aput-object p1, v5, v6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x1

    if-le v7, v8, :cond_var_add

    add-int/lit8 v8, v7, -0x1

    invoke-virtual {p1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v7, 0x2f

    if-ne v8, v7, :cond_var_add

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    const/4 v8, 0x0

    invoke-virtual {p1, v8, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    goto :goto_var_done

    :cond_var_add
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v8, 0x2f

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    :goto_var_done
    const/4 v8, 0x2

    aput-object v7, v5, v8

    .line 601
    invoke-virtual {v3, v4, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 606
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 607
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    .line 608
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    const/high16 v5, 0x100000

    invoke-static {p1, v5}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 609
    new-instance v5, Landroid/content/ContentValues;

    invoke-direct {v5}, Landroid/content/ContentValues;-><init>()V

    .line 610
    const-string v7, "resp_body"

    invoke-virtual {p2, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 611
    const-string v7, "resp_body_b64"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 612
    const-string v7, "resp_src"

    const/4 v8, 0x3

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 613
    const-string v7, "size"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 614
    const-string v7, "orig_size"

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 615
    const-string v7, "truncated"

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-le p2, p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v5, v7, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 616
    const-string p1, "content_type"

    invoke-virtual {v5, p1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 617
    const-string p1, "mime"

    invoke-virtual {v5, p1, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 618
    const-string p1, "note"

    const-string p2, "post-render DOM snapshot (outerHTML), not wire bytes"

    invoke-virtual {v5, p1, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 619
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    const-string p2, "entries"

    const-string v0, "id=?"

    new-array v7, v6, [Ljava/lang/String;

    .line 620
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v7, v1

    .line 619
    invoke-virtual {p1, p2, v5, v0, v7}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 621
    if-lez p1, :cond_2

    const/4 v1, 0x1

    .line 625
    :cond_2
    if-eqz v2, :cond_3

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 621
    :cond_3
    return v1

    .line 625
    :cond_4
    if-eqz v2, :cond_5

    goto :goto_1

    .line 623
    :catchall_0
    move-exception p1

    .line 625
    if-eqz v2, :cond_5

    :goto_1
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 627
    :cond_5
    return v1

    .line 598
    :cond_6
    :goto_2
    return v1
.end method

.method public attachRequestBody(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 6

    .line 482
    const-string v5, "text"

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/noobjsk/capture/CapStore;->attachRequestBody(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public attachRequestBody(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Z
    .locals 0

    .line 492
    invoke-virtual/range {p0 .. p5}, Lcom/noobjsk/capture/CapStore;->attachRequestBody2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    return p2
.end method

.method public attachRequestBody2(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)I
    .locals 8

    .line 506
    const/4 v0, 0x0

    if-eqz p2, :cond_b

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 507
    :cond_0
    nop

    .line 509
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SELECT id FROM entries WHERE ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 511
    invoke-static {}, Lcom/noobjsk/capture/CapStore;->urlMatch()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") AND UPPER(method)=UPPER(?) AND req_body_state!=1 ORDER BY id DESC LIMIT 1"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/String;

    .line 513
    invoke-static {p2}, Lcom/noobjsk/capture/CapStore;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v0

    const/4 v5, 0x1

    aput-object p2, v4, v5

    if-nez p1, :cond_1

    const-string v6, "GET"

    goto :goto_0

    :cond_1
    move-object v6, p1

    :goto_0
    const/4 v7, 0x2

    aput-object v6, v4, v7

    .line 509
    invoke-virtual {v2, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 514
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 515
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide p1

    .line 516
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 517
    const-string v3, "req_body"

    invoke-virtual {v2, v3, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 518
    const-string p3, "req_body_b64"

    if-eqz p4, :cond_2

    const/4 p4, 0x1

    goto :goto_1

    :cond_2
    const/4 p4, 0x0

    :goto_1
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {v2, p3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 519
    const-string p3, "req_body_state"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {v2, p3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 520
    const-string p3, "req_body_enc"

    if-nez p5, :cond_3

    const-string p5, "text"

    :cond_3
    invoke-virtual {v2, p3, p5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 521
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p3

    const-string p4, "entries"

    const-string p5, "id=?"

    new-array v3, v5, [Ljava/lang/String;

    .line 522
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v3, v0

    .line 521
    invoke-virtual {p3, p4, v2, p5, v3}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    .line 523
    if-nez p1, :cond_5

    .line 524
    sget p1, Lcom/noobjsk/capture/CapStore;->attachMiss:I

    add-int/2addr p1, v5

    sput p1, Lcom/noobjsk/capture/CapStore;->attachMiss:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 525
    nop

    .line 543
    if-eqz v1, :cond_4

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 525
    :cond_4
    return v0

    .line 527
    :cond_5
    nop

    .line 543
    if-eqz v1, :cond_6

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 527
    :cond_6
    return v5

    .line 536
    :cond_7
    :try_start_1
    invoke-direct/range {p0 .. p5}, Lcom/noobjsk/capture/CapStore;->park(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 537
    nop

    .line 543
    if-eqz v1, :cond_8

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 537
    :cond_8
    return v7

    .line 538
    :catchall_0
    move-exception p1

    .line 539
    :try_start_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "attachRequestBody2: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ": "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 540
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/noobjsk/capture/CapStore;->lastError:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 541
    nop

    .line 543
    if-eqz v1, :cond_9

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 541
    :cond_9
    return v0

    .line 543
    :catchall_1
    move-exception p1

    if-eqz v1, :cond_a

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 544
    :cond_a
    throw p1

    .line 506
    :cond_b
    :goto_2
    return v0
.end method

.method public attachResponse(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Z)Z
    .locals 6

    .line 557
    const/4 v0, 0x0

    if-eqz p2, :cond_e

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 558
    :cond_0
    nop

    .line 560
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SELECT id, resp_src FROM entries WHERE ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 562
    invoke-static {}, Lcom/noobjsk/capture/CapStore;->urlMatch()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") AND UPPER(method)=UPPER(?) ORDER BY id DESC LIMIT 1"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/String;

    .line 564
    invoke-static {p2}, Lcom/noobjsk/capture/CapStore;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v0

    const/4 v5, 0x1

    aput-object p2, v4, v5

    if-nez p1, :cond_1

    const-string p1, "GET"

    :cond_1
    const/4 p2, 0x2

    aput-object p1, v4, p2

    .line 560
    invoke-virtual {v2, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 565
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p1

    if-eqz p1, :cond_c

    .line 566
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    .line 567
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 568
    if-ne p1, p2, :cond_3

    .line 588
    if-eqz v1, :cond_2

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 568
    :cond_2
    return v0

    .line 569
    :cond_3
    :try_start_1
    new-instance p1, Landroid/content/ContentValues;

    invoke-direct {p1}, Landroid/content/ContentValues;-><init>()V

    .line 570
    if-lez p3, :cond_4

    const-string v4, "status"

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p1, v4, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 571
    :cond_4
    if-eqz p4, :cond_5

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p3

    if-lez p3, :cond_5

    const-string p3, "resp_headers"

    invoke-virtual {p1, p3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 572
    :cond_5
    if-eqz p5, :cond_9

    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result p3

    if-lez p3, :cond_9

    .line 573
    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result p3

    const/high16 p4, 0x100000

    invoke-static {p3, p4}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 574
    const-string p4, "resp_body"

    invoke-virtual {p5, v0, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, p4, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 575
    const-string p4, "resp_body_b64"

    if-eqz p6, :cond_6

    const/4 v4, 0x1

    goto :goto_0

    :cond_6
    const/4 v4, 0x0

    :goto_0
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p1, p4, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 576
    const-string p4, "size"

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p1, p4, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 577
    const-string p4, "orig_size"

    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p1, p4, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 578
    const-string p4, "truncated"

    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result p5

    if-le p5, p3, :cond_7

    const/4 p3, 0x1

    goto :goto_1

    :cond_7
    const/4 p3, 0x0

    :goto_1
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p1, p4, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 579
    const-string p3, "is_binary"

    if-eqz p6, :cond_8

    const/4 p4, 0x1

    goto :goto_2

    :cond_8
    const/4 p4, 0x0

    :goto_2
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p1, p3, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 581
    :cond_9
    const-string p3, "resp_src"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p3, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 582
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p2

    const-string p3, "entries"

    const-string p4, "id=?"

    new-array p5, v5, [Ljava/lang/String;

    .line 583
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p6

    aput-object p6, p5, v0

    .line 582
    invoke-virtual {p2, p3, p1, p4, p5}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 584
    if-lez p1, :cond_a

    const/4 v0, 0x1

    .line 588
    :cond_a
    if-eqz v1, :cond_b

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 584
    :cond_b
    return v0

    .line 588
    :cond_c
    if-eqz v1, :cond_d

    goto :goto_3

    .line 586
    :catchall_0
    move-exception p1

    .line 588
    if-eqz v1, :cond_d

    :goto_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 590
    :cond_d
    return v0

    .line 557
    :cond_e
    :goto_4
    return v0
.end method

.method public clearAll()V
    .locals 2

    .line 999
    :try_start_0
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1000
    const-string v1, "DELETE FROM entries"

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 1001
    const-string v1, "DELETE FROM hosts"

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1003
    goto :goto_0

    .line 1002
    :catchall_0
    move-exception v0

    .line 1005
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const-string v1, "VACUUM"

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1007
    goto :goto_1

    .line 1006
    :catchall_1
    move-exception v0

    .line 1008
    :goto_1
    return-void
.end method

.method public countAll()I
    .locals 4

    .line 733
    nop

    .line 735
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "SELECT COUNT(*) FROM entries"

    invoke-virtual {v2, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 736
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 739
    if-eqz v1, :cond_0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 736
    :cond_0
    return v0

    .line 739
    :cond_1
    if-eqz v1, :cond_2

    goto :goto_0

    .line 737
    :catchall_0
    move-exception v2

    .line 739
    if-eqz v1, :cond_2

    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 741
    :cond_2
    return v0
.end method

.method public countBookmarked()I
    .locals 4

    .line 798
    nop

    .line 800
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "SELECT COUNT(*) FROM entries WHERE bookmark = 1"

    invoke-virtual {v2, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 802
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 805
    if-eqz v1, :cond_0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 802
    :cond_0
    return v0

    .line 805
    :cond_1
    if-eqz v1, :cond_2

    goto :goto_0

    .line 803
    :catchall_0
    move-exception v2

    .line 805
    if-eqz v1, :cond_2

    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 807
    :cond_2
    return v0
.end method

.method public countBookmarks()I
    .locals 4

    .line 671
    nop

    .line 673
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "SELECT COUNT(*) FROM entries WHERE bookmark=1"

    invoke-virtual {v2, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 675
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 678
    if-eqz v1, :cond_0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 675
    :cond_0
    return v0

    .line 678
    :cond_1
    if-eqz v1, :cond_2

    goto :goto_0

    .line 676
    :catchall_0
    move-exception v2

    .line 678
    if-eqz v1, :cond_2

    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 680
    :cond_2
    return v0
.end method

.method public countFiltered(Ljava/util/Set;ILjava/lang/String;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    .line 811
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " WHERE 1=1"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 812
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 813
    invoke-static {p1, p2, v0, v1}, Lcom/noobjsk/capture/CapStore;->filterClause(Ljava/util/Set;ILjava/lang/StringBuilder;Ljava/util/List;)V

    .line 814
    invoke-static {p3, v0, v1}, Lcom/noobjsk/capture/CapStore;->searchClause(Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/util/List;)V

    .line 815
    nop

    .line 817
    const/4 p1, 0x0

    const/4 p2, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SELECT COUNT(*) FROM entries"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v2, p1, [Ljava/lang/String;

    .line 818
    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    .line 817
    invoke-virtual {p3, v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p2

    .line 819
    invoke-interface {p2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-interface {p2, p1}, Landroid/database/Cursor;->getInt(I)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 822
    if-eqz p2, :cond_0

    invoke-interface {p2}, Landroid/database/Cursor;->close()V

    .line 819
    :cond_0
    return p1

    .line 822
    :cond_1
    if-eqz p2, :cond_2

    goto :goto_0

    .line 820
    :catchall_0
    move-exception p3

    .line 822
    if-eqz p2, :cond_2

    :goto_0
    invoke-interface {p2}, Landroid/database/Cursor;->close()V

    .line 824
    :cond_2
    return p1
.end method

.method public dbSize()J
    .locals 2

    .line 1012
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    .line 1013
    :catchall_0
    move-exception v0

    .line 1014
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public diagnostics()Ljava/lang/String;
    .locals 3

    .line 468
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "insertsFailed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/noobjsk/capture/CapStore;->insertsFailed:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " attachMiss="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/noobjsk/capture/CapStore;->attachMiss:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " parked="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/noobjsk/capture/CapStore;->pendingParked:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " drained="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/noobjsk/capture/CapStore;->pendingDrained:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 472
    sget-object v1, Lcom/noobjsk/capture/CapStore;->lastError:Ljava/lang/String;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/noobjsk/capture/CapStore;->lastError:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 473
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " | lastError="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/noobjsk/capture/CapStore;->lastError:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    :goto_0
    const-string v1, ""

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 468
    return-object v0
.end method

.method public distinctHosts()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 719
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 720
    nop

    .line 722
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "SELECT DISTINCT host FROM entries WHERE host <> \'\' ORDER BY host ASC"

    invoke-virtual {v2, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 724
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 727
    :cond_0
    if-eqz v1, :cond_1

    goto :goto_1

    .line 725
    :catchall_0
    move-exception v2

    .line 727
    if-eqz v1, :cond_1

    :goto_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 729
    :cond_1
    return-object v0
.end method

.method public get(J)Lcom/noobjsk/capture/CapStore$Entry;
    .locals 6

    .line 888
    nop

    .line 890
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "SELECT * FROM entries WHERE id=?"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/String;

    .line 891
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v4, p2

    .line 890
    invoke-virtual {v1, v2, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 892
    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 893
    new-instance v1, Lcom/noobjsk/capture/CapStore$Entry;

    invoke-direct {v1}, Lcom/noobjsk/capture/CapStore$Entry;-><init>()V

    .line 894
    const-string v2, "id"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    iput-wide v4, v1, Lcom/noobjsk/capture/CapStore$Entry;->id:J

    .line 895
    const-string v2, "ts"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    iput-wide v4, v1, Lcom/noobjsk/capture/CapStore$Entry;->ts:J

    .line 896
    const-string v2, "method"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    .line 897
    const-string v2, "url"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    .line 898
    const-string v2, "host"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    .line 899
    const-string v2, "path"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->path:Ljava/lang/String;

    .line 900
    const-string v2, "req_headers"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    .line 901
    const-string v2, "req_body"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    .line 902
    const-string v2, "req_body_b64"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    iput-boolean v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyB64:Z

    .line 903
    const-string v2, "req_body_state"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    iput v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    .line 904
    const-string v2, "req_body_enc"

    invoke-static {p1, v2}, Lcom/noobjsk/capture/CapStore;->str(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyEnc:Ljava/lang/String;

    .line 905
    const-string v2, "status"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    iput v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    .line 906
    const-string v2, "resp_headers"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->respHeaders:Ljava/lang/String;

    .line 907
    const-string v2, "resp_body"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    .line 908
    const-string v2, "resp_body_b64"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    iput-boolean v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->respBodyB64:Z

    .line 909
    const-string v2, "resp_src"

    invoke-static {p1, v2}, Lcom/noobjsk/capture/CapStore;->intOf(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->respSrc:I

    .line 910
    const-string v2, "content_type"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->contentType:Ljava/lang/String;

    .line 911
    const-string v2, "size"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    iput-wide v4, v1, Lcom/noobjsk/capture/CapStore$Entry;->size:J

    .line 912
    const-string v2, "orig_size"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    iput-wide v4, v1, Lcom/noobjsk/capture/CapStore$Entry;->origSize:J

    .line 913
    const-string v2, "duration"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    iput-wide v4, v1, Lcom/noobjsk/capture/CapStore$Entry;->duration:J

    .line 914
    const-string v2, "truncated"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x1

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    :goto_2
    iput-boolean v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->truncated:Z

    .line 915
    const-string v2, "is_binary"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x1

    goto :goto_3

    :cond_3
    const/4 v2, 0x0

    :goto_3
    iput-boolean v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->isBinary:Z

    .line 916
    const-string v2, "mime"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->mime:Ljava/lang/String;

    .line 917
    const-string v2, "rtype"

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->rtype:Ljava/lang/String;

    .line 918
    const-string v2, "bookmark"

    invoke-static {p1, v2}, Lcom/noobjsk/capture/CapStore;->intOf(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_4

    :cond_4
    const/4 v3, 0x0

    :goto_4
    iput-boolean v3, v1, Lcom/noobjsk/capture/CapStore$Entry;->bookmark:Z

    .line 919
    const-string p2, "ws_frames"

    invoke-static {p1, p2}, Lcom/noobjsk/capture/CapStore;->str(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, v1, Lcom/noobjsk/capture/CapStore$Entry;->wsFrames:Ljava/lang/String;

    .line 920
    const-string p2, "close_code"

    invoke-static {p1, p2}, Lcom/noobjsk/capture/CapStore;->intOf(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result p2

    iput p2, v1, Lcom/noobjsk/capture/CapStore$Entry;->closeCode:I

    .line 921
    const-string p2, "note"

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result p2

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, v1, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    .line 922
    const-string p2, "content_encoding"

    invoke-static {p1, p2}, Lcom/noobjsk/capture/CapStore;->str(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, v1, Lcom/noobjsk/capture/CapStore$Entry;->contentEncoding:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 923
    nop

    .line 927
    if-eqz p1, :cond_5

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 923
    :cond_5
    return-object v1

    .line 927
    :cond_6
    if-eqz p1, :cond_7

    goto :goto_6

    .line 925
    :catchall_0
    move-exception p2

    goto :goto_5

    :catchall_1
    move-exception p1

    move-object p1, v0

    .line 927
    :goto_5
    if-eqz p1, :cond_7

    :goto_6
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 929
    :cond_7
    return-object v0
.end method

.method public hostStats()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 955
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 956
    nop

    .line 958
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "SELECT host, COUNT(*) AS n, COALESCE(SUM(orig_size),0) AS b, COALESCE(SUM(CASE WHEN status=0 OR status>=400 THEN 1 ELSE 0 END),0) AS e FROM entries WHERE host <> \'\' GROUP BY host ORDER BY n DESC, host ASC"

    invoke-virtual {v2, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 964
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 965
    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    .line 966
    const/4 v3, 0x0

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 967
    const/4 v3, 0x1

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 968
    const/4 v3, 0x2

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 969
    const/4 v3, 0x3

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 965
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 974
    :cond_0
    if-eqz v1, :cond_1

    goto :goto_1

    .line 972
    :catchall_0
    move-exception v2

    .line 974
    if-eqz v1, :cond_1

    :goto_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 976
    :cond_1
    return-object v0
.end method

.method public hosts()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 702
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 703
    nop

    .line 705
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "SELECT host, count FROM hosts ORDER BY count DESC, host ASC"

    invoke-virtual {v2, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 707
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 708
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 712
    :cond_0
    if-eqz v1, :cond_1

    goto :goto_1

    .line 710
    :catchall_0
    move-exception v2

    .line 712
    if-eqz v1, :cond_1

    :goto_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 714
    :cond_1
    return-object v0
.end method

.method public insert(Lcom/noobjsk/capture/CapStore$Entry;)J
    .locals 10

    .line 402
    const-wide/16 v0, -0x1

    :try_start_0
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 405
    nop

    .line 406
    nop

    .line 408
    const/4 v3, 0x1

    :try_start_1
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 409
    const-string v5, "ts"

    iget-wide v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->ts:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 410
    const-string v5, "method"

    iget-object v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 411
    const-string v5, "url"

    iget-object v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    const-string v5, "host"

    iget-object v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 413
    const-string v5, "path"

    iget-object v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->path:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 414
    const-string v5, "req_headers"

    iget-object v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 415
    const-string v5, "req_body"

    iget-object v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 416
    const-string v5, "req_body_b64"

    iget-boolean v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyB64:Z

    const/4 v7, 0x0

    if-eqz v6, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 417
    const-string v5, "req_body_state"

    iget v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 418
    const-string v5, "req_body_enc"

    iget-object v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyEnc:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 419
    const-string v5, "status"

    iget v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 420
    const-string v5, "resp_headers"

    iget-object v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->respHeaders:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 421
    const-string v5, "resp_body"

    iget-object v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 422
    const-string v5, "resp_body_b64"

    iget-boolean v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->respBodyB64:Z

    if-eqz v6, :cond_1

    const/4 v6, 0x1

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    :goto_1
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 423
    const-string v5, "resp_src"

    iget v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->respSrc:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 424
    const-string v5, "content_type"

    iget-object v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->contentType:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 425
    const-string v5, "size"

    iget-wide v8, p1, Lcom/noobjsk/capture/CapStore$Entry;->size:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 426
    const-string v5, "orig_size"

    iget-wide v8, p1, Lcom/noobjsk/capture/CapStore$Entry;->origSize:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 427
    const-string v5, "duration"

    iget-wide v8, p1, Lcom/noobjsk/capture/CapStore$Entry;->duration:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 428
    const-string v5, "truncated"

    iget-boolean v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->truncated:Z

    if-eqz v6, :cond_2

    const/4 v6, 0x1

    goto :goto_2

    :cond_2
    const/4 v6, 0x0

    :goto_2
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 429
    const-string v5, "is_binary"

    iget-boolean v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->isBinary:Z

    if-eqz v6, :cond_3

    const/4 v6, 0x1

    goto :goto_3

    :cond_3
    const/4 v6, 0x0

    :goto_3
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 430
    const-string v5, "mime"

    iget-object v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->mime:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 431
    const-string v5, "rtype"

    iget-object v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->rtype:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 432
    const-string v5, "bookmark"

    iget-boolean v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->bookmark:Z

    if-eqz v6, :cond_4

    const/4 v6, 0x1

    goto :goto_4

    :cond_4
    const/4 v6, 0x0

    :goto_4
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 433
    const-string v5, "ws_frames"

    iget-object v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->wsFrames:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 434
    const-string v5, "close_code"

    iget v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->closeCode:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 435
    const-string v5, "content_encoding"

    iget-object v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->contentEncoding:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 436
    const-string v5, "note"

    iget-object v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 437
    const-string v5, "entries"

    const/4 v6, 0x0

    invoke-virtual {v2, v5, v6, v4}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v0

    .line 441
    const-wide/16 v4, 0x0

    cmp-long v6, v0, v4

    if-lez v6, :cond_5

    invoke-direct {p0, v2, v0, v1, p1}, Lcom/noobjsk/capture/CapStore;->drainPending(Landroid/database/sqlite/SQLiteDatabase;JLcom/noobjsk/capture/CapStore$Entry;)Z

    .line 444
    :cond_5
    const-string v4, "INSERT INTO hosts (host,count,last_ts) VALUES (?,1,?) ON CONFLICT(host) DO UPDATE SET count=count+1, last_ts=?"

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    aput-object v6, v5, v7

    iget-wide v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->ts:J

    .line 446
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v5, v3

    iget-wide v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->ts:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const/4 v7, 0x2

    aput-object v6, v5, v7

    .line 444
    invoke-virtual {v2, v4, v5}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 455
    goto :goto_5

    .line 447
    :catchall_0
    move-exception v4

    .line 452
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "insert("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object p1, p1, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v5, "): "

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 453
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v5, ": "

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/noobjsk/capture/CapStore;->lastError:Ljava/lang/String;

    .line 454
    sget p1, Lcom/noobjsk/capture/CapStore;->insertsFailed:I

    add-int/2addr p1, v3

    sput p1, Lcom/noobjsk/capture/CapStore;->insertsFailed:I

    .line 457
    :goto_5
    :try_start_2
    invoke-direct {p0, v2}, Lcom/noobjsk/capture/CapStore;->enforceCap(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 459
    goto :goto_6

    .line 458
    :catchall_1
    move-exception p1

    .line 460
    :goto_6
    return-wide v0

    .line 403
    :catchall_2
    move-exception p1

    .line 404
    return-wide v0
.end method

.method public insertWebSocket(Ljava/lang/String;Ljava/lang/String;IJ)J
    .locals 1

    .line 632
    new-instance v0, Lcom/noobjsk/capture/CapStore$Entry;

    invoke-direct {v0}, Lcom/noobjsk/capture/CapStore$Entry;-><init>()V

    .line 633
    iput-wide p4, v0, Lcom/noobjsk/capture/CapStore$Entry;->ts:J

    .line 634
    const-string p4, "WS"

    iput-object p4, v0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    .line 635
    iput-object p1, v0, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    .line 636
    invoke-static {p1}, Lcom/noobjsk/capture/CapHook;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    iput-object p4, v0, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    .line 637
    invoke-static {p1}, Lcom/noobjsk/capture/CapHook;->pathOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/noobjsk/capture/CapStore$Entry;->path:Ljava/lang/String;

    .line 638
    const-string p1, "websocket"

    iput-object p1, v0, Lcom/noobjsk/capture/CapStore$Entry;->rtype:Ljava/lang/String;

    .line 639
    const/16 p1, 0x65

    iput p1, v0, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    .line 640
    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    iput-object p2, v0, Lcom/noobjsk/capture/CapStore$Entry;->wsFrames:Ljava/lang/String;

    .line 641
    iput p3, v0, Lcom/noobjsk/capture/CapStore$Entry;->closeCode:I

    .line 642
    const/4 p1, 0x0

    iput p1, v0, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    .line 643
    iput p1, v0, Lcom/noobjsk/capture/CapStore$Entry;->respSrc:I

    .line 644
    const-string p1, "websocket: handshake + text frames (binary frames not recorded)"

    iput-object p1, v0, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    .line 645
    invoke-virtual {p0, v0}, Lcom/noobjsk/capture/CapStore;->insert(Lcom/noobjsk/capture/CapStore$Entry;)J

    move-result-wide p1

    return-wide p1
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 204
    const-string v0, "CREATE TABLE entries (id INTEGER PRIMARY KEY AUTOINCREMENT,ts INTEGER NOT NULL,method TEXT,url TEXT,host TEXT,path TEXT,req_headers TEXT,req_body TEXT,req_body_b64 INTEGER DEFAULT 0,req_body_state INTEGER DEFAULT 0,req_body_enc TEXT,status INTEGER DEFAULT 0,resp_headers TEXT,resp_body TEXT,resp_body_b64 INTEGER DEFAULT 0,resp_src INTEGER DEFAULT 0,content_type TEXT,size INTEGER DEFAULT 0,orig_size INTEGER DEFAULT 0,duration INTEGER DEFAULT 0,truncated INTEGER DEFAULT 0,is_binary INTEGER DEFAULT 0,mime TEXT,rtype TEXT,bookmark INTEGER DEFAULT 0,ws_frames TEXT,close_code INTEGER DEFAULT 0,content_encoding TEXT,note TEXT)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 235
    const-string v0, "CREATE INDEX idx_ts ON entries (ts DESC)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 236
    const-string v0, "CREATE INDEX idx_host ON entries (host)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 237
    const-string v0, "CREATE INDEX idx_bm ON entries (bookmark)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 238
    const-string v0, "CREATE TABLE hosts (host TEXT PRIMARY KEY,count INTEGER DEFAULT 0,last_ts INTEGER DEFAULT 0)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 243
    return-void
.end method

.method public onOpen(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    .line 289
    invoke-super {p0, p1}, Landroid/database/sqlite/SQLiteOpenHelper;->onOpen(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 290
    invoke-static {p1}, Lcom/noobjsk/capture/CapStore;->ensureColumns(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 291
    invoke-static {p1}, Lcom/noobjsk/capture/CapStore;->repairEmptyHosts(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 292
    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 2

    .line 252
    const/4 p3, 0x2

    const-string v0, "INTEGER DEFAULT 0"

    const-string v1, "TEXT"

    if-ge p2, p3, :cond_0

    .line 253
    const-string p3, "rtype"

    invoke-static {p1, p3, v1}, Lcom/noobjsk/capture/CapStore;->addCol(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    const-string p3, "req_body_state"

    invoke-static {p1, p3, v0}, Lcom/noobjsk/capture/CapStore;->addCol(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    :cond_0
    const/4 p3, 0x3

    if-ge p2, p3, :cond_1

    .line 257
    const-string p3, "req_body_enc"

    invoke-static {p1, p3, v1}, Lcom/noobjsk/capture/CapStore;->addCol(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    const-string p3, "resp_src"

    invoke-static {p1, p3, v0}, Lcom/noobjsk/capture/CapStore;->addCol(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    const-string p3, "bookmark"

    invoke-static {p1, p3, v0}, Lcom/noobjsk/capture/CapStore;->addCol(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    const-string p3, "ws_frames"

    invoke-static {p1, p3, v1}, Lcom/noobjsk/capture/CapStore;->addCol(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    const-string p3, "close_code"

    invoke-static {p1, p3, v0}, Lcom/noobjsk/capture/CapStore;->addCol(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    :try_start_0
    const-string p3, "CREATE INDEX IF NOT EXISTS idx_bm ON entries (bookmark)"

    invoke-virtual {p1, p3}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 265
    goto :goto_0

    .line 264
    :catchall_0
    move-exception p3

    .line 267
    :cond_1
    :goto_0
    const/4 p3, 0x4

    if-ge p2, p3, :cond_2

    .line 273
    const-string p2, "content_encoding"

    invoke-static {p1, p2, v1}, Lcom/noobjsk/capture/CapStore;->addCol(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    :cond_2
    return-void
.end method

.method public probe(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 1035
    const-string v0, "1"

    const-string v1, "000"

    if-nez p2, :cond_0

    return-object v1

    .line 1038
    :cond_0
    :try_start_0
    invoke-static {p2}, Lcom/noobjsk/capture/CapHook;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1041
    nop

    .line 1055
    const/4 v2, 0x0

    :try_start_1
    invoke-static {v1, p3}, Lcom/noobjsk/capture/CapStore;->hostAllowed(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1058
    goto :goto_0

    .line 1056
    :catchall_0
    move-exception p3

    .line 1057
    const/4 p3, 0x0

    .line 1059
    :goto_0
    if-nez p3, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "00"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    const-string p2, "h"

    goto :goto_2

    :cond_2
    :goto_1
    const-string p2, "e"

    :goto_2
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1060
    :cond_3
    nop

    .line 1062
    const/4 p3, 0x0

    :try_start_2
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SELECT req_body_state FROM entries WHERE UPPER(method)=UPPER(?) AND ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 1064
    invoke-static {}, Lcom/noobjsk/capture/CapStore;->urlMatch()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") ORDER BY id DESC LIMIT 1"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/String;

    .line 1066
    if-nez p1, :cond_4

    const-string p1, "GET"

    :cond_4
    aput-object p1, v4, v2

    invoke-static {p2}, Lcom/noobjsk/capture/CapStore;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v5, 0x1

    aput-object p1, v4, v5

    const/4 p1, 0x2

    aput-object p2, v4, p1

    .line 1062
    invoke-virtual {v1, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p3

    .line 1067
    invoke-interface {p3}, Landroid/database/Cursor;->moveToNext()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 1068
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-interface {p3, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1072
    if-eqz p3, :cond_5

    invoke-interface {p3}, Landroid/database/Cursor;->close()V

    .line 1068
    :cond_5
    return-object p1

    .line 1072
    :cond_6
    if-eqz p3, :cond_7

    goto :goto_3

    .line 1070
    :catchall_1
    move-exception p1

    .line 1072
    if-eqz p3, :cond_7

    :goto_3
    invoke-interface {p3}, Landroid/database/Cursor;->close()V

    .line 1074
    :cond_7
    const-string p1, "001"

    return-object p1

    .line 1039
    :catchall_2
    move-exception p1

    .line 1040
    return-object v1
.end method

.method public query(Ljava/util/Set;ILjava/lang/String;III)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/String;",
            "III)",
            "Ljava/util/List<",
            "Lcom/noobjsk/capture/CapStore$Entry;",
            ">;"
        }
    .end annotation

    .line 843
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " WHERE 1=1"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 844
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 845
    invoke-static {p1, p2, v0, v1}, Lcom/noobjsk/capture/CapStore;->filterClause(Ljava/util/Set;ILjava/lang/StringBuilder;Ljava/util/List;)V

    .line 846
    invoke-static {p3, v0, v1}, Lcom/noobjsk/capture/CapStore;->searchClause(Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/util/List;)V

    .line 847
    invoke-static {p5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 848
    invoke-static {p6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 849
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 850
    nop

    .line 852
    const/4 p2, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p3

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string p6, "SELECT id,ts,method,url,host,path,status,size,orig_size,duration,truncated,is_binary,content_type,mime,rtype,req_body_state,bookmark,resp_src FROM entries"

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p5

    .line 856
    invoke-static {p4}, Lcom/noobjsk/capture/CapStore;->orderBy(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string p5, " LIMIT ? OFFSET ?"

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const/4 p5, 0x0

    new-array p6, p5, [Ljava/lang/String;

    .line 857
    invoke-interface {v1, p6}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p6

    check-cast p6, [Ljava/lang/String;

    .line 852
    invoke-virtual {p3, p4, p6}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p2

    .line 858
    :goto_0
    invoke-interface {p2}, Landroid/database/Cursor;->moveToNext()Z

    move-result p3

    if-eqz p3, :cond_3

    .line 859
    new-instance p3, Lcom/noobjsk/capture/CapStore$Entry;

    invoke-direct {p3}, Lcom/noobjsk/capture/CapStore$Entry;-><init>()V

    .line 860
    invoke-interface {p2, p5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, p3, Lcom/noobjsk/capture/CapStore$Entry;->id:J

    .line 861
    const/4 p4, 0x1

    invoke-interface {p2, p4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, p3, Lcom/noobjsk/capture/CapStore$Entry;->ts:J

    .line 862
    const/4 p6, 0x2

    invoke-interface {p2, p6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p6

    iput-object p6, p3, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    .line 863
    const/4 p6, 0x3

    invoke-interface {p2, p6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p6

    iput-object p6, p3, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    .line 864
    const/4 p6, 0x4

    invoke-interface {p2, p6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p6

    iput-object p6, p3, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    .line 865
    const/4 p6, 0x5

    invoke-interface {p2, p6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p6

    iput-object p6, p3, Lcom/noobjsk/capture/CapStore$Entry;->path:Ljava/lang/String;

    .line 866
    const/4 p6, 0x6

    invoke-interface {p2, p6}, Landroid/database/Cursor;->getInt(I)I

    move-result p6

    iput p6, p3, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    .line 867
    const/4 p6, 0x7

    invoke-interface {p2, p6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, p3, Lcom/noobjsk/capture/CapStore$Entry;->size:J

    .line 868
    const/16 p6, 0x8

    invoke-interface {p2, p6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, p3, Lcom/noobjsk/capture/CapStore$Entry;->origSize:J

    .line 869
    const/16 p6, 0x9

    invoke-interface {p2, p6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    iput-wide v0, p3, Lcom/noobjsk/capture/CapStore$Entry;->duration:J

    .line 870
    const/16 p6, 0xa

    invoke-interface {p2, p6}, Landroid/database/Cursor;->getInt(I)I

    move-result p6

    if-eqz p6, :cond_0

    const/4 p6, 0x1

    goto :goto_1

    :cond_0
    const/4 p6, 0x0

    :goto_1
    iput-boolean p6, p3, Lcom/noobjsk/capture/CapStore$Entry;->truncated:Z

    .line 871
    const/16 p6, 0xb

    invoke-interface {p2, p6}, Landroid/database/Cursor;->getInt(I)I

    move-result p6

    if-eqz p6, :cond_1

    const/4 p6, 0x1

    goto :goto_2

    :cond_1
    const/4 p6, 0x0

    :goto_2
    iput-boolean p6, p3, Lcom/noobjsk/capture/CapStore$Entry;->isBinary:Z

    .line 872
    const/16 p6, 0xc

    invoke-interface {p2, p6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p6

    iput-object p6, p3, Lcom/noobjsk/capture/CapStore$Entry;->contentType:Ljava/lang/String;

    .line 873
    const/16 p6, 0xd

    invoke-interface {p2, p6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p6

    iput-object p6, p3, Lcom/noobjsk/capture/CapStore$Entry;->mime:Ljava/lang/String;

    .line 874
    const/16 p6, 0xe

    invoke-interface {p2, p6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p6

    iput-object p6, p3, Lcom/noobjsk/capture/CapStore$Entry;->rtype:Ljava/lang/String;

    .line 875
    const/16 p6, 0xf

    invoke-interface {p2, p6}, Landroid/database/Cursor;->getInt(I)I

    move-result p6

    iput p6, p3, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    .line 876
    const/16 p6, 0x10

    invoke-interface {p2, p6}, Landroid/database/Cursor;->getInt(I)I

    move-result p6

    if-eqz p6, :cond_2

    goto :goto_3

    :cond_2
    const/4 p4, 0x0

    :goto_3
    iput-boolean p4, p3, Lcom/noobjsk/capture/CapStore$Entry;->bookmark:Z

    .line 877
    const/16 p4, 0x11

    invoke-interface {p2, p4}, Landroid/database/Cursor;->getInt(I)I

    move-result p4

    iput p4, p3, Lcom/noobjsk/capture/CapStore$Entry;->respSrc:I

    .line 878
    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 879
    goto/16 :goto_0

    .line 882
    :cond_3
    if-eqz p2, :cond_4

    goto :goto_4

    .line 880
    :catchall_0
    move-exception p3

    .line 882
    if-eqz p2, :cond_4

    :goto_4
    invoke-interface {p2}, Landroid/database/Cursor;->close()V

    .line 884
    :cond_4
    return-object p1
.end method

.method public toggleBookmark(J)Z
    .locals 8

    .line 650
    nop

    .line 652
    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "SELECT bookmark FROM entries WHERE id=?"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/String;

    .line 654
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v0

    .line 652
    invoke-virtual {v2, v3, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 655
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 656
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 657
    :goto_0
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 658
    const-string v5, "bookmark"

    if-eqz v2, :cond_1

    const/4 v6, 0x1

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    :goto_1
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 659
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v5

    const-string v6, "entries"

    const-string v7, "id=?"

    new-array v4, v4, [Ljava/lang/String;

    .line 660
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v4, v0

    .line 659
    invoke-virtual {v5, v6, v3, v7, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 661
    nop

    .line 665
    if-eqz v1, :cond_2

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 661
    :cond_2
    return v2

    .line 665
    :cond_3
    if-eqz v1, :cond_4

    goto :goto_2

    .line 663
    :catchall_0
    move-exception p1

    .line 665
    if-eqz v1, :cond_4

    :goto_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 667
    :cond_4
    return v0
.end method

.method public totals()[J
    .locals 6

    .line 981
    nop

    .line 983
    const/4 v0, 0x3

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapStore;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    const-string v3, "SELECT COUNT(*), COALESCE(SUM(orig_size),0), COALESCE(SUM(CASE WHEN status=0 OR status>=400 THEN 1 ELSE 0 END),0) FROM entries"

    invoke-virtual {v2, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 987
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 988
    new-array v2, v0, [J

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    aput-wide v4, v2, v3

    const/4 v3, 0x1

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    aput-wide v4, v2, v3

    const/4 v3, 0x2

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    aput-wide v4, v2, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 992
    if-eqz v1, :cond_0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 988
    :cond_0
    return-object v2

    .line 992
    :cond_1
    if-eqz v1, :cond_2

    goto :goto_0

    .line 990
    :catchall_0
    move-exception v2

    .line 992
    if-eqz v1, :cond_2

    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 994
    :cond_2
    new-array v0, v0, [J

    fill-array-data v0, :array_0

    return-object v0

    nop

    :array_0
    .array-data 8
        0x0
        0x0
        0x0
    .end array-data
.end method
