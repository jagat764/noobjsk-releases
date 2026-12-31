.class Lcom/noobjsk/capture/CapStatsActivity$2$1;
.super Ljava/lang/Object;
.source "CapStatsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapStatsActivity$2;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/noobjsk/capture/CapStatsActivity$2;

.field final synthetic val$host:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapStatsActivity$2;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 80
    iput-object p1, p0, Lcom/noobjsk/capture/CapStatsActivity$2$1;->this$1:Lcom/noobjsk/capture/CapStatsActivity$2;

    iput-object p2, p0, Lcom/noobjsk/capture/CapStatsActivity$2$1;->val$host:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 83
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 84
    iget-object p2, p0, Lcom/noobjsk/capture/CapStatsActivity$2$1;->val$host:Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 85
    new-instance p2, Lcom/noobjsk/capture/CapPrefs;

    iget-object v0, p0, Lcom/noobjsk/capture/CapStatsActivity$2$1;->this$1:Lcom/noobjsk/capture/CapStatsActivity$2;

    iget-object v0, v0, Lcom/noobjsk/capture/CapStatsActivity$2;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    invoke-direct {p2, v0}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p1}, Lcom/noobjsk/capture/CapPrefs;->setHosts(Ljava/util/Set;)V

    .line 86
    iget-object p1, p0, Lcom/noobjsk/capture/CapStatsActivity$2$1;->this$1:Lcom/noobjsk/capture/CapStatsActivity$2;

    iget-object p1, p1, Lcom/noobjsk/capture/CapStatsActivity$2;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "filter: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v0, p0, Lcom/noobjsk/capture/CapStatsActivity$2$1;->val$host:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 87
    iget-object p1, p0, Lcom/noobjsk/capture/CapStatsActivity$2$1;->this$1:Lcom/noobjsk/capture/CapStatsActivity$2;

    iget-object p1, p1, Lcom/noobjsk/capture/CapStatsActivity$2;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    invoke-virtual {p1}, Lcom/noobjsk/capture/CapStatsActivity;->finish()V

    .line 88
    return-void
.end method
