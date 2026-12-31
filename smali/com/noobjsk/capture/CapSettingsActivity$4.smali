.class Lcom/noobjsk/capture/CapSettingsActivity$4;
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

    .line 111
    iput-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$4;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 114
    iget-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$4;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/noobjsk/capture/CapSettingsActivity$4;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    const-class v2, Lcom/noobjsk/capture/CapPermissionsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/noobjsk/capture/CapSettingsActivity;->startActivity(Landroid/content/Intent;)V

    .line 116
    return-void
.end method
