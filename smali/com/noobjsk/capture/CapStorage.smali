.class public final Lcom/noobjsk/capture/CapStorage;
.super Ljava/lang/Object;
.source "CapStorage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/noobjsk/capture/CapStorage$Target;
    }
.end annotation


# static fields
.field public static final FOLDER:Ljava/lang/String; = "Noob_JSK"

.field public static final WHY_CUSTOM:I = 0x0

.field public static final WHY_FALLBACK_API23:I = 0x3

.field public static final WHY_FALLBACK_API30:I = 0x2

.field public static final WHY_FALLBACK_CUSTOM_BAD:I = 0x5

.field public static final WHY_FALLBACK_PRE23:I = 0x4

.field public static final WHY_PUBLIC:I = 0x1


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    return-void
.end method

.method public static allFilesIntent(Landroid/content/Context;)Landroid/content/Intent;
    .locals 4

    .line 256
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const-string v2, "package:"

    if-lt v0, v1, :cond_0

    .line 258
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 259
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 260
    return-object v0

    .line 261
    :catchall_0
    move-exception v0

    .line 264
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object v0

    .line 265
    :catchall_1
    move-exception v0

    .line 271
    :cond_0
    :try_start_2
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 272
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 271
    return-object v0

    .line 273
    :catchall_2
    move-exception p0

    .line 274
    const/4 p0, 0x0

    return-object p0
.end method

.method private static ensureReason(Ljava/io/File;)Ljava/lang/String;
    .locals 3

    .line 237
    if-nez p0, :cond_0

    :try_start_0
    const-string p0, "no path"

    return-object p0

    .line 238
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_2

    .line 239
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "cannot write"

    goto :goto_0

    :cond_1
    const-string p0, "cannot create directory"

    :goto_0
    return-object p0

    .line 241
    :cond_2
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_3

    const-string p0, "path is not a directory"

    return-object p0

    .line 242
    :cond_3
    new-instance v0, Ljava/io/File;

    const-string v1, ".nj_write_probe"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 243
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 244
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/io/OutputStream;->write(I)V

    .line 245
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    .line 246
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result p0

    if-nez p0, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->deleteOnExit()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 247
    :cond_4
    const/4 p0, 0x0

    return-object p0

    .line 248
    :catchall_0
    move-exception p0

    .line 249
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 250
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_5

    const-string p0, ""

    goto :goto_1

    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 249
    return-object p0
.end method

