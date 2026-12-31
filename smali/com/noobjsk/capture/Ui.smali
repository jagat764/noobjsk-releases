.class final Lcom/noobjsk/capture/Ui;
.super Ljava/lang/Object;
.source "Ui.java"


# static fields
.field static final AMBER:I

.field static final BG:I

.field static final DIM:I

.field static final GREEN:I

.field static final GREEN_DIM:I

.field static final PANEL:I

.field static final RED:I

.field static final TELEGRAM:Ljava/lang/String; = "https://t.me/noob_jsk"

.field static final TEXT:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    const-string v0, "#FF05070A"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/noobjsk/capture/Ui;->BG:I

    .line 21
    const-string v0, "#FF0B1014"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/noobjsk/capture/Ui;->PANEL:I

    .line 22
    const-string v0, "#FF3DFF7A"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/noobjsk/capture/Ui;->GREEN:I

    .line 23
    const-string v0, "#FF1E7A3C"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/noobjsk/capture/Ui;->GREEN_DIM:I

    .line 24
    const-string v0, "#FFFFB020"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/noobjsk/capture/Ui;->AMBER:I

    .line 25
    const-string v0, "#FFFF4D5E"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/noobjsk/capture/Ui;->RED:I

    .line 26
    const-string v0, "#FFBFD8C6"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/noobjsk/capture/Ui;->TEXT:I

    .line 27
    const-string v0, "#FF4A6B57"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/noobjsk/capture/Ui;->DIM:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;Lcom/noobjsk/capture/CapExport$Result;)V
    .locals 0

    .line 18
    invoke-static {p0, p1}, Lcom/noobjsk/capture/Ui;->share(Landroid/app/Activity;Lcom/noobjsk/capture/CapExport$Result;)V

    return-void
.end method

