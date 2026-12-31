.class public Lcom/noobjsk/capture/CapListActivity;
.super Landroid/app/Activity;
.source "CapListActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/noobjsk/capture/CapListActivity$Adapter;
    }
.end annotation


# instance fields
.field private adapter:Lcom/noobjsk/capture/CapListActivity$Adapter;

.field private filterLine:Landroid/widget/TextView;

.field private header:Landroid/widget/TextView;

.field private list:Landroid/widget/ListView;

.field private modeBtn:Landroid/widget/Button;

.field private prefs:Lcom/noobjsk/capture/CapPrefs;

.field private final rows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/noobjsk/capture/CapStore$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private search:Landroid/widget/EditText;

.field private sortBtn:Landroid/widget/Button;

.field private store:Lcom/noobjsk/capture/CapStore;

.field private summary:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/noobjsk/capture/CapListActivity;->rows:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/noobjsk/capture/CapListActivity;)Lcom/noobjsk/capture/CapPrefs;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/noobjsk/capture/CapListActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    return-object p0
.end method

.method static synthetic access$100(Lcom/noobjsk/capture/CapListActivity;)Landroid/widget/Button;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/noobjsk/capture/CapListActivity;->sortBtn:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$200(Lcom/noobjsk/capture/CapListActivity;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/noobjsk/capture/CapListActivity;->reload()V

    return-void
.end method

.method static synthetic access$300(Lcom/noobjsk/capture/CapListActivity;)Landroid/widget/Button;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/noobjsk/capture/CapListActivity;->modeBtn:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$400(Lcom/noobjsk/capture/CapListActivity;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/noobjsk/capture/CapListActivity;->confirmClear()V

    return-void
.end method

.method static synthetic access$600(Lcom/noobjsk/capture/CapListActivity;)Ljava/util/List;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/noobjsk/capture/CapListActivity;->rows:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$700(Lcom/noobjsk/capture/CapListActivity;)Lcom/noobjsk/capture/CapStore;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/noobjsk/capture/CapListActivity;->store:Lcom/noobjsk/capture/CapStore;

    return-object p0
.end method

.method private confirmClear()V
    .locals 4

    .line 251
    :try_start_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity;->store:Lcom/noobjsk/capture/CapStore;

    invoke-virtual {v0}, Lcom/noobjsk/capture/CapStore;->countAll()I

    move-result v0

    .line 252
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Clear all captures?"

    .line 253
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "This permanently deletes "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " stored entries from this device. Exports you have already made are not affected."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 254
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "cancel"

    .line 256
    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "delete "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/noobjsk/capture/CapListActivity$11;

    invoke-direct {v2, p0}, Lcom/noobjsk/capture/CapListActivity$11;-><init>(Lcom/noobjsk/capture/CapListActivity;)V

    .line 257
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 265
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 268
    goto :goto_0

    .line 266
    :catchall_0
    move-exception v0

    .line 267
    const-string v0, "could not open dialog"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 269
    :goto_0
    return-void
.end method

.method private reload()V
    .locals 11

    .line 273
    const-string v0, "  "

    :try_start_0
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->search:Landroid/widget/EditText;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v2, ""

    if-nez v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    :try_start_1
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 274
    :goto_0
    iget-object v3, p0, Lcom/noobjsk/capture/CapListActivity;->rows:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 275
    iget-object v10, p0, Lcom/noobjsk/capture/CapListActivity;->rows:Ljava/util/List;

    iget-object v3, p0, Lcom/noobjsk/capture/CapListActivity;->store:Lcom/noobjsk/capture/CapStore;

    iget-object v4, p0, Lcom/noobjsk/capture/CapListActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v4}, Lcom/noobjsk/capture/CapPrefs;->hosts()Ljava/util/Set;

    move-result-object v4

    iget-object v5, p0, Lcom/noobjsk/capture/CapListActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v5}, Lcom/noobjsk/capture/CapPrefs;->mode()I

    move-result v5

    iget-object v6, p0, Lcom/noobjsk/capture/CapListActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v6}, Lcom/noobjsk/capture/CapPrefs;->sort()I

    move-result v7

    const/16 v8, 0x1f4

    const/4 v9, 0x0

    move-object v6, v1

    invoke-virtual/range {v3 .. v9}, Lcom/noobjsk/capture/CapStore;->query(Ljava/util/Set;ILjava/lang/String;III)Ljava/util/List;

    move-result-object v3

    invoke-interface {v10, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 276
    iget-object v3, p0, Lcom/noobjsk/capture/CapListActivity;->adapter:Lcom/noobjsk/capture/CapListActivity$Adapter;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/noobjsk/capture/CapListActivity$Adapter;->notifyDataSetChanged()V

    .line 278
    :cond_1
    iget-object v3, p0, Lcom/noobjsk/capture/CapListActivity;->store:Lcom/noobjsk/capture/CapStore;

    invoke-virtual {v3}, Lcom/noobjsk/capture/CapStore;->countAll()I

    move-result v3

    .line 279
    iget-object v4, p0, Lcom/noobjsk/capture/CapListActivity;->rows:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    .line 280
    iget-object v5, p0, Lcom/noobjsk/capture/CapListActivity;->store:Lcom/noobjsk/capture/CapStore;

    iget-object v6, p0, Lcom/noobjsk/capture/CapListActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v6}, Lcom/noobjsk/capture/CapPrefs;->hosts()Ljava/util/Set;

    move-result-object v6

    iget-object v7, p0, Lcom/noobjsk/capture/CapListActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v7}, Lcom/noobjsk/capture/CapPrefs;->mode()I

    move-result v7

    invoke-virtual {v5, v6, v7, v1}, Lcom/noobjsk/capture/CapStore;->countFiltered(Ljava/util/Set;ILjava/lang/String;)I

    move-result v1

    .line 281
    iget-object v5, p0, Lcom/noobjsk/capture/CapListActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v5}, Lcom/noobjsk/capture/CapPrefs;->enabled()Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v5, "ON "

    goto :goto_1

    :cond_2
    const-string v5, "OFF"

    .line 287
    :goto_1
    sub-int v6, v3, v1

    .line 288
    invoke-static {}, Lcom/noobjsk/capture/CapDrops;->resetFiltered()V

    .line 289
    if-lez v6, :cond_3

    invoke-static {v6}, Lcom/noobjsk/capture/CapDrops;->addFiltered(I)V

    .line 291
    :cond_3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 292
    const-string v8, "cap:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "  stored:"

    .line 293
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "  match:"

    .line 294
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "  showing:"

    .line 295
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "  db:"

    .line 296
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/noobjsk/capture/CapListActivity;->store:Lcom/noobjsk/capture/CapStore;

    invoke-virtual {v3}, Lcom/noobjsk/capture/CapStore;->dbSize()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/noobjsk/capture/Ui;->bytes(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 297
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->header:Landroid/widget/TextView;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 300
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 301
    iget-object v3, p0, Lcom/noobjsk/capture/CapListActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v3}, Lcom/noobjsk/capture/CapPrefs;->hosts()Ljava/util/Set;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 302
    nop

    .line 304
    const/4 v4, 0x0

    :try_start_2
    iget-object v5, p0, Lcom/noobjsk/capture/CapListActivity;->store:Lcom/noobjsk/capture/CapStore;

    invoke-virtual {v5}, Lcom/noobjsk/capture/CapStore;->distinctHosts()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->size()I

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 306
    goto :goto_2

    .line 305
    :catchall_0
    move-exception v5

    const/4 v5, 0x0

    .line 307
    :goto_2
    const/4 v7, 0x1

    if-eqz v3, :cond_5

    :try_start_3
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_5

    .line 308
    const-string v8, "filter: "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, p0, Lcom/noobjsk/capture/CapListActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v9}, Lcom/noobjsk/capture/CapPrefs;->mode()I

    move-result v9

    invoke-static {v9}, Lcom/noobjsk/capture/CapPrefs;->modeLabel(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " "

    .line 309
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " of "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 310
    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " host"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 311
    if-ne v5, v7, :cond_4

    goto :goto_3

    :cond_4
    const-string v2, "s"

    :goto_3
    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "  hiding:"

    .line 312
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 314
    :cond_5
    const-string v2, "filter: none (all "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " hosts)"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 316
    :goto_4
    iget-object v2, p0, Lcom/noobjsk/capture/CapListActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v2}, Lcom/noobjsk/capture/CapPrefs;->enabled()Z

    move-result v2

    if-nez v2, :cond_6

    .line 317
    const-string v2, "   PAUSED - nothing is being recorded"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 319
    :cond_6
    invoke-static {}, Lcom/noobjsk/capture/CapDrops;->summary()Ljava/lang/String;

    move-result-object v2

    .line 320
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_8

    .line 321
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_7

    const/16 v5, 0xa

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 322
    :cond_7
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 324
    :cond_8
    iget-object v2, p0, Lcom/noobjsk/capture/CapListActivity;->filterLine:Landroid/widget/TextView;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 325
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->filterLine:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/noobjsk/capture/CapListActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v2}, Lcom/noobjsk/capture/CapPrefs;->enabled()Z

    move-result v2

    if-nez v2, :cond_9

    sget v2, Lcom/noobjsk/capture/Ui;->AMBER:I

    goto :goto_5

    .line 326
    :cond_9
    if-eqz v3, :cond_a

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_a

    sget v2, Lcom/noobjsk/capture/Ui;->GREEN_DIM:I

    goto :goto_5

    :cond_a
    sget v2, Lcom/noobjsk/capture/Ui;->DIM:I

    .line 325
    :goto_5
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 329
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->store:Lcom/noobjsk/capture/CapStore;

    invoke-virtual {v1}, Lcom/noobjsk/capture/CapStore;->totals()[J

    move-result-object v1

    .line 330
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 331
    const-string v3, "traffic: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-wide v5, v1, v4

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " req  "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-wide v5, v1, v7

    .line 332
    invoke-static {v5, v6}, Lcom/noobjsk/capture/Ui;->bytes(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v5, 0x2

    aget-wide v5, v1, v5

    .line 333
    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " err"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 334
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->store:Lcom/noobjsk/capture/CapStore;

    invoke-virtual {v1}, Lcom/noobjsk/capture/CapStore;->hostStats()Ljava/util/List;

    move-result-object v1

    .line 335
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_c

    .line 336
    const-string v3, "   top: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 337
    const/4 v3, 0x0

    :goto_6
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_c

    const/4 v5, 0x3

    if-ge v3, v5, :cond_c

    .line 338
    if-lez v3, :cond_b

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 339
    :cond_b
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    aget-object v5, v5, v4

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    aget-object v6, v6, v7

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 337
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 342
    :cond_c
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity;->summary:Landroid/widget/TextView;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 344
    goto :goto_7

    .line 343
    :catchall_1
    move-exception v0

    .line 345
    :goto_7
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 13

    .line 50
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 51
    invoke-static {p0}, Lcom/noobjsk/capture/CapStore;->get(Landroid/content/Context;)Lcom/noobjsk/capture/CapStore;

    move-result-object p1

    iput-object p1, p0, Lcom/noobjsk/capture/CapListActivity;->store:Lcom/noobjsk/capture/CapStore;

    .line 52
    new-instance p1, Lcom/noobjsk/capture/CapPrefs;

    invoke-direct {p1, p0}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/noobjsk/capture/CapListActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    .line 54
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 55
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 56
    sget v1, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 59
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 60
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 61
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 62
    sget v4, Lcom/noobjsk/capture/Ui;->PANEL:I

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 63
    const/16 v4, 0xc

    invoke-static {p0, v4}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v6, 0xa

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v8, 0x8

    invoke-static {p0, v8}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {p0, v6}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v1, v5, v7, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 65
    const/16 v5, 0xd

    sget v7, Lcom/noobjsk/capture/Ui;->GREEN:I

    const-string v9, "root@noobjsk:~$ capture"

    invoke-static {p0, v9, v5, v7, v0}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 66
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v7, v2, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 69
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "["

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v9, p0, Lcom/noobjsk/capture/CapListActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v9}, Lcom/noobjsk/capture/CapPrefs;->sort()I

    move-result v9

    invoke-static {v9}, Lcom/noobjsk/capture/CapPrefs;->sortLabel(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, "]"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v5

    iput-object v5, p0, Lcom/noobjsk/capture/CapListActivity;->sortBtn:Landroid/widget/Button;

    .line 70
    new-instance v11, Lcom/noobjsk/capture/CapListActivity$1;

    invoke-direct {v11, p0}, Lcom/noobjsk/capture/CapListActivity$1;-><init>(Lcom/noobjsk/capture/CapListActivity;)V

    invoke-virtual {v5, v11}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    iget-object v5, p0, Lcom/noobjsk/capture/CapListActivity;->sortBtn:Landroid/widget/Button;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 80
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 83
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 84
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 85
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 86
    sget v3, Lcom/noobjsk/capture/Ui;->PANEL:I

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 87
    invoke-static {p0, v8}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v8}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v11, 0x6

    invoke-static {p0, v11}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-virtual {v1, v3, v2, v5, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 89
    const-string v3, "[filter]"

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 90
    new-instance v5, Lcom/noobjsk/capture/CapListActivity$2;

    invoke-direct {v5, p0}, Lcom/noobjsk/capture/CapListActivity$2;-><init>(Lcom/noobjsk/capture/CapListActivity;)V

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 96
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 98
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, p0, Lcom/noobjsk/capture/CapListActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v5}, Lcom/noobjsk/capture/CapPrefs;->mode()I

    move-result v5

    invoke-static {v5}, Lcom/noobjsk/capture/CapPrefs;->modeLabel(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    iput-object v3, p0, Lcom/noobjsk/capture/CapListActivity;->modeBtn:Landroid/widget/Button;

    .line 99
    new-instance v5, Lcom/noobjsk/capture/CapListActivity$3;

    invoke-direct {v5, p0}, Lcom/noobjsk/capture/CapListActivity$3;-><init>(Lcom/noobjsk/capture/CapListActivity;)V

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 109
    iget-object v3, p0, Lcom/noobjsk/capture/CapListActivity;->modeBtn:Landroid/widget/Button;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 111
    const-string v3, "[stats]"

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 112
    new-instance v5, Lcom/noobjsk/capture/CapListActivity$4;

    invoke-direct {v5, p0}, Lcom/noobjsk/capture/CapListActivity$4;-><init>(Lcom/noobjsk/capture/CapListActivity;)V

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 118
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 120
    const-string v3, "[export]"

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 121
    new-instance v5, Lcom/noobjsk/capture/CapListActivity$5;

    invoke-direct {v5, p0}, Lcom/noobjsk/capture/CapListActivity$5;-><init>(Lcom/noobjsk/capture/CapListActivity;)V

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 127
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 129
    const-string v3, "[test]"

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 130
    sget v5, Lcom/noobjsk/capture/Ui;->AMBER:I

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setTextColor(I)V

    .line 131
    new-instance v5, Lcom/noobjsk/capture/CapListActivity$6;

    invoke-direct {v5, p0}, Lcom/noobjsk/capture/CapListActivity$6;-><init>(Lcom/noobjsk/capture/CapListActivity;)V

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 137
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 139
    const-string v3, "[set]"

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 140
    new-instance v5, Lcom/noobjsk/capture/CapListActivity$7;

    invoke-direct {v5, p0}, Lcom/noobjsk/capture/CapListActivity$7;-><init>(Lcom/noobjsk/capture/CapListActivity;)V

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 146
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 148
    const-string v3, "[clear]"

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v3

    .line 149
    sget v5, Lcom/noobjsk/capture/Ui;->RED:I

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setTextColor(I)V

    .line 150
    new-instance v5, Lcom/noobjsk/capture/CapListActivity$8;

    invoke-direct {v5, p0}, Lcom/noobjsk/capture/CapListActivity$8;-><init>(Lcom/noobjsk/capture/CapListActivity;)V

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 156
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 157
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 160
    sget v1, Lcom/noobjsk/capture/Ui;->DIM:I

    const-string v3, ""

    invoke-static {p0, v3, v6, v1, v2}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->header:Landroid/widget/TextView;

    .line 161
    invoke-static {p0, v4}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v11}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v4}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v1, v5, v6, v7, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 162
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->header:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 165
    sget v1, Lcom/noobjsk/capture/Ui;->DIM:I

    const/16 v5, 0x9

    invoke-static {p0, v3, v5, v1, v2}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->filterLine:Landroid/widget/TextView;

    .line 166
    invoke-static {p0, v4}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    const/4 v7, 0x2

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {p0, v4}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-virtual {v1, v6, v9, v12, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 167
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->filterLine:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 168
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->filterLine:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 171
    sget v1, Lcom/noobjsk/capture/Ui;->GREEN_DIM:I

    invoke-static {p0, v3, v5, v1, v2}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->summary:Landroid/widget/TextView;

    .line 172
    invoke-static {p0, v4}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v7}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v4}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v11}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v1, v3, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 173
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->summary:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 176
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->search:Landroid/widget/EditText;

    .line 177
    const-string v3, "search url / path / host / body"

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 178
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->search:Landroid/widget/EditText;

    sget v3, Lcom/noobjsk/capture/Ui;->DIM:I

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 179
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->search:Landroid/widget/EditText;

    sget v3, Lcom/noobjsk/capture/Ui;->GREEN:I

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setTextColor(I)V

    .line 180
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->search:Landroid/widget/EditText;

    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 181
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->search:Landroid/widget/EditText;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setTextSize(F)V

    .line 182
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->search:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 183
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity;->search:Landroid/widget/EditText;

    sget v1, Lcom/noobjsk/capture/Ui;->PANEL:I

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setBackgroundColor(I)V

    .line 184
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity;->search:Landroid/widget/EditText;

    invoke-static {p0, v4}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, v8}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v4}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v8}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v0, v1, v3, v4, v5}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 185
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity;->search:Landroid/widget/EditText;

    new-instance v1, Lcom/noobjsk/capture/CapListActivity$9;

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapListActivity$9;-><init>(Lcom/noobjsk/capture/CapListActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 199
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity;->search:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 202
    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/noobjsk/capture/CapListActivity;->list:Landroid/widget/ListView;

    .line 203
    sget v1, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setBackgroundColor(I)V

    .line 204
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity;->list:Landroid/widget/ListView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 205
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 206
    new-instance v0, Lcom/noobjsk/capture/CapListActivity$Adapter;

    invoke-direct {v0, p0, v1}, Lcom/noobjsk/capture/CapListActivity$Adapter;-><init>(Lcom/noobjsk/capture/CapListActivity;Lcom/noobjsk/capture/CapListActivity$1;)V

    iput-object v0, p0, Lcom/noobjsk/capture/CapListActivity;->adapter:Lcom/noobjsk/capture/CapListActivity$Adapter;

    .line 207
    iget-object v1, p0, Lcom/noobjsk/capture/CapListActivity;->list:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 208
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity;->list:Landroid/widget/ListView;

    new-instance v1, Lcom/noobjsk/capture/CapListActivity$10;

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapListActivity$10;-><init>(Lcom/noobjsk/capture/CapListActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 217
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity;->list:Landroid/widget/ListView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 220
    invoke-static {p0, p1}, Lcom/noobjsk/capture/Ui;->addCredit(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    .line 221
    invoke-static {p0, p1}, Lcom/noobjsk/capture/CapInsets;->setContent(Landroid/app/Activity;Landroid/view/View;)V

    .line 222
    invoke-direct {p0}, Lcom/noobjsk/capture/CapListActivity;->reload()V

    .line 223
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 227
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 232
    :try_start_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v0}, Lcom/noobjsk/capture/CapPrefs;->retryExport()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 233
    invoke-static {p0}, Lcom/noobjsk/capture/CapStorage;->hasAllFiles(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 234
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v0, v1}, Lcom/noobjsk/capture/CapPrefs;->setRetryExport(Z)V

    .line 235
    invoke-static {}, Lcom/noobjsk/capture/CapStorage;->publicDir()Ljava/io/File;

    move-result-object v0

    .line 236
    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/noobjsk/capture/Ui;->exportAsync(Landroid/app/Activity;Ljava/io/File;I)V

    .line 237
    return-void

    .line 241
    :cond_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapListActivity;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v0, v1}, Lcom/noobjsk/capture/CapPrefs;->setRetryExport(Z)V

    .line 242
    const-string v0, "all-files access still not granted - export used the fallback folder"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 245
    :cond_1
    goto :goto_0

    .line 244
    :catchall_0
    move-exception v0

    .line 246
    :goto_0
    invoke-direct {p0}, Lcom/noobjsk/capture/CapListActivity;->reload()V

    .line 247
    return-void
.end method
