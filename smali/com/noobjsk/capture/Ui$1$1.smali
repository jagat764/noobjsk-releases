.class Lcom/noobjsk/capture/Ui$1$1;
.super Ljava/lang/Object;
.source "Ui.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/Ui$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/Ui$1;

.field final synthetic val$r:Lcom/noobjsk/capture/CapExport$Result;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/Ui$1;Lcom/noobjsk/capture/CapExport$Result;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 345
    iput-object p1, p0, Lcom/noobjsk/capture/Ui$1$1;->this$0:Lcom/noobjsk/capture/Ui$1;

    iput-object p2, p0, Lcom/noobjsk/capture/Ui$1$1;->val$r:Lcom/noobjsk/capture/CapExport$Result;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 349
    :try_start_0
    iget-object v0, p0, Lcom/noobjsk/capture/Ui$1$1;->this$0:Lcom/noobjsk/capture/Ui$1;

    iget-object v0, v0, Lcom/noobjsk/capture/Ui$1;->val$pd:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 351
    goto :goto_0

    .line 350
    :catchall_0
    move-exception v0

    .line 352
    :goto_0
    iget-object v0, p0, Lcom/noobjsk/capture/Ui$1$1;->val$r:Lcom/noobjsk/capture/CapExport$Result;

    iget-object v0, v0, Lcom/noobjsk/capture/CapExport$Result;->file:Ljava/io/File;

    if-nez v0, :cond_1

    .line 353
    iget-object v0, p0, Lcom/noobjsk/capture/Ui$1$1;->this$0:Lcom/noobjsk/capture/Ui$1;

    iget-object v0, v0, Lcom/noobjsk/capture/Ui$1;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/noobjsk/capture/Ui$1$1;->val$r:Lcom/noobjsk/capture/CapExport$Result;

    iget-object v1, v1, Lcom/noobjsk/capture/CapExport$Result;->error:Ljava/lang/String;

    if-nez v1, :cond_0

    const-string v1, "export failed"

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lcom/noobjsk/capture/Ui$1$1;->val$r:Lcom/noobjsk/capture/CapExport$Result;

    iget-object v1, v1, Lcom/noobjsk/capture/CapExport$Result;->error:Ljava/lang/String;

    :goto_1
    invoke-static {v0, v1}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 354
    return-void

    .line 356
    :cond_1
    iget-object v0, p0, Lcom/noobjsk/capture/Ui$1$1;->this$0:Lcom/noobjsk/capture/Ui$1;

    iget-object v0, v0, Lcom/noobjsk/capture/Ui$1;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/noobjsk/capture/Ui$1$1;->val$r:Lcom/noobjsk/capture/CapExport$Result;

    invoke-static {v0, v1}, Lcom/noobjsk/capture/Ui;->showExportResult(Landroid/app/Activity;Lcom/noobjsk/capture/CapExport$Result;)V

    .line 357
    return-void
.end method
