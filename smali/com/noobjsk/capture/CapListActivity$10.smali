.class Lcom/noobjsk/capture/CapListActivity$10;
.super Ljava/lang/Object;
.source "CapListActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

    .line 208
    iput-object p1, p0, Lcom/noobjsk/capture/CapListActivity$10;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 211
    iget-object p1, p0, Lcom/noobjsk/capture/CapListActivity$10;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapListActivity;->access$600(Lcom/noobjsk/capture/CapListActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/noobjsk/capture/CapStore$Entry;

    .line 212
    new-instance p2, Landroid/content/Intent;

    iget-object p3, p0, Lcom/noobjsk/capture/CapListActivity$10;->this$0:Lcom/noobjsk/capture/CapListActivity;

    const-class p4, Lcom/noobjsk/capture/CapDetailActivity;

    invoke-direct {p2, p3, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 213
    const-string p3, "id"

    iget-wide p4, p1, Lcom/noobjsk/capture/CapStore$Entry;->id:J

    invoke-virtual {p2, p3, p4, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 214
    iget-object p1, p0, Lcom/noobjsk/capture/CapListActivity$10;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-virtual {p1, p2}, Lcom/noobjsk/capture/CapListActivity;->startActivity(Landroid/content/Intent;)V

    .line 215
    return-void
.end method
