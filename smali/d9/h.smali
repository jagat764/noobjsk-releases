.class public final synthetic Ld9/h;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Ld9/q;

.field public final synthetic j:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ld9/q;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ld9/h;->e:Ld9/q;

    .line 5
    .line 6
    iput-object p2, p0, Ld9/h;->j:Ljava/lang/String;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    iget-object v0, p0, Ld9/h;->e:Ld9/q;

    .line 2
    .line 3
    iget-object v1, p0, Ld9/h;->j:Ljava/lang/String;

    .line 4
    .line 5
    invoke-static {v0, v1}, Ld9/q;->e3(Ld9/q;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
