.class Lcom/noobjsk/capture/CapSettingsActivity$8;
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

    .line 186
    iput-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$8;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 189
    iget-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$8;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/Ui;->exportOptionsDialog(Landroid/app/Activity;)V

    .line 190
    return-void
.end method
