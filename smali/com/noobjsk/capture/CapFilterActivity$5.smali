.class Lcom/noobjsk/capture/CapFilterActivity$5;
.super Ljava/lang/Object;
.source "CapFilterActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapFilterActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapFilterActivity;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapFilterActivity;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/noobjsk/capture/CapFilterActivity$5;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 127
    iget-object p1, p0, Lcom/noobjsk/capture/CapFilterActivity$5;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/noobjsk/capture/CapFilterActivity$5;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    const-class v2, Lcom/noobjsk/capture/CapStatsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/noobjsk/capture/CapFilterActivity;->startActivity(Landroid/content/Intent;)V

    .line 128
    return-void
.end method
