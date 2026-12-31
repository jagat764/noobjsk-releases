.class Lcom/noobjsk/capture/Ui$2;
.super Ljava/lang/Object;
.source "Ui.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/Ui;->showExportResult(Landroid/app/Activity;Lcom/noobjsk/capture/CapExport$Result;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$r:Lcom/noobjsk/capture/CapExport$Result;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapExport$Result;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 404
    iput-object p1, p0, Lcom/noobjsk/capture/Ui$2;->val$r:Lcom/noobjsk/capture/CapExport$Result;

    iput-object p2, p0, Lcom/noobjsk/capture/Ui$2;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 407
    iget-object p1, p0, Lcom/noobjsk/capture/Ui$2;->val$r:Lcom/noobjsk/capture/CapExport$Result;

    iget-boolean p1, p1, Lcom/noobjsk/capture/CapExport$Result;->isPublic:Z

    if-eqz p1, :cond_1

    .line 408
    iget-object p1, p0, Lcom/noobjsk/capture/Ui$2;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/noobjsk/capture/Ui$2;->val$r:Lcom/noobjsk/capture/CapExport$Result;

    iget-object p2, p2, Lcom/noobjsk/capture/CapExport$Result;->file:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/noobjsk/capture/CapStorage;->openFolder(Landroid/app/Activity;Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 409
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_0

    .line 410
    iget-object p1, p0, Lcom/noobjsk/capture/Ui$2;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/noobjsk/capture/Ui$2;->val$r:Lcom/noobjsk/capture/CapExport$Result;

    iget-object p2, p2, Lcom/noobjsk/capture/CapExport$Result;->dirPath:Ljava/lang/String;

    const-string v0, "no file manager - path copied"

    invoke-static {p1, p2, v0}, Lcom/noobjsk/capture/Ui;->copyText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    :cond_0
    goto :goto_0

    .line 413
    :cond_1
    iget-object p1, p0, Lcom/noobjsk/capture/Ui$2;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/noobjsk/capture/Ui$2;->val$r:Lcom/noobjsk/capture/CapExport$Result;

    invoke-static {p1, p2}, Lcom/noobjsk/capture/Ui;->access$000(Landroid/app/Activity;Lcom/noobjsk/capture/CapExport$Result;)V

    .line 415
    :goto_0
    return-void
.end method
