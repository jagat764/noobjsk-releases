.class public final Lcom/noobjsk/capture/CapPerms;
.super Ljava/lang/Object;
.source "CapPerms.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/noobjsk/capture/CapPerms$Item;
    }
.end annotation


# static fields
.field public static final INTENT_ALL_FILES:I = 0x2

.field public static final INTENT_APP_DETAILS:I = 0x3

.field public static final INTENT_NONE:I = 0x0

.field public static final INTENT_NOTIFICATIONS:I = 0x4

.field public static final INTENT_OVERLAY:I = 0x1

.field public static final REQ_NOTIFICATIONS:I = 0xfa2

.field public static final REQ_STORAGE:I = 0xfa1


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    return-void
.end method

.method public static allGood(Landroid/content/Context;)Z
    .locals 0

    .line 287
    invoke-static {p0}, Lcom/noobjsk/capture/CapPerms;->blocking(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    return p0
.end method

.method public static blocking(Landroid/content/Context;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/noobjsk/capture/CapPerms$Item;",
            ">;"
        }
    .end annotation

    .line 271
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 272
    invoke-static {p0}, Lcom/noobjsk/capture/CapPerms;->table(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/noobjsk/capture/CapPerms$Item;

    .line 273
    iget-boolean v2, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-nez v2, :cond_0

    goto :goto_0

    .line 274
    :cond_0
    iget-boolean v2, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    if-eqz v2, :cond_1

    goto :goto_0

    .line 276
    :cond_1
    const-string v2, "android.permission.SYSTEM_ALERT_WINDOW"

    iget-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, v1, Lcom/noobjsk/capture/CapPerms$Item;->name:Ljava/lang/String;

    .line 277
    const-string v3, "android.permission.MANAGE_EXTERNAL_STORAGE"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, v1, Lcom/noobjsk/capture/CapPerms$Item;->name:Ljava/lang/String;

    .line 278
    const-string v3, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 279
    :cond_2
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 281
    :cond_3
    goto :goto_0

    .line 282
    :cond_4
    return-object v0
.end method

.method public static intentFor(Landroid/content/Context;Lcom/noobjsk/capture/CapPerms$Item;)Landroid/content/Intent;
    .locals 4

    .line 245
    const/4 v0, 0x0

    :try_start_0
    iget p1, p1, Lcom/noobjsk/capture/CapPerms$Item;->intent:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "package:"

    packed-switch p1, :pswitch_data_0

    .line 259
    return-object v0

    .line 254
    :pswitch_0
    :try_start_1
    new-instance p1, Landroid/content/Intent;

    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 255
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-direct {p1, v2, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 256
    return-object p1

    .line 252
    :pswitch_1
    invoke-static {p0}, Lcom/noobjsk/capture/CapStorage;->allFilesIntent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object p0

    return-object p0

    .line 247
    :pswitch_2
    new-instance p1, Landroid/content/Intent;

    const-string v2, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 248
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-direct {p1, v2, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 249
    return-object p1

    .line 261
    :catchall_0
    move-exception p0

    .line 262
    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static legacyStorageApplies()Z
    .locals 2

    .line 79
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-gt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static onRequestResult(Landroid/app/Activity;I[Ljava/lang/String;[I)Ljava/lang/String;
    .locals 2

    .line 305
    const/16 p0, 0xfa1

    if-eq p1, p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 306
    :cond_0
    const/4 p0, 0x0

    if-eqz p3, :cond_1

    array-length p1, p3

    if-lez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 307
    :goto_0
    if-eqz p3, :cond_3

    .line 308
    array-length p2, p3

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p2, :cond_3

    aget v1, p3, v0

    .line 309
    if-eqz v1, :cond_2

    const/4 p1, 0x0

    .line 308
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 312
    :cond_3
    if-eqz p1, :cond_4

    .line 313
    const-string p0, "storage permission granted"

    goto :goto_2

    .line 314
    :cond_4
    const-string p0, "storage permission denied - exports will use the app-specific folder"

    .line 312
    :goto_2
    return-object p0
.end method

.method public static overlay(Landroid/content/Context;)Z
    .locals 0

    .line 69
    invoke-static {p0}, Lcom/noobjsk/capture/CapBubble;->canDraw(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method private static runtime(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    .line 59
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    .line 60
    :catchall_0
    move-exception p0

    .line 61
    return v0
.end method

.method public static storage(Landroid/content/Context;)Z
    .locals 0

    .line 74
    invoke-static {p0}, Lcom/noobjsk/capture/CapStorage;->hasAllFiles(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method public static summary(Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 293
    const-string v1, "overlay:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/noobjsk/capture/CapPerms;->overlay(Landroid/content/Context;)Z

    move-result v2

    const-string v3, "ok"

    const-string v4, "no"

    if-eqz v2, :cond_0

    move-object v2, v3

    goto :goto_0

    :cond_0
    move-object v2, v4

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 294
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_2

    .line 295
    const-string v1, "  allfiles:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/noobjsk/capture/CapPerms;->storage(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    move-object v3, v4

    :goto_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 297
    :cond_2
    const-string v1, "  storage:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/noobjsk/capture/CapPerms;->storage(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_2

    :cond_3
    move-object v3, v4

    :goto_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 299
    :goto_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static table(Landroid/content/Context;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/noobjsk/capture/CapPerms$Item;",
            ">;"
        }
    .end annotation

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 93
    new-instance v1, Lcom/noobjsk/capture/CapPerms$Item;

    invoke-direct {v1}, Lcom/noobjsk/capture/CapPerms$Item;-><init>()V

    .line 94
    const-string v2, "android.permission.SYSTEM_ALERT_WINDOW"

    iput-object v2, v1, Lcom/noobjsk/capture/CapPerms$Item;->name:Ljava/lang/String;

    .line 95
    const-string v2, "display over other apps (SYSTEM_ALERT_WINDOW)"

    iput-object v2, v1, Lcom/noobjsk/capture/CapPerms$Item;->title:Ljava/lang/String;

    .line 96
    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    .line 97
    invoke-static {p0}, Lcom/noobjsk/capture/CapPerms;->overlay(Landroid/content/Context;)Z

    move-result v3

    iput-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    .line 98
    iget-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    const-string v4, "GRANTED"

    const-string v5, "DENIED"

    if-eqz v3, :cond_0

    move-object v3, v4

    goto :goto_0

    :cond_0
    move-object v3, v5

    :goto_0
    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->state:Ljava/lang/String;

    .line 99
    const-string v3, "required - the floating CAP toggle is drawn over the browser"

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->why:Ljava/lang/String;

    .line 100
    const-string v3, "no floating toggle and no live counter. Capture can still be switched on from the list header, but you cannot toggle it while browsing."

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->ifDenied:Ljava/lang/String;

    .line 103
    iput v2, v1, Lcom/noobjsk/capture/CapPerms$Item;->intent:I

    .line 104
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 107
    new-instance v1, Lcom/noobjsk/capture/CapPerms$Item;

    invoke-direct {v1}, Lcom/noobjsk/capture/CapPerms$Item;-><init>()V

    .line 108
    const-string v3, "android.permission.MANAGE_EXTERNAL_STORAGE"

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->name:Ljava/lang/String;

    .line 109
    const-string v3, "all files access (MANAGE_EXTERNAL_STORAGE)"

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->title:Ljava/lang/String;

    .line 110
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1e

    const/4 v7, 0x0

    if-lt v3, v6, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    iput-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    .line 111
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_2

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x1

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    :goto_2
    iput-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    .line 112
    iget-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-nez v3, :cond_3

    const-string v3, "NOT APPLICABLE (Android < 11)"

    goto :goto_3

    .line 113
    :cond_3
    iget-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    if-eqz v3, :cond_4

    move-object v3, v4

    goto :goto_3

    :cond_4
    move-object v3, v5

    :goto_3
    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->state:Ljava/lang/String;

    .line 114
    const-string v3, "required on Android 11+ to write the export folder /storage/emulated/0/Noob_JSK/ directly (scoped storage blocks it otherwise)"

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->why:Ljava/lang/String;

    .line 116
    const-string v3, "exports still work, but land in the app-specific folder <externalFilesDir>/captures, which is NOT visible in a normal file manager. The export dialog says so and offers a one-tap grant-and-retry."

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->ifDenied:Ljava/lang/String;

    .line 120
    iget-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-eqz v3, :cond_5

    const/4 v3, 0x2

    goto :goto_4

    :cond_5
    const/4 v3, 0x0

    :goto_4
    iput v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->intent:I

    .line 121
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 124
    new-instance v1, Lcom/noobjsk/capture/CapPerms$Item;

    invoke-direct {v1}, Lcom/noobjsk/capture/CapPerms$Item;-><init>()V

    .line 125
    const-string v3, "android.permission.WRITE_EXTERNAL_STORAGE"

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->name:Ljava/lang/String;

    .line 126
    const-string v8, "write external storage (maxSdk 29)"

    iput-object v8, v1, Lcom/noobjsk/capture/CapPerms$Item;->title:Ljava/lang/String;

    .line 127
    invoke-static {}, Lcom/noobjsk/capture/CapPerms;->legacyStorageApplies()Z

    move-result v8

    iput-boolean v8, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    .line 128
    iget-boolean v8, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-eqz v8, :cond_7

    invoke-static {p0, v3}, Lcom/noobjsk/capture/CapPerms;->runtime(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_5

    :cond_6
    const/4 v3, 0x0

    goto :goto_6

    :cond_7
    :goto_5
    const/4 v3, 0x1

    :goto_6
    iput-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    .line 129
    iget-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-nez v3, :cond_9

    .line 130
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x17

    if-ge v3, v8, :cond_8

    const-string v3, "NOT APPLICABLE (pre-runtime)"

    goto :goto_7

    :cond_8
    const-string v3, "NOT APPLICABLE (Android 11+)"

    goto :goto_7

    .line 131
    :cond_9
    iget-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    if-eqz v3, :cond_a

    move-object v3, v4

    goto :goto_7

    :cond_a
    move-object v3, v5

    :goto_7
    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->state:Ljava/lang/String;

    .line 132
    const-string v3, "required on Android 6-10 to write /storage/emulated/0/Noob_JSK/"

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->why:Ljava/lang/String;

    .line 133
    iget-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-eqz v3, :cond_b

    .line 134
    const-string v3, "exports fall back to the app-specific folder."

    goto :goto_8

    .line 135
    :cond_b
    const-string v3, "not used on this Android version - Android 11+ ignores it for shared storage and needs all-files access instead."

    :goto_8
    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->ifDenied:Ljava/lang/String;

    .line 137
    iget-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    const/16 v8, 0xfa1

    if-eqz v3, :cond_c

    const/16 v3, 0xfa1

    goto :goto_9

    :cond_c
    const/4 v3, 0x0

    :goto_9
    iput v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->requestCode:I

    .line 138
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    new-instance v1, Lcom/noobjsk/capture/CapPerms$Item;

    invoke-direct {v1}, Lcom/noobjsk/capture/CapPerms$Item;-><init>()V

    .line 142
    const-string v3, "android.permission.READ_EXTERNAL_STORAGE"

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->name:Ljava/lang/String;

    .line 143
    const-string v9, "read external storage (maxSdk 32)"

    iput-object v9, v1, Lcom/noobjsk/capture/CapPerms$Item;->title:Ljava/lang/String;

    .line 144
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x20

    if-gt v9, v10, :cond_d

    const/4 v9, 0x1

    goto :goto_a

    :cond_d
    const/4 v9, 0x0

    :goto_a
    iput-boolean v9, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    .line 145
    iget-boolean v9, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-eqz v9, :cond_f

    invoke-static {p0, v3}, Lcom/noobjsk/capture/CapPerms;->runtime(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_e

    goto :goto_b

    :cond_e
    const/4 v3, 0x0

    goto :goto_c

    :cond_f
    :goto_b
    const/4 v3, 0x1

    :goto_c
    iput-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    .line 146
    iget-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-nez v3, :cond_10

    const-string v3, "NOT APPLICABLE (Android 13+)"

    goto :goto_d

    .line 147
    :cond_10
    iget-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    if-eqz v3, :cond_11

    move-object v3, v4

    goto :goto_d

    :cond_11
    move-object v3, v5

    :goto_d
    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->state:Ljava/lang/String;

    .line 148
    const-string v3, "lets the app open an existing export or folder you pick; the capture engine itself writes only"

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->why:Ljava/lang/String;

    .line 150
    const-string v3, "no effect on capture or export. Only sharing/opening an existing file from the app would be restricted."

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->ifDenied:Ljava/lang/String;

    .line 152
    iget-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-eqz v3, :cond_12

    goto :goto_e

    :cond_12
    const/4 v8, 0x0

    :goto_e
    iput v8, v1, Lcom/noobjsk/capture/CapPerms$Item;->requestCode:I

    .line 153
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 156
    new-instance v1, Lcom/noobjsk/capture/CapPerms$Item;

    invoke-direct {v1}, Lcom/noobjsk/capture/CapPerms$Item;-><init>()V

    .line 157
    const-string v3, "android.permission.INTERNET"

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->name:Ljava/lang/String;

    .line 158
    const-string v8, "internet"

    iput-object v8, v1, Lcom/noobjsk/capture/CapPerms$Item;->title:Ljava/lang/String;

    .line 159
    iput-boolean v2, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    .line 160
    invoke-static {p0, v3}, Lcom/noobjsk/capture/CapPerms;->runtime(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    .line 161
    iget-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    if-eqz v3, :cond_13

    move-object v3, v4

    goto :goto_f

    :cond_13
    move-object v3, v5

    :goto_f
    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->state:Ljava/lang/String;

    .line 162
    const-string v3, "installed by the manifest at install time and cannot be revoked. Also used by the capture engine for its anonymous re-fetch of subresources."

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->why:Ljava/lang/String;

    .line 165
    const-string v3, "this is a normal install-time permission - if it were missing the browser could not load any page at all."

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->ifDenied:Ljava/lang/String;

    .line 167
    iput v7, v1, Lcom/noobjsk/capture/CapPerms$Item;->intent:I

    .line 168
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 171
    new-instance v1, Lcom/noobjsk/capture/CapPerms$Item;

    invoke-direct {v1}, Lcom/noobjsk/capture/CapPerms$Item;-><init>()V

    .line 172
    const-string v3, "android.permission.ACCESS_NETWORK_STATE"

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->name:Ljava/lang/String;

    .line 173
    const-string v8, "network state"

    iput-object v8, v1, Lcom/noobjsk/capture/CapPerms$Item;->title:Ljava/lang/String;

    .line 174
    iput-boolean v2, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    .line 175
    invoke-static {p0, v3}, Lcom/noobjsk/capture/CapPerms;->runtime(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    .line 176
    iget-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    if-eqz v3, :cond_14

    move-object v3, v4

    goto :goto_10

    :cond_14
    move-object v3, v5

    :goto_10
    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->state:Ljava/lang/String;

    .line 177
    const-string v3, "declared in the original manifest; the capture engine does not need it, but Via\'s own connectivity handling does"

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->why:Ljava/lang/String;

    .line 179
    const-string v3, "not a capture dependency. Removing it would affect the browser\'s own online/offline detection."

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->ifDenied:Ljava/lang/String;

    .line 181
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 184
    new-instance v1, Lcom/noobjsk/capture/CapPerms$Item;

    invoke-direct {v1}, Lcom/noobjsk/capture/CapPerms$Item;-><init>()V

    .line 185
    const-string v3, "android.permission.FOREGROUND_SERVICE"

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->name:Ljava/lang/String;

    .line 186
    const-string v8, "foreground service"

    iput-object v8, v1, Lcom/noobjsk/capture/CapPerms$Item;->title:Ljava/lang/String;

    .line 187
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x1c

    if-lt v8, v9, :cond_15

    const/4 v8, 0x1

    goto :goto_11

    :cond_15
    const/4 v8, 0x0

    :goto_11
    iput-boolean v8, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    .line 188
    iget-boolean v8, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-eqz v8, :cond_17

    invoke-static {p0, v3}, Lcom/noobjsk/capture/CapPerms;->runtime(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_16

    goto :goto_12

    :cond_16
    const/4 v3, 0x0

    goto :goto_13

    :cond_17
    :goto_12
    const/4 v3, 0x1

    :goto_13
    iput-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    .line 189
    iget-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    const-string v8, "NOT APPLICABLE"

    if-nez v3, :cond_18

    move-object v3, v8

    goto :goto_14

    .line 190
    :cond_18
    iget-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    if-eqz v3, :cond_19

    move-object v3, v4

    goto :goto_14

    :cond_19
    move-object v3, v5

    :goto_14
    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->state:Ljava/lang/String;

    .line 191
    const-string v3, "NOT USED by the capture engine. Declared because the original app declares it (downloads / media). Capture runs inside the browser\'s own process and never starts a service."

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->why:Ljava/lang/String;

    .line 194
    const-string v3, "no impact on capture. Nothing in this build starts a foreground service."

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->ifDenied:Ljava/lang/String;

    .line 196
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 199
    new-instance v1, Lcom/noobjsk/capture/CapPerms$Item;

    invoke-direct {v1}, Lcom/noobjsk/capture/CapPerms$Item;-><init>()V

    .line 200
    const-string v3, "android.permission.POST_NOTIFICATIONS"

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->name:Ljava/lang/String;

    .line 201
    const-string v9, "notifications"

    iput-object v9, v1, Lcom/noobjsk/capture/CapPerms$Item;->title:Ljava/lang/String;

    .line 202
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x21

    if-lt v9, v10, :cond_1a

    const/4 v9, 0x1

    goto :goto_15

    :cond_1a
    const/4 v9, 0x0

    :goto_15
    iput-boolean v9, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    .line 203
    iget-boolean v9, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-eqz v9, :cond_1c

    invoke-static {p0, v3}, Lcom/noobjsk/capture/CapPerms;->runtime(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1b

    goto :goto_16

    :cond_1b
    const/4 v3, 0x0

    goto :goto_17

    :cond_1c
    :goto_16
    const/4 v3, 0x1

    :goto_17
    iput-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    .line 204
    iget-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-nez v3, :cond_1d

    const-string v3, "NOT APPLICABLE (Android < 13)"

    goto :goto_18

    .line 205
    :cond_1d
    iget-boolean v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    if-eqz v3, :cond_1e

    move-object v3, v4

    goto :goto_18

    :cond_1e
    move-object v3, v5

    :goto_18
    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->state:Ljava/lang/String;

    .line 206
    const-string v3, "NOT USED - capture shows no notification, because it runs in-process and is not a VPN or foreground service"

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->why:Ljava/lang/String;

    .line 208
    const-string v3, "no impact. Nothing in this build posts a notification."

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->ifDenied:Ljava/lang/String;

    .line 209
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 212
    new-instance v1, Lcom/noobjsk/capture/CapPerms$Item;

    invoke-direct {v1}, Lcom/noobjsk/capture/CapPerms$Item;-><init>()V

    .line 213
    const-string v3, "android.permission.QUERY_ALL_PACKAGES"

    iput-object v3, v1, Lcom/noobjsk/capture/CapPerms$Item;->name:Ljava/lang/String;

    .line 214
    const-string v9, "query all packages"

    iput-object v9, v1, Lcom/noobjsk/capture/CapPerms$Item;->title:Ljava/lang/String;

    .line 215
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v9, v6, :cond_1f

    const/4 v6, 0x1

    goto :goto_19

    :cond_1f
    const/4 v6, 0x0

    :goto_19
    iput-boolean v6, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    .line 216
    iget-boolean v6, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-eqz v6, :cond_21

    invoke-static {p0, v3}, Lcom/noobjsk/capture/CapPerms;->runtime(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_20

    goto :goto_1a

    :cond_20
    const/4 p0, 0x0

    goto :goto_1b

    :cond_21
    :goto_1a
    const/4 p0, 0x1

    :goto_1b
    iput-boolean p0, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    .line 217
    iget-boolean p0, v1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-nez p0, :cond_22

    move-object v4, v8

    goto :goto_1c

    .line 218
    :cond_22
    iget-boolean p0, v1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    if-eqz p0, :cond_23

    goto :goto_1c

    :cond_23
    move-object v4, v5

    :goto_1c
    iput-object v4, v1, Lcom/noobjsk/capture/CapPerms$Item;->state:Ljava/lang/String;

    .line 219
    const-string p0, "NOT USED by capture. Declared by the original app so its \'open with\' / share target list can see every installed app. Google Play restricts this permission to apps that genuinely need it; a browser\'s share sheet is the classic legitimate use."

    iput-object p0, v1, Lcom/noobjsk/capture/CapPerms$Item;->why:Ljava/lang/String;

    .line 223
    const-string p0, "capture unaffected. The browser\'s own share/open-with list would be incomplete."

    iput-object p0, v1, Lcom/noobjsk/capture/CapPerms$Item;->ifDenied:Ljava/lang/String;

    .line 225
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 228
    new-instance p0, Lcom/noobjsk/capture/CapPerms$Item;

    invoke-direct {p0}, Lcom/noobjsk/capture/CapPerms$Item;-><init>()V

    .line 229
    const-string v1, "android.permission.READ_PHONE_STATE"

    iput-object v1, p0, Lcom/noobjsk/capture/CapPerms$Item;->name:Ljava/lang/String;

    .line 230
    const-string v1, "read phone state"

    iput-object v1, p0, Lcom/noobjsk/capture/CapPerms$Item;->title:Ljava/lang/String;

    .line 231
    iput-boolean v7, p0, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    .line 232
    iput-boolean v2, p0, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    .line 233
    const-string v1, "NOT REQUESTED - not declared"

    iput-object v1, p0, Lcom/noobjsk/capture/CapPerms$Item;->state:Ljava/lang/String;

    .line 234
    const-string v1, "listed here only to record the decision: the capture feature does not need it and this build does not add it"

    iput-object v1, p0, Lcom/noobjsk/capture/CapPerms$Item;->why:Ljava/lang/String;

    .line 236
    const-string v1, "n/a"

    iput-object v1, p0, Lcom/noobjsk/capture/CapPerms$Item;->ifDenied:Ljava/lang/String;

    .line 237
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 239
    return-object v0
.end method
