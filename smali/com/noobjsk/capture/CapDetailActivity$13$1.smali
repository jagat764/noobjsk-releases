.class Lcom/noobjsk/capture/CapDetailActivity$13$1;
.super Ljava/lang/Object;
.source "CapDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapDetailActivity$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/noobjsk/capture/CapDetailActivity$13;

.field final synthetic val$r:[Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapDetailActivity$13;[Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 392
    iput-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$13$1;->this$1:Lcom/noobjsk/capture/CapDetailActivity$13;

    iput-object p2, p0, Lcom/noobjsk/capture/CapDetailActivity$13$1;->val$r:[Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 396
    :try_start_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity$13$1;->this$1:Lcom/noobjsk/capture/CapDetailActivity$13;

    iget-object v0, v0, Lcom/noobjsk/capture/CapDetailActivity$13;->val$pd:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 398
    goto :goto_0

    .line 397
    :catchall_0
    move-exception v0

    .line 399
    :goto_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity$13$1;->this$1:Lcom/noobjsk/capture/CapDetailActivity$13;

    iget-object v1, v0, Lcom/noobjsk/capture/CapDetailActivity$13;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity$13$1;->val$r:[Ljava/lang/Object;

    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity$13$1;->this$1:Lcom/noobjsk/capture/CapDetailActivity$13;

    iget-object v3, v0, Lcom/noobjsk/capture/CapDetailActivity$13;->val$method:Ljava/lang/String;

    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity$13$1;->this$1:Lcom/noobjsk/capture/CapDetailActivity$13;

    iget-object v4, v0, Lcom/noobjsk/capture/CapDetailActivity$13;->val$url:Ljava/lang/String;

    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity$13$1;->this$1:Lcom/noobjsk/capture/CapDetailActivity$13;

    iget-boolean v5, v0, Lcom/noobjsk/capture/CapDetailActivity$13;->val$bodyKnown:Z

    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity$13$1;->this$1:Lcom/noobjsk/capture/CapDetailActivity$13;

    iget-boolean v6, v0, Lcom/noobjsk/capture/CapDetailActivity$13;->val$confirmed:Z

    invoke-static/range {v1 .. v6}, Lcom/noobjsk/capture/CapDetailActivity;->access$800(Lcom/noobjsk/capture/CapDetailActivity;[Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZZ)V

    .line 400
    return-void
.end method
