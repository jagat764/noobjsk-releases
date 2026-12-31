.class public final synthetic Lj3/d;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Lcom/google/firebase/installations/a;

.field public final synthetic j:Z


# direct methods
.method public synthetic constructor <init>(Lcom/google/firebase/installations/a;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lj3/d;->e:Lcom/google/firebase/installations/a;

    .line 5
    .line 6
    iput-boolean p2, p0, Lj3/d;->j:Z

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lj3/d;->e:Lcom/google/firebase/installations/a;

    .line 2
    .line 3
    iget-boolean v1, p0, Lj3/d;->j:Z

    .line 4
    .line 5
    invoke-static {v0, v1}, Lcom/google/firebase/installations/a;->a(Lcom/google/firebase/installations/a;Z)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
