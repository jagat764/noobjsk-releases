.class Lcom/noobjsk/capture/CapBubble$2;
.super Ljava/lang/Object;
.source "CapBubble.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapBubble;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field downAt:J

.field downX:F

.field downY:F

.field moved:Z

.field startX:I

.field startY:I

.field final synthetic this$0:Lcom/noobjsk/capture/CapBubble;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapBubble;)V
    .locals 0

    .line 129
    iput-object p1, p0, Lcom/noobjsk/capture/CapBubble$2;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 137
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_0

    .line 169
    return v0

    .line 147
    :pswitch_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v0, p0, Lcom/noobjsk/capture/CapBubble$2;->downX:F

    sub-float/2addr p1, v0

    float-to-int p1, p1

    .line 148
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v0, p0, Lcom/noobjsk/capture/CapBubble$2;->downY:F

    sub-float/2addr p2, v0

    float-to-int p2, p2

    .line 149
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget-object v2, p0, Lcom/noobjsk/capture/CapBubble$2;->this$0:Lcom/noobjsk/capture/CapBubble;

    const/4 v3, 0x6

    invoke-static {v2, v3}, Lcom/noobjsk/capture/CapBubble;->access$400(Lcom/noobjsk/capture/CapBubble;I)I

    move-result v2

    if-gt v0, v2, :cond_0

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget-object v2, p0, Lcom/noobjsk/capture/CapBubble$2;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-static {v2, v3}, Lcom/noobjsk/capture/CapBubble;->access$400(Lcom/noobjsk/capture/CapBubble;I)I

    move-result v2

    if-le v0, v2, :cond_1

    :cond_0
    iput-boolean v1, p0, Lcom/noobjsk/capture/CapBubble$2;->moved:Z

    .line 150
    :cond_1
    iget-boolean v0, p0, Lcom/noobjsk/capture/CapBubble$2;->moved:Z

    if-eqz v0, :cond_2

    .line 151
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble$2;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-static {v0}, Lcom/noobjsk/capture/CapBubble;->access$300(Lcom/noobjsk/capture/CapBubble;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v2, p0, Lcom/noobjsk/capture/CapBubble$2;->startX:I

    add-int/2addr v2, p1

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 152
    iget-object p1, p0, Lcom/noobjsk/capture/CapBubble$2;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-static {p1}, Lcom/noobjsk/capture/CapBubble;->access$300(Lcom/noobjsk/capture/CapBubble;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget v0, p0, Lcom/noobjsk/capture/CapBubble$2;->startY:I

    add-int/2addr v0, p2

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 154
    :try_start_0
    iget-object p1, p0, Lcom/noobjsk/capture/CapBubble$2;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-static {p1}, Lcom/noobjsk/capture/CapBubble;->access$600(Lcom/noobjsk/capture/CapBubble;)Landroid/view/WindowManager;

    move-result-object p1

    iget-object p2, p0, Lcom/noobjsk/capture/CapBubble$2;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-static {p2}, Lcom/noobjsk/capture/CapBubble;->access$500(Lcom/noobjsk/capture/CapBubble;)Landroid/widget/LinearLayout;

    move-result-object p2

    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble$2;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-static {v0}, Lcom/noobjsk/capture/CapBubble;->access$300(Lcom/noobjsk/capture/CapBubble;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 156
    goto :goto_0

    .line 155
    :catchall_0
    move-exception p1

    .line 158
    :cond_2
    :goto_0
    return v1

    .line 160
    :pswitch_1
    iget-boolean p1, p0, Lcom/noobjsk/capture/CapBubble$2;->moved:Z

    if-nez p1, :cond_4

    .line 161
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-wide v2, p0, Lcom/noobjsk/capture/CapBubble$2;->downAt:J

    sub-long/2addr p1, v2

    .line 162
    const-wide/16 v2, 0x1f4

    cmp-long v0, p1, v2

    if-lez v0, :cond_3

    iget-object p1, p0, Lcom/noobjsk/capture/CapBubble$2;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-static {p1}, Lcom/noobjsk/capture/CapBubble;->access$700(Lcom/noobjsk/capture/CapBubble;)V

    goto :goto_1

    .line 163
    :cond_3
    iget-object p1, p0, Lcom/noobjsk/capture/CapBubble$2;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-static {p1}, Lcom/noobjsk/capture/CapBubble;->access$800(Lcom/noobjsk/capture/CapBubble;)V

    .line 164
    :goto_1
    goto :goto_2

    .line 165
    :cond_4
    iget-object p1, p0, Lcom/noobjsk/capture/CapBubble$2;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-static {p1}, Lcom/noobjsk/capture/CapBubble;->access$900(Lcom/noobjsk/capture/CapBubble;)Lcom/noobjsk/capture/CapPrefs;

    move-result-object p1

    iget-object p2, p0, Lcom/noobjsk/capture/CapBubble$2;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-static {p2}, Lcom/noobjsk/capture/CapBubble;->access$300(Lcom/noobjsk/capture/CapBubble;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble$2;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-static {v0}, Lcom/noobjsk/capture/CapBubble;->access$300(Lcom/noobjsk/capture/CapBubble;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-virtual {p1, p2, v0}, Lcom/noobjsk/capture/CapPrefs;->setBubble(II)V

    .line 167
    :goto_2
    return v1

    .line 139
    :pswitch_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lcom/noobjsk/capture/CapBubble$2;->downX:F

    .line 140
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lcom/noobjsk/capture/CapBubble$2;->downY:F

    .line 141
    iget-object p1, p0, Lcom/noobjsk/capture/CapBubble$2;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-static {p1}, Lcom/noobjsk/capture/CapBubble;->access$300(Lcom/noobjsk/capture/CapBubble;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iput p1, p0, Lcom/noobjsk/capture/CapBubble$2;->startX:I

    .line 142
    iget-object p1, p0, Lcom/noobjsk/capture/CapBubble$2;->this$0:Lcom/noobjsk/capture/CapBubble;

    invoke-static {p1}, Lcom/noobjsk/capture/CapBubble;->access$300(Lcom/noobjsk/capture/CapBubble;)Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iput p1, p0, Lcom/noobjsk/capture/CapBubble$2;->startY:I

    .line 143
    iput-boolean v0, p0, Lcom/noobjsk/capture/CapBubble$2;->moved:Z

    .line 144
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/noobjsk/capture/CapBubble$2;->downAt:J

    .line 145
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
