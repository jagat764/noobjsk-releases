.class Lcom/noobjsk/capture/CapSelfTestActivity$8;
.super Ljava/lang/Object;
.source "CapSelfTestActivity.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapSelfTestActivity;->poll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/webkit/ValueCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapSelfTestActivity;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapSelfTestActivity;)V
    .locals 0

    .line 445
    iput-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$8;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onReceiveValue(Ljava/lang/Object;)V
    .locals 0

    .line 445
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/noobjsk/capture/CapSelfTestActivity$8;->onReceiveValue(Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveValue(Ljava/lang/String;)V
    .locals 1

    .line 449
    :try_start_0
    invoke-static {p1}, Lcom/noobjsk/capture/CapSelfTest;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 450
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 451
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity$8;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-static {v0, p1}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$1002(Lcom/noobjsk/capture/CapSelfTestActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 452
    iget-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$8;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$1102(Lcom/noobjsk/capture/CapSelfTestActivity;Z)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 455
    :cond_0
    goto :goto_0

    .line 454
    :catchall_0
    move-exception p1

    .line 456
    :goto_0
    iget-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$8;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$1200(Lcom/noobjsk/capture/CapSelfTestActivity;)V

    .line 457
    return-void
.end method
