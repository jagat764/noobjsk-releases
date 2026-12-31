.class public Lio/noties/markwon/core/a$a;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Lk6/l$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/noties/markwon/core/a;->G(Lk6/l$b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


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
.method public bridge synthetic a(Lk6/l;Lkc/t;)V
    .locals 0

    .line 1
    check-cast p2, Lkc/z;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lio/noties/markwon/core/a$a;->b(Lk6/l;Lkc/z;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public b(Lk6/l;Lkc/z;)V
    .locals 3

    .line 1
    invoke-interface {p1, p2}, Lk6/l;->r(Lkc/t;)V

    .line 2
    .line 3
    .line 4
    invoke-interface {p1}, Lk6/l;->length()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    invoke-interface {p1}, Lk6/l;->builder()Lk6/t;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    const/16 v2, 0xa0

    .line 13
    .line 14
    invoke-virtual {v1, v2}, Lk6/t;->a(C)Lk6/t;

    .line 15
    .line 16
    .line 17
    invoke-interface {p1, p2, v0}, Lk6/l;->B(Lkc/t;I)V

    .line 18
    .line 19
    .line 20
    invoke-interface {p1, p2}, Lk6/l;->j(Lkc/t;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method
