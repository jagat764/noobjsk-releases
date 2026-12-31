.class Lcom/noobjsk/capture/CapSelfTestActivity$6;
.super Landroid/webkit/WebViewClient;
.source "CapSelfTestActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapSelfTestActivity;->start()V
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

    .line 327
    iput-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$6;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 330
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 335
    :try_start_0
    invoke-static {p1}, Lcom/noobjsk/capture/CapHook;->injectForTest(Landroid/webkit/WebView;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 337
    goto :goto_0

    .line 336
    :catchall_0
    move-exception p1

    .line 338
    :goto_0
    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 4

    .line 357
    const/4 v0, 0x0

    if-nez p2, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    .line 358
    :goto_0
    if-nez v1, :cond_1

    return-object v0

    .line 361
    :cond_1
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/noobjsk/capture/CapSelfTestActivity$6;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-static {v3}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$400(Lcom/noobjsk/capture/CapSelfTestActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 362
    const-string v2, "https://"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "http://"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 363
    return-object v0

    .line 366
    :cond_2
    invoke-static {p1, p2, v1}, Lcom/noobjsk/capture/CapHook;->record(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 368
    goto :goto_1

    .line 367
    :catchall_0
    move-exception p1

    .line 369
    :goto_1
    return-object v0
.end method
