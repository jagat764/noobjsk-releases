.class Lcom/noobjsk/capture/CapSettingsActivity$11;
.super Ljava/lang/Object;
.source "CapSettingsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapSettingsActivity;->editCustomPath()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapSettingsActivity;

.field final synthetic val$in:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapSettingsActivity;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 302
    iput-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$11;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    iput-object p2, p0, Lcom/noobjsk/capture/CapSettingsActivity$11;->val$in:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 305
    iget-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$11;->val$in:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 306
    iget-object p2, p0, Lcom/noobjsk/capture/CapSettingsActivity$11;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-static {p2}, Lcom/noobjsk/capture/CapSettingsActivity;->access$100(Lcom/noobjsk/capture/CapSettingsActivity;)Lcom/noobjsk/capture/CapPrefs;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    :cond_0
    invoke-virtual {p2, p1}, Lcom/noobjsk/capture/CapPrefs;->setSaveDir(Ljava/lang/String;)V

    .line 307
    iget-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$11;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapSettingsActivity;->access$200(Lcom/noobjsk/capture/CapSettingsActivity;)V

    .line 308
    iget-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$11;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapStorage;->resolve(Landroid/content/Context;)Lcom/noobjsk/capture/CapStorage$Target;

    move-result-object p1

    .line 309
    iget-object p2, p0, Lcom/noobjsk/capture/CapSettingsActivity$11;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "using: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lcom/noobjsk/capture/CapStorage$Target;->dir:Ljava/io/File;

    .line 310
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 309
    invoke-static {p2, p1}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 311
    return-void
.end method
