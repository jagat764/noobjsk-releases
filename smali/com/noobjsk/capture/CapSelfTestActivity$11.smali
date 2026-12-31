.class Lcom/noobjsk/capture/CapSelfTestActivity$11;
.super Ljava/lang/Object;
.source "CapSelfTestActivity.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapSelfTestActivity;->pullScriptInfo()V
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

    .line 716
    iput-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$11;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onReceiveValue(Ljava/lang/Object;)V
    .locals 0

    .line 716
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/noobjsk/capture/CapSelfTestActivity$11;->onReceiveValue(Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveValue(Ljava/lang/String;)V
    .locals 3

    .line 720
    const-string v0, ""

    :try_start_0
    invoke-static {p1}, Lcom/noobjsk/capture/CapSelfTest;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 721
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    .line 722
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 723
    const-string p1, "v"

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 724
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    sput-object p1, Lcom/noobjsk/capture/CapBridge;->scriptVer:Ljava/lang/String;

    .line 725
    :cond_0
    const-string p1, "i"

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 726
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    sput-object p1, Lcom/noobjsk/capture/CapBridge;->scriptInst:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 729
    :cond_1
    goto :goto_0

    .line 728
    :catchall_0
    move-exception p1

    .line 730
    :goto_0
    iget-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$11;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$1700(Lcom/noobjsk/capture/CapSelfTestActivity;)V

    .line 731
    return-void
.end method
