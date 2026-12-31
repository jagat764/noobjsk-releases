.class Lcom/noobjsk/capture/CapDetailActivity$10;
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

    .line 186
    iput-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$10;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 190
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$10;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapDetailActivity;->access$000(Lcom/noobjsk/capture/CapDetailActivity;)Lcom/noobjsk/capture/CapStore$Entry;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 191
    :cond_0
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 192
    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity$10;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-static {v0}, Lcom/noobjsk/capture/CapDetailActivity;->access$000(Lcom/noobjsk/capture/CapDetailActivity;)Lcom/noobjsk/capture/CapStore$Entry;

    move-result-object v0

    iget-object v0, v0, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 195
    new-instance v0, Lcom/noobjsk/capture/CapPrefs;

    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity$10;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-direct {v0, v1}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Lcom/noobjsk/capture/CapPrefs;->setHosts(Ljava/util/Set;)V

    .line 196
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$10;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "list filtered to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity$10;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-static {v1}, Lcom/noobjsk/capture/CapDetailActivity;->access$000(Lcom/noobjsk/capture/CapDetailActivity;)Lcom/noobjsk/capture/CapStore$Entry;

    move-result-object v1

    iget-object v1, v1, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 197
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$10;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity$10;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    const-class v2, Lcom/noobjsk/capture/CapListActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 198
    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 197
    invoke-virtual {p1, v0}, Lcom/noobjsk/capture/CapDetailActivity;->startActivity(Landroid/content/Intent;)V

    .line 199
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$10;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-virtual {p1}, Lcom/noobjsk/capture/CapDetailActivity;->finish()V

    .line 200
    return-void
.end method
