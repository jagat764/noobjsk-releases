.class Lcom/noobjsk/capture/CapDetailActivity$2;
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

    .line 70
    iput-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$2;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 73
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$2;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapDetailActivity;->access$000(Lcom/noobjsk/capture/CapDetailActivity;)Lcom/noobjsk/capture/CapStore$Entry;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 74
    :cond_0
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$2;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapDetailActivity;->access$100(Lcom/noobjsk/capture/CapDetailActivity;)Lcom/noobjsk/capture/CapStore;

    move-result-object p1

    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity$2;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-static {v0}, Lcom/noobjsk/capture/CapDetailActivity;->access$000(Lcom/noobjsk/capture/CapDetailActivity;)Lcom/noobjsk/capture/CapStore$Entry;

    move-result-object v0

    iget-wide v0, v0, Lcom/noobjsk/capture/CapStore$Entry;->id:J

    invoke-virtual {p1, v0, v1}, Lcom/noobjsk/capture/CapStore;->toggleBookmark(J)Z

    move-result p1

    .line 75
    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity$2;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-static {v0}, Lcom/noobjsk/capture/CapDetailActivity;->access$000(Lcom/noobjsk/capture/CapDetailActivity;)Lcom/noobjsk/capture/CapStore$Entry;

    move-result-object v0

    iput-boolean p1, v0, Lcom/noobjsk/capture/CapStore$Entry;->bookmark:Z

    .line 76
    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity$2;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-static {v0}, Lcom/noobjsk/capture/CapDetailActivity;->access$200(Lcom/noobjsk/capture/CapDetailActivity;)Landroid/widget/Button;

    move-result-object v0

    if-eqz p1, :cond_1

    const-string v1, "[\u2605]"

    goto :goto_0

    :cond_1
    const-string v1, "[\u2606]"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 77
    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity$2;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-static {v0}, Lcom/noobjsk/capture/CapDetailActivity;->access$200(Lcom/noobjsk/capture/CapDetailActivity;)Landroid/widget/Button;

    move-result-object v0

    if-eqz p1, :cond_2

    sget v1, Lcom/noobjsk/capture/Ui;->AMBER:I

    goto :goto_1

    :cond_2
    sget v1, Lcom/noobjsk/capture/Ui;->GREEN:I

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 78
    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity$2;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    if-eqz p1, :cond_3

    const-string p1, "bookmarked"

    goto :goto_2

    :cond_3
    const-string p1, "unbookmarked"

    :goto_2
    invoke-static {v0, p1}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 79
    return-void
.end method
