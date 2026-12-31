.class public final Lcom/noobjsk/capture/CapInit;
.super Ljava/lang/Object;
.source "CapInit.java"


# static fields
.field public static final ACTION_STATE:Ljava/lang/String; = "com.noobjsk.capture.STATE"

.field private static receiver:Landroid/content/BroadcastReceiver;

.field private static registered:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    return-void
.end method

.method public static notifyChanged(Landroid/content/Context;)V
    .locals 2

    .line 77
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.noobjsk.capture.STATE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 79
    goto :goto_0

    .line 78
    :catchall_0
    move-exception p0

    .line 80
    :goto_0
    return-void
.end method

.method public static refresh(Landroid/content/Context;)V
    .locals 1

    .line 85
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 86
    invoke-static {p0}, Lcom/noobjsk/capture/CapInit;->registerReceiver(Landroid/content/Context;)V

    .line 87
    invoke-static {p0}, Lcom/noobjsk/capture/CapBubble;->canDraw(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 88
    invoke-static {p0}, Lcom/noobjsk/capture/CapBubble;->get(Landroid/content/Context;)Lcom/noobjsk/capture/CapBubble;

    move-result-object p0

    invoke-virtual {p0}, Lcom/noobjsk/capture/CapBubble;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 91
    :cond_0
    goto :goto_0

    .line 90
    :catchall_0
    move-exception p0

    .line 92
    :goto_0
    return-void
.end method

.method private static declared-synchronized registerReceiver(Landroid/content/Context;)V
    .locals 3

    const-class v0, Lcom/noobjsk/capture/CapInit;

    monitor-enter v0

    .line 56
    :try_start_0
    sget-boolean v1, Lcom/noobjsk/capture/CapInit;->registered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 58
    :cond_0
    :try_start_1
    new-instance v1, Lcom/noobjsk/capture/CapInit$1;

    invoke-direct {v1}, Lcom/noobjsk/capture/CapInit$1;-><init>()V

    sput-object v1, Lcom/noobjsk/capture/CapInit;->receiver:Landroid/content/BroadcastReceiver;

    .line 67
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "com.noobjsk.capture.STATE"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 68
    sget-object v2, Lcom/noobjsk/capture/CapInit;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 69
    const/4 p0, 0x1

    sput-boolean p0, Lcom/noobjsk/capture/CapInit;->registered:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 71
    goto :goto_0

    .line 70
    :catchall_0
    move-exception p0

    .line 72
    :goto_0
    monitor-exit v0

    return-void

    .line 55
    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static start(Landroid/content/Context;)V
    .locals 2

    .line 30
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 31
    new-instance v0, Lcom/noobjsk/capture/CapPrefs;

    invoke-direct {v0, p0}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    .line 35
    sput-object p0, Lcom/noobjsk/capture/CapAnim;->APP:Landroid/content/Context;

    .line 36
    invoke-static {p0}, Lcom/noobjsk/capture/CapInit;->registerReceiver(Landroid/content/Context;)V

    .line 38
    invoke-static {p0}, Lcom/noobjsk/capture/CapBubble;->canDraw(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 39
    invoke-static {p0}, Lcom/noobjsk/capture/CapBubble;->get(Landroid/content/Context;)Lcom/noobjsk/capture/CapBubble;

    move-result-object p0

    invoke-virtual {p0}, Lcom/noobjsk/capture/CapBubble;->show()V

    .line 40
    return-void

    .line 44
    :cond_0
    invoke-virtual {v0}, Lcom/noobjsk/capture/CapPrefs;->seeded()Z

    move-result v1

    if-nez v1, :cond_1

    .line 45
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/noobjsk/capture/CapPrefs;->setSeeded(Z)V

    .line 46
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/noobjsk/capture/CapSetupActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 47
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 48
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    :cond_1
    goto :goto_0

    .line 50
    :catchall_0
    move-exception p0

    .line 53
    :goto_0
    return-void
.end method
