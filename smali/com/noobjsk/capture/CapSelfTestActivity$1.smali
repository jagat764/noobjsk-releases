.class Lcom/noobjsk/capture/CapSelfTestActivity$1;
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

    .line 95
    iput-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$1;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 98
    iget-object p1, p0, Lcom/noobjsk/capture/CapSelfTestActivity$1;->this$0:Lcom/noobjsk/capture/CapSelfTestActivity;

    invoke-virtual {p1}, Lcom/noobjsk/capture/CapSelfTestActivity;->finish()V

    .line 99
    return-void
.end method
