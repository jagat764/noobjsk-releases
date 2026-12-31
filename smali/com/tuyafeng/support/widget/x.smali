.class public Lcom/tuyafeng/support/widget/x;
.super Landroidx/recyclerview/widget/RecyclerView$n;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$n;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p2, p0, Lcom/tuyafeng/support/widget/x;->c:I

    .line 5
    .line 6
    iput p1, p0, Lcom/tuyafeng/support/widget/x;->b:I

    .line 7
    .line 8
    iput p2, p0, Lcom/tuyafeng/support/widget/x;->d:I

    .line 9
    .line 10
    iput p1, p0, Lcom/tuyafeng/support/widget/x;->a:I

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public g(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$z;)V
    .locals 0

    .line 1
    iget p2, p0, Lcom/tuyafeng/support/widget/x;->a:I

    .line 2
    .line 3
    iput p2, p1, Landroid/graphics/Rect;->top:I

    .line 4
    .line 5
    iget p2, p0, Lcom/tuyafeng/support/widget/x;->c:I

    .line 6
    .line 7
    iput p2, p1, Landroid/graphics/Rect;->left:I

    .line 8
    .line 9
    iget p2, p0, Lcom/tuyafeng/support/widget/x;->d:I

    .line 10
    .line 11
    iput p2, p1, Landroid/graphics/Rect;->right:I

    .line 12
    .line 13
    iget p2, p0, Lcom/tuyafeng/support/widget/x;->b:I

    .line 14
    .line 15
    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    .line 16
    .line 17
    return-void
.end method
