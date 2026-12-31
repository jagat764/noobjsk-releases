.class public final synthetic Lhb/u5;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic e:Lhb/w5;

.field public final synthetic j:I


# direct methods
.method public synthetic constructor <init>(Lhb/w5;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lhb/u5;->e:Lhb/w5;

    .line 5
    .line 6
    iput p2, p0, Lhb/u5;->j:I

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 2

    .line 1
    iget-object v0, p0, Lhb/u5;->e:Lhb/w5;

    .line 2
    .line 3
    iget v1, p0, Lhb/u5;->j:I

    .line 4
    .line 5
    invoke-static {v0, v1}, Lhb/w5;->j3(Lhb/w5;I)Lja/c;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    return-object v0
.end method
