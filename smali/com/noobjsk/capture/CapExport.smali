.class public Lcom/noobjsk/capture/CapExport;
.super Ljava/lang/Object;
.source "CapExport.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/noobjsk/capture/CapExport$Result;
    }
.end annotation


# static fields
.field private static final SECRET_HEADERS:[Ljava/lang/String;

.field private static final TS:Ljava/text/SimpleDateFormat;

.field private static zipMembers:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 50
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyyMMdd_HHmmss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    sput-object v0, Lcom/noobjsk/capture/CapExport;->TS:Ljava/text/SimpleDateFormat;

    .line 54
    const/4 v0, 0x0

    sput v0, Lcom/noobjsk/capture/CapExport;->zipMembers:I

    .line 57
    const-string v1, "cookie"

    const-string v2, "set-cookie"

    const-string v3, "authorization"

    const-string v4, "proxy-authorization"

    const-string v5, "x-auth-token"

    const-string v6, "x-api-key"

    const-string v7, "x-csrf-token"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/noobjsk/capture/CapExport;->SECRET_HEADERS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendReqBody(Ljava/lang/StringBuilder;Lcom/noobjsk/capture/CapStore$Entry;)V
    .locals 2

    .line 427
    iget v0, p1, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p1, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    .line 428
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 429
    const-string v0, "\n--- request body (captured, NOT replayed; encoding="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p1, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyEnc:Ljava/lang/String;

    .line 430
    invoke-static {v1}, Lcom/noobjsk/capture/CapExport;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ") ---\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 431
    iget-object p1, p1, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 432
    :cond_0
    iget v0, p1, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    if-ne v0, v1, :cond_1

    .line 433
    const-string p1, "\n--- request body (captured, empty) ---\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 434
    :cond_1
    const-string v0, "POST"

    iget-object v1, p1, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "PUT"

    iget-object v1, p1, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "PATCH"

    iget-object p1, p1, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 435
    :cond_2
    const-string p1, "\n--- request body ---\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 436
    const-string p1, "(not captured: the WebView API does not expose request bodies "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 437
    const-string p1, "and the JS bridge did not see this request)\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 439
    :cond_3
    :goto_0
    return-void
.end method

.method public static export(Landroid/content/Context;Ljava/util/Set;ILjava/lang/String;)Lcom/noobjsk/capture/CapExport$Result;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/String;",
            ")",
            "Lcom/noobjsk/capture/CapExport$Result;"
        }
    .end annotation

    .line 143
    const/4 v4, 0x0

    const/4 v5, -0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    invoke-static/range {v0 .. v5}, Lcom/noobjsk/capture/CapExport;->export(Landroid/content/Context;Ljava/util/Set;ILjava/lang/String;Ljava/io/File;I)Lcom/noobjsk/capture/CapExport$Result;

    move-result-object p0

    return-object p0
.end method

