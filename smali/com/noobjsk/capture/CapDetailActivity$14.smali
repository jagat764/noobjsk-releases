.class Lcom/noobjsk/capture/CapDetailActivity$14;
.super Ljava/lang/Object;
.source "CapDetailActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapDetailActivity;->showReplayWindow([Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapDetailActivity;

.field final synthetic val$holder:[Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapDetailActivity;[Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 501
    iput-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$14;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    iput-object p2, p0, Lcom/noobjsk/capture/CapDetailActivity$14;->val$holder:[Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 506
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$14;->val$holder:[Landroid/app/Dialog;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 507
    :cond_0
    return-void
.end method
