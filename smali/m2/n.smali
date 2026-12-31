.class public final synthetic Lm2/n;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Lm2/v;

.field public final synthetic j:Li3/b;


# direct methods
.method public synthetic constructor <init>(Lm2/v;Li3/b;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lm2/n;->e:Lm2/v;

    .line 5
    .line 6
    iput-object p2, p0, Lm2/n;->j:Li3/b;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lm2/n;->e:Lm2/v;

    .line 2
    .line 3
    iget-object v1, p0, Lm2/n;->j:Li3/b;

    .line 4
    .line 5
    invoke-static {v0, v1}, Lm2/o;->l(Lm2/v;Li3/b;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
