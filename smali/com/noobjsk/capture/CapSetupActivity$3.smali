.class Lcom/noobjsk/capture/CapSetupActivity$3;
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

    .line 110
    iput-object p1, p0, Lcom/noobjsk/capture/CapSetupActivity$3;->this$0:Lcom/noobjsk/capture/CapSetupActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 113
    iget-object p1, p0, Lcom/noobjsk/capture/CapSetupActivity$3;->this$0:Lcom/noobjsk/capture/CapSetupActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/noobjsk/capture/CapSetupActivity$3;->this$0:Lcom/noobjsk/capture/CapSetupActivity;

    const-class v2, Lcom/noobjsk/capture/CapStatsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v0}, Lcom/noobjsk/capture/CapSetupActivity;->startActivity(Landroid/content/Intent;)V

    .line 114
    return-void
.end method
