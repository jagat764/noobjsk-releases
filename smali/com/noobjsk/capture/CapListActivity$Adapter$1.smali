.class Lcom/noobjsk/capture/CapListActivity$Adapter$1;
.super Ljava/lang/Object;
.source "CapListActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapListActivity$Adapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/noobjsk/capture/CapListActivity$Adapter;

.field final synthetic val$e:Lcom/noobjsk/capture/CapStore$Entry;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapListActivity$Adapter;Lcom/noobjsk/capture/CapStore$Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 382
    iput-object p1, p0, Lcom/noobjsk/capture/CapListActivity$Adapter$1;->this$1:Lcom/noobjsk/capture/CapListActivity$Adapter;

    iput-object p2, p0, Lcom/noobjsk/capture/CapListActivity$Adapter$1;->val$e:Lcom/noobjsk/capture/CapStore$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 385
    iget-object p1, p0, Lcom/noobjsk/capture/CapListActivity$Adapter$1;->this$1:Lcom/noobjsk/capture/CapListActivity$Adapter;

    iget-object p1, p1, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapListActivity;->access$700(Lcom/noobjsk/capture/CapListActivity;)Lcom/noobjsk/capture/CapStore;

    move-result-object p1

    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity$Adapter$1;->val$e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-wide v0, v0, Lcom/noobjsk/capture/CapStore$Entry;->id:J

    invoke-virtual {p1, v0, v1}, Lcom/noobjsk/capture/CapStore;->toggleBookmark(J)Z

    .line 386
    iget-object p1, p0, Lcom/noobjsk/capture/CapListActivity$Adapter$1;->this$1:Lcom/noobjsk/capture/CapListActivity$Adapter;

    iget-object p1, p1, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapListActivity;->access$200(Lcom/noobjsk/capture/CapListActivity;)V

    .line 387
    return-void
.end method
