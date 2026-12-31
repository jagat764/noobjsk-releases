.class public Lcom/noobjsk/capture/CapStatsActivity;
.super Landroid/app/Activity;
.source "CapStatsActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/noobjsk/capture/CapStatsActivity$Adapter;
    }
.end annotation


# instance fields
.field private adapter:Lcom/noobjsk/capture/CapStatsActivity$Adapter;

.field private final rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private store:Lcom/noobjsk/capture/CapStore;

.field private summary:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/noobjsk/capture/CapStatsActivity;->rows:Ljava/util/List;

    return-void
.end method

.method static synthetic access$100(Lcom/noobjsk/capture/CapStatsActivity;)Ljava/util/List;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/noobjsk/capture/CapStatsActivity;->rows:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Ljava/lang/String;)J
    .locals 2

    .line 24
    invoke-static {p0}, Lcom/noobjsk/capture/CapStatsActivity;->parse(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method private load()V
    .locals 10

    .line 104
    iget-object v0, p0, Lcom/noobjsk/capture/CapStatsActivity;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 106
    :try_start_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapStatsActivity;->rows:Ljava/util/List;

    iget-object v1, p0, Lcom/noobjsk/capture/CapStatsActivity;->store:Lcom/noobjsk/capture/CapStore;

    invoke-virtual {v1}, Lcom/noobjsk/capture/CapStore;->hostStats()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 108
    goto :goto_0

    .line 107
    :catchall_0
    move-exception v0

    .line 109
    :goto_0
    nop

    .line 110
    iget-object v0, p0, Lcom/noobjsk/capture/CapStatsActivity;->rows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    move-wide v3, v1

    move-wide v5, v3

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Ljava/lang/String;

    .line 111
    const/4 v8, 0x1

    aget-object v8, v7, v8

    invoke-static {v8}, Lcom/noobjsk/capture/CapStatsActivity;->parse(Ljava/lang/String;)J

    move-result-wide v8

    add-long/2addr v1, v8

    .line 112
    const/4 v8, 0x2

    aget-object v8, v7, v8

    invoke-static {v8}, Lcom/noobjsk/capture/CapStatsActivity;->parse(Ljava/lang/String;)J

    move-result-wide v8

    add-long/2addr v3, v8

    .line 113
    const/4 v8, 0x3

    aget-object v7, v7, v8

    invoke-static {v7}, Lcom/noobjsk/capture/CapStatsActivity;->parse(Ljava/lang/String;)J

    move-result-wide v7

    add-long/2addr v5, v7

    .line 114
    goto :goto_1

    .line 115
    :cond_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapStatsActivity;->summary:Landroid/widget/TextView;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "hosts:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, p0, Lcom/noobjsk/capture/CapStatsActivity;->rows:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "  requests:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  bytes:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 117
    invoke-static {v3, v4}, Lcom/noobjsk/capture/Ui;->bytes(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  errors:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 115
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 119
    iget-object v0, p0, Lcom/noobjsk/capture/CapStatsActivity;->adapter:Lcom/noobjsk/capture/CapStatsActivity$Adapter;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/noobjsk/capture/CapStatsActivity$Adapter;->notifyDataSetChanged()V

    .line 120
    :cond_1
    return-void
.end method

.method private static parse(Ljava/lang/String;)J
    .locals 2

    .line 124
    :try_start_0
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    .line 125
    :catchall_0
    move-exception p0

    .line 126
    const-wide/16 v0, 0x0

    return-wide v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8

    .line 33
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 34
    invoke-static {p0}, Lcom/noobjsk/capture/CapStore;->get(Landroid/content/Context;)Lcom/noobjsk/capture/CapStore;

    move-result-object p1

    iput-object p1, p0, Lcom/noobjsk/capture/CapStatsActivity;->store:Lcom/noobjsk/capture/CapStore;

    .line 36
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 37
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 38
    sget v1, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 40
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 41
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 42
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 43
    sget v3, Lcom/noobjsk/capture/Ui;->PANEL:I

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 44
    const/16 v3, 0x8

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v1, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 46
    const-string v4, "< back"

    invoke-static {p0, v4}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    .line 47
    new-instance v5, Lcom/noobjsk/capture/CapStatsActivity$1;

    invoke-direct {v5, p0}, Lcom/noobjsk/capture/CapStatsActivity$1;-><init>(Lcom/noobjsk/capture/CapStatsActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 53
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 55
    sget v4, Lcom/noobjsk/capture/Ui;->GREEN:I

    const-string v5, "per-host stats"

    const/16 v6, 0xc

    invoke-static {p0, v5, v6, v4, v0}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 56
    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v3, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 57
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 59
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 61
    const/16 v0, 0xa

    sget v1, Lcom/noobjsk/capture/Ui;->DIM:I

    const-string v3, ""

    invoke-static {p0, v3, v0, v1, v2}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/noobjsk/capture/CapStatsActivity;->summary:Landroid/widget/TextView;

    .line 62
    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    const/4 v3, 0x6

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v1, v4, v6, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 63
    iget-object v0, p0, Lcom/noobjsk/capture/CapStatsActivity;->summary:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 65
    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 66
    sget v1, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setBackgroundColor(I)V

    .line 67
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 68
    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 69
    new-instance v3, Lcom/noobjsk/capture/CapStatsActivity$Adapter;

    invoke-direct {v3, p0, v1}, Lcom/noobjsk/capture/CapStatsActivity$Adapter;-><init>(Lcom/noobjsk/capture/CapStatsActivity;Lcom/noobjsk/capture/CapStatsActivity$1;)V

    iput-object v3, p0, Lcom/noobjsk/capture/CapStatsActivity;->adapter:Lcom/noobjsk/capture/CapStatsActivity$Adapter;

    .line 70
    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 71
    new-instance v1, Lcom/noobjsk/capture/CapStatsActivity$2;

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapStatsActivity$2;-><init>(Lcom/noobjsk/capture/CapStatsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 95
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    invoke-static {p0, p1}, Lcom/noobjsk/capture/Ui;->addCredit(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    .line 99
    invoke-static {p0, p1}, Lcom/noobjsk/capture/CapInsets;->setContent(Landroid/app/Activity;Landroid/view/View;)V

    .line 100
    invoke-direct {p0}, Lcom/noobjsk/capture/CapStatsActivity;->load()V

    .line 101
    return-void
.end method