.method public static ensureWritable(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    .line 231
    invoke-static {p0}, Lcom/noobjsk/capture/CapStorage;->ensureReason(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static fallbackDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 132
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 133
    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    .line 134
    :cond_0
    new-instance p0, Ljava/io/File;

    const-string v1, "captures"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 135
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 136
    :cond_1
    return-object p0
.end method

.method public static folderBytes(Ljava/io/File;)J
    .locals 6

    .line 370
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_3

    .line 371
    :cond_0
    nop

    .line 373
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 374
    if-nez p0, :cond_1

    return-wide v0

    .line 375
    :cond_1
    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, p0, v3

    .line 376
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-static {v4}, Lcom/noobjsk/capture/CapStorage;->folderBytes(Ljava/io/File;)J

    move-result-wide v4

    goto :goto_1

    :cond_2
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    add-long/2addr v0, v4

    .line 375
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 379
    :cond_3
    goto :goto_2

    .line 378
    :catchall_0
    move-exception p0

    .line 380
    :goto_2
    return-wide v0

    .line 370
    :cond_4
    :goto_3
    return-wide v0
.end method

.method public static folderFiles(Ljava/io/File;)I
    .locals 2

    .line 385
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 387
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 388
    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    array-length v0, p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    return v0

    .line 389
    :catchall_0
    move-exception p0

    .line 390
    return v0

    .line 385
    :cond_2
    :goto_1
    return v0
.end method

.method public static hasAllFiles(Landroid/content/Context;)Z
    .locals 4

    .line 72
    const/4 v0, 0x0

    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    .line 73
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result p0

    return p0

    .line 75
    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    const/4 v3, 0x1

    if-lt v1, v2, :cond_2

    .line 76
    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 80
    :cond_2
    return v3

    .line 81
    :catchall_0
    move-exception p0

    .line 82
    return v0
.end method

.method public static openFolder(Landroid/app/Activity;Ljava/io/File;)Ljava/lang/String;
    .locals 1

    .line 320
    invoke-static {p0, p1}, Lcom/noobjsk/capture/CapStorage;->openFolderIntent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;

    move-result-object p1

    .line 321
    const-string v0, "no file manager available"

    if-nez p1, :cond_0

    return-object v0

    .line 323
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 324
    const-string p0, ""
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 327
    :catchall_0
    move-exception p0

    .line 328
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 325
    :catch_0
    move-exception p0

    .line 326
    return-object v0
.end method

.method public static openFolderIntent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;
    .locals 3

    .line 290
    if-eqz p1, :cond_2

    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 291
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 292
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    .line 293
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    .line 292
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 294
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 295
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "primary:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    const-string p1, "Noob_JSK"

    :cond_1
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 296
    const-string v0, "com.android.externalstorage.documents"

    invoke-static {v0, p1}, Landroid/provider/DocumentsContract;->buildDocumentUri(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 298
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 299
    const-string v1, "vnd.android.document/directory"

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 300
    const p1, 0x10000001

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 302
    return-object v0

    .line 304
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 305
    :cond_2
    nop

    .line 311
    :goto_0
    :try_start_1
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.APPLICATION_DETAILS_SETTINGS"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 312
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-direct {p1, v0, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 311
    return-object p1

    .line 313
    :catchall_1
    move-exception p0

    .line 314
    const/4 p0, 0x0

    return-object p0
.end method

.method public static publicDir()Ljava/io/File;
    .locals 4

    .line 122
    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    .line 123
    if-nez v1, :cond_0

    return-object v0

    .line 124
    :cond_0
    new-instance v2, Ljava/io/File;

    const-string v3, "Noob_JSK"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    .line 125
    :catchall_0
    move-exception v1

    .line 126
    return-object v0
.end method

.method public static requestAccess(Landroid/app/Activity;)Z
    .locals 5

    .line 95
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    const/4 v1, 0x0

    :try_start_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    const/4 v4, 0x1

    if-lt v2, v3, :cond_2

    .line 96
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    if-eqz v0, :cond_0

    return v1

    .line 97
    :cond_0
    invoke-static {p0}, Lcom/noobjsk/capture/CapStorage;->allFilesIntent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0

    .line 98
    if-nez v0, :cond_1

    return v1

    .line 99
    :cond_1
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 100
    return v4

    .line 102
    :cond_2
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x17

    if-lt v2, v3, :cond_4

    .line 103
    invoke-virtual {p0, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_3

    .line 106
    return v1

    .line 108
    :cond_3
    new-array v2, v4, [Ljava/lang/String;

    aput-object v0, v2, v1

    const/16 v0, 0xfa1

    invoke-virtual {p0, v2, v0}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 111
    return v4

    .line 113
    :cond_4
    return v1

    .line 114
    :catchall_0
    move-exception p0

    .line 115
    return v1
.end method

.method public static resolve(Landroid/content/Context;)Lcom/noobjsk/capture/CapStorage$Target;
    .locals 8

    .line 186
    new-instance v0, Lcom/noobjsk/capture/CapStorage$Target;

    invoke-direct {v0}, Lcom/noobjsk/capture/CapStorage$Target;-><init>()V

    .line 187
    new-instance v1, Lcom/noobjsk/capture/CapPrefs;

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    .line 190
    invoke-virtual {v1}, Lcom/noobjsk/capture/CapPrefs;->saveDir()Ljava/lang/String;

    move-result-object v1

    .line 191
    const-string v2, ": "

    const/4 v3, 0x5

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v1, :cond_1

    .line 192
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 193
    invoke-static {v6}, Lcom/noobjsk/capture/CapStorage;->ensureReason(Ljava/io/File;)Ljava/lang/String;

    move-result-object v7

    .line 194
    if-nez v7, :cond_0

    .line 195
    iput-object v6, v0, Lcom/noobjsk/capture/CapStorage$Target;->dir:Ljava/io/File;

    .line 196
    iput-boolean v5, v0, Lcom/noobjsk/capture/CapStorage$Target;->isPublic:Z

    .line 197
    iput v4, v0, Lcom/noobjsk/capture/CapStorage$Target;->why:I

    .line 198
    return-object v0

    .line 200
    :cond_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/noobjsk/capture/CapStorage$Target;->detail:Ljava/lang/String;

    .line 201
    iput v3, v0, Lcom/noobjsk/capture/CapStorage$Target;->why:I

    .line 205
    :cond_1
    invoke-static {}, Lcom/noobjsk/capture/CapStorage;->publicDir()Ljava/io/File;

    move-result-object v1

    .line 206
    if-eqz v1, :cond_3

    invoke-static {p0}, Lcom/noobjsk/capture/CapStorage;->hasAllFiles(Landroid/content/Context;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 207
    invoke-static {v1}, Lcom/noobjsk/capture/CapStorage;->ensureReason(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    .line 208
    if-nez v6, :cond_2

    .line 209
    iput-object v1, v0, Lcom/noobjsk/capture/CapStorage$Target;->dir:Ljava/io/File;

    .line 210
    iput-boolean v5, v0, Lcom/noobjsk/capture/CapStorage$Target;->isPublic:Z

    .line 211
    iput v5, v0, Lcom/noobjsk/capture/CapStorage$Target;->why:I

    .line 212
    return-object v0

    .line 214
    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/noobjsk/capture/CapStorage$Target;->detail:Ljava/lang/String;

    .line 218
    :cond_3
    invoke-static {p0}, Lcom/noobjsk/capture/CapStorage;->fallbackDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 219
    iput-object p0, v0, Lcom/noobjsk/capture/CapStorage$Target;->dir:Ljava/io/File;

    .line 220
    iput-boolean v4, v0, Lcom/noobjsk/capture/CapStorage$Target;->isPublic:Z

    .line 221
    iget p0, v0, Lcom/noobjsk/capture/CapStorage$Target;->why:I

    if-eq p0, v3, :cond_6

    .line 222
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt p0, v1, :cond_4

    const/4 p0, 0x2

    iput p0, v0, Lcom/noobjsk/capture/CapStorage$Target;->why:I

    goto :goto_0

    .line 223
    :cond_4
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt p0, v1, :cond_5

    const/4 p0, 0x3

    iput p0, v0, Lcom/noobjsk/capture/CapStorage$Target;->why:I

    goto :goto_0

    .line 224
    :cond_5
    const/4 p0, 0x4

    iput p0, v0, Lcom/noobjsk/capture/CapStorage$Target;->why:I

    .line 226
    :cond_6
    :goto_0
    return-object v0
.end method

.method public static writeReadme(Ljava/io/File;)V
    .locals 5

    .line 338
    if-nez p0, :cond_0

    return-void

    .line 340
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "README.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 341
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-lez p0, :cond_1

    return-void

    .line 342
    :cond_1
    const-string p0, "Noob_JSK capture exports\n========================\n\nThis folder holds HTTP capture archives exported by the\npatched Via Browser build (com.noobjsk.browse).\n\nEach export is a .zip containing:\n  manifest.json   summary, filter, counts, options used\n  index.jsonl     one JSON object per capture\n  capture.har     HAR 1.2 - open in Chrome DevTools\n                  (Network > Import HAR) or any HAR viewer\n  entries/        one .txt per capture (request + response)\n  bodies/         raw response bodies, when enabled\n\nWARNING\n  Captures can contain credentials, session tokens, cookies\n  and personal information. This folder is on shared storage\n  and is readable by any app that has storage access, and by\n  anyone with the device or a file-manager app. Exports are\n  plain text inside a zip - they are NOT encrypted.\n\n  Only capture traffic on devices and accounts you own or\n  are authorised to test. Delete exports you no longer need.\n"

    .line 361
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 362
    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 363
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 365
    goto :goto_0

    .line 364
    :catchall_0
    move-exception p0

    .line 366
    :goto_0
    return-void
.end method
