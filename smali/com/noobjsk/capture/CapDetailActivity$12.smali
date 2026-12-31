.class Lcom/noobjsk/capture/CapDetailActivity$12;
.super Ljava/lang/Object;
.source "CapDetailActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapDetailActivity;->confirmReplay()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapDetailActivity;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapDetailActivity;)V
    .locals 0

    .line 347
    iput-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$12;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 350
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity$12;->this$0:Lcom/noobjsk/capture/CapDetailActivity;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/noobjsk/capture/CapDetailActivity;->access$700(Lcom/noobjsk/capture/CapDetailActivity;Z)V

    .line 351
    return-void
.end method
