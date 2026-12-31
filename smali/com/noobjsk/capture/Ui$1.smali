.class Lcom/noobjsk/capture/Ui$1;
.super Ljava/lang/Object;
.source "Ui.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/Ui;->exportAsync(Landroid/app/Activity;Ljava/io/File;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$forceDir:Ljava/io/File;

.field final synthetic val$pd:Landroid/app/ProgressDialog;

.field final synthetic val$prefs:Lcom/noobjsk/capture/CapPrefs;

.field final synthetic val$whyHint:I


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/noobjsk/capture/CapPrefs;Ljava/io/File;ILandroid/app/ProgressDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 340
    iput-object p1, p0, Lcom/noobjsk/capture/Ui$1;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/noobjsk/capture/Ui$1;->val$prefs:Lcom/noobjsk/capture/CapPrefs;

    iput-object p3, p0, Lcom/noobjsk/capture/Ui$1;->val$forceDir:Ljava/io/File;

    iput p4, p0, Lcom/noobjsk/capture/Ui$1;->val$whyHint:I

    iput-object p5, p0, Lcom/noobjsk/capture/Ui$1;->val$pd:Landroid/app/ProgressDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 343
    iget-object v0, p0, Lcom/noobjsk/capture/Ui$1;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v0, p0, Lcom/noobjsk/capture/Ui$1;->val$prefs:Lcom/noobjsk/capture/CapPrefs;

    .line 344
    invoke-virtual {v0}, Lcom/noobjsk/capture/CapPrefs;->hosts()Ljava/util/Set;

    move-result-object v2

    iget-object v0, p0, Lcom/noobjsk/capture/Ui$1;->val$prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v0}, Lcom/noobjsk/capture/CapPrefs;->mode()I

    move-result v3

    const-string v4, ""

    iget-object v5, p0, Lcom/noobjsk/capture/Ui$1;->val$forceDir:Ljava/io/File;

    iget v6, p0, Lcom/noobjsk/capture/Ui$1;->val$whyHint:I

    .line 343
    invoke-static/range {v1 .. v6}, Lcom/noobjsk/capture/CapExport;->export(Landroid/content/Context;Ljava/util/Set;ILjava/lang/String;Ljava/io/File;I)Lcom/noobjsk/capture/CapExport$Result;

    move-result-object v0

    .line 345
    iget-object v1, p0, Lcom/noobjsk/capture/Ui$1;->val$act:Landroid/app/Activity;

    new-instance v2, Lcom/noobjsk/capture/Ui$1$1;

    invoke-direct {v2, p0, v0}, Lcom/noobjsk/capture/Ui$1$1;-><init>(Lcom/noobjsk/capture/Ui$1;Lcom/noobjsk/capture/CapExport$Result;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 359
    return-void
.end method
