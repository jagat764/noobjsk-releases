.class Lcom/noobjsk/capture/CapSelfTestActivity$2;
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

    .line 136
    iput-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$2;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 139
    iget-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$2;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$000(Lcom/noobjsk/capture/CapSelfTestActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-static {p1}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$100(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$200(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 140
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTestActivity$2;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-static {v0}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$300(Lcom/noobjsk/capture/CapSelfTestActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-static {v0}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$100(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v0

    .line 141
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x9

    if-lt v1, v2, :cond_3

    const-string v1, "http://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "https://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 145
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x6

    if-lt v1, v2, :cond_2

    const-string v1, "wss://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 149
    :cond_1
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$2;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-static {v1, p1}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$402(Lcom/noobjsk/capture/CapSelfTestActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 150
    iget-object v1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$2;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-static {v1, v0}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$502(Lcom/noobjsk/capture/CapSelfTestActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 152
    :try_start_0
    new-instance v1, Lcom/noobjsk/capture/CapPrefs;

    iget-object v2, p0, Lcom/noobjsk/capture/CapSelfTestActivity$2;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-direct {v1, v2}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, p1, v0}, Lcom/noobjsk/capture/CapPrefs;->setTestEndpoints(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 154
    goto :goto_0

    .line 153
    :catchall_0
    move-exception p1

    .line 155
    :goto_0
    iget-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$2;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    const-string v0, "endpoints saved"

    invoke-static {p1, v0}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 156
    iget-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$2;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapSelfTestActivity;->access$600(Lcom/noobjsk/capture/CapSelfTestActivity;)V

    .line 157
    return-void

    .line 146
    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$2;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    const-string v0, "ws endpoint must start with wss://"

    invoke-static {p1, v0}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 147
    return-void

    .line 142
    :cond_3
    :goto_2
    iget-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$2;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    const-string v0, "http endpoint must start with https://"

    invoke-static {p1, v0}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 143
    return-void
.end method
