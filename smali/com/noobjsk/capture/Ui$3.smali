.class Lcom/noobjsk/capture/Ui$3;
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
.method constructor <init>(Landroid/app/Activity;Lcom/noobjsk/capture/CapExport$Result;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 397
    iput-object p1, p0, Lcom/noobjsk/capture/Ui$3;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/noobjsk/capture/Ui$3;->val$r:Lcom/noobjsk/capture/CapExport$Result;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 400
    iget-object p1, p0, Lcom/noobjsk/capture/Ui$3;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/noobjsk/capture/Ui$3;->val$r:Lcom/noobjsk/capture/CapExport$Result;

    iget-object p2, p2, Lcom/noobjsk/capture/CapExport$Result;->dirPath:Ljava/lang/String;

    const-string v0, "folder path copied"

    invoke-static {p1, p2, v0}, Lcom/noobjsk/capture/Ui;->copyText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 401
    return-void
.end method
