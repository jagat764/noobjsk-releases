.class public final synthetic Lsa/c;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements La7/e;


# instance fields
.field public final synthetic e:Lsa/o;

.field public final synthetic j:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lsa/o;Ljava/lang/Runnable;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lsa/c;->e:Lsa/o;

    .line 5
    .line 6
    iput-object p2, p0, Lsa/c;->j:Ljava/lang/Runnable;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lsa/c;->e:Lsa/o;

    .line 2
    .line 3
    iget-object v1, p0, Lsa/c;->j:Ljava/lang/Runnable;

    .line 4
    .line 5
    check-cast p1, Ljava/lang/Integer;

    .line 6
    .line 7
    invoke-static {v0, v1, p1}, Lsa/o;->Z2(Lsa/o;Ljava/lang/Runnable;Ljava/lang/Integer;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
