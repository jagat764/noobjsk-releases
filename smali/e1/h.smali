.class public final Le1/h;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Lf1/b;


# instance fields
.field public final a:Li7/a;

.field public final b:Li7/a;

.field public final c:Li7/a;


# direct methods
.method public constructor <init>(Li7/a;Li7/a;Li7/a;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Le1/h;->a:Li7/a;

    .line 5
    .line 6
    iput-object p2, p0, Le1/h;->b:Li7/a;

    .line 7
    .line 8
    iput-object p3, p0, Le1/h;->c:Li7/a;

    .line 9
    .line 10
    return-void
.end method

.method public static a(Li7/a;Li7/a;Li7/a;)Le1/h;
    .locals 1

    .line 1
    new-instance v0, Le1/h;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1, p2}, Le1/h;-><init>(Li7/a;Li7/a;Li7/a;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method

.method public static c(Landroid/content/Context;Ln1/a;Ln1/a;)Le1/g;
    .locals 1

    .line 1
    new-instance v0, Le1/g;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1, p2}, Le1/g;-><init>(Landroid/content/Context;Ln1/a;Ln1/a;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method


# virtual methods
.method public b()Le1/g;
    .locals 3

    .line 1
    iget-object v0, p0, Le1/h;->a:Li7/a;

    .line 2
    .line 3
    invoke-interface {v0}, Li7/a;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Landroid/content/Context;

    .line 8
    .line 9
    iget-object v1, p0, Le1/h;->b:Li7/a;

    .line 10
    .line 11
    invoke-interface {v1}, Li7/a;->get()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    check-cast v1, Ln1/a;

    .line 16
    .line 17
    iget-object v2, p0, Le1/h;->c:Li7/a;

    .line 18
    .line 19
    invoke-interface {v2}, Li7/a;->get()Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    check-cast v2, Ln1/a;

    .line 24
    .line 25
    invoke-static {v0, v1, v2}, Le1/h;->c(Landroid/content/Context;Ln1/a;Ln1/a;)Le1/g;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-virtual {p0}, Le1/h;->b()Le1/g;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    return-object v0
.end method
