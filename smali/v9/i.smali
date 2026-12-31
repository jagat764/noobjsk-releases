.class public final synthetic Lv9/i;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Lv9/j;

.field public final synthetic j:J


# direct methods
.method public synthetic constructor <init>(Lv9/j;J)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lv9/i;->e:Lv9/j;

    .line 5
    .line 6
    iput-wide p2, p0, Lv9/i;->j:J

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lv9/i;->e:Lv9/j;

    .line 2
    .line 3
    iget-wide v1, p0, Lv9/i;->j:J

    .line 4
    .line 5
    invoke-static {v0, v1, v2}, Lv9/j;->a(Lv9/j;J)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
