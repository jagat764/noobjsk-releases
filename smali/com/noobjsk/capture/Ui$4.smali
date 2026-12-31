.class Lcom/noobjsk/capture/Ui$4;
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

    .line 419
    iput-object p1, p0, Lcom/noobjsk/capture/Ui$4;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/noobjsk/capture/Ui$4;->val$r:Lcom/noobjsk/capture/CapExport$Result;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 422
    iget-object p1, p0, Lcom/noobjsk/capture/Ui$4;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/noobjsk/capture/Ui$4;->val$r:Lcom/noobjsk/capture/CapExport$Result;

    invoke-static {p1, p2}, Lcom/noobjsk/capture/Ui;->access$000(Landroid/app/Activity;Lcom/noobjsk/capture/CapExport$Result;)V

    .line 423
    return-void
.end method
