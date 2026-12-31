.class Lcom/noobjsk/capture/CapDetailActivity$4;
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

    .line 111
    iput-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$4;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 114
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$4;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapDetailActivity;->access$000(Lcom/noobjsk/capture/CapDetailActivity;)Lcom/noobjsk/capture/CapStore$Entry;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity$4;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-static {v0}, Lcom/noobjsk/capture/CapDetailActivity;->access$000(Lcom/noobjsk/capture/CapDetailActivity;)Lcom/noobjsk/capture/CapStore$Entry;

    move-result-object v0

    iget-object v0, v0, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    :goto_0
    const-string v1, "URL copied"

    invoke-static {p1, v0, v1}, Lcom/noobjsk/capture/CapDetailActivity;->access$300(Lcom/noobjsk/capture/CapDetailActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    return-void
.end method
