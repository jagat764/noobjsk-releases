.class public Lcom/noobjsk/capture/CapSettingsActivity;
.super Landroid/app/Activity;
.source "CapSettingsActivity.java"


# instance fields
.field private grantBtn:Landroid/widget/Button;

.field private pathView:Landroid/widget/TextView;

.field private permView:Landroid/widget/TextView;

.field private prefs:Lcom/noobjsk/capture/CapPrefs;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/noobjsk/capture/CapSettingsActivity;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSettingsActivity;->editCustomPath()V

    return-void
.end method

.method static synthetic access$100(Lcom/noobjsk/capture/CapSettingsActivity;)Lcom/noobjsk/capture/CapPrefs;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/noobjsk/capture/CapSettingsActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    return-object p0
.end method

.method static synthetic access$200(Lcom/noobjsk/capture/CapSettingsActivity;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSettingsActivity;->refresh()V

    return-void
.end method

.method private editCustomPath()V
    .locals 4

    .line 285
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 286
    sget v1, Lcom/noobjsk/capture/Ui;->GREEN:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 287
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 288
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 289
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 290
    iget-object v1, p0, Lcom/noobjsk/capture/CapSettingsActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v1}, Lcom/noobjsk/capture/CapPrefs;->saveDir()Ljava/lang/String;

    move-result-object v1

    .line 291
    if-eqz v1, :cond_0

    goto :goto_0

    .line 292
    :cond_0
    invoke-static {}, Lcom/noobjsk/capture/CapStorage;->publicDir()Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_1

    const-string v1, ""

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/noobjsk/capture/CapStorage;->publicDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 291
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 293
    const-string v1, "/storage/emulated/0/Noob_JSK"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 295
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 296
    const-string v2, "save folder"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 297
    const-string v2, "Absolute path. Leave empty for the default.\nThe folder is created if missing; if it is not writable\nthe app falls back and tells you which path it used."

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 300
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 301
    const-string v2, "cancel"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/noobjsk/capture/CapSettingsActivity$11;

    invoke-direct {v2, p0, v0}, Lcom/noobjsk/capture/CapSettingsActivity$11;-><init>(Lcom/noobjsk/capture/CapSettingsActivity;Landroid/widget/EditText;)V

    .line 302
    const-string v0, "save"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 313
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 314
    return-void
.end method

