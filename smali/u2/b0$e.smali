.class public abstract Lu2/b0$e;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lu2/b0;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lu2/b0$e$d;,
        Lu2/b0$e$c;,
        Lu2/b0$e$e;,
        Lu2/b0$e$a;,
        Lu2/b0$e$f;,
        Lu2/b0$e$b;
    }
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

.method public static a()Lu2/b0$e$b;
    .locals 2

    .line 1
    new-instance v0, Lu2/h$b;

    .line 2
    .line 3
    invoke-direct {v0}, Lu2/h$b;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {v0, v1}, Lu2/h$b;->c(Z)Lu2/b0$e$b;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    return-object v0
.end method


# virtual methods
.method public abstract b()Lu2/b0$e$a;
.end method

.method public abstract c()Lu2/b0$e$c;
.end method

.method public abstract d()Ljava/lang/Long;
.end method

.method public abstract e()Lu2/c0;
.end method

.method public abstract f()Ljava/lang/String;
.end method

.method public abstract g()I
.end method

.method public abstract h()Ljava/lang/String;
.end method

.method public i()[B
    .locals 2

    .line 1
    invoke-virtual {p0}, Lu2/b0$e;->h()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {}, Lu2/b0;->a()Ljava/nio/charset/Charset;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    return-object v0
.end method

.method public abstract j()Lu2/b0$e$e;
.end method

.method public abstract k()J
.end method

.method public abstract l()Lu2/b0$e$f;
.end method

.method public abstract m()Z
.end method

.method public abstract n()Lu2/b0$e$b;
.end method

.method public o(Lu2/c0;)Lu2/b0$e;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lu2/b0$e;->n()Lu2/b0$e$b;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1}, Lu2/b0$e$b;->f(Lu2/c0;)Lu2/b0$e$b;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-virtual {p1}, Lu2/b0$e$b;->a()Lu2/b0$e;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    return-object p1
.end method

.method public p(JZLjava/lang/String;)Lu2/b0$e;
    .locals 1

    .line 1
    invoke-virtual {p0}, Lu2/b0$e;->n()Lu2/b0$e$b;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-virtual {v0, p1}, Lu2/b0$e$b;->e(Ljava/lang/Long;)Lu2/b0$e$b;

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, p3}, Lu2/b0$e$b;->c(Z)Lu2/b0$e$b;

    .line 13
    .line 14
    .line 15
    if-eqz p4, :cond_0

    .line 16
    .line 17
    invoke-static {}, Lu2/b0$e$f;->a()Lu2/b0$e$f$a;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    invoke-virtual {p1, p4}, Lu2/b0$e$f$a;->b(Ljava/lang/String;)Lu2/b0$e$f$a;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    invoke-virtual {p1}, Lu2/b0$e$f$a;->a()Lu2/b0$e$f;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    invoke-virtual {v0, p1}, Lu2/b0$e$b;->m(Lu2/b0$e$f;)Lu2/b0$e$b;

    .line 30
    .line 31
    .line 32
    :cond_0
    invoke-virtual {v0}, Lu2/b0$e$b;->a()Lu2/b0$e;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    return-object p1
.end method
