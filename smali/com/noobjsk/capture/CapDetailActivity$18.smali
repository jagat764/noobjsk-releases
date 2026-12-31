.class Lcom/noobjsk/capture/CapDetailActivity$18;
.super Ljava/lang/Object;
.source "CapDetailActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapDetailActivity;->showSizes()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapDetailActivity;

.field final synthetic val$m:Ljava/lang/StringBuilder;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapDetailActivity;Ljava/lang/StringBuilder;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 721
    iput-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$18;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    iput-object p2, p0, Lcom/noobjsk/capture/CapDetailActivity$18;->val$m:Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 724
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$18;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    iget-object p2, p0, Lcom/noobjsk/capture/CapDetailActivity$18;->val$m:Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "size breakdown copied"

    invoke-static {p1, p2, v0}, Lcom/noobjsk/capture/CapDetailActivity;->access$300(Lcom/noobjsk/capture/CapDetailActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 725
    return-void
.end method
