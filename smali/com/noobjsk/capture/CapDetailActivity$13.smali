.class Lcom/noobjsk/capture/CapDetailActivity$13;
.super Ljava/lang/Object;
.source "CapDetailActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapDetailActivity;->doReplay(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapDetailActivity;

.field final synthetic val$body:Ljava/lang/String;

.field final synthetic val$bodyKnown:Z

.field final synthetic val$confirmed:Z

.field final synthetic val$contentType:Ljava/lang/String;

.field final synthetic val$method:Ljava/lang/String;

.field final synthetic val$pd:Landroid/app/ProgressDialog;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapDetailActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/app/ProgressDialog;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 381
    iput-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$13;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    iput-object p2, p0, Lcom/noobjsk/capture/CapDetailActivity$13;->val$url:Ljava/lang/String;

    iput-object p3, p0, Lcom/noobjsk/capture/CapDetailActivity$13;->val$method:Ljava/lang/String;

    iput-object p4, p0, Lcom/noobjsk/capture/CapDetailActivity$13;->val$body:Ljava/lang/String;

    iput-object p5, p0, Lcom/noobjsk/capture/CapDetailActivity$13;->val$contentType:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/noobjsk/capture/CapDetailActivity$13;->val$confirmed:Z

    iput-object p7, p0, Lcom/noobjsk/capture/CapDetailActivity$13;->val$pd:Landroid/app/ProgressDialog;

    iput-boolean p8, p0, Lcom/noobjsk/capture/CapDetailActivity$13;->val$bodyKnown:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 390
    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity$13;->val$url:Ljava/lang/String;

    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity$13;->val$method:Ljava/lang/String;

    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity$13;->val$body:Ljava/lang/String;

    iget-object v3, p0, Lcom/noobjsk/capture/CapDetailActivity$13;->val$contentType:Ljava/lang/String;

    iget-boolean v4, p0, Lcom/noobjsk/capture/CapDetailActivity$13;->val$confirmed:Z

    iget-object v5, p0, Lcom/noobjsk/capture/CapDetailActivity$13;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    .line 391
    invoke-static {v5}, Lcom/noobjsk/capture/CapDetailActivity;->access$000(Lcom/noobjsk/capture/CapDetailActivity;)Lcom/noobjsk/capture/CapStore$Entry;

    move-result-object v5

    iget-object v5, v5, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    .line 390
    invoke-static/range {v0 .. v5}, Lcom/noobjsk/capture/CapHook;->replay(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)[Ljava/lang/Object;

    move-result-object v0

    .line 392
    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity$13;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    new-instance v2, Lcom/noobjsk/capture/CapDetailActivity$13$1;

    invoke-direct {v2, p0, v0}, Lcom/noobjsk/capture/CapDetailActivity$13$1;-><init>(Lcom/noobjsk/capture/CapDetailActivity$13;[Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Lcom/noobjsk/capture/CapDetailActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 402
    return-void
.end method
