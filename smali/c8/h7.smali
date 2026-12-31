.class public final synthetic Lc8/h7;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Lc8/s6$q;

.field public final synthetic j:I

.field public final synthetic k:Ljava/lang/String;

.field public final synthetic l:Z


# direct methods
.method public synthetic constructor <init>(Lc8/s6$q;ILjava/lang/String;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lc8/h7;->e:Lc8/s6$q;

    .line 5
    .line 6
    iput p2, p0, Lc8/h7;->j:I

    .line 7
    .line 8
    iput-object p3, p0, Lc8/h7;->k:Ljava/lang/String;

    .line 9
    .line 10
    iput-boolean p4, p0, Lc8/h7;->l:Z

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget-object v0, p0, Lc8/h7;->e:Lc8/s6$q;

    .line 2
    .line 3
    iget v1, p0, Lc8/h7;->j:I

    .line 4
    .line 5
    iget-object v2, p0, Lc8/h7;->k:Ljava/lang/String;

    .line 6
    .line 7
    iget-boolean v3, p0, Lc8/h7;->l:Z

    .line 8
    .line 9
    invoke-static {v0, v1, v2, v3}, Lc8/s6$q;->d(Lc8/s6$q;ILjava/lang/String;Z)V

    .line 10
    .line 11
    .line 12
    return-void
.end method
