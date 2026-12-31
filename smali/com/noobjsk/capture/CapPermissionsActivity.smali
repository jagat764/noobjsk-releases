.class public Lcom/noobjsk/capture/CapPermissionsActivity;
.super Landroid/app/Activity;
.source "CapPermissionsActivity.java"


# instance fields
.field private body:Landroid/widget/LinearLayout;

.field private head:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/noobjsk/capture/CapPermissionsActivity;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/noobjsk/capture/CapPermissionsActivity;->rebuild()V

    return-void
.end method

.method static synthetic access$100(Lcom/noobjsk/capture/CapPermissionsActivity;Lcom/noobjsk/capture/CapPerms$Item;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/noobjsk/capture/CapPermissionsActivity;->request(Lcom/noobjsk/capture/CapPerms$Item;)V

    return-void
.end method

.method private rebuild()V
    .locals 7

    .line 106
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/noobjsk/capture/CapPermissionsActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 107
    invoke-static {p0}, Lcom/noobjsk/capture/CapPerms;->table(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 109
    nop

    .line 110
    nop

    .line 111
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/noobjsk/capture/CapPerms$Item;

    .line 112
    iget-boolean v6, v5, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-nez v6, :cond_0

    goto :goto_0

    .line 113
    :cond_0
    iget-boolean v5, v5, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    if-eqz v5, :cond_1

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 114
    :cond_1
    add-int/lit8 v3, v3, 0x1

    .line 115
    :goto_1
    goto :goto_0

    .line 116
    :cond_2
    iget-object v2, p0, Lcom/noobjsk/capture/CapPermissionsActivity;->head:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "android "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " (api "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ")   "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " granted / "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " denied"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 119
    invoke-static {p0}, Lcom/noobjsk/capture/CapPerms;->allGood(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v4, "   ALL CRITICAL OK"

    goto :goto_2

    :cond_3
    const-string v4, "   ACTION NEEDED"

    :goto_2
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 116
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    const/4 v2, 0x0

    :goto_3
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 122
    iget-object v3, p0, Lcom/noobjsk/capture/CapPermissionsActivity;->body:Landroid/widget/LinearLayout;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/noobjsk/capture/CapPerms$Item;

    add-int/lit8 v2, v2, 0x1

    invoke-direct {p0, v4, v2}, Lcom/noobjsk/capture/CapPermissionsActivity;->row(Lcom/noobjsk/capture/CapPerms$Item;I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    goto :goto_3

    .line 126
    :cond_4
    iget-object v1, p0, Lcom/noobjsk/capture/CapPermissionsActivity;->body:Landroid/widget/LinearLayout;

    const-string v2, "IF SOMETHING IS DENIED"

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->section(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 127
    iget-object v1, p0, Lcom/noobjsk/capture/CapPermissionsActivity;->body:Landroid/widget/LinearLayout;

    const-string v2, "A denied permission never stops the browser working - it only\nremoves one capture capability, and the app tells you which\npath it used instead. The export dialog always names the\nfolder it actually wrote to.\n\nNothing here is requested at startup. You are asked only\nwhen you take the action that needs it."

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 137
    goto :goto_4

    .line 134
    :catchall_0
    move-exception v1

    .line 135
    iget-object v2, p0, Lcom/noobjsk/capture/CapPermissionsActivity;->body:Landroid/widget/LinearLayout;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "could not read permissions: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 136
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget v3, Lcom/noobjsk/capture/Ui;->RED:I

    .line 135
    const/16 v4, 0xb

    invoke-static {p0, v1, v4, v3, v0}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    :goto_4
    return-void
.end method

.method private request(Lcom/noobjsk/capture/CapPerms$Item;)V
    .locals 2

    .line 202
    const/16 v0, 0xfa1

    iget v1, p1, Lcom/noobjsk/capture/CapPerms$Item;->requestCode:I

    if-ne v0, v1, :cond_0

    .line 203
    invoke-static {p0}, Lcom/noobjsk/capture/CapStorage;->requestAccess(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 205
    :cond_0
    invoke-static {p0, p1}, Lcom/noobjsk/capture/CapPerms;->intentFor(Landroid/content/Context;Lcom/noobjsk/capture/CapPerms$Item;)Landroid/content/Intent;

    move-result-object p1

    .line 206
    if-eqz p1, :cond_1

    .line 208
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/noobjsk/capture/CapPermissionsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 209
    return-void

    .line 210
    :catchall_0
    move-exception p1

    .line 213
    :cond_1
    invoke-static {p0}, Lcom/noobjsk/capture/CapStorage;->requestAccess(Landroid/app/Activity;)Z

    move-result p1

    if-eqz p1, :cond_2

    return-void

    .line 214
    :cond_2
    const-string p1, "open Settings > Apps > Via (Noob_JSK) > Permissions"

    invoke-static {p0, p1}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 215
    return-void
.end method

.method private row(Lcom/noobjsk/capture/CapPerms$Item;I)Landroid/view/View;
    .locals 9

    .line 141
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 142
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 143
    const/16 v2, 0xa

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 145
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 146
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 147
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 149
    iget-boolean v3, p1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-nez v3, :cond_0

    const-string v3, "\u2013"

    goto :goto_0

    :cond_0
    iget-boolean v3, p1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    if-eqz v3, :cond_1

    const-string v3, "\u2713"

    goto :goto_0

    :cond_1
    const-string v3, "\u2717"

    .line 150
    :goto_0
    iget-boolean v5, p1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-nez v5, :cond_2

    sget v5, Lcom/noobjsk/capture/Ui;->DIM:I

    goto :goto_1

    :cond_2
    iget-boolean v5, p1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    if-eqz v5, :cond_3

    sget v5, Lcom/noobjsk/capture/Ui;->GREEN:I

    goto :goto_1

    :cond_3
    sget v5, Lcom/noobjsk/capture/Ui;->RED:I

    .line 151
    :goto_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v6, " "

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/16 v3, 0xb

    invoke-static {p0, p2, v3, v5, v1}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 152
    const/16 v6, 0x22

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {p2, v7}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 153
    invoke-virtual {v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 155
    iget-object p2, p1, Lcom/noobjsk/capture/CapPerms$Item;->title:Ljava/lang/String;

    sget v7, Lcom/noobjsk/capture/Ui;->GREEN:I

    invoke-static {p0, p2, v3, v7, v4}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 156
    invoke-virtual {p2, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 157
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v3, v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    iget-object p2, p1, Lcom/noobjsk/capture/CapPerms$Item;->state:Ljava/lang/String;

    const/16 v3, 0x9

    invoke-static {p0, p2, v3, v5, v1}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 161
    invoke-virtual {v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 162
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 164
    iget-object p2, p1, Lcom/noobjsk/capture/CapPerms$Item;->why:Ljava/lang/String;

    sget v1, Lcom/noobjsk/capture/Ui;->TEXT:I

    invoke-static {p0, p2, v3, v1, v4}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 165
    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    const/4 v2, 0x3

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {p2, v1, v5, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 166
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 168
    iget-boolean p2, p1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    const/4 v1, 0x4

    if-nez p2, :cond_5

    iget-boolean p2, p1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-eqz p2, :cond_5

    .line 169
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "without it: "

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v5, p1, Lcom/noobjsk/capture/CapPerms$Item;->ifDenied:Ljava/lang/String;

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sget v5, Lcom/noobjsk/capture/Ui;->AMBER:I

    invoke-static {p0, p2, v3, v5, v4}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 170
    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {p2, v3, v2, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 171
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 173
    iget p2, p1, Lcom/noobjsk/capture/CapPerms$Item;->intent:I

    if-eqz p2, :cond_4

    .line 174
    const-string p2, "[ open settings ]"

    goto :goto_2

    :cond_4
    const-string p2, "[ request ]"

    .line 175
    :goto_2
    invoke-static {p0, p2}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object p2

    .line 176
    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p2, v2}, Landroid/widget/Button;->setTextSize(F)V

    .line 177
    const/16 v2, 0x8

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {p2, v3, v5, v6, v2}, Landroid/widget/Button;->setPadding(IIII)V

    .line 178
    new-instance v2, Lcom/noobjsk/capture/CapPermissionsActivity$3;

    invoke-direct {v2, p0, p1}, Lcom/noobjsk/capture/CapPermissionsActivity$3;-><init>(Lcom/noobjsk/capture/CapPermissionsActivity;Lcom/noobjsk/capture/CapPerms$Item;)V

    invoke-virtual {p2, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 184
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 186
    const/16 v2, 0x1e

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    iput v2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 187
    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    iput v2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 188
    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    .line 189
    :cond_5
    iget-boolean p2, p1, Lcom/noobjsk/capture/CapPerms$Item;->applicable:Z

    if-eqz p2, :cond_6

    iget-boolean p1, p1, Lcom/noobjsk/capture/CapPerms$Item;->granted:Z

    if-eqz p1, :cond_6

    .line 190
    const-string p1, "granted - nothing to do"

    sget p2, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-static {p0, p1, v3, p2, v4}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 191
    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result p2

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {p1, p2, v2, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 192
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_4

    .line 189
    :cond_6
    :goto_3
    nop

    .line 195
    :goto_4
    const-string p1, ""

    sget p2, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-static {p0, p1, v1, p2, v4}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 196
    return-object v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 9

    .line 41
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 43
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 44
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 45
    sget v1, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 48
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 49
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 50
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 51
    sget v3, Lcom/noobjsk/capture/Ui;->PANEL:I

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 52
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

    .line 54
    const-string v4, "< back"

    invoke-static {p0, v4}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    .line 55
    new-instance v5, Lcom/noobjsk/capture/CapPermissionsActivity$1;

    invoke-direct {v5, p0}, Lcom/noobjsk/capture/CapPermissionsActivity$1;-><init>(Lcom/noobjsk/capture/CapPermissionsActivity;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 61
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 63
    const/16 v4, 0xd

    sget v5, Lcom/noobjsk/capture/Ui;->GREEN:I

    const-string v6, "root@noobjsk:~$ perms --list"

    invoke-static {p0, v6, v4, v5, v0}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 64
    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v4, v3, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 65
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 69
    const/16 v1, 0xa

    sget v3, Lcom/noobjsk/capture/Ui;->DIM:I

    const-string v4, ""

    invoke-static {p0, v4, v1, v3, v2}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/noobjsk/capture/CapPermissionsActivity;->head:Landroid/widget/TextView;

    .line 70
    const/16 v3, 0xc

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    const/4 v5, 0x6

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v1, v4, v7, v8, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 71
    iget-object v1, p0, Lcom/noobjsk/capture/CapPermissionsActivity;->head:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 73
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 74
    sget v4, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-virtual {v1, v4}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 75
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/noobjsk/capture/CapPermissionsActivity;->body:Landroid/widget/LinearLayout;

    .line 76
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 77
    iget-object v0, p0, Lcom/noobjsk/capture/CapPermissionsActivity;->body:Landroid/widget/LinearLayout;

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v7, 0x18

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v0, v4, v2, v5, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 78
    iget-object v0, p0, Lcom/noobjsk/capture/CapPermissionsActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 79
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v0, v4, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 82
    const-string v0, "[ refresh states ]"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 83
    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 84
    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v1, v2, v4, v3}, Landroid/widget/Button;->setPadding(IIII)V

    .line 85
    new-instance v1, Lcom/noobjsk/capture/CapPermissionsActivity$2;

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapPermissionsActivity$2;-><init>(Lcom/noobjsk/capture/CapPermissionsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 93
    invoke-static {p0, p1}, Lcom/noobjsk/capture/Ui;->addCredit(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    .line 94
    invoke-static {p0, p1}, Lcom/noobjsk/capture/CapInsets;->setContent(Landroid/app/Activity;Landroid/view/View;)V

    .line 95
    invoke-direct {p0}, Lcom/noobjsk/capture/CapPermissionsActivity;->rebuild()V

    .line 96
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 219
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 220
    invoke-static {p0, p1, p2, p3}, Lcom/noobjsk/capture/CapPerms;->onRequestResult(Landroid/app/Activity;I[Ljava/lang/String;[I)Ljava/lang/String;

    move-result-object p1

    .line 221
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_0

    invoke-static {p0, p1}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 222
    :cond_0
    invoke-direct {p0}, Lcom/noobjsk/capture/CapPermissionsActivity;->rebuild()V

    .line 223
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 100
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 101
    invoke-direct {p0}, Lcom/noobjsk/capture/CapPermissionsActivity;->rebuild()V

    .line 102
    return-void
.end method
