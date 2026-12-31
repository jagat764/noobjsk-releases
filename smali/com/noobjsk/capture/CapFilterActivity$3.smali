.class Lcom/noobjsk/capture/CapFilterActivity$3;
.super Ljava/lang/Object;
.source "CapFilterActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapFilterActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapFilterActivity;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapFilterActivity;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/noobjsk/capture/CapFilterActivity$3;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 90
    iget-object p1, p0, Lcom/noobjsk/capture/CapFilterActivity$3;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapFilterActivity;->access$300(Lcom/noobjsk/capture/CapFilterActivity;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 91
    iget-object p1, p0, Lcom/noobjsk/capture/CapFilterActivity$3;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapFilterActivity;->access$400(Lcom/noobjsk/capture/CapFilterActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/noobjsk/capture/CapFilterActivity$3;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-static {v1}, Lcom/noobjsk/capture/CapFilterActivity;->access$300(Lcom/noobjsk/capture/CapFilterActivity;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 92
    :cond_0
    iget-object p1, p0, Lcom/noobjsk/capture/CapFilterActivity$3;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapFilterActivity;->access$500(Lcom/noobjsk/capture/CapFilterActivity;)V

    .line 93
    return-void
.end method
