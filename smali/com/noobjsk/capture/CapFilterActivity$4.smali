.class Lcom/noobjsk/capture/CapFilterActivity$4;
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

    .line 98
    iput-object p1, p0, Lcom/noobjsk/capture/CapFilterActivity$4;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 101
    iget-object p1, p0, Lcom/noobjsk/capture/CapFilterActivity$4;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapFilterActivity;->access$300(Lcom/noobjsk/capture/CapFilterActivity;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 102
    iget-object p1, p0, Lcom/noobjsk/capture/CapFilterActivity$4;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapFilterActivity;->access$500(Lcom/noobjsk/capture/CapFilterActivity;)V

    .line 103
    return-void
.end method
