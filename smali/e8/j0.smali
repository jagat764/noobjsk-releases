.class public final synthetic Le8/j0;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Le8/k0;

.field public final synthetic j:Ljava/lang/ref/WeakReference;

.field public final synthetic k:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Le8/k0;Ljava/lang/ref/WeakReference;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Le8/j0;->e:Le8/k0;

    .line 5
    .line 6
    iput-object p2, p0, Le8/j0;->j:Ljava/lang/ref/WeakReference;

    .line 7
    .line 8
    iput-object p3, p0, Le8/j0;->k:Ljava/lang/String;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 1
    iget-object v0, p0, Le8/j0;->e:Le8/k0;

    .line 2
    .line 3
    iget-object v1, p0, Le8/j0;->j:Ljava/lang/ref/WeakReference;

    .line 4
    .line 5
    iget-object v2, p0, Le8/j0;->k:Ljava/lang/String;

    .line 6
    .line 7
    invoke-static {v0, v1, v2}, Le8/k0;->G(Le8/k0;Ljava/lang/ref/WeakReference;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