.method static addCredit(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 2

    .line 622
    if-nez p1, :cond_0

    return-void

    .line 623
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v0, "njcredit"

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 624
    :cond_1
    invoke-static {p0}, Lcom/noobjsk/capture/Ui;->credit(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 626
    goto :goto_0

    .line 625
    :catchall_0
    move-exception p0

    .line 627
    :goto_0
    return-void
.end method

.method static asCurl(Lcom/noobjsk/capture/CapStore$Entry;)Ljava/lang/String;
    .locals 8

    .line 134
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 135
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 136
    const-string v1, "curl -X "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    if-nez v2, :cond_1

    const-string v2, "GET"

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \\\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    const-string v1, "  \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    invoke-static {v2}, Lcom/noobjsk/capture/Ui;->sq(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x27

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 138
    iget-object v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_6

    .line 139
    iget-object v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 140
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1
    array-length v5, v1

    if-ge v4, v5, :cond_6

    .line 141
    aget-object v5, v1, v4

    .line 142
    if-eqz v5, :cond_5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_2

    goto :goto_2

    .line 143
    :cond_2
    const/16 v6, 0x3a

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 144
    if-gtz v6, :cond_3

    goto :goto_2

    .line 145
    :cond_3
    invoke-virtual {v5, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 146
    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 147
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_4

    goto :goto_2

    .line 148
    :cond_4
    const-string v6, " \\\n  -H \'"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v7}, Lcom/noobjsk/capture/Ui;->sq(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ": "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 149
    invoke-static {v5}, Lcom/noobjsk/capture/Ui;->sq(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 140
    :cond_5
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 152
    :cond_6
    iget v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    const/4 v3, 0x1

    if-ne v1, v3, :cond_7

    iget-object v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    if-eqz v1, :cond_7

    iget-object v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    .line 153
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_7

    .line 154
    const-string v1, " \\\n  --data-raw \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p0, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    invoke-static {p0}, Lcom/noobjsk/capture/Ui;->sq(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 155
    :cond_7
    const-string v1, "POST"

    iget-object v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "PUT"

    iget-object v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    iget-object p0, p0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    .line 156
    const-string v1, "PATCH"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    .line 157
    :cond_8
    const-string p0, "\n# NOTE: request body was not captured, so this command replays"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 158
    const-string v1, "\n# the request WITHOUT its body."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    :cond_9
    :goto_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 295
    sget v0, Lcom/noobjsk/capture/Ui;->TEXT:I

    const/4 v1, 0x0

    const/16 v2, 0xa

    invoke-static {p0, p1, v2, v0, v1}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p0

    .line 296
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 297
    return-object p0
.end method

.method static btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;
    .locals 5

    .line 46
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 47
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 48
    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 49
    const/4 p1, 0x2

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/Button;->setTextSize(IF)V

    .line 50
    sget p1, Lcom/noobjsk/capture/Ui;->GREEN:I

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    .line 51
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 52
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 53
    const/4 v1, 0x5

    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, 0x4

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, v2, v4, v1, p0}, Landroid/widget/Button;->setPadding(IIII)V

    .line 54
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinWidth(I)V

    .line 55
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 56
    return-object v0
.end method

.method static bytes(J)Ljava/lang/String;
    .locals 5

    .line 102
    const-wide/16 v0, 0x400

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "B"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 103
    :cond_0
    const-wide/32 v2, 0x100000

    cmp-long v4, p0, v2

    if-gez v4, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    div-long/2addr p0, v0

    invoke-virtual {v2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "K"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 104
    :cond_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    long-to-double p0, p0

    const-wide/high16 v2, 0x4130000000000000L    # 1048576.0

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p0, v2

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    const/4 p1, 0x0

    aput-object p0, v1, p1

    const-string p0, "%.1fM"

    invoke-static {v0, p0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static check(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/CheckBox;
    .locals 1

    .line 543
    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 544
    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 545
    invoke-virtual {v0, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 546
    sget p0, Lcom/noobjsk/capture/Ui;->TEXT:I

    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 547
    const/high16 p0, 0x41300000    # 11.0f

    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 549
    :try_start_0
    sget-object p0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 551
    goto :goto_0

    .line 550
    :catchall_0
    move-exception p0

    .line 552
    :goto_0
    return-object v0
.end method

.method private static check(Landroid/content/Context;Ljava/lang/String;[Z)Landroid/widget/CheckBox;
    .locals 1

    .line 555
    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 556
    invoke-virtual {v0, p1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 557
    const/4 p0, 0x0

    aget-boolean p0, p2, p0

    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 558
    sget p0, Lcom/noobjsk/capture/Ui;->TEXT:I

    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 559
    sget-object p0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setTypeface(Landroid/graphics/Typeface;)V

    .line 560
    const/high16 p0, 0x41300000    # 11.0f

    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 561
    sget p0, Lcom/noobjsk/capture/Ui;->GREEN:I

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    .line 562
    new-instance p0, Lcom/noobjsk/capture/Ui$7;

    invoke-direct {p0, p2}, Lcom/noobjsk/capture/Ui$7;-><init>([Z)V

    invoke-virtual {v0, p0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 568
    return-object v0
.end method

.method static copyText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 473
    :try_start_0
    const-string v0, "clipboard"

    .line 474
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 475
    const-string v1, "noobjsk"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 476
    invoke-static {p0, p2}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 479
    goto :goto_0

    .line 477
    :catchall_0
    move-exception p1

    .line 478
    const-string p1, "clipboard unavailable"

    invoke-static {p0, p1}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 480
    :goto_0
    return-void
.end method

.method static credit(Landroid/content/Context;)Landroid/widget/TextView;
    .locals 5

    .line 593
    sget v0, Lcom/noobjsk/capture/Ui;->DIM:I

    const/4 v1, 0x0

    const-string v2, "Noob_JSK  \u00b7  t.me/noob_jsk"

    const/16 v3, 0x9

    invoke-static {p0, v2, v3, v0, v1}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 594
    const/16 v1, 0xc

    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, 0x6

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 595
    new-instance v1, Lcom/noobjsk/capture/Ui$8;

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/Ui$8;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 609
    return-object v0
.end method

.method static decodeBody(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 5

    .line 174
    const-string v0, ""

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 175
    :cond_0
    if-eqz p2, :cond_1

    return-object p0

    .line 176
    :cond_1
    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 177
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    if-eqz p1, :cond_8

    const-string p1, "identity"

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto/16 :goto_2

    .line 179
    :cond_3
    :try_start_0
    const-string p1, "ISO-8859-1"

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 181
    const-string p2, "gzip"

    invoke-virtual {v0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 182
    new-instance p2, Ljava/util/zip/GZIPInputStream;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {p2, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    goto :goto_1

    .line 184
    :cond_4
    const-string p2, "deflate"

    invoke-virtual {v0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 185
    new-instance p2, Ljava/util/zip/InflaterInputStream;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {p2, v1}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;)V

    .line 190
    :goto_1
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 191
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 193
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 194
    :cond_5
    invoke-virtual {p2, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_6

    .line 195
    invoke-virtual {p1, v1, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 196
    add-int/2addr v3, v4

    .line 197
    const/high16 v4, 0x400000

    if-le v3, v4, :cond_5

    .line 199
    :cond_6
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 200
    new-instance p2, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    const-string v1, "UTF-8"

    invoke-direct {p2, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p2

    .line 188
    :cond_7
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "[body is "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "-encoded; not decoded on device]\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 201
    :catchall_0
    move-exception p1

    .line 202
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[could not decode "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " body: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 203
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "]\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 202
    return-object p0

    .line 177
    :cond_8
    :goto_2
    return-object p0

    .line 174
    :cond_9
    :goto_3
    return-object v0
.end method

.method static dp(Landroid/content/Context;I)I
    .locals 0

    .line 33
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method static exportAsync(Landroid/app/Activity;)V
    .locals 2

    .line 308
    const/4 v0, 0x0

    const/4 v1, -0x1

    invoke-static {p0, v0, v1}, Lcom/noobjsk/capture/Ui;->exportAsync(Landroid/app/Activity;Ljava/io/File;I)V

    .line 309
    return-void
.end method

.method static exportAsync(Landroid/app/Activity;Ljava/io/File;I)V
    .locals 8

    .line 318
    new-instance v2, Lcom/noobjsk/capture/CapPrefs;

    invoke-direct {v2, p0}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    .line 324
    if-nez p1, :cond_0

    :try_start_0
    invoke-static {p0}, Lcom/noobjsk/capture/CapStorage;->hasAllFiles(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 325
    invoke-static {p0}, Lcom/noobjsk/capture/CapStorage;->requestAccess(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 326
    const-string v0, "grant storage access, then tap export again"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 327
    return-void

    .line 330
    :catchall_0
    move-exception v0

    goto :goto_0

    .line 331
    :cond_0
    nop

    .line 333
    :goto_0
    new-instance v5, Landroid/app/ProgressDialog;

    invoke-direct {v5, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 334
    const-string v0, "packing zip + har..."

    invoke-virtual {v5, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 335
    const/4 v0, 0x0

    invoke-virtual {v5, v0}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 337
    :try_start_1
    invoke-virtual {v5}, Landroid/app/ProgressDialog;->show()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 339
    goto :goto_1

    .line 338
    :catchall_1
    move-exception v0

    .line 340
    :goto_1
    new-instance v6, Ljava/lang/Thread;

    new-instance v7, Lcom/noobjsk/capture/Ui$1;

    move-object v0, v7

    move-object v1, p0

    move-object v3, p1

    move v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/noobjsk/capture/Ui$1;-><init>(Landroid/app/Activity;Lcom/noobjsk/capture/CapPrefs;Ljava/io/File;ILandroid/app/ProgressDialog;)V

    const-string p0, "noobjsk-export"

    invoke-direct {v6, v7, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 360
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    .line 361
    return-void
.end method

.method static exportOptionsDialog(Landroid/app/Activity;)V
    .locals 15

    .line 487
    new-instance v1, Lcom/noobjsk/capture/CapPrefs;

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    .line 488
    const/4 v0, 0x1

    new-array v2, v0, [Z

    invoke-virtual {v1}, Lcom/noobjsk/capture/CapPrefs;->exHar()Z

    move-result v3

    const/4 v4, 0x0

    aput-boolean v3, v2, v4

    .line 489
    new-array v3, v0, [Z

    invoke-virtual {v1}, Lcom/noobjsk/capture/CapPrefs;->exTxt()Z

    move-result v5

    aput-boolean v5, v3, v4

    .line 490
    new-array v5, v0, [Z

    invoke-virtual {v1}, Lcom/noobjsk/capture/CapPrefs;->exRaw()Z

    move-result v6

    aput-boolean v6, v5, v4

    .line 491
    new-array v6, v0, [Z

    invoke-virtual {v1}, Lcom/noobjsk/capture/CapPrefs;->exBookmarksOnly()Z

    move-result v7

    aput-boolean v7, v6, v4

    .line 492
    new-array v7, v0, [Z

    invoke-virtual {v1}, Lcom/noobjsk/capture/CapPrefs;->redact()Z

    move-result v8

    aput-boolean v8, v7, v4

    .line 494
    new-instance v8, Landroid/widget/EditText;

    invoke-direct {v8, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 495
    invoke-virtual {v1}, Lcom/noobjsk/capture/CapPrefs;->pattern()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 496
    sget v9, Lcom/noobjsk/capture/Ui;->GREEN:I

    invoke-virtual {v8, v9}, Landroid/widget/EditText;->setTextColor(I)V

    .line 497
    sget v9, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-virtual {v8, v9}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 498
    sget-object v9, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 499
    const/high16 v9, 0x41400000    # 12.0f

    invoke-virtual {v8, v9}, Landroid/widget/EditText;->setTextSize(F)V

    .line 500
    invoke-virtual {v8, v0}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 501
    const-string v9, "noobjsk_capture_{ts}"

    invoke-virtual {v8, v9}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 503
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 504
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 505
    const/16 v10, 0x10

    invoke-static {p0, v10}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v11

    const/16 v12, 0x8

    invoke-static {p0, v12}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-static {p0, v10}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {p0, v12}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-virtual {v9, v11, v13, v10, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 507
    sget v10, Lcom/noobjsk/capture/Ui;->GREEN_DIM:I

    const-string v11, "include:"

    const/16 v12, 0xa

    invoke-static {p0, v11, v12, v10, v0}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 508
    const-string v11, "capture.har (HAR 1.2)"

    invoke-static {p0, v11, v2}, Lcom/noobjsk/capture/Ui;->check(Landroid/content/Context;Ljava/lang/String;[Z)Landroid/widget/CheckBox;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 509
    const-string v11, "per-entry .txt files"

    invoke-static {p0, v11, v3}, Lcom/noobjsk/capture/Ui;->check(Landroid/content/Context;Ljava/lang/String;[Z)Landroid/widget/CheckBox;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 510
    const-string v11, "raw response bodies (bodies/)"

    invoke-static {p0, v11, v5}, Lcom/noobjsk/capture/Ui;->check(Landroid/content/Context;Ljava/lang/String;[Z)Landroid/widget/CheckBox;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 511
    const-string v11, "bookmarked entries only"

    invoke-static {p0, v11, v6}, Lcom/noobjsk/capture/Ui;->check(Landroid/content/Context;Ljava/lang/String;[Z)Landroid/widget/CheckBox;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 513
    const-string v11, "redaction:"

    invoke-static {p0, v11, v12, v10, v0}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 514
    const-string v11, "redact Cookie / Set-Cookie / Authorization"

    invoke-static {p0, v11, v7}, Lcom/noobjsk/capture/Ui;->check(Landroid/content/Context;Ljava/lang/String;[Z)Landroid/widget/CheckBox;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 515
    const/16 v11, 0x9

    sget v13, Lcom/noobjsk/capture/Ui;->AMBER:I

    const-string v14, "turning this off writes live credentials to disk"

    invoke-static {p0, v14, v11, v13, v4}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 518
    const-string v4, "filename pattern ({ts} = timestamp):"

    invoke-static {p0, v4, v12, v10, v0}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 519
    invoke-virtual {v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 521
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 522
    const-string v4, "export options"

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 523
    invoke-virtual {v0, v9}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 524
    const-string v4, "cancel"

    const/4 v9, 0x0

    invoke-virtual {v0, v4, v9}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v9

    new-instance v10, Lcom/noobjsk/capture/Ui$6;

    move-object v0, v10

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, p0

    invoke-direct/range {v0 .. v8}, Lcom/noobjsk/capture/Ui$6;-><init>(Lcom/noobjsk/capture/CapPrefs;[Z[Z[Z[Z[ZLandroid/widget/EditText;Landroid/app/Activity;)V

    .line 525
    const-string p0, "export"

    invoke-virtual {v9, p0, v10}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 534
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 535
    return-void
.end method

.method static field(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/EditText;
    .locals 3

    .line 61
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 62
    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 63
    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 64
    const/4 p1, 0x2

    int-to-float p2, p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 65
    sget p1, Lcom/noobjsk/capture/Ui;->GREEN:I

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 66
    sget p1, Lcom/noobjsk/capture/Ui;->PANEL:I

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackgroundColor(I)V

    .line 67
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 68
    const/4 p1, 0x6

    invoke-static {p0, p1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result p2

    const/4 v1, 0x4

    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, p1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result p1

    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p2, v2, p1, p0}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 69
    const/16 p0, 0x11

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setInputType(I)V

    .line 71
    return-object v0
.end method

.method static fullBoth(Lcom/noobjsk/capture/CapStore$Entry;)Ljava/lang/String;
    .locals 3

    .line 266
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 267
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 268
    const-string v1, "=== REQUEST ===\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/noobjsk/capture/Ui;->fullRequest(Lcom/noobjsk/capture/CapStore$Entry;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    const-string v1, "\n\n=== RESPONSE ===\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/noobjsk/capture/Ui;->fullResponse(Lcom/noobjsk/capture/CapStore$Entry;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 270
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static fullRequest(Lcom/noobjsk/capture/CapStore$Entry;)Ljava/lang/String;
    .locals 4

    .line 216
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 217
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 218
    iget-object v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    if-nez v2, :cond_1

    const-string v2, "GET"

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 219
    iget-object v3, p0, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    :goto_1
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 220
    iget-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3

    .line 221
    iget-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    iget-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 224
    :cond_3
    iget v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    const/4 v3, 0x1

    if-ne v0, v3, :cond_4

    iget-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    .line 225
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4

    .line 226
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 227
    :cond_4
    iget v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_5

    .line 228
    const-string v0, "GET"

    iget-object v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_req_nobody

    const-string v0, "HEAD"

    iget-object v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_req_nobody

    const-string p0, "\n[request body not available at the WebView API level]"

    goto :goto_req_append

    :cond_req_nobody
    const-string p0, "\n[no request body]"

    :goto_req_append
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 229
    :cond_5
    const-string v0, "POST"

    iget-object v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "PUT"

    iget-object v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    iget-object p0, p0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    .line 230
    const-string v0, "PATCH"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    .line 231
    :cond_6
    const-string p0, "\n[request body not captured]"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 233
    :cond_7
    :goto_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static fullResponse(Lcom/noobjsk/capture/CapStore$Entry;)Ljava/lang/String;
    .locals 4

    .line 238
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 239
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 240
    const-string v1, "HTTP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    if-nez v2, :cond_1

    iget v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->respSrc:I

    const/4 v3, 0x3

    if-eq v2, v3, :cond_status_dom

    const-string v2, "(not captured)"

    goto :goto_0

    :cond_status_dom
    const-string v2, "(DOM snapshot)"

    goto :goto_0

    :cond_1
    iget v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 241
    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 242
    iget-object v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->respHeaders:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->respHeaders:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    .line 243
    iget-object v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->respHeaders:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 244
    iget-object v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->respHeaders:Ljava/lang/String;

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 246
    :cond_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 247
    iget-object v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_4

    .line 248
    iget-boolean v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->isBinary:Z

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    goto :goto_1

    .line 249
    :cond_3
    iget-object v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    iget-object v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->contentEncoding:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcom/noobjsk/capture/Ui;->decodeBody(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    .line 248
    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 251
    :cond_4
    iget v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    if-eqz v1, :cond_resp_notcap

    iget-object v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    const-string v3, "HEAD"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_resp_empty

    iget v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    const/16 v3, 0xcc

    if-eq v1, v3, :cond_resp_empty

    const/16 v3, 0x130

    if-eq v1, v3, :cond_resp_empty

    :cond_resp_notcap
    const-string v1, "[no body captured]"

    goto :goto_resp_lbl

    :cond_resp_empty
    const-string v1, "[empty body]"

    :goto_resp_lbl
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 253
    :goto_2
    iget-boolean v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->truncated:Z

    if-eqz v1, :cond_5

    .line 254
    const-string v1, "\n\n[TRUNCATED: stored "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->size:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 255
    const-string v2, " of "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, p0, Lcom/noobjsk/capture/CapStore$Entry;->origSize:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " bytes]"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 257
    :cond_5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static grantAndRetry(Landroid/app/Activity;)V
    .locals 2

    .line 458
    :try_start_0
    new-instance v0, Lcom/noobjsk/capture/CapPrefs;

    invoke-direct {v0, p0}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/noobjsk/capture/CapPrefs;->setRetryExport(Z)V

    .line 459
    invoke-static {p0}, Lcom/noobjsk/capture/CapStorage;->allFilesIntent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0

    .line 460
    if-nez v0, :cond_0

    .line 461
    const-string v0, "open Settings > Apps > Special access > All files access"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 462
    return-void

    .line 464
    :cond_0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 465
    const-string v0, "grant All files access, then come back - the export retries itself"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 468
    goto :goto_0

    .line 466
    :catchall_0
    move-exception v0

    .line 467
    const-string v0, "open Settings > Apps > Special access"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 469
    :goto_0
    return-void
.end method

.method static headerBytes(Ljava/lang/String;)I
    .locals 1

    .line 275
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 277
    :cond_0
    :try_start_0
    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    array-length p0, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 278
    :catchall_0
    move-exception v0

    .line 279
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    return p0
.end method

.method static mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 1

    .line 37
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 38
    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 39
    sget-object p0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 40
    const/4 p0, 0x2

    int-to-float p1, p2

    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 41
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 42
    return-object v0
.end method

.method static pretty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 109
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    .line 110
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const v0, 0x61a80

    if-le p1, v0, :cond_1

    return-object p0

    .line 112
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 113
    const-string v0, "{"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_2

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 114
    :cond_2
    const-string v0, "["

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->toString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 116
    :cond_3
    goto :goto_0

    .line 115
    :catchall_0
    move-exception p1

    .line 117
    :goto_0
    return-object p0

    .line 109
    :cond_4
    :goto_1
    const-string p0, ""

    return-object p0
.end method

.method static section(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 289
    sget v0, Lcom/noobjsk/capture/Ui;->GREEN_DIM:I

    const/4 v1, 0x1

    const/16 v2, 0xa

    invoke-static {p0, p1, v2, v0, v1}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 290
    const/16 v0, 0xe

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v0

    const/4 v1, 0x4

    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0, v1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 291
    return-object p1
.end method

.method private static share(Landroid/app/Activity;Lcom/noobjsk/capture/CapExport$Result;)V
    .locals 0

    .line 442
    :try_start_0
    iget-object p1, p1, Lcom/noobjsk/capture/CapExport$Result;->file:Ljava/io/File;

    invoke-static {p0, p1}, Lcom/noobjsk/capture/CapExport;->shareIntent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 445
    goto :goto_0

    .line 443
    :catchall_0
    move-exception p1

    .line 444
    const-string p1, "no app to share with"

    invoke-static {p0, p1}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 446
    :goto_0
    return-void
.end method

.method static shortType(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 84
    if-eqz p0, :cond_9

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 85
    :cond_0
    const-string v0, "document"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "doc"

    return-object p0

    .line 86
    :cond_1
    const-string v0, "xhr"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    return-object v0

    .line 87
    :cond_2
    const-string v0, "script"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "js"

    return-object p0

    .line 88
    :cond_3
    const-string v0, "stylesheet"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "css"

    return-object p0

    .line 89
    :cond_4
    const-string v0, "image"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p0, "img"

    return-object p0

    .line 90
    :cond_5
    const-string v0, "font"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    return-object v0

    .line 91
    :cond_6
    const-string v0, "media"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string p0, "med"

    return-object p0

    .line 92
    :cond_7
    const-string v0, "websocket"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8

    const-string p0, "ws"

    return-object p0

    .line 93
    :cond_8
    const-string p0, "oth"

    return-object p0

    .line 84
    :cond_9
    :goto_0
    const-string p0, "-"

    return-object p0
.end method

.method static showExportResult(Landroid/app/Activity;Lcom/noobjsk/capture/CapExport$Result;)V
    .locals 5

    .line 373
    :try_start_0
    iget-object v0, p1, Lcom/noobjsk/capture/CapExport$Result;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 374
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 375
    iget-boolean v2, p1, Lcom/noobjsk/capture/CapExport$Result;->isPublic:Z

    if-nez v2, :cond_0

    .line 376
    const-string v2, "!! NOT the public folder !!\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "Android blocked /storage/emulated/0/"

    .line 377
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "Noob_JSK"

    .line 378
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/ - see below.\n\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 380
    :cond_0
    const-string v2, "path:    "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 381
    const-string v0, "folder:  "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p1, Lcom/noobjsk/capture/CapExport$Result;->dirPath:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 382
    const-string v0, "members: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p1, Lcom/noobjsk/capture/CapExport$Result;->fileCount:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " files in the zip\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 383
    const-string v0, "captures: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p1, Lcom/noobjsk/capture/CapExport$Result;->count:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 384
    const-string v0, "size:    "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v3, p1, Lcom/noobjsk/capture/CapExport$Result;->bytes:J

    invoke-static {v3, v4}, Lcom/noobjsk/capture/Ui;->bytes(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 385
    const-string v0, "redaction: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v3, p1, Lcom/noobjsk/capture/CapExport$Result;->redacted:Z

    if-eqz v3, :cond_1

    .line 386
    const-string v3, "ON (Cookie/Set-Cookie/Authorization replaced)"

    goto :goto_0

    .line 387
    :cond_1
    const-string v3, "OFF - this archive contains live credentials"

    .line 385
    :goto_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 387
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 388
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p1, Lcom/noobjsk/capture/CapExport$Result;->dirNote:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 389
    iget-object v0, p1, Lcom/noobjsk/capture/CapExport$Result;->harNote:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcom/noobjsk/capture/CapExport$Result;->harNote:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    .line 390
    const-string v0, "har: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p1, Lcom/noobjsk/capture/CapExport$Result;->harNote:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 392
    :cond_2
    const-string v0, "\n(tap COPY PATH to copy the folder, or SHARE to send the zip)"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 394
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 395
    iget-boolean v2, p1, Lcom/noobjsk/capture/CapExport$Result;->isPublic:Z

    if-eqz v2, :cond_3

    const-string v2, "export complete"

    goto :goto_1

    :cond_3
    const-string v2, "export complete - FALLBACK FOLDER"

    :goto_1
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 396
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "copy path"

    new-instance v2, Lcom/noobjsk/capture/Ui$3;

    invoke-direct {v2, p0, p1}, Lcom/noobjsk/capture/Ui$3;-><init>(Landroid/app/Activity;Lcom/noobjsk/capture/CapExport$Result;)V

    .line 397
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 403
    iget-boolean v1, p1, Lcom/noobjsk/capture/CapExport$Result;->isPublic:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "share"

    if-eqz v1, :cond_4

    :try_start_1
    const-string v1, "open folder"

    goto :goto_2

    :cond_4
    move-object v1, v2

    :goto_2
    new-instance v3, Lcom/noobjsk/capture/Ui$2;

    invoke-direct {v3, p1, p0}, Lcom/noobjsk/capture/Ui$2;-><init>(Lcom/noobjsk/capture/CapExport$Result;Landroid/app/Activity;)V

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 418
    iget-boolean v1, p1, Lcom/noobjsk/capture/CapExport$Result;->isPublic:Z

    if-eqz v1, :cond_5

    .line 419
    new-instance v1, Lcom/noobjsk/capture/Ui$4;

    invoke-direct {v1, p0, p1}, Lcom/noobjsk/capture/Ui$4;-><init>(Landroid/app/Activity;Lcom/noobjsk/capture/CapExport$Result;)V

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_3

    .line 427
    :cond_5
    const-string v1, "grant + retry"

    new-instance v2, Lcom/noobjsk/capture/Ui$5;

    invoke-direct {v2, p0}, Lcom/noobjsk/capture/Ui$5;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 434
    :goto_3
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 437
    goto :goto_4

    .line 435
    :catchall_0
    move-exception v0

    .line 436
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "saved: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lcom/noobjsk/capture/CapExport$Result;->file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 438
    :goto_4
    return-void
.end method

.method private static sq(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 284
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 285
    :cond_0
    const-string v0, "\'"

    const-string v1, "\'\\\'\'"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static statusColor(I)I
    .locals 2

    .line 76
    if-nez p0, :cond_0

    sget p0, Lcom/noobjsk/capture/Ui;->DIM:I

    return p0

    .line 77
    :cond_0
    const/16 v0, 0xc8

    const/16 v1, 0x12c

    if-lt p0, v0, :cond_1

    if-ge p0, v1, :cond_1

    sget p0, Lcom/noobjsk/capture/Ui;->GREEN:I

    return p0

    .line 78
    :cond_1
    if-lt p0, v1, :cond_2

    const/16 v0, 0x190

    if-ge p0, v0, :cond_2

    sget p0, Lcom/noobjsk/capture/Ui;->AMBER:I

    return p0

    .line 79
    :cond_2
    sget p0, Lcom/noobjsk/capture/Ui;->RED:I

    return p0
.end method

.method static time(J)Ljava/lang/String;
    .locals 3

    .line 97
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm:ss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    .line 98
    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    .line 97
    return-object p0
.end method

.method static toast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 573
    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 575
    goto :goto_0

    .line 574
    :catchall_0
    move-exception p0

    .line 576
    :goto_0
    return-void
.end method
