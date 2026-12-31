.class Lcom/noobjsk/capture/CapInit$1;
.super Landroid/content/BroadcastReceiver;
.source "CapInit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapInit;->registerReceiver(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 58
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 62
    :try_start_0
    invoke-static {p1}, Lcom/noobjsk/capture/CapBubble;->get(Landroid/content/Context;)Lcom/noobjsk/capture/CapBubble;

    move-result-object p1

    invoke-virtual {p1}, Lcom/noobjsk/capture/CapBubble;->refresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 64
    goto :goto_0

    .line 63
    :catchall_0
    move-exception p1

    .line 65
    :goto_0
    return-void
.end method
