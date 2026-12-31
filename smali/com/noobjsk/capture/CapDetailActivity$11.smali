.class Lcom/noobjsk/capture/CapDetailActivity$11;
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

.field final synthetic val$safe:Z


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapDetailActivity;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 219
    iput-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$11;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    iput-boolean p2, p0, Lcom/noobjsk/capture/CapDetailActivity$11;->val$safe:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 222
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$11;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapDetailActivity;->access$000(Lcom/noobjsk/capture/CapDetailActivity;)Lcom/noobjsk/capture/CapStore$Entry;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 223
    :cond_0
    iget-boolean p1, p0, Lcom/noobjsk/capture/CapDetailActivity$11;->val$safe:Z

    if-nez p1, :cond_1

    .line 224
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$11;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapDetailActivity;->access$600(Lcom/noobjsk/capture/CapDetailActivity;)V

    goto :goto_0

    .line 226
    :cond_1
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$11;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/noobjsk/capture/CapDetailActivity;->access$700(Lcom/noobjsk/capture/CapDetailActivity;Z)V

    .line 228
    :goto_0
    return-void
.end method
