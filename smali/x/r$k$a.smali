.class public Lx/r$k$a;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lx/r$k;->u(Landroid/view/View;Lx/m;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public a:Lx/k0;

.field public final synthetic b:Landroid/view/View;

.field public final synthetic c:Lx/m;


# direct methods
.method public constructor <init>(Landroid/view/View;Lx/m;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lx/r$k$a;->b:Landroid/view/View;

    .line 2
    .line 3
    iput-object p2, p0, Lx/r$k$a;->c:Lx/m;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    const/4 p1, 0x0

    .line 9
    iput-object p1, p0, Lx/r$k$a;->a:Lx/k0;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 1
    invoke-static {p2, p1}, Lx/k0;->r(Landroid/view/WindowInsets;Landroid/view/View;)Lx/k0;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 6
    .line 7
    const/16 v2, 0x1e

    .line 8
    .line 9
    if-ge v1, v2, :cond_0

    .line 10
    .line 11
    iget-object v3, p0, Lx/r$k$a;->b:Landroid/view/View;

    .line 12
    .line 13
    invoke-static {p2, v3}, Lx/r$k;->a(Landroid/view/WindowInsets;Landroid/view/View;)V

    .line 14
    .line 15
    .line 16
    iget-object p2, p0, Lx/r$k$a;->a:Lx/k0;

    .line 17
    .line 18
    invoke-virtual {v0, p2}, Lx/k0;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result p2

    .line 22
    if-eqz p2, :cond_0

    .line 23
    .line 24
    iget-object p2, p0, Lx/r$k$a;->c:Lx/m;

    .line 25
    .line 26
    invoke-interface {p2, p1, v0}, Lx/m;->a(Landroid/view/View;Lx/k0;)Lx/k0;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    invoke-virtual {p1}, Lx/k0;->p()Landroid/view/WindowInsets;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    return-object p1

    .line 35
    :cond_0
    iput-object v0, p0, Lx/r$k$a;->a:Lx/k0;

    .line 36
    .line 37
    iget-object p2, p0, Lx/r$k$a;->c:Lx/m;

    .line 38
    .line 39
    invoke-interface {p2, p1, v0}, Lx/m;->a(Landroid/view/View;Lx/k0;)Lx/k0;

    .line 40
    .line 41
    .line 42
    move-result-object p2

    .line 43
    if-lt v1, v2, :cond_1

    .line 44
    .line 45
    invoke-virtual {p2}, Lx/k0;->p()Landroid/view/WindowInsets;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    return-object p1

    .line 50
    :cond_1
    invoke-static {p1}, Lx/r;->U(Landroid/view/View;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p2}, Lx/k0;->p()Landroid/view/WindowInsets;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    return-object p1
.end method
