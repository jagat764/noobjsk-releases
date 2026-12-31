.class public Lcom/noobjsk/capture/CapExport$Result;
.super Ljava/lang/Object;
.source "CapExport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/noobjsk/capture/CapExport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Result"
.end annotation


# instance fields
.field public bodiesSkipped:I

.field public bytes:J

.field public count:I

.field public dirNote:Ljava/lang/String;

.field public dirPath:Ljava/lang/String;

.field public error:Ljava/lang/String;

.field public file:Ljava/io/File;

.field public fileCount:I

.field public harNote:Ljava/lang/String;

.field public isPublic:Z

.field public redacted:Z

.field public why:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    const-string v0, ""

    iput-object v0, p0, Lcom/noobjsk/capture/CapExport$Result;->dirPath:Ljava/lang/String;

    .line 74
    const/4 v0, 0x1

    iput v0, p0, Lcom/noobjsk/capture/CapExport$Result;->why:I

    return-void
.end method
