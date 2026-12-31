.class public Lhc/d;
.super Lmc/f;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# instance fields
.field public final a:[Lmc/d;

.field public b:I

.field public c:I

.field public d:Z


# direct methods
.method public varargs constructor <init>([Lmc/d;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Lmc/f;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, -0x1

    .line 5
    iput v0, p0, Lhc/d;->b:I

    .line 6
    .line 7
    iput v0, p0, Lhc/d;->c:I

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    iput-boolean v0, p0, Lhc/d;->d:Z

    .line 11
    .line 12
    iput-object p1, p0, Lhc/d;->a:[Lmc/d;

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public a(I)Lmc/f;
    .locals 0

    .line 1
    iput p1, p0, Lhc/d;->c:I

    .line 2
    .line 3
    return-object p0
.end method

.method public b(I)Lmc/f;
    .locals 0

    .line 1
    iput p1, p0, Lhc/d;->b:I

    .line 2
    .line 3
    return-object p0
.end method

.method public e()Lmc/f;
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lhc/d;->d:Z

    .line 3
    .line 4
    return-object p0
.end method

.method public f()[Lmc/d;
    .locals 1

    .line 1
    iget-object v0, p0, Lhc/d;->a:[Lmc/d;

    .line 2
    .line 3
    return-object v0
.end method

.method public g()I
    .locals 1

    .line 1
    iget v0, p0, Lhc/d;->c:I

    .line 2
    .line 3
    return v0
.end method

.method public h()I
    .locals 1

    .line 1
    iget v0, p0, Lhc/d;->b:I

    .line 2
    .line 3
    return v0
.end method

.method public i()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lhc/d;->d:Z

    .line 2
    .line 3
    return v0
.end method
