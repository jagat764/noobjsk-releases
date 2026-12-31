.class Lcom/noobjsk/capture/Ui$6;
.super Ljava/lang/Object;
.source "Ui.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/Ui;->exportOptionsDialog(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$bm:[Z

.field final synthetic val$har:[Z

.field final synthetic val$p:Lcom/noobjsk/capture/CapPrefs;

.field final synthetic val$pattern:Landroid/widget/EditText;

.field final synthetic val$raw:[Z

.field final synthetic val$red:[Z

.field final synthetic val$txt:[Z


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapPrefs;[Z[Z[Z[Z[ZLandroid/widget/EditText;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 525
    iput-object p1, p0, Lcom/noobjsk/capture/Ui$6;->val$p:Lcom/noobjsk/capture/CapPrefs;

    iput-object p2, p0, Lcom/noobjsk/capture/Ui$6;->val$har:[Z

    iput-object p3, p0, Lcom/noobjsk/capture/Ui$6;->val$txt:[Z

    iput-object p4, p0, Lcom/noobjsk/capture/Ui$6;->val$raw:[Z

    iput-object p5, p0, Lcom/noobjsk/capture/Ui$6;->val$bm:[Z

    iput-object p6, p0, Lcom/noobjsk/capture/Ui$6;->val$red:[Z

    iput-object p7, p0, Lcom/noobjsk/capture/Ui$6;->val$pattern:Landroid/widget/EditText;

    iput-object p8, p0, Lcom/noobjsk/capture/Ui$6;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 528
    iget-object p1, p0, Lcom/noobjsk/capture/Ui$6;->val$p:Lcom/noobjsk/capture/CapPrefs;

    iget-object p2, p0, Lcom/noobjsk/capture/Ui$6;->val$har:[Z

    const/4 v0, 0x0

    aget-boolean p2, p2, v0

    iget-object v1, p0, Lcom/noobjsk/capture/Ui$6;->val$txt:[Z

    aget-boolean v1, v1, v0

    iget-object v2, p0, Lcom/noobjsk/capture/Ui$6;->val$raw:[Z

    aget-boolean v2, v2, v0

    iget-object v3, p0, Lcom/noobjsk/capture/Ui$6;->val$bm:[Z

    aget-boolean v3, v3, v0

    invoke-virtual {p1, p2, v1, v2, v3}, Lcom/noobjsk/capture/CapPrefs;->setExportOptions(ZZZZ)V

    .line 529
    iget-object p1, p0, Lcom/noobjsk/capture/Ui$6;->val$p:Lcom/noobjsk/capture/CapPrefs;

    iget-object p2, p0, Lcom/noobjsk/capture/Ui$6;->val$red:[Z

    aget-boolean p2, p2, v0

    invoke-virtual {p1, p2}, Lcom/noobjsk/capture/CapPrefs;->setRedact(Z)V

    .line 530
    iget-object p1, p0, Lcom/noobjsk/capture/Ui$6;->val$p:Lcom/noobjsk/capture/CapPrefs;

    iget-object p2, p0, Lcom/noobjsk/capture/Ui$6;->val$pattern:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/noobjsk/capture/CapPrefs;->setPattern(Ljava/lang/String;)V

    .line 531
    iget-object p1, p0, Lcom/noobjsk/capture/Ui$6;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/noobjsk/capture/Ui;->exportAsync(Landroid/app/Activity;)V

    .line 532
    return-void
.end method
