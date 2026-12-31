.class public final Lf2/a;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Ljava/lang/String;

.field public final synthetic j:J

.field public final synthetic k:Lf2/a2;


# direct methods
.method public constructor <init>(Lf2/a2;Ljava/lang/String;J)V
    .locals 0

    .line 1
    iput-object p1, p0, Lf2/a;->k:Lf2/a2;

    .line 2
    .line 3
    iput-object p2, p0, Lf2/a;->e:Ljava/lang/String;

    .line 4
    .line 5
    iput-wide p3, p0, Lf2/a;->j:J

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget-object v0, p0, Lf2/a;->k:Lf2/a2;

    .line 2
    .line 3
    iget-object v1, p0, Lf2/a;->e:Ljava/lang/String;

    .line 4
    .line 5
    iget-wide v2, p0, Lf2/a;->j:J

    .line 6
    .line 7
    invoke-static {v0, v1, v2, v3}, Lf2/a2;->i(Lf2/a2;Ljava/lang/String;J)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
