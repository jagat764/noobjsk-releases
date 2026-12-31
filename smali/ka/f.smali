.class public final synthetic Lka/f;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic e:Lka/g;

.field public final synthetic j:Ljava/lang/String;

.field public final synthetic k:I


# direct methods
.method public synthetic constructor <init>(Lka/g;Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lka/f;->e:Lka/g;

    .line 5
    .line 6
    iput-object p2, p0, Lka/f;->j:Ljava/lang/String;

    .line 7
    .line 8
    iput p3, p0, Lka/f;->k:I

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 3

    .line 1
    iget-object v0, p0, Lka/f;->e:Lka/g;

    .line 2
    .line 3
    iget-object v1, p0, Lka/f;->j:Ljava/lang/String;

    .line 4
    .line 5
    iget v2, p0, Lka/f;->k:I

    .line 6
    .line 7
    invoke-static {v0, v1, v2}, Lka/g;->a(Lka/g;Ljava/lang/String;I)Ljava/util/List;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    return-object v0
.end method
