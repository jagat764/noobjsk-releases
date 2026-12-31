.class public final Lcom/google/zxing/c;
.super Lcom/google/zxing/d;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# instance fields
.field public final c:Lcom/google/zxing/d;


# direct methods
.method public constructor <init>(Lcom/google/zxing/d;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Lcom/google/zxing/d;->d()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-virtual {p1}, Lcom/google/zxing/d;->a()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    invoke-direct {p0, v0, v1}, Lcom/google/zxing/d;-><init>(II)V

    .line 10
    .line 11
    .line 12
    iput-object p1, p0, Lcom/google/zxing/c;->c:Lcom/google/zxing/d;

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public b()[B
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/google/zxing/c;->c:Lcom/google/zxing/d;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/google/zxing/d;->b()[B

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {p0}, Lcom/google/zxing/d;->d()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    invoke-virtual {p0}, Lcom/google/zxing/d;->a()I

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    mul-int v1, v1, v2

    .line 16
    .line 17
    new-array v2, v1, [B

    .line 18
    .line 19
    const/4 v3, 0x0

    .line 20
    :goto_0
    if-ge v3, v1, :cond_0

    .line 21
    .line 22
    aget-byte v4, v0, v3

    .line 23
    .line 24
    and-int/lit16 v4, v4, 0xff

    .line 25
    .line 26
    rsub-int v4, v4, 0xff

    .line 27
    .line 28
    int-to-byte v4, v4

    .line 29
    aput-byte v4, v2, v3

    .line 30
    .line 31
    add-int/lit8 v3, v3, 0x1

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_0
    return-object v2
.end method

.method public c(I[B)[B
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/zxing/c;->c:Lcom/google/zxing/d;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2}, Lcom/google/zxing/d;->c(I[B)[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p0}, Lcom/google/zxing/d;->d()I

    .line 8
    .line 9
    .line 10
    move-result p2

    .line 11
    const/4 v0, 0x0

    .line 12
    :goto_0
    if-ge v0, p2, :cond_0

    .line 13
    .line 14
    aget-byte v1, p1, v0

    .line 15
    .line 16
    and-int/lit16 v1, v1, 0xff

    .line 17
    .line 18
    rsub-int v1, v1, 0xff

    .line 19
    .line 20
    int-to-byte v1, v1

    .line 21
    aput-byte v1, p1, v0

    .line 22
    .line 23
    add-int/lit8 v0, v0, 0x1

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    return-object p1
.end method

.method public e()Lcom/google/zxing/d;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/zxing/c;->c:Lcom/google/zxing/d;

    .line 2
    .line 3
    return-object v0
.end method

.method public f()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/zxing/c;->c:Lcom/google/zxing/d;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/google/zxing/d;->f()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method

.method public g()Lcom/google/zxing/d;
    .locals 2

    .line 1
    new-instance v0, Lcom/google/zxing/c;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/google/zxing/c;->c:Lcom/google/zxing/d;

    .line 4
    .line 5
    invoke-virtual {v1}, Lcom/google/zxing/d;->g()Lcom/google/zxing/d;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-direct {v0, v1}, Lcom/google/zxing/c;-><init>(Lcom/google/zxing/d;)V

    .line 10
    .line 11
    .line 12
    return-object v0
.end method
