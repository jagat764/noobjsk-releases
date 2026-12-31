.class public final Landroidx/activity/result/d$a;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/activity/result/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Le/e$d;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Le/e$b;->a:Le/e$b;

    .line 5
    .line 6
    iput-object v0, p0, Landroidx/activity/result/d$a;->a:Le/e$d;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a()Landroidx/activity/result/d;
    .locals 2

    .line 1
    new-instance v0, Landroidx/activity/result/d;

    .line 2
    .line 3
    invoke-direct {v0}, Landroidx/activity/result/d;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Landroidx/activity/result/d$a;->a:Le/e$d;

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Landroidx/activity/result/d;->b(Le/e$d;)V

    .line 9
    .line 10
    .line 11
    return-object v0
.end method

.method public final b(Le/e$d;)Landroidx/activity/result/d$a;
    .locals 1

    .line 1
    const-string v0, "mediaType"

    .line 2
    .line 3
    invoke-static {p1, v0}, Lkotlin/jvm/internal/h;->f(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iput-object p1, p0, Landroidx/activity/result/d$a;->a:Le/e$d;

    .line 7
    .line 8
    return-object p0
.end method
