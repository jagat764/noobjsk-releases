.class public Lt5/i;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Lcom/google/zxing/l;


# instance fields
.field public a:Lt5/g;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public a(Lcom/google/zxing/k;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lt5/i;->a:Lt5/g;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lt5/g;->a(Lcom/google/zxing/k;)V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public b(Lt5/g;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lt5/i;->a:Lt5/g;

    .line 2
    .line 3
    return-void
.end method
