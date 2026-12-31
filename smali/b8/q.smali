.class public final synthetic Lb8/q;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic e:Lb8/y;

.field public final synthetic j:Lo9/a;


# direct methods
.method public synthetic constructor <init>(Lb8/y;Lo9/a;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lb8/q;->e:Lb8/y;

    .line 5
    .line 6
    iput-object p2, p0, Lb8/q;->j:Lo9/a;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 2

    .line 1
    iget-object v0, p0, Lb8/q;->e:Lb8/y;

    .line 2
    .line 3
    iget-object v1, p0, Lb8/q;->j:Lo9/a;

    .line 4
    .line 5
    invoke-static {v0, v1}, Lb8/y;->q(Lb8/y;Lo9/a;)Lx5/a;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    return-object v0
.end method
