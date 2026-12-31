.class Lcom/noobjsk/capture/CapSelfTestActivity$5;
.super Ljava/lang/Object;
.source "CapSelfTestActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapSelfTestActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapSelfTestActivity;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapSelfTestActivity;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$5;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 217
    :try_start_0
    iget-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$5;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapStorage;->requestAccess(Landroid/app/Activity;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 220
    goto :goto_0

    .line 218
    :catchall_0
    move-exception p1

    .line 219
    iget-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$5;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    const-string v0, "could not open settings"

    invoke-static {p1, v0}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 221
    :goto_0
    return-void
.end method
