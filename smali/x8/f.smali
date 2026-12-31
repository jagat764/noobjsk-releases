.class public final synthetic Lx8/f;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Ljava/lang/ref/Reference;

.field public final synthetic j:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/ref/Reference;Ljava/lang/Runnable;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lx8/f;->e:Ljava/lang/ref/Reference;

    .line 5
    .line 6
    iput-object p2, p0, Lx8/f;->j:Ljava/lang/Runnable;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lx8/f;->e:Ljava/lang/ref/Reference;

    .line 2
    .line 3
    iget-object v1, p0, Lx8/f;->j:Ljava/lang/Runnable;

    .line 4
    .line 5
    invoke-static {v0, v1}, Lx8/g;->a(Ljava/lang/ref/Reference;Ljava/lang/Runnable;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
