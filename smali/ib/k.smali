.class public final synthetic Lib/k;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic a:Lib/m;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Lib/m;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lib/k;->a:Lib/m;

    .line 5
    .line 6
    iput p2, p0, Lib/k;->b:I

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 1
    iget-object v0, p0, Lib/k;->a:Lib/m;

    .line 2
    .line 3
    iget v1, p0, Lib/k;->b:I

    .line 4
    .line 5
    invoke-static {v0, v1, p1}, Lib/m;->l(Lib/m;ILandroid/view/View;)Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    return p1
.end method
