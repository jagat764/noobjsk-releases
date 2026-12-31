.class public Lcom/noobjsk/capture/CapDetailActivity;
.super Landroid/app/Activity;
.source "CapDetailActivity.java"


# instance fields
.field private e:Lcom/noobjsk/capture/CapStore$Entry;

.field private starBtn:Landroid/widget/Button;

.field private store:Lcom/noobjsk/capture/CapStore;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/noobjsk/capture/CapDetailActivity;)Lcom/noobjsk/capture/CapStore$Entry;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    return-object p0
.end method

.method static synthetic access$100(Lcom/noobjsk/capture/CapDetailActivity;)Lcom/noobjsk/capture/CapStore;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/noobjsk/capture/CapDetailActivity;->store:Lcom/noobjsk/capture/CapStore;

    return-object p0
.end method

.method static synthetic access$200(Lcom/noobjsk/capture/CapDetailActivity;)Landroid/widget/Button;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/noobjsk/capture/CapDetailActivity;->starBtn:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$300(Lcom/noobjsk/capture/CapDetailActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/noobjsk/capture/CapDetailActivity;->copy(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/noobjsk/capture/CapDetailActivity;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/noobjsk/capture/CapDetailActivity;->shareAsText()V

    return-void
.end method

.method static synthetic access$500(Lcom/noobjsk/capture/CapDetailActivity;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/noobjsk/capture/CapDetailActivity;->showSizes()V

    return-void
.end method

.method static synthetic access$600(Lcom/noobjsk/capture/CapDetailActivity;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/noobjsk/capture/CapDetailActivity;->confirmReplay()V

    return-void
.end method

.method static synthetic access$700(Lcom/noobjsk/capture/CapDetailActivity;Z)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/noobjsk/capture/CapDetailActivity;->doReplay(Z)V

    return-void
.end method

.method static synthetic access$800(Lcom/noobjsk/capture/CapDetailActivity;[Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 0

    .line 30
    invoke-direct/range {p0 .. p5}, Lcom/noobjsk/capture/CapDetailActivity;->showReplayWindow([Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void
.end method

.method private add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V
    .locals 0

    .line 760
    if-nez p3, :cond_0

    .line 761
    invoke-static {p0, p2}, Lcom/noobjsk/capture/Ui;->section(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 763
    :cond_0
    invoke-static {p0, p2}, Lcom/noobjsk/capture/Ui;->body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 765
    :goto_0
    return-void
.end method

.method private confirmReplay()V
    .locals 5

    .line 328
    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v0, v0, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v0, v0, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 329
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 330
    const-string v2, "method:  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v3, v3, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 331
    const-string v2, "url:     "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v4, v4, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 332
    if-nez v0, :cond_1

    .line 333
    const-string v0, "body:    NOT captured - the replay will send this request\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 334
    const-string v0, "         WITHOUT a body, which may be a different request.\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 336
    :cond_1
    const-string v0, "body:    captured ("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " chars), will be sent\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 338
    :goto_1
    const-string v0, "\nThis request may CHANGE SERVER STATE - it can create, modify\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 339
    const-string v0, "or delete data on the server. Only replay it if you own this\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 340
    const-string v0, "traffic or are authorised to re-issue it.\n\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 341
    const-string v0, "Nothing is replayed automatically. This is a one-shot send."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 343
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "replay "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v3, v3, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "?"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 344
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 345
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 346
    const-string v1, "cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/noobjsk/capture/CapDetailActivity$12;

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapDetailActivity$12;-><init>(Lcom/noobjsk/capture/CapDetailActivity;)V

    .line 347
    const-string v2, "replay anyway"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 353
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 354
    return-void
.end method

.method private copy(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 745
    if-nez p1, :cond_0

    :try_start_0
    const-string p1, ""

    .line 746
    :cond_0
    const-string v0, "clipboard"

    .line 747
    invoke-virtual {p0, v0}, Lcom/noobjsk/capture/CapDetailActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 748
    const-string v1, "noobjsk-capture"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 749
    invoke-static {p0, p2}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 752
    goto :goto_0

    .line 750
    :catchall_0
    move-exception p1

    .line 751
    const-string p1, "clipboard unavailable"

    invoke-static {p0, p1}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 753
    :goto_0
    return-void
.end method

.method private diffHeaders(Ljava/lang/Object;)Ljava/lang/String;
    .locals 10

    .line 612
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 614
    const/4 v1, 0x0

    if-nez p1, :cond_0

    move-object p1, v1

    goto :goto_0

    .line 615
    :cond_0
    :try_start_0
    check-cast p1, Ljava/util/Map;

    .line 616
    :goto_0
    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->respHeaders:Ljava/lang/String;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->respHeaders:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 617
    :cond_1
    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->respHeaders:Ljava/lang/String;

    invoke-static {v2}, Lcom/noobjsk/capture/CapDetailActivity;->parseHeaders(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    goto :goto_2

    :cond_2
    :goto_1
    move-object v2, v1

    .line 618
    :goto_2
    if-nez p1, :cond_3

    const-string p1, ""

    return-object p1

    .line 619
    :cond_3
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v5, 0xa

    const-string v6, ": "

    if-eqz v4, :cond_8

    :try_start_1
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 620
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 621
    if-nez v7, :cond_4

    goto :goto_3

    .line 622
    :cond_4
    if-nez v2, :cond_5

    move-object v8, v1

    goto :goto_4

    :cond_5
    invoke-interface {v2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 623
    :goto_4
    if-nez v8, :cond_6

    .line 624
    const-string v8, "  + "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lcom/noobjsk/capture/CapDetailActivity;->trim(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 625
    :cond_6
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7

    .line 626
    const-string v9, "  ~ "

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v8}, Lcom/noobjsk/capture/CapDetailActivity;->trim(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "  ->  "

    .line 627
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lcom/noobjsk/capture/CapDetailActivity;->trim(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 629
    :cond_7
    :goto_5
    goto :goto_3

    .line 630
    :cond_8
    if-eqz v2, :cond_b

    .line 631
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 632
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 633
    if-nez v3, :cond_9

    goto :goto_6

    .line 634
    :cond_9
    invoke-interface {p1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    .line 635
    const-string v4, "  - "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcom/noobjsk/capture/CapDetailActivity;->trim(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 637
    :cond_a
    goto :goto_6

    .line 640
    :cond_b
    goto :goto_7

    .line 639
    :catchall_0
    move-exception p1

    .line 641
    :goto_7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private doReplay(Z)V
    .locals 11

    .line 368
    new-instance v7, Landroid/app/ProgressDialog;

    invoke-direct {v7, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 369
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "replaying "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v1, v1, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "..."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 370
    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 372
    :try_start_0
    invoke-virtual {v7}, Landroid/app/ProgressDialog;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 374
    goto :goto_0

    .line 373
    :catchall_0
    move-exception v1

    .line 375
    :goto_0
    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v1, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    .line 376
    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v3, v1, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    .line 377
    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v5, v1, Lcom/noobjsk/capture/CapStore$Entry;->contentType:Ljava/lang/String;

    .line 378
    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v1, v1, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v1, v1, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v0, 0x1

    const/4 v8, 0x1

    goto :goto_1

    :cond_0
    const/4 v8, 0x0

    .line 379
    :goto_1
    if-eqz v8, :cond_1

    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v0, v0, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    goto :goto_2

    :cond_1
    const/4 v0, 0x0

    :goto_2
    move-object v4, v0

    .line 381
    new-instance v9, Ljava/lang/Thread;

    new-instance v10, Lcom/noobjsk/capture/CapDetailActivity$13;

    move-object v0, v10

    move-object v1, p0

    move v6, p1

    invoke-direct/range {v0 .. v8}, Lcom/noobjsk/capture/CapDetailActivity$13;-><init>(Lcom/noobjsk/capture/CapDetailActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/app/ProgressDialog;Z)V

    const-string p1, "noobjsk-replay"

    invoke-direct {v9, v10, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 403
    invoke-virtual {v9}, Ljava/lang/Thread;->start()V

    .line 404
    return-void
.end method

.method private static fmt(I)Ljava/lang/String;
    .locals 6

    .line 731
    const/16 v0, 0x400

    if-ge p0, v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " B"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 732
    :cond_0
    const/high16 v0, 0x100000

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ge p0, v0, :cond_1

    new-array v0, v2, [Ljava/lang/Object;

    int-to-double v2, p0

    const-wide/high16 v4, 0x4090000000000000L    # 1024.0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    aput-object p0, v0, v1

    const-string p0, "%.1f KB"

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 733
    :cond_1
    new-array v0, v2, [Ljava/lang/Object;

    int-to-double v2, p0

    const-wide/high16 v4, 0x4130000000000000L    # 1048576.0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    aput-object p0, v0, v1

    const-string p0, "%.1f MB"

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static nz(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 756
    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    return-object p0
.end method

.method private static parseHeaders(Ljava/lang/String;)Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 646
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 647
    if-nez p0, :cond_0

    return-object v0

    .line 648
    :cond_0
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 649
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_4

    .line 650
    aget-object v3, p0, v2

    .line 651
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 652
    :cond_1
    const/16 v4, 0x3a

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 653
    if-gtz v4, :cond_2

    goto :goto_1

    .line 654
    :cond_2
    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 649
    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 656
    :cond_4
    return-object v0
.end method

.method private shareAsText()V
    .locals 5

    .line 667
    :try_start_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    invoke-static {v0}, Lcom/noobjsk/capture/Ui;->fullBoth(Lcom/noobjsk/capture/CapStore$Entry;)Ljava/lang/String;

    move-result-object v0

    .line 668
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.SEND"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 669
    const-string v2, "text/plain"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 670
    const-string v2, "android.intent.extra.SUBJECT"

    .line 671
    iget-object v3, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    if-nez v3, :cond_0

    const-string v3, "capture"

    goto :goto_0

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v4, v4, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v4, v4, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 670
    :goto_0
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 672
    const-string v2, "android.intent.extra.TEXT"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 673
    const-string v0, "share capture"

    invoke-static {v1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/noobjsk/capture/CapDetailActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 676
    goto :goto_1

    .line 674
    :catchall_0
    move-exception v0

    .line 675
    const-string v0, "no app can share text"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 677
    :goto_1
    return-void
.end method

.method private showReplayWindow([Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 24

    .line 418
    move-object/from16 v8, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const/4 v9, 0x0

    aget-object v0, v1, v9

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 419
    const/4 v10, 0x1

    aget-object v0, v1, v10

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    .line 420
    const/4 v0, 0x2

    aget-object v0, v1, v0

    move-object v7, v0

    check-cast v7, Ljava/lang/String;

    .line 421
    const/4 v0, 0x3

    aget-object v0, v1, v0

    move-object v11, v0

    check-cast v11, Ljava/lang/String;

    .line 422
    array-length v0, v1

    const-string v12, ""

    const/4 v13, 0x5

    if-le v0, v13, :cond_0

    aget-object v0, v1, v13

    if-eqz v0, :cond_0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v12

    .line 423
    :goto_0
    array-length v13, v1

    const/4 v14, 0x6

    if-le v13, v14, :cond_1

    aget-object v13, v1, v14

    if-eqz v13, :cond_1

    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    goto :goto_1

    :cond_1
    move-object v13, v12

    .line 424
    :goto_1
    array-length v15, v1

    const/4 v14, 0x7

    if-le v15, v14, :cond_2

    sget-object v15, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aget-object v14, v1, v14

    invoke-virtual {v15, v14}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_2

    const/4 v14, 0x1

    goto :goto_2

    :cond_2
    const/4 v14, 0x0

    .line 426
    :goto_2
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    .line 427
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    .line 430
    const-string v10, "=== ORIGINAL CAPTURE ===\n"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 431
    iget-object v10, v8, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    invoke-static {v10}, Lcom/noobjsk/capture/Ui;->fullBoth(Lcom/noobjsk/capture/CapStore$Entry;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 434
    const-string v10, "=== REPLAYED ===\n"

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 435
    const-string v10, "OPTIONS"

    move-object/from16 v16, v12

    const-string v12, "HEAD"

    move-object/from16 v17, v9

    const-string v9, "GET"

    const-string v8, "length:  "

    move-object/from16 v18, v7

    const-string v7, "status:  "

    const-string v1, " "

    move-object/from16 v19, v10

    const/16 v10, 0xa

    if-eqz v11, :cond_4

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v20

    if-lez v20, :cond_4

    .line 436
    const-string v0, "FAILED: "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v14, "\n\n"

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 437
    const-string v0, "--- request that was attempted ---\n"

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 438
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_3

    goto :goto_3

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    :goto_3
    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-object/from16 v21, v11

    move-object/from16 v10, v19

    goto/16 :goto_d

    .line 440
    :cond_4
    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    move-object/from16 v21, v11

    const/16 v11, 0x20

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const/16 v11, 0xa

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 441
    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    .line 442
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_5

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_5
    move-object/from16 v0, v16

    :goto_4
    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0xa

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 443
    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, " bytes"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 444
    if-eqz v14, :cond_6

    const-string v10, "  [DISPLAY TRUNCATED at 2 MB]"

    goto :goto_5

    :cond_6
    move-object/from16 v10, v16

    :goto_5
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0xa

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 445
    const-string v0, "time:    "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    invoke-static/range {v22 .. v23}, Lcom/noobjsk/capture/Ui;->time(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 446
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 447
    if-nez p4, :cond_7

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 448
    move-object/from16 v10, v19

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 449
    const-string v0, "\n!! body was NOT captured - this replay sent a\n"

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 450
    const-string v11, "!! DIFFERENT request; the diff is not like-for-like.\n"

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6

    .line 447
    :cond_7
    move-object/from16 v10, v19

    .line 452
    :cond_8
    :goto_6
    const-string v0, "\n--- response headers ---\n"

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 453
    nop

    .line 455
    const/4 v11, 0x4

    :try_start_0
    aget-object v0, p1, v11

    check-cast v0, Ljava/util/Map;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 457
    goto :goto_7

    .line 456
    :catchall_0
    move-exception v0

    const/4 v0, 0x0

    .line 458
    :goto_7
    if-eqz v0, :cond_a

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_a

    .line 459
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    .line 460
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    move-object/from16 p4, v0

    const-string v0, ": "

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 461
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v11, 0xa

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 462
    move-object/from16 v0, p4

    goto :goto_8

    :cond_9
    goto :goto_9

    .line 464
    :cond_a
    const-string v0, "(none)\n"

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 466
    :goto_9
    const-string v0, "\n--- request that was sent ---\n"

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 467
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_b

    goto :goto_a

    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    :goto_a
    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 468
    const-string v0, "\n--- response body (full) ---\n"

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 469
    if-eqz v18, :cond_d

    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_c

    goto :goto_b

    .line 470
    :cond_c
    move-object/from16 v0, v18

    goto :goto_c

    :cond_d
    :goto_b
    const-string v0, "(empty)"

    .line 469
    :goto_c
    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 470
    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 474
    :goto_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 475
    if-eqz v21, :cond_f

    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_e

    goto :goto_e

    .line 485
    :cond_e
    const-string v1, "replay did not complete - see the replayed tab.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v8, p0

    goto/16 :goto_12

    .line 476
    :cond_f
    :goto_e
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object v3, v8

    move-object/from16 v8, p0

    iget-object v7, v8, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget v7, v7, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, "  ->  "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 477
    iget-object v11, v8, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget v11, v11, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    const-string v13, "   (same)"

    if-ne v11, v4, :cond_10

    move-object v4, v13

    goto :goto_f

    :cond_10
    const-string v4, "   (CHANGED)"

    :goto_f
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v4, 0xa

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 478
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, v8, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-wide v3, v3, Lcom/noobjsk/capture/CapStore$Entry;->origSize:J

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 479
    iget-object v3, v8, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-wide v3, v3, Lcom/noobjsk/capture/CapStore$Entry;->origSize:J

    cmp-long v7, v3, v5

    if-nez v7, :cond_11

    goto :goto_10

    .line 480
    :cond_11
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "   (CHANGED, "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v8, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-wide v13, v4, Lcom/noobjsk/capture/CapStore$Entry;->origSize:J

    sub-long/2addr v5, v13

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 479
    :goto_10
    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 480
    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 481
    const/4 v1, 0x4

    aget-object v3, p1, v1

    invoke-direct {v8, v3}, Lcom/noobjsk/capture/CapDetailActivity;->diffHeaders(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 482
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_12

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "headers changed:\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_11

    .line 483
    :cond_12
    const-string v1, "headers:  (no recorded difference)\n"

    .line 482
    :goto_11
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 484
    nop

    .line 489
    :goto_12
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 490
    const/4 v1, 0x1

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 491
    sget v1, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 493
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 494
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 495
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 496
    sget v3, Lcom/noobjsk/capture/Ui;->PANEL:I

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 497
    const/16 v3, 0x8

    invoke-static {v8, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v8, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v8, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {v8, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v1, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 499
    const-string v4, "< close"

    invoke-static {v8, v4}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    .line 500
    const/4 v5, 0x1

    new-array v13, v5, [Landroid/app/Dialog;

    .line 501
    new-instance v5, Lcom/noobjsk/capture/CapDetailActivity$14;

    invoke-direct {v5, v8, v13}, Lcom/noobjsk/capture/CapDetailActivity$14;-><init>(Lcom/noobjsk/capture/CapDetailActivity;[Landroid/app/Dialog;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 509
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 511
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "replay "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 512
    if-eqz v21, :cond_14

    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_13

    goto :goto_13

    :cond_13
    sget v5, Lcom/noobjsk/capture/Ui;->RED:I

    goto :goto_14

    :cond_14
    :goto_13
    sget v5, Lcom/noobjsk/capture/Ui;->GREEN:I

    .line 511
    :goto_14
    const/16 v6, 0xc

    const/4 v7, 0x1

    invoke-static {v8, v4, v6, v5, v7}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 513
    invoke-static {v8, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 514
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 516
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 519
    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16

    .line 520
    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_15

    :cond_15
    const/4 v1, 0x0

    goto :goto_16

    :cond_16
    :goto_15
    const/4 v1, 0x1

    .line 521
    :goto_16
    const/16 v4, 0x9

    if-nez v1, :cond_17

    .line 522
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "!! "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is NOT idempotent - this replay may have\n!! changed server state. It was sent once, on your\n!! explicit confirmation. Nothing is retried."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/noobjsk/capture/Ui;->AMBER:I

    const/4 v5, 0x0

    invoke-static {v8, v1, v4, v2, v5}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 527
    sget v2, Lcom/noobjsk/capture/Ui;->PANEL:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 528
    const/16 v2, 0xa

    invoke-static {v8, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v6, 0x6

    invoke-static {v8, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {v8, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {v8, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v5, v7, v9, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 529
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 532
    :cond_17
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/noobjsk/capture/Ui;->DIM:I

    const/4 v2, 0x0

    invoke-static {v8, v0, v4, v1, v2}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 533
    const/16 v1, 0xa

    invoke-static {v8, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v5, 0x6

    invoke-static {v8, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {v8, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {v8, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v2, v6, v7, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 534
    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 537
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/noobjsk/capture/Ui;->TEXT:I

    const/4 v2, 0x0

    invoke-static {v8, v0, v4, v1, v2}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 538
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 539
    const/16 v2, 0xa

    invoke-static {v8, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v8, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v8, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v6, 0x18

    invoke-static {v8, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v0, v4, v5, v2, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 541
    new-array v9, v1, [Z

    const/4 v2, 0x0

    aput-boolean v1, v9, v2

    .line 542
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 543
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 544
    sget v1, Lcom/noobjsk/capture/Ui;->PANEL:I

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 545
    invoke-static {v8, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    const/4 v2, 0x4

    invoke-static {v8, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v8, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v8, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v10, v1, v4, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 547
    const-string v1, "[ replayed ]"

    invoke-static {v8, v1}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v12

    .line 548
    const-string v1, "[ original ]"

    invoke-static {v8, v1}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v7

    .line 549
    sget v1, Lcom/noobjsk/capture/Ui;->GREEN:I

    invoke-virtual {v12, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 550
    sget v1, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-virtual {v7, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 551
    new-instance v6, Lcom/noobjsk/capture/CapDetailActivity$15;

    move-object v1, v6

    move-object/from16 v2, p0

    move-object v3, v9

    move-object v4, v0

    move-object v5, v15

    move-object v14, v6

    move-object v6, v12

    move-object/from16 p2, v7

    invoke-direct/range {v1 .. v7}, Lcom/noobjsk/capture/CapDetailActivity$15;-><init>(Lcom/noobjsk/capture/CapDetailActivity;[ZLandroid/widget/TextView;Ljava/lang/StringBuilder;Landroid/widget/Button;Landroid/widget/Button;)V

    invoke-virtual {v12, v14}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 560
    new-instance v14, Lcom/noobjsk/capture/CapDetailActivity$16;

    move-object v1, v14

    move-object/from16 v5, v17

    invoke-direct/range {v1 .. v7}, Lcom/noobjsk/capture/CapDetailActivity$16;-><init>(Lcom/noobjsk/capture/CapDetailActivity;[ZLandroid/widget/TextView;Ljava/lang/StringBuilder;Landroid/widget/Button;Landroid/widget/Button;)V

    move-object/from16 v1, p2

    invoke-virtual {v1, v14}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 569
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 570
    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 572
    const-string v1, "[ copy ]"

    invoke-static {v8, v1}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v1

    .line 573
    new-instance v2, Lcom/noobjsk/capture/CapDetailActivity$17;

    move-object/from16 v3, v17

    invoke-direct {v2, v8, v9, v15, v3}, Lcom/noobjsk/capture/CapDetailActivity$17;-><init>(Lcom/noobjsk/capture/CapDetailActivity;[ZLjava/lang/StringBuilder;Ljava/lang/StringBuilder;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 581
    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 582
    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 584
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v8}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 585
    sget v2, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 586
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 587
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-direct {v0, v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 597
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, v8}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 598
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 599
    invoke-virtual {v0, v11}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 600
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 601
    if-eqz v1, :cond_18

    .line 602
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    sget v4, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-direct {v3, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 603
    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setLayout(II)V

    .line 606
    :cond_18
    const/4 v1, 0x0

    aput-object v0, v13, v1

    .line 607
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 608
    return-void
.end method

.method private showSizes()V
    .locals 12

    .line 681
    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    if-nez v0, :cond_0

    return-void

    .line 682
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 683
    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v1, v1, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    invoke-static {v1}, Lcom/noobjsk/capture/Ui;->headerBytes(Ljava/lang/String;)I

    move-result v1

    .line 684
    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->respHeaders:Ljava/lang/String;

    invoke-static {v2}, Lcom/noobjsk/capture/Ui;->headerBytes(Ljava/lang/String;)I

    move-result v2

    .line 685
    iget-object v3, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v3, v3, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    const/4 v4, 0x0

    if-nez v3, :cond_1

    const/4 v3, 0x0

    goto :goto_0

    :cond_1
    iget-object v3, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v3, v3, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    array-length v3, v3

    .line 686
    :goto_0
    iget-object v5, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v5, v5, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    if-nez v5, :cond_2

    goto :goto_1

    :cond_2
    iget-object v4, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v4, v4, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    array-length v4, v4

    .line 688
    :goto_1
    const-string v5, "REQUEST\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 689
    const-string v5, "  headers   "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {v1}, Lcom/noobjsk/capture/CapDetailActivity;->fmt(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v7, 0xa

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 690
    const-string v6, "  body      "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v3}, Lcom/noobjsk/capture/CapDetailActivity;->fmt(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 691
    iget-object v8, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget v8, v8, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    const/4 v9, 0x2

    const-string v10, "   (not captured)"

    if-ne v8, v9, :cond_3

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 692
    :cond_3
    iget-object v8, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget v8, v8, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    if-nez v8, :cond_4

    iget-object v8, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v8, v8, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    const-string v9, "GET"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    iget-object v8, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v8, v8, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    .line 693
    const-string v9, "HEAD"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 694
    :cond_4
    :goto_2
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 695
    const-string v8, "  total     "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    add-int/2addr v1, v3

    invoke-static {v1}, Lcom/noobjsk/capture/CapDetailActivity;->fmt(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v9, "\n\n"

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 697
    const-string v3, "RESPONSE\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 698
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v2}, Lcom/noobjsk/capture/CapDetailActivity;->fmt(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 699
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v4}, Lcom/noobjsk/capture/CapDetailActivity;->fmt(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 700
    iget-object v3, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-boolean v3, v3, Lcom/noobjsk/capture/CapStore$Entry;->truncated:Z

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-wide v5, v3, Lcom/noobjsk/capture/CapStore$Entry;->origSize:J

    iget-object v3, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-wide v10, v3, Lcom/noobjsk/capture/CapStore$Entry;->size:J

    cmp-long v3, v5, v10

    if-lez v3, :cond_5

    const-string v3, "   (TRUNCATED)"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 701
    :cond_5
    iget-object v3, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v3, v3, Lcom/noobjsk/capture/CapStore$Entry;->contentEncoding:Ljava/lang/String;

    if-eqz v3, :cond_6

    iget-object v3, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v3, v3, Lcom/noobjsk/capture/CapStore$Entry;->contentEncoding:Ljava/lang/String;

    const-string v5, "br"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 702
    const-string v3, "   (br, not decoded)"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 704
    :cond_6
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 705
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    add-int v5, v2, v4

    invoke-static {v5}, Lcom/noobjsk/capture/CapDetailActivity;->fmt(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 707
    const-string v3, "on the wire estimate  "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 708
    iget-object v5, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-wide v5, v5, Lcom/noobjsk/capture/CapStore$Entry;->size:J

    const-wide/16 v8, 0x0

    cmp-long v10, v5, v8

    if-lez v10, :cond_7

    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-wide v1, v1, Lcom/noobjsk/capture/CapStore$Entry;->size:J

    goto :goto_3

    .line 709
    :cond_7
    add-int/2addr v1, v2

    add-int/2addr v1, v4

    int-to-long v1, v1

    :goto_3
    long-to-int v2, v1

    .line 708
    invoke-static {v2}, Lcom/noobjsk/capture/CapDetailActivity;->fmt(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 709
    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 710
    const-string v1, "source of response body: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->respSrc:I

    invoke-static {v2}, Lcom/noobjsk/capture/CapDetailActivity;->srcLabel(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 711
    const-string v1, "duration: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-wide v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->duration:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ms\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 712
    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-boolean v1, v1, Lcom/noobjsk/capture/CapStore$Entry;->truncated:Z

    if-eqz v1, :cond_8

    .line 713
    const-string v1, "\nNOTE: at least one body hit the "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/high16 v2, 0x100000

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 714
    const-string v2, " byte cap and is stored truncated.\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 717
    :cond_8
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 718
    const-string v2, "size breakdown"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 719
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 720
    const-string v2, "close"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/noobjsk/capture/CapDetailActivity$18;

    invoke-direct {v2, p0, v0}, Lcom/noobjsk/capture/CapDetailActivity$18;-><init>(Lcom/noobjsk/capture/CapDetailActivity;Ljava/lang/StringBuilder;)V

    .line 721
    const-string v0, "copy"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 727
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 728
    return-void
.end method

.method private static srcLabel(I)Ljava/lang/String;
    .locals 1

    .line 737
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, "wire (our anonymous re-fetch)"

    return-object p0

    .line 738
    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string p0, "bridge (the REAL body the page received)"

    return-object p0

    .line 739
    :cond_1
    const/4 v0, 0x3

    if-ne p0, v0, :cond_2

    const-string p0, "dom (post-render outerHTML snapshot)"

    return-object p0

    .line 740
    :cond_2
    const-string p0, "none"

    return-object p0
.end method

.method private static trim(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 660
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 661
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x78

    if-le v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "..."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 13

    .line 38
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 39
    invoke-static {p0}, Lcom/noobjsk/capture/CapStore;->get(Landroid/content/Context;)Lcom/noobjsk/capture/CapStore;

    move-result-object p1

    iput-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity;->store:Lcom/noobjsk/capture/CapStore;

    .line 40
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "id"

    const-wide/16 v1, -0x1

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    .line 41
    iget-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity;->store:Lcom/noobjsk/capture/CapStore;

    invoke-virtual {p1, v0, v1}, Lcom/noobjsk/capture/CapStore;->get(J)Lcom/noobjsk/capture/CapStore$Entry;

    move-result-object p1

    iput-object p1, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    .line 43
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 44
    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 45
    sget v3, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 48
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 49
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 50
    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 51
    sget v6, Lcom/noobjsk/capture/Ui;->PANEL:I

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 52
    const/16 v6, 0x8

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v3, v7, v8, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 54
    const-string v7, "< back"

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v7

    .line 55
    new-instance v8, Lcom/noobjsk/capture/CapDetailActivity$1;

    invoke-direct {v8, p0}, Lcom/noobjsk/capture/CapDetailActivity$1;-><init>(Lcom/noobjsk/capture/CapDetailActivity;)V

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 61
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 63
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "capture #"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/noobjsk/capture/Ui;->GREEN:I

    const/16 v7, 0xc

    invoke-static {p0, v0, v7, v1, v2}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 64
    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 65
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v1, v4, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 68
    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    if-eqz v0, :cond_0

    iget-boolean v0, v0, Lcom/noobjsk/capture/CapStore$Entry;->bookmark:Z

    if-eqz v0, :cond_0

    const-string v0, "[\u2605]"

    goto :goto_0

    :cond_0
    const-string v0, "[\u2606]"

    :goto_0
    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    iput-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity;->starBtn:Landroid/widget/Button;

    .line 69
    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    if-eqz v1, :cond_1

    iget-boolean v1, v1, Lcom/noobjsk/capture/CapStore$Entry;->bookmark:Z

    if-eqz v1, :cond_1

    sget v1, Lcom/noobjsk/capture/Ui;->AMBER:I

    goto :goto_1

    :cond_1
    sget v1, Lcom/noobjsk/capture/Ui;->GREEN:I

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    .line 70
    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity;->starBtn:Landroid/widget/Button;

    new-instance v1, Lcom/noobjsk/capture/CapDetailActivity$2;

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapDetailActivity$2;-><init>(Lcom/noobjsk/capture/CapDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 81
    iget-object v0, p0, Lcom/noobjsk/capture/CapDetailActivity;->starBtn:Landroid/widget/Button;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 90
    new-instance v0, Landroid/widget/HorizontalScrollView;

    invoke-direct {v0, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 92
    invoke-virtual {v0, v4}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 93
    sget v1, Lcom/noobjsk/capture/Ui;->PANEL:I

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setBackgroundColor(I)V

    .line 94
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 95
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 96
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 97
    sget v3, Lcom/noobjsk/capture/Ui;->PANEL:I

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 98
    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-virtual {v1, v3, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 99
    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 101
    const-string v3, "[curl]"

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 102
    new-instance v10, Lcom/noobjsk/capture/CapDetailActivity$3;

    invoke-direct {v10, p0}, Lcom/noobjsk/capture/CapDetailActivity$3;-><init>(Lcom/noobjsk/capture/CapDetailActivity;)V

    invoke-virtual {v3, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 110
    const-string v3, "[url]"

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 111
    new-instance v10, Lcom/noobjsk/capture/CapDetailActivity$4;

    invoke-direct {v10, p0}, Lcom/noobjsk/capture/CapDetailActivity$4;-><init>(Lcom/noobjsk/capture/CapDetailActivity;)V

    invoke-virtual {v3, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 117
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 123
    const-string v3, "[req]"

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 124
    new-instance v10, Lcom/noobjsk/capture/CapDetailActivity$5;

    invoke-direct {v10, p0}, Lcom/noobjsk/capture/CapDetailActivity$5;-><init>(Lcom/noobjsk/capture/CapDetailActivity;)V

    invoke-virtual {v3, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    const-string v3, "[resp]"

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 134
    new-instance v10, Lcom/noobjsk/capture/CapDetailActivity$6;

    invoke-direct {v10, p0}, Lcom/noobjsk/capture/CapDetailActivity$6;-><init>(Lcom/noobjsk/capture/CapDetailActivity;)V

    invoke-virtual {v3, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 141
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    const-string v3, "[both]"

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 144
    new-instance v10, Lcom/noobjsk/capture/CapDetailActivity$7;

    invoke-direct {v10, p0}, Lcom/noobjsk/capture/CapDetailActivity$7;-><init>(Lcom/noobjsk/capture/CapDetailActivity;)V

    invoke-virtual {v3, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 151
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 152
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 156
    new-instance v0, Landroid/widget/HorizontalScrollView;

    invoke-direct {v0, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 158
    invoke-virtual {v0, v4}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 159
    sget v1, Lcom/noobjsk/capture/Ui;->PANEL:I

    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->setBackgroundColor(I)V

    .line 160
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 161
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 162
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 163
    sget v3, Lcom/noobjsk/capture/Ui;->PANEL:I

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 164
    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v10

    const/4 v11, 0x4

    invoke-static {p0, v11}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-virtual {v1, v3, v4, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 165
    invoke-virtual {v0, v1}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 167
    const-string v3, "[share]"

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 168
    new-instance v10, Lcom/noobjsk/capture/CapDetailActivity$8;

    invoke-direct {v10, p0}, Lcom/noobjsk/capture/CapDetailActivity$8;-><init>(Lcom/noobjsk/capture/CapDetailActivity;)V

    invoke-virtual {v3, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 174
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 176
    const-string v3, "[sizes]"

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 177
    new-instance v10, Lcom/noobjsk/capture/CapDetailActivity$9;

    invoke-direct {v10, p0}, Lcom/noobjsk/capture/CapDetailActivity$9;-><init>(Lcom/noobjsk/capture/CapDetailActivity;)V

    invoke-virtual {v3, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 183
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 185
    const-string v3, "[host]"

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 186
    new-instance v10, Lcom/noobjsk/capture/CapDetailActivity$10;

    invoke-direct {v10, p0}, Lcom/noobjsk/capture/CapDetailActivity$10;-><init>(Lcom/noobjsk/capture/CapDetailActivity;)V

    invoke-virtual {v3, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 202
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 203
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 206
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 207
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 208
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 209
    sget v1, Lcom/noobjsk/capture/Ui;->PANEL:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 210
    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v5, 0x6

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v0, v1, v4, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 212
    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    if-eqz v1, :cond_3

    const-string v3, "GET"

    iget-object v1, v1, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v1, v1, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    .line 213
    const-string v3, "HEAD"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v1, v1, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    const-string v3, "OPTIONS"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    const/4 v1, 0x1

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    .line 216
    :goto_2
    iget-object v3, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    const-string v5, "]"

    if-nez v3, :cond_4

    const-string v3, "[replay]"

    goto :goto_4

    .line 217
    :cond_4
    const-string v3, "[replay "

    new-instance v10, Ljava/lang/StringBuilder;

    if-eqz v1, :cond_5

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v10, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v10, v10, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    goto :goto_3

    :cond_5
    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v10, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v10, v10, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v10, " !]"

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    :goto_3
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 216
    :goto_4
    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 218
    if-eqz v1, :cond_6

    sget v10, Lcom/noobjsk/capture/Ui;->GREEN:I

    goto :goto_5

    :cond_6
    sget v10, Lcom/noobjsk/capture/Ui;->AMBER:I

    :goto_5
    invoke-virtual {v3, v10}, Landroid/widget/Button;->setTextColor(I)V

    .line 219
    new-instance v10, Lcom/noobjsk/capture/CapDetailActivity$11;

    invoke-direct {v10, p0, v1}, Lcom/noobjsk/capture/CapDetailActivity$11;-><init>(Lcom/noobjsk/capture/CapDetailActivity;Z)V

    invoke-virtual {v3, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 230
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 232
    const-string v3, ""

    if-eqz v1, :cond_7

    .line 233
    const-string v10, "re-issues the request and diffs status + headers + length"

    goto :goto_6

    .line 234
    :cond_7
    iget-object v10, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    if-nez v10, :cond_8

    move-object v10, v3

    goto :goto_6

    .line 235
    :cond_8
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v11, v11, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " may change server state - you will be asked to confirm"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    :goto_6
    nop

    .line 236
    if-eqz v1, :cond_9

    sget v1, Lcom/noobjsk/capture/Ui;->DIM:I

    goto :goto_7

    :cond_9
    sget v1, Lcom/noobjsk/capture/Ui;->AMBER:I

    .line 232
    :goto_7
    const/16 v11, 0x9

    invoke-static {p0, v10, v11, v1, v4}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 237
    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v1, v6, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 238
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v4, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 240
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 243
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 244
    sget v1, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 245
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 246
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 247
    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v10

    const/16 v11, 0x20

    invoke-static {p0, v11}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-virtual {v1, v6, v8, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 248
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 250
    iget-object v6, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    if-nez v6, :cond_a

    .line 251
    const-string v2, "entry not found (evicted?)"

    sget v3, Lcom/noobjsk/capture/Ui;->RED:I

    invoke-static {p0, v2, v7, v3, v4}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_d

    .line 253
    :cond_a
    const-string v6, "REQUEST"

    const/4 v7, 0x0

    invoke-direct {p0, v1, v6, v7}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 254
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v8, v8, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v8, v8, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sget v8, Lcom/noobjsk/capture/Ui;->GREEN:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {p0, v1, v6, v8}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 255
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "time:     "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-wide v10, v8, Lcom/noobjsk/capture/CapStore$Entry;->ts:J

    invoke-static {v10, v11}, Lcom/noobjsk/capture/Ui;->time(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sget v8, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {p0, v1, v6, v8}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 256
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "host:     "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v8, v8, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sget v8, Lcom/noobjsk/capture/Ui;->TEXT:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {p0, v1, v6, v8}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 257
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "path:     "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v8, v8, Lcom/noobjsk/capture/CapStore$Entry;->path:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sget v8, Lcom/noobjsk/capture/Ui;->TEXT:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {p0, v1, v6, v8}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 258
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "type:     "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v8, v8, Lcom/noobjsk/capture/CapStore$Entry;->rtype:Ljava/lang/String;

    invoke-static {v8}, Lcom/noobjsk/capture/CapDetailActivity;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sget v8, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {p0, v1, v6, v8}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 259
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "duration: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-wide v10, v8, Lcom/noobjsk/capture/CapStore$Entry;->duration:J

    invoke-virtual {v6, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " ms"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sget v8, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-direct {p0, v1, v6, v8}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 260
    iget-object v6, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-boolean v6, v6, Lcom/noobjsk/capture/CapStore$Entry;->bookmark:Z

    if-eqz v6, :cond_b

    sget v6, Lcom/noobjsk/capture/Ui;->AMBER:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v8, "bookmarked: yes"

    invoke-direct {p0, v1, v8, v6}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 261
    :cond_b
    iget-object v6, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v6, v6, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    const-string v8, "headers:"

    if-eqz v6, :cond_c

    iget-object v6, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v6, v6, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_c

    .line 262
    sget v6, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {p0, v1, v8, v6}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 263
    iget-object v6, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v6, v6, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    sget v10, Lcom/noobjsk/capture/Ui;->TEXT:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-direct {p0, v1, v6, v10}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 266
    :cond_c
    iget-object v6, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget v6, v6, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    const-string v10, "):"

    if-ne v6, v2, :cond_f

    .line 267
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "body (captured, NOT replayed; encoding="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v6, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v6, v6, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyEnc:Ljava/lang/String;

    .line 268
    invoke-static {v6}, Lcom/noobjsk/capture/CapDetailActivity;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget v6, Lcom/noobjsk/capture/Ui;->AMBER:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 267
    invoke-direct {p0, v1, v2, v6}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 269
    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    if-eqz v2, :cond_e

    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_d

    goto :goto_8

    .line 270
    :cond_d
    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    iget-object v6, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v6, v6, Lcom/noobjsk/capture/CapStore$Entry;->contentType:Ljava/lang/String;

    invoke-static {v2, v6}, Lcom/noobjsk/capture/Ui;->pretty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_9

    :cond_e
    :goto_8
    const-string v2, "(empty)"

    :goto_9
    sget v6, Lcom/noobjsk/capture/Ui;->TEXT:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 269
    invoke-direct {p0, v1, v2, v6}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_a

    .line 271
    :cond_f
    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    const/4 v6, 0x2

    if-ne v2, v6, :cond_10

    .line 272
    sget v2, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v6, "body: not available at the WebView API level"

    invoke-direct {p0, v1, v6, v2}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_a

    .line 273
    :cond_10
    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    const-string v6, "POST"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    const-string v6, "PUT"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    .line 274
    const-string v6, "PATCH"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 275
    :cond_11
    sget v2, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v6, "body: not captured (bridge did not see this request)"

    invoke-direct {p0, v1, v6, v2}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 278
    :cond_12
    :goto_a
    const-string v2, "RESPONSE"

    invoke-direct {p0, v1, v2, v7}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 279
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "status:       "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v6, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget v6, v6, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    if-nez v6, :cond_13

    const-string v6, "not captured"

    goto :goto_b

    :cond_13
    iget-object v6, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget v6, v6, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    :goto_b
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v6, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget v6, v6, Lcom/noobjsk/capture/CapStore$Entry;->status:I

    .line 280
    invoke-static {v6}, Lcom/noobjsk/capture/Ui;->statusColor(I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 279
    invoke-direct {p0, v1, v2, v6}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 281
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "content-type: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v6, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v6, v6, Lcom/noobjsk/capture/CapStore$Entry;->contentType:Ljava/lang/String;

    invoke-static {v6}, Lcom/noobjsk/capture/CapDetailActivity;->nz(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget v6, Lcom/noobjsk/capture/Ui;->TEXT:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {p0, v1, v2, v6}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 282
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "body source:  "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v6, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget v6, v6, Lcom/noobjsk/capture/CapStore$Entry;->respSrc:I

    invoke-static {v6}, Lcom/noobjsk/capture/CapDetailActivity;->srcLabel(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget v6, Lcom/noobjsk/capture/Ui;->AMBER:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-direct {p0, v1, v2, v6}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 283
    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->contentEncoding:Ljava/lang/String;

    if-eqz v2, :cond_14

    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->contentEncoding:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_14

    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->contentEncoding:Ljava/lang/String;

    .line 284
    const-string v6, "identity"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_14

    .line 285
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "encoding:     "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v6, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v6, v6, Lcom/noobjsk/capture/CapStore$Entry;->contentEncoding:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " (decoded for display)"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget v6, Lcom/noobjsk/capture/Ui;->AMBER:I

    .line 286
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 285
    invoke-direct {p0, v1, v2, v6}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 288
    :cond_14
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-wide v6, v6, Lcom/noobjsk/capture/CapStore$Entry;->origSize:J

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " bytes"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 289
    iget-object v6, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-boolean v6, v6, Lcom/noobjsk/capture/CapStore$Entry;->truncated:Z

    if-eqz v6, :cond_15

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "  [TRUNCATED: stored "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v6, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-wide v6, v6, Lcom/noobjsk/capture/CapStore$Entry;->size:J

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, " of "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v6, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-wide v6, v6, Lcom/noobjsk/capture/CapStore$Entry;->origSize:J

    invoke-virtual {v2, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 291
    :cond_15
    iget-object v5, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-boolean v5, v5, Lcom/noobjsk/capture/CapStore$Entry;->isBinary:Z

    if-eqz v5, :cond_16

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "  [BINARY]"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 292
    :cond_16
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "size:         "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget v5, Lcom/noobjsk/capture/Ui;->TEXT:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {p0, v1, v2, v5}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 293
    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    if-eqz v2, :cond_17

    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_17

    .line 294
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "note:         "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v5, v5, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget v5, Lcom/noobjsk/capture/Ui;->AMBER:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {p0, v1, v2, v5}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 296
    :cond_17
    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->respHeaders:Ljava/lang/String;

    if-eqz v2, :cond_18

    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->respHeaders:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_18

    .line 297
    sget v2, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {p0, v1, v8, v2}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 298
    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->respHeaders:Ljava/lang/String;

    sget v5, Lcom/noobjsk/capture/Ui;->TEXT:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {p0, v1, v2, v5}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 300
    :cond_18
    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->wsFrames:Ljava/lang/String;

    if-eqz v2, :cond_19

    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->wsFrames:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_19

    .line 301
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "websocket frames (close "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget v5, v5, Lcom/noobjsk/capture/CapStore$Entry;->closeCode:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget v5, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {p0, v1, v2, v5}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 302
    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->wsFrames:Ljava/lang/String;

    sget v5, Lcom/noobjsk/capture/Ui;->TEXT:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {p0, v1, v2, v5}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 304
    :cond_19
    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    if-eqz v2, :cond_1c

    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1c

    .line 305
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "body"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v5, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-boolean v5, v5, Lcom/noobjsk/capture/CapStore$Entry;->isBinary:Z

    if-eqz v5, :cond_1a

    const-string v3, " (base64)"

    :cond_1a
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {p0, v1, v2, v3}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 306
    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-boolean v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->isBinary:Z

    if-eqz v2, :cond_1b

    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    goto :goto_c

    .line 307
    :cond_1b
    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    iget-object v3, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v3, v3, Lcom/noobjsk/capture/CapStore$Entry;->contentEncoding:Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lcom/noobjsk/capture/Ui;->decodeBody(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-object v3, v3, Lcom/noobjsk/capture/CapStore$Entry;->contentType:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/noobjsk/capture/Ui;->pretty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_c
    sget v3, Lcom/noobjsk/capture/Ui;->TEXT:I

    .line 308
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    .line 306
    invoke-direct {p0, v1, v2, v3}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_d

    .line 309
    :cond_1c
    iget-object v2, p0, Lcom/noobjsk/capture/CapDetailActivity;->e:Lcom/noobjsk/capture/CapStore$Entry;

    iget-boolean v2, v2, Lcom/noobjsk/capture/CapStore$Entry;->isBinary:Z

    if-nez v2, :cond_1d

    .line 310
    sget v2, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "(no body captured)"

    invoke-direct {p0, v1, v3, v2}, Lcom/noobjsk/capture/CapDetailActivity;->add(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 314
    :cond_1d
    :goto_d
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 316
    invoke-static {p0, p1}, Lcom/noobjsk/capture/Ui;->addCredit(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    .line 317
    invoke-static {p0, p1}, Lcom/noobjsk/capture/CapInsets;->setContent(Landroid/app/Activity;Landroid/view/View;)V

    .line 318
    return-void
.end method
