.class public Lcom/noobjsk/capture/CapPerms$Item;
.super Ljava/lang/Object;
.source "CapPerms.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/noobjsk/capture/CapPerms;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Item"
.end annotation


# instance fields
.field public applicable:Z

.field public granted:Z

.field public ifDenied:Ljava/lang/String;

.field public intent:I

.field public name:Ljava/lang/String;

.field public requestCode:I

.field public state:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field public why:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
