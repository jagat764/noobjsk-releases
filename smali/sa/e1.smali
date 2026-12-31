.class public Lsa/e1;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# instance fields
.field public final a:Lr5/c;

.field public final b:Z


# direct methods
.method public constructor <init>(Lr5/c;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lsa/e1;->a:Lr5/c;

    .line 5
    .line 6
    iput-boolean p2, p0, Lsa/e1;->b:Z

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public a()Lr5/c;
    .locals 1

    .line 1
    iget-object v0, p0, Lsa/e1;->a:Lr5/c;

    .line 2
    .line 3
    return-object v0
.end method

.method public b()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lsa/e1;->b:Z

    .line 2
    .line 3
    return v0
.end method