.method public static export(Landroid/content/Context;Ljava/util/Set;ILjava/lang/String;Ljava/io/File;I)Lcom/noobjsk/capture/CapExport$Result;
    .locals 35
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "I)",
            "Lcom/noobjsk/capture/CapExport$Result;"
        }
    .end annotation

    .line 156
    move-object/from16 v0, p4

    const-string v8, "_"

    const-string v9, "Noob_JSK Capture"

    const-string v10, "version"

    new-instance v11, Lcom/noobjsk/capture/CapExport$Result;

    invoke-direct {v11}, Lcom/noobjsk/capture/CapExport$Result;-><init>()V

    .line 157
    new-instance v12, Lcom/noobjsk/capture/CapPrefs;

    move-object/from16 v13, p0

    invoke-direct {v12, v13}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    .line 158
    invoke-static/range {p0 .. p0}, Lcom/noobjsk/capture/CapStore;->get(Landroid/content/Context;)Lcom/noobjsk/capture/CapStore;

    move-result-object v14

    .line 160
    invoke-virtual {v12}, Lcom/noobjsk/capture/CapPrefs;->redact()Z

    move-result v15

    .line 161
    invoke-virtual {v12}, Lcom/noobjsk/capture/CapPrefs;->exHar()Z

    move-result v7

    .line 162
    invoke-virtual {v12}, Lcom/noobjsk/capture/CapPrefs;->exTxt()Z

    move-result v6

    .line 163
    invoke-virtual {v12}, Lcom/noobjsk/capture/CapPrefs;->exRaw()Z

    move-result v5

    .line 164
    invoke-virtual {v12}, Lcom/noobjsk/capture/CapPrefs;->exBookmarksOnly()Z

    move-result v4

    .line 165
    iput-boolean v15, v11, Lcom/noobjsk/capture/CapExport$Result;->redacted:Z

    .line 167
    const/16 v16, 0x0

    const v17, 0x186a0

    const/16 v18, 0x0

    move-object v1, v14

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v19, v4

    move-object/from16 v4, p3

    move/from16 v20, v5

    move/from16 v5, v16

    move/from16 v21, v6

    move/from16 v6, v17

    move v13, v7

    move/from16 v7, v18

    invoke-virtual/range {v1 .. v7}, Lcom/noobjsk/capture/CapStore;->query(Ljava/util/Set;ILjava/lang/String;III)Ljava/util/List;

    move-result-object v1

    .line 169
    move/from16 v2, v19

    if-eqz v2, :cond_2

    .line 170
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 171
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/noobjsk/capture/CapStore$Entry;

    .line 172
    iget-boolean v5, v4, Lcom/noobjsk/capture/CapStore$Entry;->bookmark:Z

    if-eqz v5, :cond_0

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 173
    :cond_0
    goto :goto_0

    .line 174
    :cond_1
    move-object v1, v3

    .line 176
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    iput v3, v11, Lcom/noobjsk/capture/CapExport$Result;->count:I

    .line 177
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 178
    if-eqz v2, :cond_3

    .line 179
    const-string v0, "No bookmarked captures match the current filter."

    goto :goto_1

    .line 180
    :cond_3
    const-string v0, "No captures match the current filter."

    :goto_1
    iput-object v0, v11, Lcom/noobjsk/capture/CapExport$Result;->error:Ljava/lang/String;

    .line 181
    return-object v11

    .line 183
    :cond_4
    const/4 v3, 0x0

    sput v3, Lcom/noobjsk/capture/CapExport;->zipMembers:I

    .line 185
    invoke-static/range {p0 .. p0}, Lcom/noobjsk/capture/CapStorage;->resolve(Landroid/content/Context;)Lcom/noobjsk/capture/CapStorage$Target;

    move-result-object v4

    .line 186
    const-string v5, ": "

    const/4 v6, 0x1

    if-eqz v0, :cond_8

    .line 196
    invoke-static/range {p4 .. p4}, Lcom/noobjsk/capture/CapStorage;->ensureWritable(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    .line 197
    if-nez v4, :cond_6

    .line 198
    new-instance v4, Lcom/noobjsk/capture/CapStorage$Target;

    invoke-direct {v4}, Lcom/noobjsk/capture/CapStorage$Target;-><init>()V

    .line 199
    iput-object v0, v4, Lcom/noobjsk/capture/CapStorage$Target;->dir:Ljava/io/File;

    .line 200
    iput-boolean v6, v4, Lcom/noobjsk/capture/CapStorage$Target;->isPublic:Z

    .line 201
    if-gez p5, :cond_5

    const/4 v0, 0x1

    goto :goto_2

    :cond_5
    move/from16 v0, p5

    :goto_2
    iput v0, v4, Lcom/noobjsk/capture/CapStorage$Target;->why:I

    goto :goto_3

    .line 203
    :cond_6
    invoke-static/range {p0 .. p0}, Lcom/noobjsk/capture/CapStorage;->resolve(Landroid/content/Context;)Lcom/noobjsk/capture/CapStorage$Target;

    move-result-object v7

    .line 204
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v7, Lcom/noobjsk/capture/CapStorage$Target;->detail:Ljava/lang/String;

    .line 205
    iget-boolean v3, v7, Lcom/noobjsk/capture/CapStorage$Target;->isPublic:Z

    if-eqz v3, :cond_7

    .line 208
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lcom/noobjsk/capture/CapStorage$Target;->detail:Ljava/lang/String;

    .line 212
    :cond_7
    move-object v4, v7

    :cond_8
    :goto_3
    iget-object v0, v4, Lcom/noobjsk/capture/CapStorage$Target;->dir:Ljava/io/File;

    if-nez v0, :cond_9

    .line 213
    const-string v0, "no writable folder available"

    iput-object v0, v11, Lcom/noobjsk/capture/CapExport$Result;->error:Ljava/lang/String;

    .line 214
    return-object v11

    .line 216
    :cond_9
    invoke-virtual {v4}, Lcom/noobjsk/capture/CapStorage$Target;->explain()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/noobjsk/capture/CapExport$Result;->dirNote:Ljava/lang/String;

    .line 217
    iget-object v0, v4, Lcom/noobjsk/capture/CapStorage$Target;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/noobjsk/capture/CapExport$Result;->dirPath:Ljava/lang/String;

    .line 218
    iget-boolean v0, v4, Lcom/noobjsk/capture/CapStorage$Target;->isPublic:Z

    iput-boolean v0, v11, Lcom/noobjsk/capture/CapExport$Result;->isPublic:Z

    .line 219
    iget v0, v4, Lcom/noobjsk/capture/CapStorage$Target;->why:I

    iput v0, v11, Lcom/noobjsk/capture/CapExport$Result;->why:I

    .line 220
    iget-object v0, v4, Lcom/noobjsk/capture/CapStorage$Target;->dir:Ljava/io/File;

    invoke-static {v0}, Lcom/noobjsk/capture/CapStorage;->writeReadme(Ljava/io/File;)V

    .line 222
    sget-object v0, Lcom/noobjsk/capture/CapExport;->TS:Ljava/text/SimpleDateFormat;

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 223
    invoke-virtual {v12}, Lcom/noobjsk/capture/CapPrefs;->pattern()Ljava/lang/String;

    move-result-object v3

    .line 224
    if-eqz v3, :cond_a

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_b

    :cond_a
    const-string v3, "noobjsk_capture_{ts}"

    .line 225
    :cond_b
    const-string v6, "{ts}"

    invoke-virtual {v3, v6, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/noobjsk/capture/CapExport;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 226
    new-instance v6, Ljava/io/File;

    iget-object v4, v4, Lcom/noobjsk/capture/CapStorage$Target;->dir:Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v12, ".zip"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 228
    nop

    .line 230
    :try_start_0
    new-instance v7, Ljava/util/zip/ZipOutputStream;

    new-instance v12, Ljava/io/FileOutputStream;

    invoke-direct {v12, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v7, v12}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_d

    .line 231
    :try_start_1
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "export_"

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "/"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 233
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_c

    .line 234
    nop

    .line 235
    nop

    .line 237
    move-object/from16 v18, v5

    :try_start_2
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 238
    nop

    .line 240
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_b

    const/16 v17, 0x1

    add-int/lit8 v0, v0, -0x1

    const-wide/16 v22, 0x0

    move/from16 v19, v2

    move-object/from16 p5, v3

    move-object/from16 p4, v6

    move-wide/from16 v2, v22

    move v6, v0

    move-object/from16 v22, v11

    const/4 v0, 0x0

    const/4 v11, 0x0

    :goto_4
    if-ltz v6, :cond_19

    .line 241
    :try_start_3
    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v23

    move-object/from16 v24, v1

    move-object/from16 v1, v23

    check-cast v1, Lcom/noobjsk/capture/CapStore$Entry;

    .line 242
    move-object/from16 v23, v9

    move-object/from16 v25, v10

    iget-wide v9, v1, Lcom/noobjsk/capture/CapStore$Entry;->id:J

    invoke-virtual {v14, v9, v10}, Lcom/noobjsk/capture/CapStore;->get(J)Lcom/noobjsk/capture/CapStore$Entry;

    move-result-object v1

    .line 243
    if-nez v1, :cond_c

    move-wide/from16 v28, v2

    move-object v1, v5

    move/from16 v17, v6

    move-object/from16 v33, v7

    move/from16 v31, v11

    move-object v2, v12

    move v7, v13

    move-object/from16 v26, v14

    move v5, v15

    move/from16 v11, v20

    move/from16 v3, v21

    const/16 v16, 0x0

    move-object/from16 v21, v8

    goto/16 :goto_d

    .line 244
    :cond_c
    add-int/lit8 v9, v0, 0x1

    .line 245
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v10, "%04d"

    move/from16 v17, v6

    move-object/from16 v26, v14

    const/4 v14, 0x1

    new-array v6, v14, [Ljava/lang/Object;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v27

    const/16 v16, 0x0

    aput-object v27, v6, v16

    invoke-static {v0, v10, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 246
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v6, v1, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-static {v6}, Lcom/noobjsk/capture/CapExport;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v6, v1, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    invoke-static {v6}, Lcom/noobjsk/capture/CapExport;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 247
    move v6, v15

    iget-wide v14, v1, Lcom/noobjsk/capture/CapStore$Entry;->size:J

    add-long/2addr v2, v14

    .line 249
    iget-object v14, v1, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    invoke-static {v14}, Lcom/noobjsk/capture/CapExport;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v6}, Lcom/noobjsk/capture/CapExport;->redactHeaders(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v14

    .line 250
    iget-object v15, v1, Lcom/noobjsk/capture/CapStore$Entry;->respHeaders:Ljava/lang/String;

    invoke-static {v15}, Lcom/noobjsk/capture/CapExport;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v6}, Lcom/noobjsk/capture/CapExport;->redactHeaders(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v15
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 253
    const-string v10, ".txt"

    move-wide/from16 v28, v2

    const-string v2, "entries/"

    move/from16 v3, v21

    if-eqz v3, :cond_14

    .line 254
    move-object/from16 v21, v8

    :try_start_4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 255
    move/from16 v30, v9

    const-string v9, "=== REQUEST ===\n"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 256
    iget-object v9, v1, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move/from16 v31, v11

    const/16 v11, 0x20

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v11, v1, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const/16 v11, 0xa

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 257
    const-string v9, "time:     "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    move-object v11, v5

    move/from16 v32, v6

    iget-wide v5, v1, Lcom/noobjsk/capture/CapStore$Entry;->ts:J

    invoke-static {v5, v6}, Lcom/noobjsk/capture/CapExport;->fmtDate(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 258
    const-string v5, "host:     "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v1, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 259
    const-string v5, "path:     "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v1, Lcom/noobjsk/capture/CapStore$Entry;->path:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 260
    const-string v5, "type:     "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v1, Lcom/noobjsk/capture/CapStore$Entry;->rtype:Ljava/lang/String;

    invoke-static {v6}, Lcom/noobjsk/capture/CapExport;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0xa

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 261
    const-string v5, "duration: "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object v9, v11

    move-object v6, v12

    iget-wide v11, v1, Lcom/noobjsk/capture/CapStore$Entry;->duration:J

    invoke-virtual {v5, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v11, " ms\n"

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 262
    const-string v5, "\n--- request headers ---\n"

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 263
    invoke-static {v8, v1}, Lcom/noobjsk/capture/CapExport;->appendReqBody(Ljava/lang/StringBuilder;Lcom/noobjsk/capture/CapStore$Entry;)V

    .line 265
    const-string v5, "\n=== RESPONSE ===\n"

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 266
    const-string v5, "status:       "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v11, v1, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v11, 0xa

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 267
    const-string v5, "content-type: "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v11, v1, Lcom/noobjsk/capture/CapStore$Entry;->contentType:Ljava/lang/String;

    invoke-static {v11}, Lcom/noobjsk/capture/CapExport;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v11, 0xa

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 268
    const-string v5, "body source:  "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v11, v1, Lcom/noobjsk/capture/CapStore$Entry;->respSrc:I

    invoke-static {v11}, Lcom/noobjsk/capture/CapExport;->srcLabel(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v11, 0xa

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 269
    const-string v5, "size:         "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-wide v11, v1, Lcom/noobjsk/capture/CapStore$Entry;->origSize:J

    invoke-virtual {v5, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v11, " bytes"

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 270
    iget-boolean v5, v1, Lcom/noobjsk/capture/CapStore$Entry;->truncated:Z

    if-eqz v5, :cond_d

    const-string v5, " (TRUNCATED to "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-wide v11, v1, Lcom/noobjsk/capture/CapStore$Entry;->size:J

    invoke-virtual {v5, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v11, 0x29

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 271
    :cond_d
    const/16 v5, 0xa

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 272
    iget-boolean v5, v1, Lcom/noobjsk/capture/CapStore$Entry;->isBinary:Z

    if-eqz v5, :cond_e

    const-string v5, "body:         BINARY (stored as base64)\n"

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 273
    :cond_e
    iget-object v5, v1, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    if-eqz v5, :cond_f

    iget-object v5, v1, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_f

    .line 274
    const-string v5, "note:         "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v11, v1, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v11, 0xa

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 276
    :cond_f
    iget-boolean v5, v1, Lcom/noobjsk/capture/CapStore$Entry;->bookmark:Z

    if-eqz v5, :cond_10

    const-string v5, "bookmark:     yes\n"

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 277
    :cond_10
    const-string v5, "\n--- response headers ---\n"

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 278
    iget-object v5, v1, Lcom/noobjsk/capture/CapStore$Entry;->wsFrames:Ljava/lang/String;

    if-eqz v5, :cond_11

    iget-object v5, v1, Lcom/noobjsk/capture/CapStore$Entry;->wsFrames:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_11

    .line 279
    const-string v5, "\n--- websocket frames (close "

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v11, v1, Lcom/noobjsk/capture/CapStore$Entry;->closeCode:I

    .line 280
    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v11, ") ---\n"

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 281
    iget-object v5, v1, Lcom/noobjsk/capture/CapStore$Entry;->wsFrames:Ljava/lang/String;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v11, 0xa

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 283
    :cond_11
    iget-object v5, v1, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    if-eqz v5, :cond_13

    iget-object v5, v1, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_13

    .line 284
    const-string v5, "\n--- response body ---\n"

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 285
    iget-boolean v5, v1, Lcom/noobjsk/capture/CapStore$Entry;->isBinary:Z

    if-eqz v5, :cond_12

    iget-object v5, v1, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    goto :goto_5

    :cond_12
    iget-object v5, v1, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    iget-object v11, v1, Lcom/noobjsk/capture/CapStore$Entry;->contentType:Ljava/lang/String;

    invoke-static {v5, v11}, Lcom/noobjsk/capture/Ui;->pretty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_5
    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 286
    const/16 v5, 0xa

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 288
    :cond_13
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v5, v8}, Lcom/noobjsk/capture/CapExport;->putText(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_7

    .line 405
    :catchall_0
    move-exception v0

    move-object/from16 v2, p4

    move-object v4, v7

    :goto_6
    move-object/from16 v1, v22

    goto/16 :goto_17

    .line 253
    :cond_14
    move/from16 v32, v6

    move-object/from16 v21, v8

    move/from16 v30, v9

    move/from16 v31, v11

    move-object v6, v12

    move-object v9, v5

    .line 292
    :goto_7
    const-string v5, ".body"

    const-string v8, "bodies/"

    move/from16 v11, v20

    if-eqz v11, :cond_15

    :try_start_5
    iget-object v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    if-eqz v12, :cond_15

    iget-object v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_15

    .line 293
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    move-object/from16 v20, v9

    iget-object v9, v1, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    invoke-static {v7, v12, v9}, Lcom/noobjsk/capture/CapExport;->putText(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_8

    .line 292
    :cond_15
    move-object/from16 v20, v9

    .line 297
    :goto_8
    :try_start_6
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    .line 298
    const-string v12, "id"
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    move-object/from16 v34, v6

    move-object/from16 v33, v7

    :try_start_7
    iget-wide v6, v1, Lcom/noobjsk/capture/CapStore$Entry;->id:J

    invoke-virtual {v9, v12, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 299
    const-string v6, "time"

    move v7, v13

    iget-wide v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->ts:J

    invoke-static {v12, v13}, Lcom/noobjsk/capture/CapExport;->fmtDate(J)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 300
    const-string v6, "ts_ms"

    iget-wide v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->ts:J

    invoke-virtual {v9, v6, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 301
    const-string v6, "method"

    iget-object v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v9, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 302
    const-string v6, "url"

    iget-object v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    invoke-virtual {v9, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 303
    const-string v6, "host"

    iget-object v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    invoke-virtual {v9, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 304
    const-string v6, "path"

    iget-object v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->path:Ljava/lang/String;

    invoke-virtual {v9, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 305
    const-string v6, "resource_type"

    iget-object v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->rtype:Ljava/lang/String;

    invoke-static {v12}, Lcom/noobjsk/capture/CapExport;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 306
    const-string v6, "status"

    iget v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    invoke-virtual {v9, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 307
    const-string v6, "duration_ms"

    iget-wide v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->duration:J

    invoke-virtual {v9, v6, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 308
    const-string v6, "content_type"

    iget-object v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->contentType:Ljava/lang/String;

    invoke-static {v12}, Lcom/noobjsk/capture/CapExport;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 309
    const-string v6, "size_bytes"

    iget-wide v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->origSize:J

    invoke-virtual {v9, v6, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 310
    const-string v6, "stored_bytes"

    iget-wide v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->size:J

    invoke-virtual {v9, v6, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 311
    const-string v6, "truncated"

    iget-boolean v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->truncated:Z

    invoke-virtual {v9, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 312
    const-string v6, "binary"

    iget-boolean v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->isBinary:Z

    invoke-virtual {v9, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 313
    const-string v6, "bookmark"

    iget-boolean v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->bookmark:Z

    invoke-virtual {v9, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 314
    const-string v6, "request_body_state"

    iget v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    invoke-virtual {v9, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 315
    const-string v6, "request_body_encoding"

    iget-object v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyEnc:Ljava/lang/String;

    invoke-static {v12}, Lcom/noobjsk/capture/CapExport;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 316
    const-string v6, "response_body_source"

    iget v12, v1, Lcom/noobjsk/capture/CapStore$Entry;->respSrc:I

    invoke-static {v12}, Lcom/noobjsk/capture/CapExport;->srcLabel(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v6, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 317
    const-string v6, "request_headers"

    invoke-virtual {v9, v6, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 318
    const-string v6, "response_headers"

    invoke-virtual {v9, v6, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 319
    const-string v6, "entry_file"
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    const-string v12, ""

    if-eqz v3, :cond_16

    :try_start_8
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_9

    :cond_16
    move-object v2, v12

    :goto_9
    invoke-virtual {v9, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 320
    const-string v2, "raw_body_file"

    if-eqz v11, :cond_17

    iget-object v6, v1, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    if-eqz v6, :cond_17

    iget-object v6, v1, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    .line 321
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_17

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_a

    :cond_17
    nop

    .line 320
    :goto_a
    invoke-virtual {v9, v2, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 322
    invoke-virtual {v9}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v2, v34

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v5, 0xa

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 325
    if-eqz v7, :cond_18

    .line 327
    move/from16 v5, v32

    :try_start_9
    invoke-static {v1, v5}, Lcom/noobjsk/capture/CapExport;->harEntry(Lcom/noobjsk/capture/CapStore$Entry;Z)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    move-object/from16 v1, v20

    :try_start_a
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 330
    goto :goto_c

    .line 328
    :catchall_1
    move-exception v0

    goto :goto_b

    :catchall_2
    move-exception v0

    move-object/from16 v1, v20

    .line 329
    :goto_b
    add-int/lit8 v0, v31, 0x1

    move/from16 v31, v0

    move/from16 v0, v30

    goto :goto_d

    .line 325
    :cond_18
    move-object/from16 v1, v20

    move/from16 v5, v32

    .line 240
    :goto_c
    move/from16 v0, v30

    :goto_d
    add-int/lit8 v6, v17, -0x1

    move-object v12, v2

    move v15, v5

    move v13, v7

    move/from16 v20, v11

    move-object/from16 v8, v21

    move-object/from16 v9, v23

    move-object/from16 v10, v25

    move-object/from16 v14, v26

    move/from16 v11, v31

    move-object/from16 v7, v33

    move-object v5, v1

    move/from16 v21, v3

    move-object/from16 v1, v24

    move-wide/from16 v2, v28

    goto/16 :goto_4

    .line 405
    :catchall_3
    move-exception v0

    goto :goto_e

    :catchall_4
    move-exception v0

    move-object/from16 v33, v7

    :goto_e
    move-object/from16 v2, p4

    move-object/from16 v1, v22

    move-object/from16 v4, v33

    goto/16 :goto_17

    .line 335
    :cond_19
    move-object v1, v5

    move-object/from16 v33, v7

    move-object/from16 v23, v9

    move-object/from16 v25, v10

    move/from16 v31, v11

    move v7, v13

    move v5, v15

    move/from16 v11, v20

    const/16 v16, 0x0

    move-wide v8, v2

    move-object v2, v12

    move/from16 v3, v21

    :try_start_b
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 336
    const-string v10, "tool"

    move-object/from16 v12, v23

    invoke-virtual {v6, v10, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 337
    const/4 v10, 0x3

    move-object/from16 v13, v25

    invoke-virtual {v6, v13, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 338
    const-string v10, "package"

    const-string v14, "com.noobjsk.browse"

    invoke-virtual {v6, v10, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 339
    const-string v10, "exported_at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-static {v14, v15}, Lcom/noobjsk/capture/CapExport;->fmtDate(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v10, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 340
    const-string v10, "entry_count"

    invoke-virtual {v6, v10, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 341
    const-string v0, "total_body_bytes"

    invoke-virtual {v6, v0, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 342
    const-string v0, "format"

    const-string v8, "entries/ per capture + index.jsonl + capture.har (HAR 1.2) + bodies/ raw"

    invoke-virtual {v6, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 344
    const-string v0, "body_cap_bytes"

    const/high16 v8, 0x100000

    invoke-virtual {v6, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 345
    const-string v0, "store_cap_bytes"

    const-wide/32 v8, 0xc800000

    invoke-virtual {v6, v0, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 346
    const-string v0, "options"

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    const-string v9, "har"

    .line 347
    invoke-virtual {v8, v9, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "per_entry_text"

    .line 348
    invoke-virtual {v8, v9, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v3

    const-string v8, "raw_bodies"

    .line 349
    invoke-virtual {v3, v8, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v3

    const-string v8, "bookmarks_only"

    .line 350
    move/from16 v9, v19

    invoke-virtual {v3, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v3

    const-string v8, "filename_pattern"

    .line 351
    move-object/from16 v9, p5

    invoke-virtual {v3, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    .line 346
    invoke-virtual {v6, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 352
    const-string v0, "redaction"

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "enabled"

    .line 353
    invoke-virtual {v3, v8, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v3

    const-string v5, "headers"

    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V

    const-string v9, "Cookie"

    .line 355
    invoke-virtual {v8, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v8

    const-string v9, "Set-Cookie"

    invoke-virtual {v8, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v8

    const-string v9, "Authorization"

    invoke-virtual {v8, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v8

    const-string v9, "Proxy-Authorization"

    .line 356
    invoke-virtual {v8, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v8

    const-string v9, "X-Auth-Token"

    invoke-virtual {v8, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v8

    const-string v9, "X-Api-Key"

    .line 357
    invoke-virtual {v8, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v8

    const-string v9, "X-Csrf-Token"

    invoke-virtual {v8, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v8

    .line 354
    invoke-virtual {v3, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    .line 352
    invoke-virtual {v6, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 358
    const-string v0, "request_body_note"

    const-string v3, "Bodies come from the XHR/fetch bridge. request_body_state: 0=not captured, 1=captured (never replayed), 2=unavailable at the API level. request_body_encoding: text|form|base64|blob-meta|none."

    invoke-virtual {v6, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 362
    const-string v0, "response_body_note"

    const-string v3, "response_body_source: wire=our anonymous re-fetch, bridge=the real body the page received, dom=post-render outerHTML snapshot (not wire bytes)."

    invoke-virtual {v6, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 366
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_a

    .line 367
    if-eqz p1, :cond_1a

    .line 368
    :try_start_c
    invoke-interface/range {p1 .. p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    goto :goto_f

    .line 370
    :cond_1a
    :try_start_d
    const-string v3, "host_filter"

    invoke-virtual {v6, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 371
    const-string v0, "host_filter_mode"

    invoke-static/range {p2 .. p2}, Lcom/noobjsk/capture/CapPrefs;->modeLabel(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 372
    const-string v0, "host_filter_active"
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    if-eqz p1, :cond_1b

    :try_start_e
    invoke-interface/range {p1 .. p1}, Ljava/util/Set;->isEmpty()Z

    move-result v3
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    if-nez v3, :cond_1b

    const/4 v3, 0x1

    goto :goto_10

    :cond_1b
    const/4 v3, 0x0

    :goto_10
    :try_start_f
    invoke-virtual {v6, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 373
    const-string v0, "search"

    invoke-static/range {p3 .. p3}, Lcom/noobjsk/capture/CapExport;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 374
    const-string v0, "warning"

    const-string v3, "Captured traffic may contain credentials, tokens and personal data. Handle and store this archive accordingly."

    invoke-virtual {v6, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "manifest.json"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x2

    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v5
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_a

    move-object/from16 v6, v33

    :try_start_10
    invoke-static {v6, v0, v5}, Lcom/noobjsk/capture/CapExport;->putText(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "index.jsonl"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v0, v2}, Lcom/noobjsk/capture/CapExport;->putText(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    .line 380
    if-eqz v7, :cond_1d

    .line 381
    :try_start_11
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 382
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 383
    const-string v5, "1.2"

    invoke-virtual {v2, v13, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 384
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 385
    const-string v7, "name"

    invoke-virtual {v5, v7, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 386
    const-string v7, "3"

    invoke-virtual {v5, v13, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 387
    const-string v7, "creator"

    invoke-virtual {v2, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 388
    const-string v5, "entries"

    invoke-virtual {v2, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 389
    const-string v5, "log"

    invoke-virtual {v0, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 390
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "capture.har"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v2, v0}, Lcom/noobjsk/capture/CapExport;->putText(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    .line 391
    if-nez v31, :cond_1c

    .line 392
    :try_start_12
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " HAR entries"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_5

    goto :goto_11

    .line 405
    :catchall_5
    move-exception v0

    move-object/from16 v2, p4

    move-object v4, v6

    goto/16 :goto_6

    .line 393
    :cond_1c
    :try_start_13
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " HAR entries ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v31

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " skipped)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_6

    :goto_11
    move-object/from16 v1, v22

    :try_start_14
    iput-object v0, v1, Lcom/noobjsk/capture/CapExport$Result;->harNote:Ljava/lang/String;

    .line 394
    goto :goto_12

    .line 405
    :catchall_6
    move-exception v0

    move-object/from16 v1, v22

    goto :goto_13

    .line 395
    :cond_1d
    move-object/from16 v1, v22

    const-string v0, "HAR disabled in export options"

    iput-object v0, v1, Lcom/noobjsk/capture/CapExport$Result;->harNote:Ljava/lang/String;

    .line 398
    :goto_12
    invoke-virtual {v6}, Ljava/util/zip/ZipOutputStream;->finish()V

    .line 399
    invoke-virtual {v6}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_8

    .line 400
    nop

    .line 401
    move-object/from16 v2, p4

    :try_start_15
    iput-object v2, v1, Lcom/noobjsk/capture/CapExport$Result;->file:Ljava/io/File;

    .line 402
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    iput-wide v3, v1, Lcom/noobjsk/capture/CapExport$Result;->bytes:J

    .line 403
    sget v0, Lcom/noobjsk/capture/CapExport;->zipMembers:I

    iput v0, v1, Lcom/noobjsk/capture/CapExport$Result;->fileCount:I
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_7

    .line 404
    return-object v1

    .line 405
    :catchall_7
    move-exception v0

    goto :goto_16

    :catchall_8
    move-exception v0

    :goto_13
    move-object/from16 v2, p4

    goto :goto_15

    :catchall_9
    move-exception v0

    move-object/from16 v2, p4

    move-object/from16 v1, v22

    goto :goto_15

    :catchall_a
    move-exception v0

    move-object/from16 v2, p4

    move-object/from16 v1, v22

    move-object/from16 v6, v33

    goto :goto_15

    :catchall_b
    move-exception v0

    goto :goto_14

    :catchall_c
    move-exception v0

    move-object/from16 v18, v5

    :goto_14
    move-object v2, v6

    move-object v6, v7

    move-object v1, v11

    :goto_15
    move-object v4, v6

    goto :goto_17

    :catchall_d
    move-exception v0

    move-object/from16 v18, v5

    move-object v2, v6

    move-object v1, v11

    :goto_16
    const/4 v4, 0x0

    .line 406
    :goto_17
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v5, v18

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/noobjsk/capture/CapExport$Result;->error:Ljava/lang/String;

    .line 407
    if-eqz v4, :cond_1e

    .line 409
    :try_start_16
    invoke-virtual {v4}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_e

    .line 411
    goto :goto_18

    .line 410
    :catchall_e
    move-exception v0

    .line 413
    :cond_1e
    :goto_18
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 414
    :cond_1f
    return-object v1
.end method

.method public static exportDir(Landroid/content/Context;)Ljava/io/File;
    .locals 0

    .line 104
    invoke-static {p0}, Lcom/noobjsk/capture/CapStorage;->resolve(Landroid/content/Context;)Lcom/noobjsk/capture/CapStorage$Target;

    move-result-object p0

    iget-object p0, p0, Lcom/noobjsk/capture/CapStorage$Target;->dir:Ljava/io/File;

    return-object p0
.end method

.method private static fmtDate(J)Ljava/lang/String;
    .locals 3

    .line 82
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd\'T\'HH:mm:ss.SSS\'Z\'"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 83
    const-string v1, "UTC"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 84
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static harEntry(Lcom/noobjsk/capture/CapStore$Entry;Z)Lorg/json/JSONObject;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 443
    move-object/from16 v0, p0

    move/from16 v1, p1

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 444
    iget-wide v3, v0, Lcom/noobjsk/capture/CapStore$Entry;->ts:J

    invoke-static {v3, v4}, Lcom/noobjsk/capture/CapExport;->fmtDate(J)Ljava/lang/String;

    move-result-object v3

    const-string v4, "startedDateTime"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 445
    iget-wide v3, v0, Lcom/noobjsk/capture/CapStore$Entry;->duration:J

    const-wide/16 v5, 0x0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    const-string v7, "time"

    invoke-virtual {v2, v7, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 447
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 448
    iget-object v4, v0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-static {v4}, Lcom/noobjsk/capture/CapExport;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "method"

    invoke-virtual {v3, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 449
    iget-object v4, v0, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    invoke-static {v4}, Lcom/noobjsk/capture/CapExport;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "url"

    invoke-virtual {v3, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 450
    const-string v4, "httpVersion"

    const-string v7, "HTTP/1.1"

    invoke-virtual {v3, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 451
    iget-object v8, v0, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    invoke-static {v8, v1}, Lcom/noobjsk/capture/CapExport;->harHeaders(Ljava/lang/String;Z)Lorg/json/JSONArray;

    move-result-object v8

    const-string v9, "headers"

    invoke-virtual {v3, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 452
    iget-object v8, v0, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    invoke-static {v8}, Lcom/noobjsk/capture/CapExport;->harQuery(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    const-string v10, "queryString"

    invoke-virtual {v3, v10, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 453
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V

    const-string v10, "cookies"

    invoke-virtual {v3, v10, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 454
    const-string v8, "headersSize"

    const/4 v11, -0x1

    invoke-virtual {v3, v8, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 455
    new-instance v12, Lorg/json/JSONObject;

    invoke-direct {v12}, Lorg/json/JSONObject;-><init>()V

    .line 456
    iget v13, v0, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    const/4 v14, 0x1

    const-string v15, "mimeType"

    const-string v5, "text"

    const-string v6, "comment"

    const-string v11, ""

    if-ne v13, v14, :cond_0

    iget-object v13, v0, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    if-eqz v13, :cond_0

    .line 457
    const-string v13, "application/octet-stream"

    invoke-virtual {v12, v15, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 458
    iget-object v13, v0, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    invoke-virtual {v12, v5, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 459
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "encoding="

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    iget-object v14, v0, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyEnc:Ljava/lang/String;

    invoke-static {v14}, Lcom/noobjsk/capture/CapExport;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "; captured, not replayed"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v6, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_0

    .line 461
    :cond_0
    invoke-virtual {v12, v15, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 462
    invoke-virtual {v12, v5, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 464
    const-string v13, "request body not captured"

    invoke-virtual {v12, v6, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 466
    :goto_0
    const-string v13, "postData"

    invoke-virtual {v3, v13, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 467
    iget-object v12, v0, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    if-nez v12, :cond_1

    const/4 v12, -0x1

    goto :goto_1

    :cond_1
    iget-object v12, v0, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    :goto_1
    const-string v13, "bodySize"

    invoke-virtual {v3, v13, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 468
    const-string v12, "request"

    invoke-virtual {v2, v12, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 470
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 471
    iget v12, v0, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    if-nez v12, :cond_2

    const/4 v12, 0x0

    goto :goto_2

    :cond_2
    iget v12, v0, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    :goto_2
    const-string v14, "status"

    invoke-virtual {v3, v14, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 472
    const-string v12, "statusText"

    invoke-virtual {v3, v12, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 473
    invoke-virtual {v3, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 474
    iget-object v4, v0, Lcom/noobjsk/capture/CapStore$Entry;->respHeaders:Ljava/lang/String;

    invoke-static {v4, v1}, Lcom/noobjsk/capture/CapExport;->harHeaders(Ljava/lang/String;Z)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v3, v9, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 475
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v3, v10, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 476
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 477
    const-string v4, "size"

    iget-wide v9, v0, Lcom/noobjsk/capture/CapStore$Entry;->origSize:J

    invoke-virtual {v1, v4, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 478
    iget-object v4, v0, Lcom/noobjsk/capture/CapStore$Entry;->contentType:Ljava/lang/String;

    invoke-static {v4}, Lcom/noobjsk/capture/CapExport;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v15, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 479
    iget-boolean v4, v0, Lcom/noobjsk/capture/CapStore$Entry;->isBinary:Z

    if-eqz v4, :cond_3

    .line 480
    iget-object v4, v0, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    invoke-static {v4}, Lcom/noobjsk/capture/CapExport;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 481
    const-string v4, "encoding"

    const-string v5, "base64"

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_3

    .line 483
    :cond_3
    iget-object v4, v0, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    invoke-static {v4}, Lcom/noobjsk/capture/CapExport;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 485
    :goto_3
    iget-boolean v4, v0, Lcom/noobjsk/capture/CapStore$Entry;->truncated:Z

    if-eqz v4, :cond_4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "truncated to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v9, v0, Lcom/noobjsk/capture/CapStore$Entry;->size:J

    invoke-virtual {v4, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " bytes"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 486
    :cond_4
    const-string v4, "content"

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 487
    const-string v1, "redirectURL"

    invoke-virtual {v3, v1, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 488
    const/4 v1, -0x1

    invoke-virtual {v3, v8, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 489
    iget-wide v4, v0, Lcom/noobjsk/capture/CapStore$Entry;->origSize:J

    invoke-virtual {v3, v13, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 490
    iget v1, v0, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    if-nez v1, :cond_5

    iget-object v1, v0, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    invoke-static {v1}, Lcom/noobjsk/capture/CapExport;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 491
    :cond_5
    const-string v1, "response"

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 493
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 494
    const-string v3, "beforeRequest"

    sget-object v4, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 495
    const-string v3, "afterRequest"

    sget-object v4, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 496
    const-string v3, "cache"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 498
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 499
    const-string v3, "send"

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 500
    iget-wide v7, v0, Lcom/noobjsk/capture/CapStore$Entry;->duration:J

    const-wide/16 v9, 0x0

    invoke-static {v9, v10, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    const-string v3, "wait"

    invoke-virtual {v1, v3, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 501
    const-string v3, "receive"

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 502
    const-string v3, "timings"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 504
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Lcom/noobjsk/capture/CapStore$Entry;->rtype:Ljava/lang/String;

    invoke-static {v3}, Lcom/noobjsk/capture/CapExport;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " | body:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, v0, Lcom/noobjsk/capture/CapStore$Entry;->respSrc:I

    .line 505
    invoke-static {v3}, Lcom/noobjsk/capture/CapExport;->srcLabel(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 506
    iget-boolean v3, v0, Lcom/noobjsk/capture/CapStore$Entry;->bookmark:Z

    if-eqz v3, :cond_6

    const-string v3, " | bookmarked"

    goto :goto_4

    :cond_6
    move-object v3, v11

    :goto_4
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 507
    iget-object v3, v0, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    if-eqz v3, :cond_7

    iget-object v3, v0, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_7

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " | "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v0, v0, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    :cond_7
    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 504
    invoke-virtual {v2, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 508
    return-object v2
.end method

.method private static harHeaders(Ljava/lang/String;Z)Lorg/json/JSONArray;
    .locals 7

    .line 513
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 514
    if-nez p0, :cond_0

    return-object v0

    .line 515
    :cond_0
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 516
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_5

    .line 517
    aget-object v3, p0, v2

    .line 518
    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 519
    :cond_1
    const/16 v4, 0x3a

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 520
    if-gtz v4, :cond_2

    goto :goto_1

    .line 522
    :cond_2
    :try_start_0
    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 523
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 524
    if-eqz p1, :cond_3

    invoke-static {v5}, Lcom/noobjsk/capture/CapExport;->isSecret(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v3, "[REDACTED]"

    .line 525
    :cond_3
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 526
    const-string v6, "name"

    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 527
    const-string v5, "value"

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 528
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 530
    goto :goto_1

    .line 529
    :catchall_0
    move-exception v3

    .line 516
    :cond_4
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 532
    :cond_5
    return-object v0
.end method

.method private static harQuery(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 9

    .line 537
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 538
    if-nez p0, :cond_0

    return-object v0

    .line 539
    :cond_0
    const/16 v1, 0x3f

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 540
    if-ltz v1, :cond_6

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v1, v2, :cond_1

    goto :goto_3

    .line 541
    :cond_1
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 542
    const/16 v1, 0x23

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 543
    const/4 v2, 0x0

    if-ltz v1, :cond_2

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 544
    :cond_2
    const-string v1, "&"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 545
    const/4 v1, 0x0

    :goto_0
    array-length v3, p0

    if-ge v1, v3, :cond_5

    .line 546
    aget-object v3, p0, v1

    .line 547
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_3

    goto :goto_2

    .line 548
    :cond_3
    const/16 v4, 0x3d

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 550
    :try_start_0
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 551
    const-string v6, "value"

    const-string v7, "name"

    if-lez v4, :cond_4

    .line 552
    :try_start_1
    invoke-virtual {v3, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 553
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 555
    :cond_4
    invoke-virtual {v5, v7, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 556
    const-string v3, ""

    invoke-virtual {v5, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 558
    :goto_1
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 560
    goto :goto_2

    .line 559
    :catchall_0
    move-exception v3

    .line 545
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 562
    :cond_5
    return-object v0

    .line 540
    :cond_6
    :goto_3
    return-object v0
.end method

.method private static isSecret(Ljava/lang/String;)Z
    .locals 5

    .line 108
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 109
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    .line 110
    sget-object v1, Lcom/noobjsk/capture/CapExport;->SECRET_HEADERS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 111
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 p0, 0x1

    return p0

    .line 110
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 113
    :cond_2
    return v0
.end method

.method private static nz(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 566
    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    return-object p0
.end method

.method private static putText(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 570
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 571
    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 572
    const-string p1, "UTF-8"

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 573
    const/4 p2, 0x0

    array-length v0, p1

    invoke-virtual {p0, p1, p2, v0}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    .line 574
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 575
    sget p0, Lcom/noobjsk/capture/CapExport;->zipMembers:I

    add-int/lit8 p0, p0, 0x1

    sput p0, Lcom/noobjsk/capture/CapExport;->zipMembers:I

    .line 576
    return-void
.end method

.method private static redactHeaders(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 5

    .line 118
    if-eqz p1, :cond_4

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_2

    .line 119
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 120
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 121
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_3

    .line 122
    aget-object v2, p0, v1

    .line 123
    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    .line 124
    if-lez v3, :cond_1

    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/noobjsk/capture/CapExport;->isSecret(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 125
    invoke-virtual {v2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": [REDACTED]"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 127
    :cond_1
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    :goto_1
    array-length v2, p0

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_2

    const/16 v2, 0xa

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 121
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 131
    :cond_3
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 118
    :cond_4
    :goto_2
    return-object p0
.end method

.method private static safe(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 88
    const-string v0, "unknown"

    if-nez p0, :cond_0

    return-object v0

    .line 89
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 90
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_6

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/16 v4, 0x3c

    if-ge v3, v4, :cond_6

    .line 91
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 92
    const/16 v4, 0x61

    if-lt v3, v4, :cond_1

    const/16 v4, 0x7a

    if-le v3, v4, :cond_5

    :cond_1
    const/16 v4, 0x41

    if-lt v3, v4, :cond_2

    const/16 v4, 0x5a

    if-le v3, v4, :cond_5

    :cond_2
    const/16 v4, 0x30

    if-lt v3, v4, :cond_3

    const/16 v4, 0x39

    if-le v3, v4, :cond_5

    :cond_3
    const/16 v4, 0x2e

    if-eq v3, v4, :cond_5

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_4

    goto :goto_1

    .line 96
    :cond_4
    const/16 v3, 0x5f

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 94
    :cond_5
    :goto_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 90
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 99
    :cond_6
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_7

    goto :goto_3

    :cond_7
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    return-object v0
.end method

.method public static shareIntent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;
    .locals 1

    .line 580
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0

    .line 581
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.SEND"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 582
    const-string v0, "application/zip"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 583
    const-string v0, "android.intent.extra.STREAM"

    invoke-virtual {p1, v0, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 584
    const-string p0, "android.intent.extra.SUBJECT"

    const-string v0, "Noob_JSK capture export"

    invoke-virtual {p1, p0, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 585
    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 587
    :try_start_0
    const-string p0, "Share capture archive"

    invoke-static {p1, p0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 588
    :catchall_0
    move-exception p0

    .line 589
    return-object p1
.end method

.method static srcLabel(I)Ljava/lang/String;
    .locals 1

    .line 420
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, "wire"

    return-object p0

    .line 421
    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string p0, "bridge"

    return-object p0

    .line 422
    :cond_1
    const/4 v0, 0x3

    if-ne p0, v0, :cond_2

    const-string p0, "dom"

    return-object p0

    .line 423
    :cond_2
    const-string p0, "none"

    return-object p0
.end method
