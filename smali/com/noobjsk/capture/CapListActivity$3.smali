.class Lcom/noobjsk/capture/CapListActivity$3;
.super Ljava/lang/Object;
.source "CapListActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapListActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapListActivity;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapListActivity;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/noobjsk/capture/CapListActivity$3;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 102
    iget-object p1, p0, Lcom/noobjsk/capture/CapListActivity$3;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapListActivity;->access$000(Lcom/noobjsk/capture/CapListActivity;)Lcom/noobjsk/capture/CapPrefs;

    move-result-object p1

    invoke-virtual {p1}, Lcom/noobjsk/capture/CapPrefs;->mode()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 103
    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    nop

    .line 104
    :goto_0
    iget-object p1, p0, Lcom/noobjsk/capture/CapListActivity$3;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapListActivity;->access$000(Lcom/noobjsk/capture/CapListActivity;)Lcom/noobjsk/capture/CapPrefs;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/noobjsk/capture/CapPrefs;->setMode(I)V

    .line 105
    iget-object p1, p0, Lcom/noobjsk/capture/CapListActivity$3;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapListActivity;->access$300(Lcom/noobjsk/capture/CapListActivity;)Landroid/widget/Button;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/noobjsk/capture/CapPrefs;->modeLabel(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 106
    iget-object p1, p0, Lcom/noobjsk/capture/CapListActivity$3;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapListActivity;->access$200(Lcom/noobjsk/capture/CapListActivity;)V

    .line 107
    return-void
.end method
