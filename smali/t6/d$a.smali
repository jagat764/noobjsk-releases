.class public abstract Lt6/d$a;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lt6/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final a:Lt6/d;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lt6/d;

    .line 2
    .line 3
    invoke-direct {v0}, Lt6/d;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lt6/d$a;->a:Lt6/d;

    .line 7
    .line 8
    return-void
.end method

.method public static synthetic a()Lt6/d;
    .locals 1

    .line 1
    sget-object v0, Lt6/d$a;->a:Lt6/d;

    .line 2
    .line 3
    return-object v0
.end method
