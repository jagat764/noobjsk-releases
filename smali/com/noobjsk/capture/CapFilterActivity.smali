.class public Lcom/noobjsk/capture/CapFilterActivity;
.super Landroid/app/Activity;
.source "CapFilterActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/noobjsk/capture/CapFilterActivity$Adapter;
    }
.end annotation


# instance fields
.field private adapter:Lcom/noobjsk/capture/CapFilterActivity$Adapter;

.field private counter:Landroid/widget/TextView;

.field private final hosts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private modeBtn:Landroid/widget/Button;

.field private prefs:Lcom/noobjsk/capture/CapPrefs;

.field private final selected:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private store:Lcom/noobjsk/capture/CapStore;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity;->hosts:Ljava/util/List;

    .line 35
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity;->selected:Ljava/util/Set;

    return-void
.end method

.method static synthetic access$000(Lcom/noobjsk/capture/CapFilterActivity;)Lcom/noobjsk/capture/CapPrefs;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/noobjsk/capture/CapFilterActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    return-object p0
.end method

.method static synthetic access$100(Lcom/noobjsk/capture/CapFilterActivity;)Landroid/widget/Button;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/noobjsk/capture/CapFilterActivity;->modeBtn:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$200(Lcom/noobjsk/capture/CapFilterActivity;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/noobjsk/capture/CapFilterActivity;->updateCounter()V

    return-void
.end method

.method static synthetic access$300(Lcom/noobjsk/capture/CapFilterActivity;)Ljava/util/Set;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/noobjsk/capture/CapFilterActivity;->selected:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$400(Lcom/noobjsk/capture/CapFilterActivity;)Ljava/util/List;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/noobjsk/capture/CapFilterActivity;->hosts:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$500(Lcom/noobjsk/capture/CapFilterActivity;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/noobjsk/capture/CapFilterActivity;->apply()V

    return-void
.end method

.method static synthetic access$700(Ljava/lang/String;)Ljava/util/Set;
    .locals 0

    .line 30
    invoke-static {p0}, Lcom/noobjsk/capture/CapFilterActivity;->single(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$800(Lcom/noobjsk/capture/CapFilterActivity;)Lcom/noobjsk/capture/CapStore;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/noobjsk/capture/CapFilterActivity;->store:Lcom/noobjsk/capture/CapStore;

    return-object p0
.end method

.method private apply()V
    .locals 3

    .line 147
    iget-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    iget-object v1, p0, Lcom/noobjsk/capture/CapFilterActivity;->selected:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/util/HashSet;

    iget-object v2, p0, Lcom/noobjsk/capture/CapFilterActivity;->selected:Ljava/util/Set;

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    :goto_0
    invoke-virtual {v0, v1}, Lcom/noobjsk/capture/CapPrefs;->setHosts(Ljava/util/Set;)V

    .line 148
    iget-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity;->adapter:Lcom/noobjsk/capture/CapFilterActivity$Adapter;

    invoke-virtual {v0}, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->notifyDataSetChanged()V

    .line 149
    invoke-direct {p0}, Lcom/noobjsk/capture/CapFilterActivity;->updateCounter()V

    .line 150
    return-void
.end method

.method private load()V
    .locals 3

    .line 138
    iget-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity;->hosts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 139
    iget-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity;->hosts:Ljava/util/List;

    iget-object v1, p0, Lcom/noobjsk/capture/CapFilterActivity;->store:Lcom/noobjsk/capture/CapStore;

    invoke-virtual {v1}, Lcom/noobjsk/capture/CapStore;->distinctHosts()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 141
    iget-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity;->selected:Ljava/util/Set;

    new-instance v1, Ljava/util/HashSet;

    iget-object v2, p0, Lcom/noobjsk/capture/CapFilterActivity;->hosts:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 142
    iget-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity;->adapter:Lcom/noobjsk/capture/CapFilterActivity$Adapter;

    invoke-virtual {v0}, Lcom/noobjsk/capture/CapFilterActivity$Adapter;->notifyDataSetChanged()V

    .line 143
    invoke-direct {p0}, Lcom/noobjsk/capture/CapFilterActivity;->updateCounter()V

    .line 144
    return-void
.end method

.method private static single(Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 224
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 225
    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 226
    return-object v0
.end method

.method private updateCounter()V
    .locals 6

    .line 153
    iget-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity;->store:Lcom/noobjsk/capture/CapStore;

    iget-object v1, p0, Lcom/noobjsk/capture/CapFilterActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v1}, Lcom/noobjsk/capture/CapPrefs;->hosts()Ljava/util/Set;

    move-result-object v1

    iget-object v2, p0, Lcom/noobjsk/capture/CapFilterActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v2}, Lcom/noobjsk/capture/CapPrefs;->mode()I

    move-result v2

    const-string v3, ""

    invoke-virtual {v0, v1, v2, v3}, Lcom/noobjsk/capture/CapStore;->countFiltered(Ljava/util/Set;ILjava/lang/String;)I

    move-result v0

    .line 154
    iget-object v1, p0, Lcom/noobjsk/capture/CapFilterActivity;->store:Lcom/noobjsk/capture/CapStore;

    invoke-virtual {v1}, Lcom/noobjsk/capture/CapStore;->countAll()I

    move-result v1

    .line 155
    iget-object v2, p0, Lcom/noobjsk/capture/CapFilterActivity;->selected:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 156
    const-string v2, "ALL (no filter)"

    goto :goto_0

    .line 157
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/noobjsk/capture/CapFilterActivity;->selected:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " selected, mode="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/noobjsk/capture/CapFilterActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v3}, Lcom/noobjsk/capture/CapPrefs;->mode()I

    move-result v3

    invoke-static {v3}, Lcom/noobjsk/capture/CapPrefs;->modeLabel(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 158
    :goto_0
    iget-object v3, p0, Lcom/noobjsk/capture/CapFilterActivity;->counter:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "hosts:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/noobjsk/capture/CapFilterActivity;->hosts:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "  matching:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 160
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 9

    .line 42
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 43
    invoke-static {p0}, Lcom/noobjsk/capture/CapStore;->get(Landroid/content/Context;)Lcom/noobjsk/capture/CapStore;

    move-result-object p1

    iput-object p1, p0, Lcom/noobjsk/capture/CapFilterActivity;->store:Lcom/noobjsk/capture/CapStore;

    .line 44
    new-instance p1, Lcom/noobjsk/capture/CapPrefs;

    invoke-direct {p1, p0}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/noobjsk/capture/CapFilterActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    .line 46
    invoke-virtual {p1}, Lcom/noobjsk/capture/CapPrefs;->hosts()Ljava/util/Set;

    move-result-object p1

    .line 47
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity;->selected:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 49
    :cond_0
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 50
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 51
    sget v1, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 53
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 54
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 55
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 56
    sget v3, Lcom/noobjsk/capture/Ui;->PANEL:I

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 57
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

    .line 59
    const-string v4, "< back"

    invoke-static {p0, v4}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    .line 60
    new-instance v5, Lcom/noobjsk/capture/CapFilterActivity$1;

    invoke-direct {v5, p0}, Lcom/noobjsk/capture/CapFilterActivity$1;-><init>(Lcom/noobjsk/capture/CapFilterActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 66
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 68
    const-string v4, "host filter"

    sget v5, Lcom/noobjsk/capture/Ui;->GREEN:I

    const/16 v6, 0xc

    invoke-static {p0, v4, v6, v5, v0}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 69
    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v3, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 70
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "["

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/noobjsk/capture/CapFilterActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v3}, Lcom/noobjsk/capture/CapPrefs;->mode()I

    move-result v3

    invoke-static {v3}, Lcom/noobjsk/capture/CapPrefs;->modeLabel(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "]"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    iput-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity;->modeBtn:Landroid/widget/Button;

    .line 74
    new-instance v3, Lcom/noobjsk/capture/CapFilterActivity$2;

    invoke-direct {v3, p0}, Lcom/noobjsk/capture/CapFilterActivity$2;-><init>(Lcom/noobjsk/capture/CapFilterActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 84
    iget-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity;->modeBtn:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 86
    const-string v0, "[all]"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 87
    new-instance v3, Lcom/noobjsk/capture/CapFilterActivity$3;

    invoke-direct {v3, p0}, Lcom/noobjsk/capture/CapFilterActivity$3;-><init>(Lcom/noobjsk/capture/CapFilterActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 95
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 97
    const-string v0, "[clear]"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 98
    new-instance v3, Lcom/noobjsk/capture/CapFilterActivity$4;

    invoke-direct {v3, p0}, Lcom/noobjsk/capture/CapFilterActivity$4;-><init>(Lcom/noobjsk/capture/CapFilterActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    const-string v0, ""

    sget v1, Lcom/noobjsk/capture/Ui;->DIM:I

    const/16 v3, 0xa

    invoke-static {p0, v0, v3, v1, v2}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity;->counter:Landroid/widget/TextView;

    .line 109
    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    const/4 v4, 0x6

    invoke-static {p0, v4}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v4}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v1, v7, v8, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 110
    iget-object v0, p0, Lcom/noobjsk/capture/CapFilterActivity;->counter:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 112
    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 113
    sget v1, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setBackgroundColor(I)V

    .line 114
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 115
    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 116
    new-instance v4, Lcom/noobjsk/capture/CapFilterActivity$Adapter;

    invoke-direct {v4, p0, v1}, Lcom/noobjsk/capture/CapFilterActivity$Adapter;-><init>(Lcom/noobjsk/capture/CapFilterActivity;Lcom/noobjsk/capture/CapFilterActivity$1;)V

    iput-object v4, p0, Lcom/noobjsk/capture/CapFilterActivity;->adapter:Lcom/noobjsk/capture/CapFilterActivity$Adapter;

    .line 117
    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 118
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v1, v4, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    const-string v0, "[ per-host stats ]"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 122
    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 123
    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v1, v2, v4, v3}, Landroid/widget/Button;->setPadding(IIII)V

    .line 124
    new-instance v1, Lcom/noobjsk/capture/CapFilterActivity$5;

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapFilterActivity$5;-><init>(Lcom/noobjsk/capture/CapFilterActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 132
    invoke-static {p0, p1}, Lcom/noobjsk/capture/Ui;->addCredit(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    .line 133
    invoke-static {p0, p1}, Lcom/noobjsk/capture/CapInsets;->setContent(Landroid/app/Activity;Landroid/view/View;)V

    .line 134
    invoke-direct {p0}, Lcom/noobjsk/capture/CapFilterActivity;->load()V

    .line 135
    return-void
.end method
