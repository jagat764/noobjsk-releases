.class Lcom/noobjsk/capture/CapFilterActivity$Adapter;
.super Landroid/widget/BaseAdapter;
.source "CapFilterActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/noobjsk/capture/CapFilterActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Adapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapFilterActivity;


# direct methods
.method private constructor <init>(Lcom/noobjsk/capture/CapFilterActivity;)V
    .locals 0

    .line 162
    iput-object p1, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/noobjsk/capture/CapFilterActivity;Lcom/noobjsk/capture/CapFilterActivity$1;)V
    .locals 0

    .line 162
    invoke-direct {p0, p1}, Lcom/noobjsk/capture/CapFilterActivity$Adapter;-><init>(Lcom/noobjsk/capture/CapFilterActivity;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-static {v0}, Lcom/noobjsk/capture/CapFilterActivity;->access$400(Lcom/noobjsk/capture/CapFilterActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-static {v0}, Lcom/noobjsk/capture/CapFilterActivity;->access$400(Lcom/noobjsk/capture/CapFilterActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 175
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 6

    .line 180
    iget-object p2, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-static {p2}, Lcom/noobjsk/capture/CapFilterActivity;->access$400(Lcom/noobjsk/capture/CapFilterActivity;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 181
    new-instance p3, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-direct {p3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 182
    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 183
    const/16 v1, 0x10

    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 184
    iget-object v1, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    iget-object v3, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    const/4 v4, 0x6

    invoke-static {v3, v4}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    iget-object v5, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    .line 185
    invoke-static {v5, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    iget-object v5, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-static {v5, v4}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    .line 184
    invoke-virtual {p3, v1, v3, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 186
    rem-int/lit8 p1, p1, 0x2

    if-nez p1, :cond_0

    sget p1, Lcom/noobjsk/capture/Ui;->BG:I

    goto :goto_0

    :cond_0
    sget p1, Lcom/noobjsk/capture/Ui;->PANEL:I

    :goto_0
    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 188
    new-instance p1, Landroid/widget/CheckBox;

    iget-object v1, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-direct {p1, v1}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 189
    iget-object v1, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-static {v1}, Lcom/noobjsk/capture/CapFilterActivity;->access$300(Lcom/noobjsk/capture/CapFilterActivity;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 190
    sget v1, Lcom/noobjsk/capture/Ui;->GREEN:I

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 191
    new-instance v1, Lcom/noobjsk/capture/CapFilterActivity$Adapter$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/noobjsk/capture/CapFilterActivity$Adapter$1;-><init>(Lcom/noobjsk/capture/CapFilterActivity$Adapter;Landroid/widget/CheckBox;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 199
    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 201
    iget-object v1, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    const/16 v2, 0xb

    sget v3, Lcom/noobjsk/capture/Ui;->GREEN:I

    invoke-static {v1, p2, v2, v3, v0}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 202
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 203
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v0, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p3, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    iget-object v1, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-static {v1}, Lcom/noobjsk/capture/CapFilterActivity;->access$800(Lcom/noobjsk/capture/CapFilterActivity;)Lcom/noobjsk/capture/CapStore;

    move-result-object v1

    invoke-static {p2}, Lcom/noobjsk/capture/CapFilterActivity;->access$700(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v3

    const-string v4, ""

    invoke-virtual {v1, v3, v2, v4}, Lcom/noobjsk/capture/CapStore;->countFiltered(Ljava/util/Set;ILjava/lang/String;)I

    move-result v1

    .line 207
    iget-object v2, p0, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->this$0:Lcom/noobjsk/capture/CapFilterActivity;

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x9

    sget v4, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-static {v2, v1, v3, v4, v0}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 208
    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 210
    new-instance v0, Lcom/noobjsk/capture/CapFilterActivity$Adapter$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/noobjsk/capture/CapFilterActivity$Adapter$2;-><init>(Lcom/noobjsk/capture/CapFilterActivity$Adapter;Landroid/widget/CheckBox;Ljava/lang/String;)V

    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 219
    return-object p3
.end method
