.class public final synthetic Lc8/ba;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic e:Lc8/ua;

.field public final synthetic j:Ljava/lang/String;

.field public final synthetic k:Z


# direct methods
.method public synthetic constructor <init>(Lc8/ua;Ljava/lang/String;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lc8/ba;->e:Lc8/ua;

    .line 5
    .line 6
    iput-object p2, p0, Lc8/ba;->j:Ljava/lang/String;

    .line 7
    .line 8
    iput-boolean p3, p0, Lc8/ba;->k:Z

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 3

    .line 1
    iget-object v0, p0, Lc8/ba;->e:Lc8/ua;

    .line 2
    .line 3
    iget-object v1, p0, Lc8/ba;->j:Ljava/lang/String;

    .line 4
    .line 5
    iget-boolean v2, p0, Lc8/ba;->k:Z

    .line 6
    .line 7
    invoke-static {v0, v1, v2}, Lc8/ua;->X(Lc8/ua;Ljava/lang/String;Z)Ljava/lang/Boolean;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    return-object v0
.end method
