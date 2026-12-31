.class Lcom/noobjsk/capture/CapDetailActivity$1;
.super Ljava/lang/Object;
.source "CapDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapDetailActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapDetailActivity;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapDetailActivity;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$1;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 58
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$1;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-virtual {p1}, Lcom/noobjsk/capture/CapDetailActivity;->finish()V

    .line 59
    return-void
.end method
