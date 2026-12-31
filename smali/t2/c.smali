.class public Lt2/c;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lt2/c$b;
    }
.end annotation


# static fields
.field public static final c:Lt2/c$b;


# instance fields
.field public final a:Lx2/g;

.field public b:Lt2/a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lt2/c$b;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Lt2/c$b;-><init>(Lt2/c$a;)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lt2/c;->c:Lt2/c$b;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(Lx2/g;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lt2/c;->a:Lx2/g;

    .line 3
    sget-object p1, Lt2/c;->c:Lt2/c$b;

    iput-object p1, p0, Lt2/c;->b:Lt2/a;

    return-void
.end method

.method public constructor <init>(Lx2/g;Ljava/lang/String;)V
    .locals 0

    .line 4
    invoke-direct {p0, p1}, Lt2/c;-><init>(Lx2/g;)V

    .line 5
    invoke-virtual {p0, p2}, Lt2/c;->e(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .line 1
    iget-object v0, p0, Lt2/c;->b:Lt2/a;

    .line 2
    .line 3
    invoke-interface {v0}, Lt2/a;->d()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public b()[B
    .locals 1

    .line 1
    iget-object v0, p0, Lt2/c;->b:Lt2/a;

    .line 2
    .line 3
    invoke-interface {v0}, Lt2/a;->c()[B

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
.end method

.method public c()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lt2/c;->b:Lt2/a;

    .line 2
    .line 3
    invoke-interface {v0}, Lt2/a;->b()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    return-object v0
.end method

.method public final d(Ljava/lang/String;)Ljava/io/File;
    .locals 2

    .line 1
    iget-object v0, p0, Lt2/c;->a:Lx2/g;

    .line 2
    .line 3
    const-string v1, "userlog"

    .line 4
    .line 5
    invoke-virtual {v0, p1, v1}, Lx2/g;->o(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    return-object p1
.end method

.method public final e(Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lt2/c;->b:Lt2/a;

    .line 2
    .line 3
    invoke-interface {v0}, Lt2/a;->a()V

    .line 4
    .line 5
    .line 6
    sget-object v0, Lt2/c;->c:Lt2/c$b;

    .line 7
    .line 8
    iput-object v0, p0, Lt2/c;->b:Lt2/a;

    .line 9
    .line 10
    if-nez p1, :cond_0

    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    invoke-virtual {p0, p1}, Lt2/c;->d(Ljava/lang/String;)Ljava/io/File;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    const/high16 v0, 0x10000

    .line 18
    .line 19
    invoke-virtual {p0, p1, v0}, Lt2/c;->f(Ljava/io/File;I)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public f(Ljava/io/File;I)V
    .locals 1

    .line 1
    new-instance v0, Lt2/f;

    .line 2
    .line 3
    invoke-direct {v0, p1, p2}, Lt2/f;-><init>(Ljava/io/File;I)V

    .line 4
    .line 5
    .line 6
    iput-object v0, p0, Lt2/c;->b:Lt2/a;

    .line 7
    .line 8
    return-void
.end method

.method public g(JLjava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lt2/c;->b:Lt2/a;

    .line 2
    .line 3
    invoke-interface {v0, p1, p2, p3}, Lt2/a;->e(JLjava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
