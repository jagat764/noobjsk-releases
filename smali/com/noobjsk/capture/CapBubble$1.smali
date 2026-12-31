.class Lcom/noobjsk/capture/CapBubble$1;
.super Ljava/lang/Object;
.source "CapBubble.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/noobjsk/capture/CapBubble;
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

    .line 53
    iput-object p1, p0, Lcom/noobjsk/capture/CapBubble$1;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 56
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble$1;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-static {v0}, Lcom/noobjsk/capture/CapBubble;->access$000(Lcom/noobjsk/capture/CapBubble;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 58
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble$1;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-static {v0}, Lcom/noobjsk/capture/CapBubble;->access$100(Lcom/noobjsk/capture/CapBubble;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 60
    goto :goto_0

    .line 59
    :catchall_0
    move-exception v0

    .line 61
    :goto_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble$1;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-static {v0}, Lcom/noobjsk/capture/CapBubble;->access$200(Lcom/noobjsk/capture/CapBubble;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 62
    return-void
.end method
