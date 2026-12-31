.class Lcom/noobjsk/capture/CapSettingsActivity$3;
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

    .line 92
    iput-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$3;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 95
    iget-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$3;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapSettingsActivity;->access$100(Lcom/noobjsk/capture/CapSettingsActivity;)Lcom/noobjsk/capture/CapPrefs;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/noobjsk/capture/CapPrefs;->setSaveDir(Ljava/lang/String;)V

    .line 96
    iget-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$3;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapSettingsActivity;->access$200(Lcom/noobjsk/capture/CapSettingsActivity;)V

    .line 97
    iget-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$3;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    const-string v0, "save folder reset"

    invoke-static {p1, v0}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 98
    return-void
.end method
