.class Lcom/noobjsk/capture/CapSetupActivity$1;
.super Ljava/lang/Object;
.source "CapSetupActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapSetupActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapSetupActivity;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapSetupActivity;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/noobjsk/capture/CapSetupActivity$1;->this$0:Lcom/noobjsk/capture/CapSetupActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 82
    const-string p1, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/noobjsk/capture/CapSetupActivity$1;->this$0:Lcom/noobjsk/capture/CapSetupActivity;

    .line 83
    invoke-virtual {v2}, Lcom/noobjsk/capture/CapSetupActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 84
    iget-object v1, p0, Lcom/noobjsk/capture/CapSetupActivity$1;->this$0:Lcom/noobjsk/capture/CapSetupActivity;

    invoke-virtual {v1, v0}, Lcom/noobjsk/capture/CapSetupActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 91
    goto :goto_0

    .line 85
    :catchall_0
    move-exception v0

    .line 87
    :try_start_1
    iget-object v0, p0, Lcom/noobjsk/capture/CapSetupActivity$1;->this$0:Lcom/noobjsk/capture/CapSetupActivity;

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/noobjsk/capture/CapSetupActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 90
    goto :goto_0

    .line 88
    :catchall_1
    move-exception p1

    .line 89
    iget-object p1, p0, Lcom/noobjsk/capture/CapSetupActivity$1;->this$0:Lcom/noobjsk/capture/CapSetupActivity;

    const-string v0, "open Settings > Apps > Special access"

    invoke-static {p1, v0}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 92
    :goto_0
    return-void
.end method
