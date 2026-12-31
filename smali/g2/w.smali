.class public final Lg2/w;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Lg2/z;


# instance fields
.field public final a:Ljava/util/concurrent/Executor;

.field public final b:Ljava/lang/Object;

.field public c:Lg2/d;


# direct methods
.method public constructor <init>(Ljava/util/concurrent/Executor;Lg2/d;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/lang/Object;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lg2/w;->b:Ljava/lang/Object;

    .line 10
    .line 11
    iput-object p1, p0, Lg2/w;->a:Ljava/util/concurrent/Executor;

    .line 12
    .line 13
    iput-object p2, p0, Lg2/w;->c:Lg2/d;

    .line 14
    .line 15
    return-void
.end method

.method public static bridge synthetic b(Lg2/w;)Lg2/d;
    .locals 0

    .line 1
    iget-object p0, p0, Lg2/w;->c:Lg2/d;

    .line 2
    .line 3
    return-object p0
.end method

.method public static bridge synthetic c(Lg2/w;)Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lg2/w;->b:Ljava/lang/Object;

    .line 2
    .line 3
    return-object p0
.end method


# virtual methods
.method public final a(Lg2/f;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Lg2/f;->k()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    iget-object v0, p0, Lg2/w;->b:Ljava/lang/Object;

    .line 8
    .line 9
    monitor-enter v0

    .line 10
    :try_start_0
    iget-object v1, p0, Lg2/w;->c:Lg2/d;

    .line 11
    .line 12
    if-nez v1, :cond_0

    .line 13
    .line 14
    monitor-exit v0

    .line 15
    return-void

    .line 16
    :catchall_0
    move-exception p1

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    iget-object v0, p0, Lg2/w;->a:Ljava/util/concurrent/Executor;

    .line 20
    .line 21
    new-instance v1, Lg2/v;

    .line 22
    .line 23
    invoke-direct {v1, p0, p1}, Lg2/v;-><init>(Lg2/w;Lg2/f;)V

    .line 24
    .line 25
    .line 26
    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :goto_0
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 31
    throw p1

    .line 32
    :cond_1
    return-void
.end method
