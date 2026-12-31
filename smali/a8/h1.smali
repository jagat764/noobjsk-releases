.class public final synthetic La8/h1;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic e:La8/o1;

.field public final synthetic j:Ljava/lang/String;

.field public final synthetic k:Ljava/lang/String;

.field public final synthetic l:Z


# direct methods
.method public synthetic constructor <init>(La8/o1;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, La8/h1;->e:La8/o1;

    .line 5
    .line 6
    iput-object p2, p0, La8/h1;->j:Ljava/lang/String;

    .line 7
    .line 8
    iput-object p3, p0, La8/h1;->k:Ljava/lang/String;

    .line 9
    .line 10
    iput-boolean p4, p0, La8/h1;->l:Z

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 4

    .line 1
    iget-object v0, p0, La8/h1;->e:La8/o1;

    .line 2
    .line 3
    iget-object v1, p0, La8/h1;->j:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v2, p0, La8/h1;->k:Ljava/lang/String;

    .line 6
    .line 7
    iget-boolean v3, p0, La8/h1;->l:Z

    .line 8
    .line 9
    invoke-static {v0, v1, v2, v3}, La8/o1;->m(La8/o1;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    return-object v0
.end method
