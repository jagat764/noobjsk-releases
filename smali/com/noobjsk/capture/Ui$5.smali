.class Lcom/noobjsk/capture/Ui$5;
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


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 427
    iput-object p1, p0, Lcom/noobjsk/capture/Ui$5;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 430
    iget-object p1, p0, Lcom/noobjsk/capture/Ui$5;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/noobjsk/capture/Ui;->grantAndRetry(Landroid/app/Activity;)V

    .line 431
    return-void
.end method
