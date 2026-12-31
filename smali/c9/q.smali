.class public Lc9/q;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# instance fields
.field public final a:Lp9/q;

.field public b:Z


# direct methods
.method public constructor <init>(Lp9/q;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lc9/q;->a:Lp9/q;

    .line 5
    .line 6
    iput-boolean p2, p0, Lc9/q;->b:Z

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public a()Lp9/q;
    .locals 1

    .line 1
    iget-object v0, p0, Lc9/q;->a:Lp9/q;

    .line 2
    .line 3
    return-object v0
.end method

.method public b()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lc9/q;->b:Z

    .line 2
    .line 3
    return v0
.end method
