.class Lcom/noobjsk/capture/CapListActivity$1;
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

    .line 70
    iput-object p1, p0, Lcom/noobjsk/capture/CapListActivity$1;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 73
    iget-object p1, p0, Lcom/noobjsk/capture/CapListActivity$1;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapListActivity;->access$000(Lcom/noobjsk/capture/CapListActivity;)Lcom/noobjsk/capture/CapPrefs;

    move-result-object p1

    invoke-virtual {p1}, Lcom/noobjsk/capture/CapPrefs;->sort()I

    move-result p1

    invoke-static {p1}, Lcom/noobjsk/capture/CapPrefs;->nextSort(I)I

    move-result p1

    .line 74
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity$1;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-static {v0}, Lcom/noobjsk/capture/CapListActivity;->access$000(Lcom/noobjsk/capture/CapListActivity;)Lcom/noobjsk/capture/CapPrefs;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/noobjsk/capture/CapPrefs;->setSort(I)V

    .line 75
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity$1;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-static {v0}, Lcom/noobjsk/capture/CapListActivity;->access$100(Lcom/noobjsk/capture/CapListActivity;)Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p1}, Lcom/noobjsk/capture/CapPrefs;->sortLabel(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "]"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 76
    iget-object p1, p0, Lcom/noobjsk/capture/CapListActivity$1;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapListActivity;->access$200(Lcom/noobjsk/capture/CapListActivity;)V

    .line 77
    return-void
.end method
