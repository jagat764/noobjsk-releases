.class Lcom/noobjsk/capture/CapDetailActivity$17;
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

.field final synthetic val$origText:Ljava/lang/StringBuilder;

.field final synthetic val$replayText:Ljava/lang/StringBuilder;

.field final synthetic val$showingReplay:[Z


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapDetailActivity;[ZLjava/lang/StringBuilder;Ljava/lang/StringBuilder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 573
    iput-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$17;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    iput-object p2, p0, Lcom/noobjsk/capture/CapDetailActivity$17;->val$showingReplay:[Z

    iput-object p3, p0, Lcom/noobjsk/capture/CapDetailActivity$17;->val$replayText:Ljava/lang/StringBuilder;

    iput-object p4, p0, Lcom/noobjsk/capture/CapDetailActivity$17;->val$origText:Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 576
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$17;->val$showingReplay:[Z

    const/4 v0, 0x0

    aget-boolean p1, p1, v0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$17;->val$replayText:Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$17;->val$origText:Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 577
    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity$17;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/noobjsk/capture/CapDetailActivity$17;->val$showingReplay:[Z

    aget-boolean v0, v3, v0

    if-eqz v0, :cond_1

    const-string v0, "replayed"

    goto :goto_1

    :cond_1
    const-string v0, "original"

    :goto_1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " copied ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 578
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    array-length v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " B)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 577
    invoke-static {v1, p1, v0}, Lcom/noobjsk/capture/CapDetailActivity;->access$300(Lcom/noobjsk/capture/CapDetailActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 579
    return-void
.end method
