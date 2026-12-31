.class public final synthetic Lc8/e2;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic e:Lc8/s6;

.field public final synthetic j:Lmark/via/download/e;

.field public final synthetic k:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lc8/s6;Lmark/via/download/e;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lc8/e2;->e:Lc8/s6;

    .line 5
    .line 6
    iput-object p2, p0, Lc8/e2;->j:Lmark/via/download/e;

    .line 7
    .line 8
    iput-object p3, p0, Lc8/e2;->k:Ljava/lang/String;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 3

    .line 1
    iget-object v0, p0, Lc8/e2;->e:Lc8/s6;

    .line 2
    .line 3
    iget-object v1, p0, Lc8/e2;->j:Lmark/via/download/e;

    .line 4
    .line 5
    iget-object v2, p0, Lc8/e2;->k:Ljava/lang/String;

    .line 6
    .line 7
    invoke-static {v0, v1, v2}, Lc8/s6;->j5(Lc8/s6;Lmark/via/download/e;Ljava/lang/String;)Lw/d;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    return-object v0
.end method
