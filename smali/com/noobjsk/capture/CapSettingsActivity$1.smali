.class Lcom/noobjsk/capture/CapSettingsActivity$1;
.super Ljava/lang/Object;
.source "CapSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapSettingsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapSettingsActivity;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapSettingsActivity;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$1;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 64
    iget-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$1;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapStorage;->allFilesIntent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object p1

    .line 65
    const-string v0, "open Settings > Apps > Special access"

    if-nez p1, :cond_0

    .line 66
    iget-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$1;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-static {p1, v0}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 67
    return-void

    .line 70
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/noobjsk/capture/CapSettingsActivity$1;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-virtual {v1, p1}, Lcom/noobjsk/capture/CapSettingsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 73
    goto :goto_0

    .line 71
    :catchall_0
    move-exception p1

    .line 72
    iget-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$1;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-static {p1, v0}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 74
    :goto_0
    return-void
.end method
