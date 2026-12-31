.class Lcom/noobjsk/capture/CapStatsActivity$Adapter;
.super Landroid/widget/BaseAdapter;
.source "CapStatsActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/noobjsk/capture/CapStatsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Adapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapStatsActivity;


# direct methods
.method private constructor <init>(Lcom/noobjsk/capture/CapStatsActivity;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lcom/noobjsk/capture/CapStatsActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/noobjsk/capture/CapStatsActivity;Lcom/noobjsk/capture/CapStatsActivity$1;)V
    .locals 0

    .line 130
    invoke-direct {p0, p1}, Lcom/noobjsk/capture/CapStatsActivity$Adapter;-><init>(Lcom/noobjsk/capture/CapStatsActivity;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/noobjsk/capture/CapStatsActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    invoke-static {v0}, Lcom/noobjsk/capture/CapStatsActivity;->access$100(Lcom/noobjsk/capture/CapStatsActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/noobjsk/capture/CapStatsActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    invoke-static {v0}, Lcom/noobjsk/capture/CapStatsActivity;->access$100(Lcom/noobjsk/capture/CapStatsActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 143
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 12

    .line 148
    iget-object p2, p0, Lcom/noobjsk/capture/CapStatsActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    invoke-static {p2}, Lcom/noobjsk/capture/CapStatsActivity;->access$100(Lcom/noobjsk/capture/CapStatsActivity;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    .line 149
    const/4 p3, 0x3

    aget-object v0, p2, p3

    invoke-static {v0}, Lcom/noobjsk/capture/CapStatsActivity;->access$200(Ljava/lang/String;)J

    move-result-wide v0

    .line 151
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/noobjsk/capture/CapStatsActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 152
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 153
    iget-object v4, p0, Lcom/noobjsk/capture/CapStatsActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    const/16 v5, 0xc

    invoke-static {v4, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    iget-object v6, p0, Lcom/noobjsk/capture/CapStatsActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    const/4 v7, 0x7

    invoke-static {v6, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    iget-object v8, p0, Lcom/noobjsk/capture/CapStatsActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    .line 154
    invoke-static {v8, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    iget-object v8, p0, Lcom/noobjsk/capture/CapStatsActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    invoke-static {v8, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v7

    .line 153
    invoke-virtual {v2, v4, v6, v5, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 155
    const/4 v4, 0x2

    rem-int/2addr p1, v4

    if-nez p1, :cond_0

    sget p1, Lcom/noobjsk/capture/Ui;->BG:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/noobjsk/capture/Ui;->PANEL:I

    :goto_0
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 157
    iget-object p1, p0, Lcom/noobjsk/capture/CapStatsActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    const/4 v5, 0x0

    aget-object v6, p2, v5

    const/16 v7, 0xb

    sget v8, Lcom/noobjsk/capture/Ui;->GREEN:I

    invoke-static {p1, v6, v7, v8, v5}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 158
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 159
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 161
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/noobjsk/capture/CapStatsActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    invoke-direct {p1, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 162
    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 163
    const/16 v6, 0x10

    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 165
    iget-object v6, p0, Lcom/noobjsk/capture/CapStatsActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v8, p2, v3

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " req"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    sget v8, Lcom/noobjsk/capture/Ui;->TEXT:I

    const/16 v9, 0x9

    invoke-static {v6, v7, v9, v8, v5}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 166
    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 168
    iget-object v6, p0, Lcom/noobjsk/capture/CapStatsActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    sget v7, Lcom/noobjsk/capture/Ui;->DIM:I

    const-string v8, "  \u00b7  "

    invoke-static {v6, v8, v9, v7, v5}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 169
    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 171
    iget-object v6, p0, Lcom/noobjsk/capture/CapStatsActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    aget-object v4, p2, v4

    invoke-static {v4}, Lcom/noobjsk/capture/CapStatsActivity;->access$200(Ljava/lang/String;)J

    move-result-wide v10

    invoke-static {v10, v11}, Lcom/noobjsk/capture/Ui;->bytes(J)Ljava/lang/String;

    move-result-object v4

    sget v7, Lcom/noobjsk/capture/Ui;->TEXT:I

    invoke-static {v6, v4, v9, v7, v5}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 172
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 174
    iget-object v4, p0, Lcom/noobjsk/capture/CapStatsActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    sget v6, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-static {v4, v8, v9, v6, v5}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 175
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 177
    iget-object v4, p0, Lcom/noobjsk/capture/CapStatsActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapStatsActivity;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    aget-object p2, p2, p3

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " err"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 178
    const-wide/16 v6, 0x0

    cmp-long p3, v0, v6

    if-lez p3, :cond_1

    sget p3, Lcom/noobjsk/capture/Ui;->RED:I

    goto :goto_1

    :cond_1
    sget p3, Lcom/noobjsk/capture/Ui;->DIM:I

    :goto_1
    cmp-long v8, v0, v6

    if-lez v8, :cond_2

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    .line 177
    :goto_2
    invoke-static {v4, p2, v9, p3, v3}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 179
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 181
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 182
    return-object v2
.end method
