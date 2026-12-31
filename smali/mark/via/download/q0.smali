.class public final synthetic Lmark/via/download/q0;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Lmark/via/download/d;

.field public final synthetic j:Lg5/c;


# direct methods
.method public synthetic constructor <init>(Lmark/via/download/d;Lg5/c;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lmark/via/download/q0;->e:Lmark/via/download/d;

    .line 5
    .line 6
    iput-object p2, p0, Lmark/via/download/q0;->j:Lg5/c;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lmark/via/download/q0;->e:Lmark/via/download/d;

    .line 2
    .line 3
    iget-object v1, p0, Lmark/via/download/q0;->j:Lg5/c;

    .line 4
    .line 5
    invoke-static {v0, v1}, Lmark/via/download/b1;->K3(Lmark/via/download/d;Lg5/c;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
