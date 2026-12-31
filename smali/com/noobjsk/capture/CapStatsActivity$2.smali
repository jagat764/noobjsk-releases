.class Lcom/noobjsk/capture/CapStatsActivity$2;
.super Ljava/lang/Object;
.source "CapStatsActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapStatsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapStatsActivity;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapStatsActivity;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/noobjsk/capture/CapStatsActivity$2;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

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

    .line 74
    iget-object p1, p0, Lcom/noobjsk/capture/CapStatsActivity$2;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapStatsActivity;->access$100(Lcom/noobjsk/capture/CapStatsActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    const/4 p2, 0x0

    aget-object p1, p1, p2

    .line 76
    :try_start_0
    new-instance p2, Landroid/app/AlertDialog$Builder;

    iget-object p3, p0, Lcom/noobjsk/capture/CapStatsActivity$2;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    invoke-direct {p2, p3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 77
    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string p3, "Filter the capture list to this host only?"

    .line 78
    invoke-virtual {p2, p3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string p3, "cancel"

    .line 79
    const/4 p4, 0x0

    invoke-virtual {p2, p3, p4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string p3, "filter"

    new-instance p4, Lcom/noobjsk/capture/CapStatsActivity$2$1;

    invoke-direct {p4, p0, p1}, Lcom/noobjsk/capture/CapStatsActivity$2$1;-><init>(Lcom/noobjsk/capture/CapStatsActivity$2;Ljava/lang/String;)V

    .line 80
    invoke-virtual {p2, p3, p4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 90
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 92
    goto :goto_0

    .line 91
    :catchall_0
    move-exception p1

    .line 93
    :goto_0
    return-void
.end method
