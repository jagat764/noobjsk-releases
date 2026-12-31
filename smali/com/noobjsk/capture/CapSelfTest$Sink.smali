.class public final Lcom/noobjsk/capture/CapSelfTest$Sink;
.super Ljava/lang/Object;
.source "CapSelfTest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/noobjsk/capture/CapSelfTest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Sink"
.end annotation


# instance fields
.field private final ctx:Landroid/content/Context;

.field private volatile err:Ljava/lang/String;

.field private volatile reports:I

.field private volatile result:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 607
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 608
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/noobjsk/capture/CapSelfTest$Sink;->ctx:Landroid/content/Context;

    .line 609
    return-void
.end method


# virtual methods
.method public diag()Ljava/lang/String;
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 719
    :try_start_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTest$Sink;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/noobjsk/capture/CapStore;->get(Landroid/content/Context;)Lcom/noobjsk/capture/CapStore;

    move-result-object v0

    invoke-virtual {v0}, Lcom/noobjsk/capture/CapStore;->diagnostics()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 720
    :catchall_0
    move-exception v0

    .line 721
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "diag unavailable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public err()Ljava/lang/String;
    .locals 1

    .line 618
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTest$Sink;->err:Ljava/lang/String;

    return-object v0
.end method

.method public err(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 644
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-nez p1, :cond_0

    const-string p1, "unknown"

    :cond_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 645
    if-eqz p2, :cond_2

    const-string v0, "0"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " @line "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_2
    :goto_0
    const-string p2, ""

    :goto_1
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/noobjsk/capture/CapSelfTest$Sink;->err:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 647
    goto :goto_2

    .line 646
    :catchall_0
    move-exception p1

    .line 648
    :goto_2
    return-void
.end method

.method public probe(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 689
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 690
    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 691
    nop

    .line 692
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    array-length v4, p1

    if-ge v2, v4, :cond_4

    .line 693
    aget-object v4, p1, v2

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 694
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_0

    goto :goto_2

    .line 695
    :cond_0
    const/16 v5, 0x20

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 696
    if-lez v5, :cond_1

    invoke-virtual {v4, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_1
    const-string v6, "GET"

    .line 697
    :goto_1
    if-lez v5, :cond_2

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 698
    :cond_2
    if-lez v3, :cond_3

    const/16 v5, 0xa

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 702
    :cond_3
    iget-object v5, p0, Lcom/noobjsk/capture/CapSelfTest$Sink;->ctx:Landroid/content/Context;

    invoke-static {v5}, Lcom/noobjsk/capture/CapStore;->get(Landroid/content/Context;)Lcom/noobjsk/capture/CapStore;

    move-result-object v5

    invoke-static {}, Lcom/noobjsk/capture/CapSelfTest;->access$000()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v4, v7}, Lcom/noobjsk/capture/CapStore;->probe(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 703
    add-int/lit8 v3, v3, 0x1

    .line 692
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 705
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 706
    :catchall_0
    move-exception p1

    .line 707
    const-string p1, "00\n00\n00\n00\n00"

    return-object p1
.end method

.method public report(Ljava/lang/String;)V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 630
    :try_start_0
    iput-object p1, p0, Lcom/noobjsk/capture/CapSelfTest$Sink;->result:Ljava/lang/String;

    .line 631
    iget p1, p0, Lcom/noobjsk/capture/CapSelfTest$Sink;->reports:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/noobjsk/capture/CapSelfTest$Sink;->reports:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 633
    goto :goto_0

    .line 632
    :catchall_0
    move-exception p1

    .line 634
    :goto_0
    return-void
.end method

.method public reports()I
    .locals 1

    .line 623
    iget v0, p0, Lcom/noobjsk/capture/CapSelfTest$Sink;->reports:I

    return v0
.end method

.method public result()Ljava/lang/String;
    .locals 1

    .line 613
    iget-object v0, p0, Lcom/noobjsk/capture/CapSelfTest$Sink;->result:Ljava/lang/String;

    return-object v0
.end method

.method public wsok(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 666
    if-nez p1, :cond_0

    return-void

    .line 667
    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/noobjsk/capture/CapSelfTest;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 668
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 669
    :cond_1
    const/16 v0, 0x2e

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_2

    return-void

    .line 670
    :cond_2
    invoke-static {p1}, Lcom/noobjsk/capture/CapSelfTest;->addProbeHost(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 672
    goto :goto_0

    .line 671
    :catchall_0
    move-exception p1

    .line 673
    :goto_0
    return-void
.end method