.method private refresh()V
    .locals 4

    .line 255
    :try_start_0
    invoke-static {p0}, Lcom/noobjsk/capture/CapStorage;->resolve(Landroid/content/Context;)Lcom/noobjsk/capture/CapStorage$Target;

    move-result-object v0

    .line 256
    iget-object v1, p0, Lcom/noobjsk/capture/CapSettingsActivity;->pathView:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "exports go to:\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/noobjsk/capture/CapStorage$Target;->dir:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 257
    iget-boolean v0, v0, Lcom/noobjsk/capture/CapStorage$Target;->isPublic:Z

    if-eqz v0, :cond_0

    .line 258
    const-string v0, "PUBLIC - visible in any file manager."

    goto :goto_0

    .line 259
    :cond_0
    const-string v0, "APP-SPECIFIC - not visible in a normal file manager."

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 256
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 261
    invoke-static {p0}, Lcom/noobjsk/capture/CapStorage;->hasAllFiles(Landroid/content/Context;)Z

    move-result v0

    .line 263
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_2

    .line 264
    if-eqz v0, :cond_1

    .line 265
    const-string v1, "All-files access: GRANTED\nAndroid 11+ scoped storage: the public folder is writable."

    goto :goto_1

    .line 267
    :cond_1
    const-string v1, "All-files access: NOT GRANTED\nAndroid 11+ blocks direct writes to /storage/emulated/0/\nwithout MANAGE_EXTERNAL_STORAGE. Exports fall back to the\napp-specific folder until you grant it."

    :goto_1
    goto :goto_3

    .line 272
    :cond_2
    if-eqz v0, :cond_3

    .line 273
    const-string v1, "Storage permission: GRANTED\nAndroid 10 or lower: WRITE_EXTERNAL_STORAGE is enough."

    goto :goto_2

    .line 276
    :cond_3
    const-string v1, "Storage permission: NOT GRANTED\nGrant it to write /storage/emulated/0/Noob_JSK/."

    :goto_2
    nop

    .line 278
    :goto_3
    iget-object v2, p0, Lcom/noobjsk/capture/CapSettingsActivity;->permView:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 279
    iget-object v1, p0, Lcom/noobjsk/capture/CapSettingsActivity;->grantBtn:Landroid/widget/Button;

    if-eqz v0, :cond_4

    const/16 v0, 0x8

    goto :goto_4

    :cond_4
    const/4 v0, 0x0

    :goto_4
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 281
    goto :goto_5

    .line 280
    :catchall_0
    move-exception v0

    .line 282
    :goto_5
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 12

    .line 33
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 34
    new-instance p1, Lcom/noobjsk/capture/CapPrefs;

    invoke-direct {p1, p0}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    .line 36
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 37
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 38
    sget v1, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 39
    const/16 v1, 0x10

    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v3, 0x14

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 41
    const/16 v2, 0xd

    sget v3, Lcom/noobjsk/capture/Ui;->GREEN:I

    const-string v4, "root@noobjsk:~$ capture --settings"

    invoke-static {p0, v4, v2, v3, v0}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 43
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 44
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 45
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 46
    const/16 v0, 0xe

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v0, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 49
    const-string v0, "SAVE FOLDER"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->section(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 51
    const-string v0, ""

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/noobjsk/capture/CapSettingsActivity;->pathView:Landroid/widget/TextView;

    .line 52
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 54
    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/noobjsk/capture/CapSettingsActivity;->permView:Landroid/widget/TextView;

    .line 55
    const/16 v1, 0x8

    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v4, v5, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 56
    iget-object v0, p0, Lcom/noobjsk/capture/CapSettingsActivity;->permView:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 58
    const-string v0, "[ GRANT ALL-FILES ACCESS ]"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    iput-object v0, p0, Lcom/noobjsk/capture/CapSettingsActivity;->grantBtn:Landroid/widget/Button;

    .line 59
    const/high16 v1, 0x41300000    # 11.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 60
    iget-object v0, p0, Lcom/noobjsk/capture/CapSettingsActivity;->grantBtn:Landroid/widget/Button;

    const/16 v5, 0xa

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    const/16 v7, 0xc

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v0, v6, v8, v9, v10}, Landroid/widget/Button;->setPadding(IIII)V

    .line 61
    iget-object v0, p0, Lcom/noobjsk/capture/CapSettingsActivity;->grantBtn:Landroid/widget/Button;

    new-instance v6, Lcom/noobjsk/capture/CapSettingsActivity$1;

    invoke-direct {v6, p0}, Lcom/noobjsk/capture/CapSettingsActivity$1;-><init>(Lcom/noobjsk/capture/CapSettingsActivity;)V

    invoke-virtual {v0, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    iget-object v0, p0, Lcom/noobjsk/capture/CapSettingsActivity;->grantBtn:Landroid/widget/Button;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 78
    const-string v0, "[ CHANGE SAVE FOLDER ]"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 79
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 80
    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v0, v6, v8, v9, v10}, Landroid/widget/Button;->setPadding(IIII)V

    .line 81
    new-instance v6, Lcom/noobjsk/capture/CapSettingsActivity$2;

    invoke-direct {v6, p0}, Lcom/noobjsk/capture/CapSettingsActivity$2;-><init>(Lcom/noobjsk/capture/CapSettingsActivity;)V

    invoke-virtual {v0, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 87
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 89
    const-string v0, "[ RESET TO DEFAULT ]"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 90
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 91
    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v0, v6, v8, v9, v10}, Landroid/widget/Button;->setPadding(IIII)V

    .line 92
    new-instance v6, Lcom/noobjsk/capture/CapSettingsActivity$3;

    invoke-direct {v6, p0}, Lcom/noobjsk/capture/CapSettingsActivity$3;-><init>(Lcom/noobjsk/capture/CapSettingsActivity;)V

    invoke-virtual {v0, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 103
    const-string v0, "PERMISSIONS"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->section(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 104
    const-string v0, "Every permission the capture feature touches, with its live\nstate and what breaks without it. The setup flow walks\nthrough the same list in order."

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    const-string v0, "[ PERMISSIONS ]"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 109
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 110
    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v0, v6, v8, v9, v10}, Landroid/widget/Button;->setPadding(IIII)V

    .line 111
    new-instance v6, Lcom/noobjsk/capture/CapSettingsActivity$4;

    invoke-direct {v6, p0}, Lcom/noobjsk/capture/CapSettingsActivity$4;-><init>(Lcom/noobjsk/capture/CapSettingsActivity;)V

    invoke-virtual {v0, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 118
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    const-string v0, "START PAGE ANIMATION"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->section(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 122
    invoke-static {p0}, Lcom/noobjsk/capture/CapAnim;->describe(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    sget v6, Lcom/noobjsk/capture/Ui;->DIM:I

    const/16 v8, 0x9

    invoke-static {p0, v0, v8, v6, v4}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 123
    new-instance v0, Lcom/noobjsk/capture/CapPrefs;

    invoke-direct {v0, p0}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    .line 124
    invoke-virtual {v0}, Lcom/noobjsk/capture/CapPrefs;->animations()Z

    move-result v0

    .line 123
    const-string v6, "boot-sequence + typewriter + CRT"

    invoke-static {p0, v6, v0}, Lcom/noobjsk/capture/Ui;->check(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/CheckBox;

    move-result-object v0

    .line 125
    new-instance v6, Lcom/noobjsk/capture/CapSettingsActivity$5;

    invoke-direct {v6, p0}, Lcom/noobjsk/capture/CapSettingsActivity$5;-><init>(Lcom/noobjsk/capture/CapSettingsActivity;)V

    invoke-virtual {v0, v6}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 133
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    const-string v0, "takes effect on the next new tab; the current page keeps its\nalready-injected CSS until it is reloaded"

    sget v6, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-static {p0, v0, v8, v6, v4}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 140
    const-string v0, "DIAGNOSTICS"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->section(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 141
    const-string v0, "[ RUN CAPTURE SELF-TEST ]"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 142
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 143
    sget v6, Lcom/noobjsk/capture/Ui;->AMBER:I

    invoke-virtual {v0, v6}, Landroid/widget/Button;->setTextColor(I)V

    .line 144
    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-virtual {v0, v6, v9, v10, v11}, Landroid/widget/Button;->setPadding(IIII)V

    .line 145
    new-instance v6, Lcom/noobjsk/capture/CapSettingsActivity$6;

    invoke-direct {v6, p0}, Lcom/noobjsk/capture/CapSettingsActivity$6;-><init>(Lcom/noobjsk/capture/CapSettingsActivity;)V

    invoke-virtual {v0, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 152
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 155
    const-string v0, "EXPORT REDACTION"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->section(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 156
    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 157
    const-string v6, "redact Cookie / Set-Cookie / Authorization"

    invoke-virtual {v0, v6}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 158
    iget-object v6, p0, Lcom/noobjsk/capture/CapSettingsActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v6}, Lcom/noobjsk/capture/CapPrefs;->redact()Z

    move-result v6

    invoke-virtual {v0, v6}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 159
    sget v6, Lcom/noobjsk/capture/Ui;->TEXT:I

    invoke-virtual {v0, v6}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 160
    sget-object v6, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v6}, Landroid/widget/CheckBox;->setTypeface(Landroid/graphics/Typeface;)V

    .line 161
    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 162
    sget v6, Lcom/noobjsk/capture/Ui;->GREEN:I

    invoke-static {v6}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 163
    new-instance v6, Lcom/noobjsk/capture/CapSettingsActivity$7;

    invoke-direct {v6, p0}, Lcom/noobjsk/capture/CapSettingsActivity$7;-><init>(Lcom/noobjsk/capture/CapSettingsActivity;)V

    invoke-virtual {v0, v6}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 169
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 170
    const-string v0, "off = exports contain live session cookies and tokens.\nthe manifest records which mode was used."

    sget v6, Lcom/noobjsk/capture/Ui;->AMBER:I

    invoke-static {p0, v0, v8, v6, v4}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 176
    const-string v0, "EXPORT DEFAULTS"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->section(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 177
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "har:        "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 178
    iget-object v6, p0, Lcom/noobjsk/capture/CapSettingsActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v6}, Lcom/noobjsk/capture/CapPrefs;->exHar()Z

    move-result v6

    const-string v8, "on"

    const-string v9, "off"

    if-eqz v6, :cond_0

    move-object v6, v8

    goto :goto_0

    :cond_0
    move-object v6, v9

    :goto_0
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "\nper-entry:  "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 179
    iget-object v6, p0, Lcom/noobjsk/capture/CapSettingsActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v6}, Lcom/noobjsk/capture/CapPrefs;->exTxt()Z

    move-result v6

    if-eqz v6, :cond_1

    move-object v6, v8

    goto :goto_1

    :cond_1
    move-object v6, v9

    :goto_1
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "\nraw bodies: "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 180
    iget-object v6, p0, Lcom/noobjsk/capture/CapSettingsActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v6}, Lcom/noobjsk/capture/CapPrefs;->exRaw()Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_2

    :cond_2
    move-object v8, v9

    :goto_2
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "\nbookmarks:  "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 181
    iget-object v6, p0, Lcom/noobjsk/capture/CapSettingsActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v6}, Lcom/noobjsk/capture/CapPrefs;->exBookmarksOnly()Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v6, "only"

    goto :goto_3

    :cond_3
    const-string v6, "all"

    :goto_3
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "\npattern:    "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v6, p0, Lcom/noobjsk/capture/CapSettingsActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    .line 182
    invoke-virtual {v6}, Lcom/noobjsk/capture/CapPrefs;->pattern()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 177
    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 183
    const-string v0, "[ EDIT EXPORT OPTIONS ]"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 184
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 185
    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v0, v6, v8, v9, v10}, Landroid/widget/Button;->setPadding(IIII)V

    .line 186
    new-instance v6, Lcom/noobjsk/capture/CapSettingsActivity$8;

    invoke-direct {v6, p0}, Lcom/noobjsk/capture/CapSettingsActivity$8;-><init>(Lcom/noobjsk/capture/CapSettingsActivity;)V

    invoke-virtual {v0, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 192
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 195
    const-string v0, "PRIVACY"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->section(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 196
    const-string v0, "Captured data can contain credentials, session tokens and\npersonal information. Only capture traffic you own or are\nauthorised to inspect.\n\nExports are plain text inside a zip - NOT encrypted.\nThe public Noob_JSK folder is on shared storage and is\nreadable by any app with storage access."

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 204
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 205
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v0, v6, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 209
    const-string v0, "ABOUT"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->section(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 210
    const-string v0, "Noob_JSK Capture - traffic capture for Via Browser.\nPackage: com.noobjsk.browse\nBuild: capture v11\n\nTelegram channel:"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 215
    const-string v0, "[ t.me/noob_jsk ]"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 216
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 217
    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v0, v2, v4, v6, v8}, Landroid/widget/Button;->setPadding(IIII)V

    .line 218
    new-instance v2, Lcom/noobjsk/capture/CapSettingsActivity$9;

    invoke-direct {v2, p0}, Lcom/noobjsk/capture/CapSettingsActivity$9;-><init>(Lcom/noobjsk/capture/CapSettingsActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 229
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 231
    const-string v0, "[ back ]"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 232
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 233
    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 234
    new-instance v1, Lcom/noobjsk/capture/CapSettingsActivity$10;

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapSettingsActivity$10;-><init>(Lcom/noobjsk/capture/CapSettingsActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 240
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 242
    invoke-static {p0, p1}, Lcom/noobjsk/capture/Ui;->addCredit(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    .line 243
    invoke-static {p0, p1}, Lcom/noobjsk/capture/CapInsets;->setContent(Landroid/app/Activity;Landroid/view/View;)V

    .line 244
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSettingsActivity;->refresh()V

    .line 245
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 249
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 250
    invoke-direct {p0}, Lcom/noobjsk/capture/CapSettingsActivity;->refresh()V

    .line 251
    return-void
.end method
