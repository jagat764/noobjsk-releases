.class Lcom/noobjsk/capture/CapDetailActivity$15;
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

.field final synthetic val$bOrig:Landroid/widget/Button;

.field final synthetic val$bReplay:Landroid/widget/Button;

.field final synthetic val$pane:Landroid/widget/TextView;

.field final synthetic val$replayText:Ljava/lang/StringBuilder;

.field final synthetic val$showingReplay:[Z


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapDetailActivity;[ZLandroid/widget/TextView;Ljava/lang/StringBuilder;Landroid/widget/Button;Landroid/widget/Button;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 551
    iput-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$15;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    iput-object p2, p0, Lcom/noobjsk/capture/CapDetailActivity$15;->val$showingReplay:[Z

    iput-object p3, p0, Lcom/noobjsk/capture/CapDetailActivity$15;->val$pane:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/noobjsk/capture/CapDetailActivity$15;->val$replayText:Ljava/lang/StringBuilder;

    iput-object p5, p0, Lcom/noobjsk/capture/CapDetailActivity$15;->val$bReplay:Landroid/widget/Button;

    iput-object p6, p0, Lcom/noobjsk/capture/CapDetailActivity$15;->val$bOrig:Landroid/widget/Button;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 554
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$15;->val$showingReplay:[Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    aput-boolean v1, p1, v0

    .line 555
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$15;->val$pane:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity$15;->val$replayText:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 556
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$15;->val$bReplay:Landroid/widget/Button;

    sget v0, Lcom/noobjsk/capture/Ui;->GREEN:I

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 557
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$15;->val$bOrig:Landroid/widget/Button;

    sget v0, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 558
    return-void
.end method
