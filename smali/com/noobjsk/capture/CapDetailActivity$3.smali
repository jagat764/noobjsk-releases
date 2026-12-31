.class Lcom/noobjsk/capture/CapDetailActivity$3;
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

    .line 102
    iput-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$3;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 105
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$3;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapDetailActivity;->access$000(Lcom/noobjsk/capture/CapDetailActivity;)Lcom/noobjsk/capture/CapStore$Entry;

    move-result-object v0

    invoke-static {v0}, Lcom/noobjsk/capture/Ui;->asCurl(Lcom/noobjsk/capture/CapStore$Entry;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "cURL copied"

    invoke-static {p1, v0, v1}, Lcom/noobjsk/capture/CapDetailActivity;->access$300(Lcom/noobjsk/capture/CapDetailActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    return-void
.end method
