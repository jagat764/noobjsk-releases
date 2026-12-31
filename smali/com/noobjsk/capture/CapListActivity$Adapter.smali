.class Lcom/noobjsk/capture/CapListActivity$Adapter;
.super Landroid/widget/BaseAdapter;
.source "CapListActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/noobjsk/capture/CapListActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Adapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapListActivity;


# direct methods
.method private constructor <init>(Lcom/noobjsk/capture/CapListActivity;)V
    .locals 0

    .line 347
    iput-object p1, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/noobjsk/capture/CapListActivity;Lcom/noobjsk/capture/CapListActivity$1;)V
    .locals 0

    .line 347
    invoke-direct {p0, p1}, Lcom/noobjsk/capture/CapListActivity$Adapter;-><init>(Lcom/noobjsk/capture/CapListActivity;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 350
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-static {v0}, Lcom/noobjsk/capture/CapListActivity;->access$600(Lcom/noobjsk/capture/CapListActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 355
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-static {v0}, Lcom/noobjsk/capture/CapListActivity;->access$600(Lcom/noobjsk/capture/CapListActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 360
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-static {v0}, Lcom/noobjsk/capture/CapListActivity;->access$600(Lcom/noobjsk/capture/CapListActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/noobjsk/capture/CapStore$Entry;

    iget-wide v0, p1, Lcom/noobjsk/capture/CapStore$Entry;->id:J

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 9

    .line 365
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object p3, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-direct {p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 366
    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 367
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    const/16 v1, 0xc

    invoke-static {v0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v0

    iget-object v2, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    const/16 v3, 0x8

    invoke-static {v2, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    iget-object v4, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    .line 368
    invoke-static {v4, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    iget-object v5, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-static {v5, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    .line 367
    invoke-virtual {p2, v0, v2, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 369
    rem-int/lit8 v0, p1, 0x2

    if-nez v0, :cond_0

    sget v0, Lcom/noobjsk/capture/Ui;->BG:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/noobjsk/capture/Ui;->PANEL:I

    :goto_0
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 371
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-static {v0}, Lcom/noobjsk/capture/CapListActivity;->access$600(Lcom/noobjsk/capture/CapListActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/noobjsk/capture/CapStore$Entry;

    .line 372
    iget v0, p1, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    invoke-static {v0}, Lcom/noobjsk/capture/Ui;->statusColor(I)I

    move-result v0

    .line 374
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 375
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 376
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 379
    iget-object v4, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    iget-boolean v5, p1, Lcom/noobjsk/capture/CapStore$Entry;->bookmark:Z

    if-eqz v5, :cond_1

    const-string v5, "\u2605"

    goto :goto_1

    :cond_1
    const-string v5, "\u2606"

    .line 380
    :goto_1
    iget-boolean v6, p1, Lcom/noobjsk/capture/CapStore$Entry;->bookmark:Z

    if-eqz v6, :cond_2

    sget v6, Lcom/noobjsk/capture/Ui;->AMBER:I

    goto :goto_2

    :cond_2
    sget v6, Lcom/noobjsk/capture/Ui;->DIM:I

    .line 379
    :goto_2
    invoke-static {v4, v5, v1, v6, p3}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 381
    iget-object v4, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    const/4 v5, 0x6

    invoke-static {v4, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v1, v3, v3, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 382
    new-instance v4, Lcom/noobjsk/capture/CapListActivity$Adapter$1;

    invoke-direct {v4, p0, p1}, Lcom/noobjsk/capture/CapListActivity$Adapter$1;-><init>(Lcom/noobjsk/capture/CapListActivity$Adapter;Lcom/noobjsk/capture/CapStore$Entry;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 389
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 392
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    iget-object v4, p1, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    const/16 v5, 0xa

    invoke-static {v1, v4, v5, v0, p3}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 393
    iget-object v4, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    const/16 v6, 0x2a

    invoke-static {v4, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 394
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 397
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    .line 398
    iget v4, p1, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    if-lez v4, :cond_3

    iget v4, p1, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    :cond_3
    const-string v4, "---"

    .line 397
    :goto_3
    invoke-static {v1, v4, v5, v0, p3}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 399
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    const/16 v4, 0x20

    invoke-static {v1, v4}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 400
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 403
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    iget-object v1, p1, Lcom/noobjsk/capture/CapStore$Entry;->rtype:Ljava/lang/String;

    invoke-static {v1}, Lcom/noobjsk/capture/Ui;->shortType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget v4, Lcom/noobjsk/capture/Ui;->DIM:I

    const/16 v6, 0x9

    invoke-static {v0, v1, v6, v4, v3}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 404
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    const/16 v4, 0x1e

    invoke-static {v1, v4}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 405
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 407
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    iget-object v1, p1, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    const/16 v4, 0xb

    sget v7, Lcom/noobjsk/capture/Ui;->GREEN:I

    invoke-static {v0, v1, v4, v7, v3}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 408
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 409
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v1, v3, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 412
    iget-wide v0, p1, Lcom/noobjsk/capture/CapStore$Entry;->origSize:J

    const-wide/16 v7, 0x0

    cmp-long v4, v0, v7

    if-lez v4, :cond_4

    iget-wide v0, p1, Lcom/noobjsk/capture/CapStore$Entry;->origSize:J

    invoke-static {v0, v1}, Lcom/noobjsk/capture/Ui;->bytes(J)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_4
    const-string v0, "-"

    .line 413
    :goto_4
    iget-boolean v1, p1, Lcom/noobjsk/capture/CapStore$Entry;->truncated:Z

    if-eqz v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "!"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 414
    :cond_5
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    sget v4, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-static {v1, v0, v6, v4, v3}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 415
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 417
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 419
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    iget-object v1, p1, Lcom/noobjsk/capture/CapStore$Entry;->path:Ljava/lang/String;

    sget v2, Lcom/noobjsk/capture/Ui;->TEXT:I

    invoke-static {v0, v1, v5, v2, v3}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 420
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 421
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    const/4 v2, 0x2

    invoke-static {v1, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v3, v1, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 422
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 424
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v4, p1, Lcom/noobjsk/capture/CapStore$Entry;->ts:J

    invoke-static {v4, v5}, Lcom/noobjsk/capture/Ui;->time(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v4, p1, Lcom/noobjsk/capture/CapStore$Entry;->duration:J

    cmp-long v1, v4, v7

    if-lez v1, :cond_6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "  "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v4, p1, Lcom/noobjsk/capture/CapStore$Entry;->duration:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "ms"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    :cond_6
    const-string v1, ""

    :goto_5
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 425
    iget v1, p1, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    if-ne v1, p3, :cond_7

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "  body:captured"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 426
    :cond_7
    iget p3, p1, Lcom/noobjsk/capture/CapStore$Entry;->respSrc:I

    if-ne p3, v2, :cond_8

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "  resp:real"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 427
    :cond_8
    iget p1, p1, Lcom/noobjsk/capture/CapStore$Entry;->respSrc:I

    const/4 p3, 0x3

    if-ne p1, p3, :cond_9

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "  resp:dom"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 428
    :cond_9
    :goto_6
    iget-object p1, p0, Lcom/noobjsk/capture/CapListActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapListActivity;

    sget p3, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-static {p1, v0, v6, p3, v3}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 429
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 430
    return-object p2
.end method
