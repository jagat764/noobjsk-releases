.class Lcom/noobjsk/capture/CapListActivity$11;
.super Ljava/lang/Object;
.source "CapListActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapListActivity;->confirmClear()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapListActivity;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapListActivity;)V
    .locals 0

    .line 257
    iput-object p1, p0, Lcom/noobjsk/capture/CapListActivity$11;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 260
    iget-object p1, p0, Lcom/noobjsk/capture/CapListActivity$11;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapListActivity;->access$700(Lcom/noobjsk/capture/CapListActivity;)Lcom/noobjsk/capture/CapStore;

    move-result-object p1

    invoke-virtual {p1}, Lcom/noobjsk/capture/CapStore;->clearAll()V

    .line 261
    iget-object p1, p0, Lcom/noobjsk/capture/CapListActivity$11;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapListActivity;->access$200(Lcom/noobjsk/capture/CapListActivity;)V

    .line 262
    iget-object p1, p0, Lcom/noobjsk/capture/CapListActivity$11;->this$0:Lcom/noobjsk/capture/CapListActivity;

    const-string p2, "captures cleared"

    invoke-static {p1, p2}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 263
    return-void
.end method
