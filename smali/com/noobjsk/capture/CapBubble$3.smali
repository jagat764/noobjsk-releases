.class Lcom/noobjsk/capture/CapBubble$3;
.super Ljava/lang/Object;
.source "CapBubble.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapBubble;->openMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapBubble;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapBubble;)V
    .locals 0

    .line 229
    iput-object p1, p0, Lcom/noobjsk/capture/CapBubble$3;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 232
    if-nez p2, :cond_0

    iget-object p1, p0, Lcom/noobjsk/capture/CapBubble$3;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-static {p1}, Lcom/noobjsk/capture/CapBubble;->access$700(Lcom/noobjsk/capture/CapBubble;)V

    goto :goto_0

    .line 233
    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    iget-object p1, p0, Lcom/noobjsk/capture/CapBubble$3;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-static {p1}, Lcom/noobjsk/capture/CapBubble;->access$1000(Lcom/noobjsk/capture/CapBubble;)V

    goto :goto_0

    .line 234
    :cond_1
    iget-object p1, p0, Lcom/noobjsk/capture/CapBubble$3;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-virtual {p1}, Lcom/noobjsk/capture/CapBubble;->hide()V

    .line 235
    :goto_0
    return-void
.end method
