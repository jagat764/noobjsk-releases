.class public final synthetic Lc8/w8;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic e:Lc8/ua;

.field public final synthetic j:Landroid/os/Bundle;

.field public final synthetic k:Lna/f;

.field public final synthetic l:I


# direct methods
.method public synthetic constructor <init>(Lc8/ua;Landroid/os/Bundle;Lna/f;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lc8/w8;->e:Lc8/ua;

    .line 5
    .line 6
    iput-object p2, p0, Lc8/w8;->j:Landroid/os/Bundle;

    .line 7
    .line 8
    iput-object p3, p0, Lc8/w8;->k:Lna/f;

    .line 9
    .line 10
    iput p4, p0, Lc8/w8;->l:I

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 4

    .line 1
    iget-object v0, p0, Lc8/w8;->e:Lc8/ua;

    .line 2
    .line 3
    iget-object v1, p0, Lc8/w8;->j:Landroid/os/Bundle;

    .line 4
    .line 5
    iget-object v2, p0, Lc8/w8;->k:Lna/f;

    .line 6
    .line 7
    iget v3, p0, Lc8/w8;->l:I

    .line 8
    .line 9
    invoke-static {v0, v1, v2, v3}, Lc8/ua;->M(Lc8/ua;Landroid/os/Bundle;Lna/f;I)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    return-object v0
.end method
