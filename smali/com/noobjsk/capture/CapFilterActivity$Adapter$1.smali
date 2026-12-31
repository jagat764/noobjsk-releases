.class Lcom/noobjsk/capture/CapFilterActivity$Adapter$1;
.super Ljava/lang/Object;
.source "CapFilterActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapFilterActivity$Adapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/noobjsk/capture/CapFilterActivity$Adapter;

.field final synthetic val$cb:Landroid/widget/CheckBox;

.field final synthetic val$h:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapFilterActivity$Adapter;Landroid/widget/CheckBox;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 191
    iput-object p1, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter$1;->this$1:Lcom/noobjsk/capture/CapFilterActivity$Adapter;

    iput-object p2, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter$1;->val$cb:Landroid/widget/CheckBox;

    iput-object p3, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter$1;->val$h:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 194
    iget-object p1, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter$1;->val$cb:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter$1;->this$1:Lcom/noobjsk/capture/CapFilterActivity$Adapter;

    iget-object p1, p1, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapFilterActivity;->access$300(Lcom/noobjsk/capture/CapFilterActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter$1;->val$h:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 195
    :cond_0
    iget-object p1, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter$1;->this$1:Lcom/noobjsk/capture/CapFilterActivity$Adapter;

    iget-object p1, p1, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapFilterActivity;->access$300(Lcom/noobjsk/capture/CapFilterActivity;)Ljava/util/Set;

    move-result-object p1

    iget-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter$1;->val$h:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 196
    :goto_0
    iget-object p1, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter$1;->this$1:Lcom/noobjsk/capture/CapFilterActivity$Adapter;

    iget-object p1, p1, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapFilterActivity;->access$500(Lcom/noobjsk/capture/CapFilterActivity;)V

    .line 197
    return-void
.end method
