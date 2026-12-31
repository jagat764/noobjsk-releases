.class public Lcom/noobjsk/capture/CapStore$Entry;
.super Ljava/lang/Object;
.source "CapStore.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/noobjsk/capture/CapStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Entry"
.end annotation


# instance fields
.field public bookmark:Z

.field public closeCode:I

.field public contentEncoding:Ljava/lang/String;

.field public contentType:Ljava/lang/String;

.field public duration:J

.field public host:Ljava/lang/String;

.field public id:J

.field public isBinary:Z

.field public method:Ljava/lang/String;

.field public mime:Ljava/lang/String;

.field public note:Ljava/lang/String;

.field public origSize:J

.field public path:Ljava/lang/String;

.field public reqBody:Ljava/lang/String;

.field public reqBodyB64:Z

.field public reqBodyEnc:Ljava/lang/String;

.field public reqBodyState:I

.field public reqHeaders:Ljava/lang/String;

.field public respBody:Ljava/lang/String;

.field public respBodyB64:Z

.field public respHeaders:Ljava/lang/String;

.field public respSrc:I

.field public rtype:Ljava/lang/String;

.field public size:J

.field public status:I

.field public truncated:Z

.field public ts:J

.field public url:Ljava/lang/String;

.field public wsFrames:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 365
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 368
    const-string v0, "GET"

    iput-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->method:Ljava/lang/String;

    .line 369
    const-string v0, ""

    iput-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->url:Ljava/lang/String;

    .line 370
    iput-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->host:Ljava/lang/String;

    .line 371
    iput-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->path:Ljava/lang/String;

    .line 372
    iput-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqHeaders:Ljava/lang/String;

    .line 373
    iput-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqBody:Ljava/lang/String;

    .line 375
    const/4 v1, 0x0

    iput v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyState:I

    .line 376
    iput-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->reqBodyEnc:Ljava/lang/String;

    .line 378
    iput-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->respHeaders:Ljava/lang/String;

    .line 379
    iput-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->respBody:Ljava/lang/String;

    .line 381
    iput v1, p0, Lcom/noobjsk/capture/CapStore$Entry;->respSrc:I

    .line 382
    iput-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->contentType:Ljava/lang/String;

    .line 388
    iput-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->mime:Ljava/lang/String;

    .line 389
    iput-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->rtype:Ljava/lang/String;

    .line 391
    iput-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->wsFrames:Ljava/lang/String;

    .line 394
    iput-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->contentEncoding:Ljava/lang/String;

    .line 395
    iput-object v0, p0, Lcom/noobjsk/capture/CapStore$Entry;->note:Ljava/lang/String;

    return-void
.end method
