.class Lcom/noobjsk/capture/CapSelfTestActivity$10;
.super Ljava/lang/Object;
.source "CapSelfTestActivity.java"

# interfaces
.implements Landroid/webkit/ValueCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapSelfTestActivity;->pullPageError()V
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

    .line 642
    iput-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$10;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onReceiveValue(Ljava/lang/Object;)V
    .locals 0

    .line 642
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/noobjsk/capture/CapSelfTestActivity$10;->onReceiveValue(Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveValue(Ljava/lang/String;)V
    .locals 3

    .line 646
    :try_start_0
    invoke-static {p1}, Lcom/noobjsk/capture/CapSelfTest;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 647
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3

    .line 648
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 649
    if-gez v1, :cond_1

    .line 664
    invoke-static {p1}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$1300(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 665
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity$10;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-static {v0, p1}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$1402(Lcom/noobjsk/capture/CapSelfTestActivity;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 667
    :cond_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity$10;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-static {v0, p1}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$1502(Lcom/noobjsk/capture/CapSelfTestActivity;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    .line 670
    :cond_1
    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 671
    add-int/2addr v1, v0

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 672
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity$10;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-static {v0, v2}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$1502(Lcom/noobjsk/capture/CapSelfTestActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 673
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3

    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity$10;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-static {v0, p1}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$1402(Lcom/noobjsk/capture/CapSelfTestActivity;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 677
    :cond_3
    :goto_0
    goto :goto_1

    .line 676
    :catchall_0
    move-exception p1

    .line 678
    :goto_1
    iget-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$10;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$1600(Lcom/noobjsk/capture/CapSelfTestActivity;)V

    .line 679
    return-void
.end method
