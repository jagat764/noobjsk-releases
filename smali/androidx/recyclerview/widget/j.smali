.class public Landroidx/recyclerview/widget/j;
.super Landroidx/recyclerview/widget/RecyclerView$n;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Landroidx/recyclerview/widget/RecyclerView$q;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/recyclerview/widget/j$h;,
        Landroidx/recyclerview/widget/j$g;,
        Landroidx/recyclerview/widget/j$i;,
        Landroidx/recyclerview/widget/j$f;,
        Landroidx/recyclerview/widget/j$j;
    }
.end annotation


# instance fields
.field public A:Landroidx/recyclerview/widget/j$g;

.field public final B:Landroidx/recyclerview/widget/RecyclerView$s;

.field public C:Landroid/graphics/Rect;

.field public D:J

.field public final a:Ljava/util/List;

.field public final b:[F

.field public c:Landroidx/recyclerview/widget/RecyclerView$c0;

.field public d:F

.field public e:F

.field public f:F

.field public g:F

.field public h:F

.field public i:F

.field public j:F

.field public k:F

.field public l:I

.field public m:Landroidx/recyclerview/widget/j$f;

.field public n:I

.field public o:I

.field public p:Ljava/util/List;

.field public q:I

.field public r:Landroidx/recyclerview/widget/RecyclerView;

.field public final s:Ljava/lang/Runnable;

.field public t:Landroid/view/VelocityTracker;

.field public u:Ljava/util/List;

.field public v:Ljava/util/List;

.field public w:Landroidx/recyclerview/widget/RecyclerView$j;

.field public x:Landroid/view/View;

.field public y:I

.field public z:Lx/d;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/j$f;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$n;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Landroidx/recyclerview/widget/j;->a:Ljava/util/List;

    .line 10
    .line 11
    const/4 v0, 0x2

    .line 12
    new-array v0, v0, [F

    .line 13
    .line 14
    iput-object v0, p0, Landroidx/recyclerview/widget/j;->b:[F

    .line 15
    .line 16
    const/4 v0, 0x0

    .line 17
    iput-object v0, p0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 18
    .line 19
    const/4 v1, -0x1

    .line 20
    iput v1, p0, Landroidx/recyclerview/widget/j;->l:I

    .line 21
    .line 22
    const/4 v2, 0x0

    .line 23
    iput v2, p0, Landroidx/recyclerview/widget/j;->n:I

    .line 24
    .line 25
    new-instance v2, Ljava/util/ArrayList;

    .line 26
    .line 27
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 28
    .line 29
    .line 30
    iput-object v2, p0, Landroidx/recyclerview/widget/j;->p:Ljava/util/List;

    .line 31
    .line 32
    new-instance v2, Landroidx/recyclerview/widget/j$a;

    .line 33
    .line 34
    invoke-direct {v2, p0}, Landroidx/recyclerview/widget/j$a;-><init>(Landroidx/recyclerview/widget/j;)V

    .line 35
    .line 36
    .line 37
    iput-object v2, p0, Landroidx/recyclerview/widget/j;->s:Ljava/lang/Runnable;

    .line 38
    .line 39
    iput-object v0, p0, Landroidx/recyclerview/widget/j;->w:Landroidx/recyclerview/widget/RecyclerView$j;

    .line 40
    .line 41
    iput-object v0, p0, Landroidx/recyclerview/widget/j;->x:Landroid/view/View;

    .line 42
    .line 43
    iput v1, p0, Landroidx/recyclerview/widget/j;->y:I

    .line 44
    .line 45
    new-instance v0, Landroidx/recyclerview/widget/j$b;

    .line 46
    .line 47
    invoke-direct {v0, p0}, Landroidx/recyclerview/widget/j$b;-><init>(Landroidx/recyclerview/widget/j;)V

    .line 48
    .line 49
    .line 50
    iput-object v0, p0, Landroidx/recyclerview/widget/j;->B:Landroidx/recyclerview/widget/RecyclerView$s;

    .line 51
    .line 52
    iput-object p1, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 53
    .line 54
    return-void
.end method

.method private G()V
    .locals 2

    .line 1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    iput v0, p0, Landroidx/recyclerview/widget/j;->q:I

    .line 16
    .line 17
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 18
    .line 19
    invoke-virtual {v0, p0}, Landroidx/recyclerview/widget/RecyclerView;->k(Landroidx/recyclerview/widget/RecyclerView$n;)V

    .line 20
    .line 21
    .line 22
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 23
    .line 24
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->B:Landroidx/recyclerview/widget/RecyclerView$s;

    .line 25
    .line 26
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->n(Landroidx/recyclerview/widget/RecyclerView$s;)V

    .line 27
    .line 28
    .line 29
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 30
    .line 31
    invoke-virtual {v0, p0}, Landroidx/recyclerview/widget/RecyclerView;->m(Landroidx/recyclerview/widget/RecyclerView$q;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0}, Landroidx/recyclerview/widget/j;->I()V

    .line 35
    .line 36
    .line 37
    return-void
.end method

.method private q()V
    .locals 4

    .line 1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Landroidx/recyclerview/widget/RecyclerView;->d1(Landroidx/recyclerview/widget/RecyclerView$n;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 7
    .line 8
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->B:Landroidx/recyclerview/widget/RecyclerView$s;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->f1(Landroidx/recyclerview/widget/RecyclerView$s;)V

    .line 11
    .line 12
    .line 13
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 14
    .line 15
    invoke-virtual {v0, p0}, Landroidx/recyclerview/widget/RecyclerView;->e1(Landroidx/recyclerview/widget/RecyclerView$q;)V

    .line 16
    .line 17
    .line 18
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->p:Ljava/util/List;

    .line 19
    .line 20
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    add-int/lit8 v0, v0, -0x1

    .line 25
    .line 26
    :goto_0
    if-ltz v0, :cond_0

    .line 27
    .line 28
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->p:Ljava/util/List;

    .line 29
    .line 30
    const/4 v2, 0x0

    .line 31
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    check-cast v1, Landroidx/recyclerview/widget/j$h;

    .line 36
    .line 37
    invoke-virtual {v1}, Landroidx/recyclerview/widget/j$h;->a()V

    .line 38
    .line 39
    .line 40
    iget-object v2, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 41
    .line 42
    iget-object v3, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 43
    .line 44
    iget-object v1, v1, Landroidx/recyclerview/widget/j$h;->e:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 45
    .line 46
    invoke-virtual {v2, v3, v1}, Landroidx/recyclerview/widget/j$f;->c(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$c0;)V

    .line 47
    .line 48
    .line 49
    add-int/lit8 v0, v0, -0x1

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_0
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->p:Ljava/util/List;

    .line 53
    .line 54
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 55
    .line 56
    .line 57
    const/4 v0, 0x0

    .line 58
    iput-object v0, p0, Landroidx/recyclerview/widget/j;->x:Landroid/view/View;

    .line 59
    .line 60
    const/4 v0, -0x1

    .line 61
    iput v0, p0, Landroidx/recyclerview/widget/j;->y:I

    .line 62
    .line 63
    invoke-virtual {p0}, Landroidx/recyclerview/widget/j;->C()V

    .line 64
    .line 65
    .line 66
    invoke-virtual {p0}, Landroidx/recyclerview/widget/j;->J()V

    .line 67
    .line 68
    .line 69
    return-void
.end method

.method public static y(Landroid/view/View;FFFF)Z
    .locals 1

    .line 1
    cmpl-float v0, p1, p3

    .line 2
    .line 3
    if-ltz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    int-to-float v0, v0

    .line 10
    add-float/2addr p3, v0

    .line 11
    cmpg-float p1, p1, p3

    .line 12
    .line 13
    if-gtz p1, :cond_0

    .line 14
    .line 15
    cmpl-float p1, p2, p4

    .line 16
    .line 17
    if-ltz p1, :cond_0

    .line 18
    .line 19
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    int-to-float p0, p0

    .line 24
    add-float/2addr p4, p0

    .line 25
    cmpg-float p0, p2, p4

    .line 26
    .line 27
    if-gtz p0, :cond_0

    .line 28
    .line 29
    const/4 p0, 0x1

    .line 30
    return p0

    .line 31
    :cond_0
    const/4 p0, 0x0

    .line 32
    return p0
.end method


# virtual methods
.method public A()V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->t:Landroid/view/VelocityTracker;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 6
    .line 7
    .line 8
    :cond_0
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    iput-object v0, p0, Landroidx/recyclerview/widget/j;->t:Landroid/view/VelocityTracker;

    .line 13
    .line 14
    return-void
.end method

.method public B(Landroidx/recyclerview/widget/j$h;I)V
    .locals 2

    .line 1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 2
    .line 3
    new-instance v1, Landroidx/recyclerview/widget/j$d;

    .line 4
    .line 5
    invoke-direct {v1, p0, p1, p2}, Landroidx/recyclerview/widget/j$d;-><init>(Landroidx/recyclerview/widget/j;Landroidx/recyclerview/widget/j$h;I)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final C()V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->t:Landroid/view/VelocityTracker;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 6
    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Landroidx/recyclerview/widget/j;->t:Landroid/view/VelocityTracker;

    .line 10
    .line 11
    :cond_0
    return-void
.end method

.method public D(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->x:Landroid/view/View;

    .line 2
    .line 3
    if-ne p1, v0, :cond_0

    .line 4
    .line 5
    const/4 p1, 0x0

    .line 6
    iput-object p1, p0, Landroidx/recyclerview/widget/j;->x:Landroid/view/View;

    .line 7
    .line 8
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->w:Landroidx/recyclerview/widget/RecyclerView$j;

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 13
    .line 14
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setChildDrawingOrderCallback(Landroidx/recyclerview/widget/RecyclerView$j;)V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method

.method public E()Z
    .locals 15

    .line 1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-wide/high16 v2, -0x8000000000000000L

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    iput-wide v2, p0, Landroidx/recyclerview/widget/j;->D:J

    .line 9
    .line 10
    return v1

    .line 11
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 12
    .line 13
    .line 14
    move-result-wide v4

    .line 15
    iget-wide v6, p0, Landroidx/recyclerview/widget/j;->D:J

    .line 16
    .line 17
    cmp-long v0, v6, v2

    .line 18
    .line 19
    if-nez v0, :cond_1

    .line 20
    .line 21
    const-wide/16 v6, 0x0

    .line 22
    .line 23
    :goto_0
    move-wide v13, v6

    .line 24
    goto :goto_1

    .line 25
    :cond_1
    sub-long v6, v4, v6

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :goto_1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 29
    .line 30
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$o;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    iget-object v6, p0, Landroidx/recyclerview/widget/j;->C:Landroid/graphics/Rect;

    .line 35
    .line 36
    if-nez v6, :cond_2

    .line 37
    .line 38
    new-instance v6, Landroid/graphics/Rect;

    .line 39
    .line 40
    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V

    .line 41
    .line 42
    .line 43
    iput-object v6, p0, Landroidx/recyclerview/widget/j;->C:Landroid/graphics/Rect;

    .line 44
    .line 45
    :cond_2
    iget-object v6, p0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 46
    .line 47
    iget-object v6, v6, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 48
    .line 49
    iget-object v7, p0, Landroidx/recyclerview/widget/j;->C:Landroid/graphics/Rect;

    .line 50
    .line 51
    invoke-virtual {v0, v6, v7}, Landroidx/recyclerview/widget/RecyclerView$o;->k(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->l()Z

    .line 55
    .line 56
    .line 57
    move-result v6

    .line 58
    const/4 v7, 0x0

    .line 59
    if-eqz v6, :cond_4

    .line 60
    .line 61
    iget v6, p0, Landroidx/recyclerview/widget/j;->j:F

    .line 62
    .line 63
    iget v8, p0, Landroidx/recyclerview/widget/j;->h:F

    .line 64
    .line 65
    add-float/2addr v6, v8

    .line 66
    float-to-int v6, v6

    .line 67
    iget-object v8, p0, Landroidx/recyclerview/widget/j;->C:Landroid/graphics/Rect;

    .line 68
    .line 69
    iget v8, v8, Landroid/graphics/Rect;->left:I

    .line 70
    .line 71
    sub-int v8, v6, v8

    .line 72
    .line 73
    iget-object v9, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 74
    .line 75
    invoke-virtual {v9}, Landroid/view/View;->getPaddingLeft()I

    .line 76
    .line 77
    .line 78
    move-result v9

    .line 79
    sub-int/2addr v8, v9

    .line 80
    iget v9, p0, Landroidx/recyclerview/widget/j;->h:F

    .line 81
    .line 82
    cmpg-float v10, v9, v7

    .line 83
    .line 84
    if-gez v10, :cond_3

    .line 85
    .line 86
    if-gez v8, :cond_3

    .line 87
    .line 88
    :goto_2
    move v11, v8

    .line 89
    goto :goto_3

    .line 90
    :cond_3
    cmpl-float v8, v9, v7

    .line 91
    .line 92
    if-lez v8, :cond_4

    .line 93
    .line 94
    iget-object v8, p0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 95
    .line 96
    iget-object v8, v8, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 97
    .line 98
    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    .line 99
    .line 100
    .line 101
    move-result v8

    .line 102
    add-int/2addr v6, v8

    .line 103
    iget-object v8, p0, Landroidx/recyclerview/widget/j;->C:Landroid/graphics/Rect;

    .line 104
    .line 105
    iget v8, v8, Landroid/graphics/Rect;->right:I

    .line 106
    .line 107
    add-int/2addr v6, v8

    .line 108
    iget-object v8, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 109
    .line 110
    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    .line 111
    .line 112
    .line 113
    move-result v8

    .line 114
    iget-object v9, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 115
    .line 116
    invoke-virtual {v9}, Landroid/view/View;->getPaddingRight()I

    .line 117
    .line 118
    .line 119
    move-result v9

    .line 120
    sub-int/2addr v8, v9

    .line 121
    sub-int v8, v6, v8

    .line 122
    .line 123
    if-lez v8, :cond_4

    .line 124
    .line 125
    goto :goto_2

    .line 126
    :cond_4
    const/4 v11, 0x0

    .line 127
    :goto_3
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->m()Z

    .line 128
    .line 129
    .line 130
    move-result v0

    .line 131
    if-eqz v0, :cond_6

    .line 132
    .line 133
    iget v0, p0, Landroidx/recyclerview/widget/j;->k:F

    .line 134
    .line 135
    iget v6, p0, Landroidx/recyclerview/widget/j;->i:F

    .line 136
    .line 137
    add-float/2addr v0, v6

    .line 138
    float-to-int v0, v0

    .line 139
    iget-object v6, p0, Landroidx/recyclerview/widget/j;->C:Landroid/graphics/Rect;

    .line 140
    .line 141
    iget v6, v6, Landroid/graphics/Rect;->top:I

    .line 142
    .line 143
    sub-int v6, v0, v6

    .line 144
    .line 145
    iget-object v8, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 146
    .line 147
    invoke-virtual {v8}, Landroid/view/View;->getPaddingTop()I

    .line 148
    .line 149
    .line 150
    move-result v8

    .line 151
    sub-int/2addr v6, v8

    .line 152
    iget v8, p0, Landroidx/recyclerview/widget/j;->i:F

    .line 153
    .line 154
    cmpg-float v9, v8, v7

    .line 155
    .line 156
    if-gez v9, :cond_5

    .line 157
    .line 158
    if-gez v6, :cond_5

    .line 159
    .line 160
    goto :goto_4

    .line 161
    :cond_5
    cmpl-float v6, v8, v7

    .line 162
    .line 163
    if-lez v6, :cond_6

    .line 164
    .line 165
    iget-object v6, p0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 166
    .line 167
    iget-object v6, v6, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 168
    .line 169
    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    .line 170
    .line 171
    .line 172
    move-result v6

    .line 173
    add-int/2addr v0, v6

    .line 174
    iget-object v6, p0, Landroidx/recyclerview/widget/j;->C:Landroid/graphics/Rect;

    .line 175
    .line 176
    iget v6, v6, Landroid/graphics/Rect;->bottom:I

    .line 177
    .line 178
    add-int/2addr v0, v6

    .line 179
    iget-object v6, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 180
    .line 181
    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    .line 182
    .line 183
    .line 184
    move-result v6

    .line 185
    iget-object v7, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 186
    .line 187
    invoke-virtual {v7}, Landroid/view/View;->getPaddingBottom()I

    .line 188
    .line 189
    .line 190
    move-result v7

    .line 191
    sub-int/2addr v6, v7

    .line 192
    sub-int v6, v0, v6

    .line 193
    .line 194
    if-lez v6, :cond_6

    .line 195
    .line 196
    goto :goto_4

    .line 197
    :cond_6
    const/4 v6, 0x0

    .line 198
    :goto_4
    if-eqz v11, :cond_7

    .line 199
    .line 200
    iget-object v8, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 201
    .line 202
    iget-object v9, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 203
    .line 204
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 205
    .line 206
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 207
    .line 208
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    .line 209
    .line 210
    .line 211
    move-result v10

    .line 212
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 213
    .line 214
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    .line 215
    .line 216
    .line 217
    move-result v12

    .line 218
    invoke-virtual/range {v8 .. v14}, Landroidx/recyclerview/widget/j$f;->p(Landroidx/recyclerview/widget/RecyclerView;IIIJ)I

    .line 219
    .line 220
    .line 221
    move-result v11

    .line 222
    :cond_7
    move v0, v11

    .line 223
    if-eqz v6, :cond_8

    .line 224
    .line 225
    iget-object v8, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 226
    .line 227
    iget-object v9, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 228
    .line 229
    iget-object v7, p0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 230
    .line 231
    iget-object v7, v7, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 232
    .line 233
    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    .line 234
    .line 235
    .line 236
    move-result v10

    .line 237
    iget-object v7, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 238
    .line 239
    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    .line 240
    .line 241
    .line 242
    move-result v12

    .line 243
    move v11, v6

    .line 244
    invoke-virtual/range {v8 .. v14}, Landroidx/recyclerview/widget/j$f;->p(Landroidx/recyclerview/widget/RecyclerView;IIIJ)I

    .line 245
    .line 246
    .line 247
    move-result v6

    .line 248
    goto :goto_5

    .line 249
    :cond_8
    move v11, v6

    .line 250
    :goto_5
    if-nez v0, :cond_a

    .line 251
    .line 252
    if-eqz v6, :cond_9

    .line 253
    .line 254
    goto :goto_6

    .line 255
    :cond_9
    iput-wide v2, p0, Landroidx/recyclerview/widget/j;->D:J

    .line 256
    .line 257
    return v1

    .line 258
    :cond_a
    :goto_6
    iget-wide v7, p0, Landroidx/recyclerview/widget/j;->D:J

    .line 259
    .line 260
    cmp-long v1, v7, v2

    .line 261
    .line 262
    if-nez v1, :cond_b

    .line 263
    .line 264
    iput-wide v4, p0, Landroidx/recyclerview/widget/j;->D:J

    .line 265
    .line 266
    :cond_b
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 267
    .line 268
    invoke-virtual {v1, v0, v6}, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V

    .line 269
    .line 270
    .line 271
    const/4 v0, 0x1

    .line 272
    return v0
.end method

.method public F(Landroidx/recyclerview/widget/RecyclerView$c0;I)V
    .locals 18

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v11, p1

    .line 4
    .line 5
    move/from16 v12, p2

    .line 6
    .line 7
    iget-object v0, v1, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 8
    .line 9
    if-ne v11, v0, :cond_0

    .line 10
    .line 11
    iget v0, v1, Landroidx/recyclerview/widget/j;->n:I

    .line 12
    .line 13
    if-ne v12, v0, :cond_0

    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    const-wide/high16 v2, -0x8000000000000000L

    .line 17
    .line 18
    iput-wide v2, v1, Landroidx/recyclerview/widget/j;->D:J

    .line 19
    .line 20
    iget v4, v1, Landroidx/recyclerview/widget/j;->n:I

    .line 21
    .line 22
    const/4 v13, 0x1

    .line 23
    invoke-virtual {v1, v11, v13}, Landroidx/recyclerview/widget/j;->r(Landroidx/recyclerview/widget/RecyclerView$c0;Z)V

    .line 24
    .line 25
    .line 26
    iput v12, v1, Landroidx/recyclerview/widget/j;->n:I

    .line 27
    .line 28
    const/4 v14, 0x2

    .line 29
    if-ne v12, v14, :cond_2

    .line 30
    .line 31
    if-eqz v11, :cond_1

    .line 32
    .line 33
    iget-object v0, v11, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 34
    .line 35
    iput-object v0, v1, Landroidx/recyclerview/widget/j;->x:Landroid/view/View;

    .line 36
    .line 37
    invoke-virtual {v1}, Landroidx/recyclerview/widget/j;->l()V

    .line 38
    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 42
    .line 43
    const-string v2, "Must pass a ViewHolder when dragging"

    .line 44
    .line 45
    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    throw v0

    .line 49
    :cond_2
    :goto_0
    mul-int/lit8 v0, v12, 0x8

    .line 50
    .line 51
    const/16 v15, 0x8

    .line 52
    .line 53
    add-int/2addr v0, v15

    .line 54
    shl-int v0, v13, v0

    .line 55
    .line 56
    add-int/lit8 v16, v0, -0x1

    .line 57
    .line 58
    iget-object v2, v1, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 59
    .line 60
    const/4 v0, 0x0

    .line 61
    if-eqz v2, :cond_9

    .line 62
    .line 63
    iget-object v3, v2, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 64
    .line 65
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    if-eqz v3, :cond_8

    .line 70
    .line 71
    if-ne v4, v14, :cond_3

    .line 72
    .line 73
    const/4 v9, 0x0

    .line 74
    goto :goto_1

    .line 75
    :cond_3
    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/j;->K(Landroidx/recyclerview/widget/RecyclerView$c0;)I

    .line 76
    .line 77
    .line 78
    move-result v3

    .line 79
    move v9, v3

    .line 80
    :goto_1
    invoke-virtual {v1}, Landroidx/recyclerview/widget/j;->C()V

    .line 81
    .line 82
    .line 83
    const/4 v3, 0x4

    .line 84
    const/4 v5, 0x0

    .line 85
    if-eq v9, v13, :cond_5

    .line 86
    .line 87
    if-eq v9, v14, :cond_5

    .line 88
    .line 89
    if-eq v9, v3, :cond_4

    .line 90
    .line 91
    if-eq v9, v15, :cond_4

    .line 92
    .line 93
    const/16 v6, 0x10

    .line 94
    .line 95
    if-eq v9, v6, :cond_4

    .line 96
    .line 97
    const/16 v6, 0x20

    .line 98
    .line 99
    if-eq v9, v6, :cond_4

    .line 100
    .line 101
    const/4 v7, 0x0

    .line 102
    :goto_2
    const/4 v8, 0x0

    .line 103
    goto :goto_3

    .line 104
    :cond_4
    iget v6, v1, Landroidx/recyclerview/widget/j;->h:F

    .line 105
    .line 106
    invoke-static {v6}, Ljava/lang/Math;->signum(F)F

    .line 107
    .line 108
    .line 109
    move-result v6

    .line 110
    iget-object v7, v1, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 111
    .line 112
    invoke-virtual {v7}, Landroid/view/View;->getWidth()I

    .line 113
    .line 114
    .line 115
    move-result v7

    .line 116
    int-to-float v7, v7

    .line 117
    mul-float v6, v6, v7

    .line 118
    .line 119
    move v7, v6

    .line 120
    goto :goto_2

    .line 121
    :cond_5
    iget v6, v1, Landroidx/recyclerview/widget/j;->i:F

    .line 122
    .line 123
    invoke-static {v6}, Ljava/lang/Math;->signum(F)F

    .line 124
    .line 125
    .line 126
    move-result v6

    .line 127
    iget-object v7, v1, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 128
    .line 129
    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    .line 130
    .line 131
    .line 132
    move-result v7

    .line 133
    int-to-float v7, v7

    .line 134
    mul-float v6, v6, v7

    .line 135
    .line 136
    move v8, v6

    .line 137
    const/4 v7, 0x0

    .line 138
    :goto_3
    if-ne v4, v14, :cond_6

    .line 139
    .line 140
    const/16 v3, 0x8

    .line 141
    .line 142
    goto :goto_4

    .line 143
    :cond_6
    if-lez v9, :cond_7

    .line 144
    .line 145
    const/4 v3, 0x2

    .line 146
    :cond_7
    :goto_4
    iget-object v5, v1, Landroidx/recyclerview/widget/j;->b:[F

    .line 147
    .line 148
    invoke-virtual {v1, v5}, Landroidx/recyclerview/widget/j;->w([F)V

    .line 149
    .line 150
    .line 151
    iget-object v5, v1, Landroidx/recyclerview/widget/j;->b:[F

    .line 152
    .line 153
    move-object v6, v5

    .line 154
    aget v5, v6, v0

    .line 155
    .line 156
    aget v6, v6, v13

    .line 157
    .line 158
    const/4 v10, 0x0

    .line 159
    new-instance v0, Landroidx/recyclerview/widget/j$c;

    .line 160
    .line 161
    const/16 v17, 0x0

    .line 162
    .line 163
    move-object v10, v2

    .line 164
    const/4 v13, 0x0

    .line 165
    invoke-direct/range {v0 .. v10}, Landroidx/recyclerview/widget/j$c;-><init>(Landroidx/recyclerview/widget/j;Landroidx/recyclerview/widget/RecyclerView$c0;IIFFFFILandroidx/recyclerview/widget/RecyclerView$c0;)V

    .line 166
    .line 167
    .line 168
    iget-object v2, v1, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 169
    .line 170
    iget-object v4, v1, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 171
    .line 172
    sub-float/2addr v7, v5

    .line 173
    sub-float/2addr v8, v6

    .line 174
    invoke-virtual {v2, v4, v3, v7, v8}, Landroidx/recyclerview/widget/j$f;->g(Landroidx/recyclerview/widget/RecyclerView;IFF)J

    .line 175
    .line 176
    .line 177
    move-result-wide v2

    .line 178
    invoke-virtual {v0, v2, v3}, Landroidx/recyclerview/widget/j$h;->b(J)V

    .line 179
    .line 180
    .line 181
    iget-object v2, v1, Landroidx/recyclerview/widget/j;->p:Ljava/util/List;

    .line 182
    .line 183
    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 184
    .line 185
    .line 186
    invoke-virtual {v0}, Landroidx/recyclerview/widget/j$h;->d()V

    .line 187
    .line 188
    .line 189
    const/4 v0, 0x1

    .line 190
    goto :goto_5

    .line 191
    :cond_8
    const/4 v13, 0x0

    .line 192
    iget-object v0, v2, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 193
    .line 194
    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/j;->D(Landroid/view/View;)V

    .line 195
    .line 196
    .line 197
    iget-object v0, v1, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 198
    .line 199
    iget-object v3, v1, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 200
    .line 201
    invoke-virtual {v0, v3, v2}, Landroidx/recyclerview/widget/j$f;->c(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$c0;)V

    .line 202
    .line 203
    .line 204
    const/4 v0, 0x0

    .line 205
    :goto_5
    const/4 v2, 0x0

    .line 206
    iput-object v2, v1, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 207
    .line 208
    goto :goto_6

    .line 209
    :cond_9
    const/4 v13, 0x0

    .line 210
    const/4 v0, 0x0

    .line 211
    :goto_6
    if-eqz v11, :cond_a

    .line 212
    .line 213
    iget-object v2, v1, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 214
    .line 215
    iget-object v3, v1, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 216
    .line 217
    invoke-virtual {v2, v3, v11}, Landroidx/recyclerview/widget/j$f;->f(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$c0;)I

    .line 218
    .line 219
    .line 220
    move-result v2

    .line 221
    and-int v2, v2, v16

    .line 222
    .line 223
    iget v3, v1, Landroidx/recyclerview/widget/j;->n:I

    .line 224
    .line 225
    mul-int/lit8 v3, v3, 0x8

    .line 226
    .line 227
    shr-int/2addr v2, v3

    .line 228
    iput v2, v1, Landroidx/recyclerview/widget/j;->o:I

    .line 229
    .line 230
    iget-object v2, v11, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 231
    .line 232
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    .line 233
    .line 234
    .line 235
    move-result v2

    .line 236
    int-to-float v2, v2

    .line 237
    iput v2, v1, Landroidx/recyclerview/widget/j;->j:F

    .line 238
    .line 239
    iget-object v2, v11, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 240
    .line 241
    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    .line 242
    .line 243
    .line 244
    move-result v2

    .line 245
    int-to-float v2, v2

    .line 246
    iput v2, v1, Landroidx/recyclerview/widget/j;->k:F

    .line 247
    .line 248
    iput-object v11, v1, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 249
    .line 250
    if-ne v12, v14, :cond_a

    .line 251
    .line 252
    iget-object v2, v11, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 253
    .line 254
    invoke-virtual {v2, v13}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 255
    .line 256
    .line 257
    :cond_a
    iget-object v2, v1, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 258
    .line 259
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 260
    .line 261
    .line 262
    move-result-object v2

    .line 263
    if-eqz v2, :cond_c

    .line 264
    .line 265
    iget-object v3, v1, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 266
    .line 267
    if-eqz v3, :cond_b

    .line 268
    .line 269
    const/4 v13, 0x1

    .line 270
    :cond_b
    invoke-interface {v2, v13}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 271
    .line 272
    .line 273
    :cond_c
    if-nez v0, :cond_d

    .line 274
    .line 275
    iget-object v0, v1, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 276
    .line 277
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$o;

    .line 278
    .line 279
    .line 280
    move-result-object v0

    .line 281
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->v1()V

    .line 282
    .line 283
    .line 284
    :cond_d
    iget-object v0, v1, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 285
    .line 286
    iget-object v2, v1, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 287
    .line 288
    iget v3, v1, Landroidx/recyclerview/widget/j;->n:I

    .line 289
    .line 290
    invoke-virtual {v0, v2, v3}, Landroidx/recyclerview/widget/j$f;->A(Landroidx/recyclerview/widget/RecyclerView$c0;I)V

    .line 291
    .line 292
    .line 293
    iget-object v0, v1, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 294
    .line 295
    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 296
    .line 297
    .line 298
    return-void
.end method

.method public H(Landroidx/recyclerview/widget/RecyclerView$c0;)V
    .locals 3

    .line 1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 2
    .line 3
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 4
    .line 5
    invoke-virtual {v0, v1, p1}, Landroidx/recyclerview/widget/j$f;->o(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$c0;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const-string v1, "ItemTouchHelper"

    .line 10
    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    const-string p1, "Start drag has been called but dragging is not enabled"

    .line 14
    .line 15
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 16
    .line 17
    .line 18
    return-void

    .line 19
    :cond_0
    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 20
    .line 21
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    iget-object v2, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 26
    .line 27
    if-eq v0, v2, :cond_1

    .line 28
    .line 29
    const-string p1, "Start drag has been called with a view holder which is not a child of the RecyclerView which is controlled by this ItemTouchHelper."

    .line 30
    .line 31
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :cond_1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/j;->A()V

    .line 36
    .line 37
    .line 38
    const/4 v0, 0x0

    .line 39
    iput v0, p0, Landroidx/recyclerview/widget/j;->i:F

    .line 40
    .line 41
    iput v0, p0, Landroidx/recyclerview/widget/j;->h:F

    .line 42
    .line 43
    const/4 v0, 0x2

    .line 44
    invoke-virtual {p0, p1, v0}, Landroidx/recyclerview/widget/j;->F(Landroidx/recyclerview/widget/RecyclerView$c0;I)V

    .line 45
    .line 46
    .line 47
    return-void
.end method

.method public final I()V
    .locals 3

    .line 1
    new-instance v0, Landroidx/recyclerview/widget/j$g;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Landroidx/recyclerview/widget/j$g;-><init>(Landroidx/recyclerview/widget/j;)V

    .line 4
    .line 5
    .line 6
    iput-object v0, p0, Landroidx/recyclerview/widget/j;->A:Landroidx/recyclerview/widget/j$g;

    .line 7
    .line 8
    new-instance v0, Lx/d;

    .line 9
    .line 10
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 11
    .line 12
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    iget-object v2, p0, Landroidx/recyclerview/widget/j;->A:Landroidx/recyclerview/widget/j$g;

    .line 17
    .line 18
    invoke-direct {v0, v1, v2}, Lx/d;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Landroidx/recyclerview/widget/j;->z:Lx/d;

    .line 22
    .line 23
    return-void
.end method

.method public final J()V
    .locals 2

    .line 1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->A:Landroidx/recyclerview/widget/j$g;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    invoke-virtual {v0}, Landroidx/recyclerview/widget/j$g;->a()V

    .line 7
    .line 8
    .line 9
    iput-object v1, p0, Landroidx/recyclerview/widget/j;->A:Landroidx/recyclerview/widget/j$g;

    .line 10
    .line 11
    :cond_0
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->z:Lx/d;

    .line 12
    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    iput-object v1, p0, Landroidx/recyclerview/widget/j;->z:Lx/d;

    .line 16
    .line 17
    :cond_1
    return-void
.end method

.method public final K(Landroidx/recyclerview/widget/RecyclerView$c0;)I
    .locals 5

    .line 1
    iget v0, p0, Landroidx/recyclerview/widget/j;->n:I

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    const/4 v2, 0x0

    .line 5
    if-ne v0, v1, :cond_0

    .line 6
    .line 7
    return v2

    .line 8
    :cond_0
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 9
    .line 10
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 11
    .line 12
    invoke-virtual {v0, v1, p1}, Landroidx/recyclerview/widget/j$f;->k(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$c0;)I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 17
    .line 18
    iget-object v3, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 19
    .line 20
    invoke-static {v3}, Lx/r;->v(Landroid/view/View;)I

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    invoke-virtual {v1, v0, v3}, Landroidx/recyclerview/widget/j$f;->d(II)I

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    const v3, 0xff00

    .line 29
    .line 30
    .line 31
    and-int/2addr v1, v3

    .line 32
    shr-int/lit8 v1, v1, 0x8

    .line 33
    .line 34
    if-nez v1, :cond_1

    .line 35
    .line 36
    return v2

    .line 37
    :cond_1
    and-int/2addr v0, v3

    .line 38
    shr-int/lit8 v0, v0, 0x8

    .line 39
    .line 40
    iget v3, p0, Landroidx/recyclerview/widget/j;->h:F

    .line 41
    .line 42
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    .line 43
    .line 44
    .line 45
    move-result v3

    .line 46
    iget v4, p0, Landroidx/recyclerview/widget/j;->i:F

    .line 47
    .line 48
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    .line 49
    .line 50
    .line 51
    move-result v4

    .line 52
    cmpl-float v3, v3, v4

    .line 53
    .line 54
    if-lez v3, :cond_4

    .line 55
    .line 56
    invoke-virtual {p0, p1, v1}, Landroidx/recyclerview/widget/j;->n(Landroidx/recyclerview/widget/RecyclerView$c0;I)I

    .line 57
    .line 58
    .line 59
    move-result v3

    .line 60
    if-lez v3, :cond_3

    .line 61
    .line 62
    and-int p1, v0, v3

    .line 63
    .line 64
    if-nez p1, :cond_2

    .line 65
    .line 66
    iget-object p1, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 67
    .line 68
    invoke-static {p1}, Lx/r;->v(Landroid/view/View;)I

    .line 69
    .line 70
    .line 71
    move-result p1

    .line 72
    invoke-static {v3, p1}, Landroidx/recyclerview/widget/j$f;->e(II)I

    .line 73
    .line 74
    .line 75
    move-result p1

    .line 76
    return p1

    .line 77
    :cond_2
    return v3

    .line 78
    :cond_3
    invoke-virtual {p0, p1, v1}, Landroidx/recyclerview/widget/j;->p(Landroidx/recyclerview/widget/RecyclerView$c0;I)I

    .line 79
    .line 80
    .line 81
    move-result p1

    .line 82
    if-lez p1, :cond_7

    .line 83
    .line 84
    return p1

    .line 85
    :cond_4
    invoke-virtual {p0, p1, v1}, Landroidx/recyclerview/widget/j;->p(Landroidx/recyclerview/widget/RecyclerView$c0;I)I

    .line 86
    .line 87
    .line 88
    move-result v3

    .line 89
    if-lez v3, :cond_5

    .line 90
    .line 91
    return v3

    .line 92
    :cond_5
    invoke-virtual {p0, p1, v1}, Landroidx/recyclerview/widget/j;->n(Landroidx/recyclerview/widget/RecyclerView$c0;I)I

    .line 93
    .line 94
    .line 95
    move-result p1

    .line 96
    if-lez p1, :cond_7

    .line 97
    .line 98
    and-int/2addr v0, p1

    .line 99
    if-nez v0, :cond_6

    .line 100
    .line 101
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 102
    .line 103
    invoke-static {v0}, Lx/r;->v(Landroid/view/View;)I

    .line 104
    .line 105
    .line 106
    move-result v0

    .line 107
    invoke-static {p1, v0}, Landroidx/recyclerview/widget/j$f;->e(II)I

    .line 108
    .line 109
    .line 110
    move-result p1

    .line 111
    :cond_6
    return p1

    .line 112
    :cond_7
    return v2
.end method

.method public L(Landroid/view/MotionEvent;II)V
    .locals 1

    .line 1
    invoke-virtual {p1, p3}, Landroid/view/MotionEvent;->getX(I)F

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-virtual {p1, p3}, Landroid/view/MotionEvent;->getY(I)F

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    iget p3, p0, Landroidx/recyclerview/widget/j;->d:F

    .line 10
    .line 11
    sub-float/2addr v0, p3

    .line 12
    iput v0, p0, Landroidx/recyclerview/widget/j;->h:F

    .line 13
    .line 14
    iget p3, p0, Landroidx/recyclerview/widget/j;->e:F

    .line 15
    .line 16
    sub-float/2addr p1, p3

    .line 17
    iput p1, p0, Landroidx/recyclerview/widget/j;->i:F

    .line 18
    .line 19
    and-int/lit8 p1, p2, 0x4

    .line 20
    .line 21
    const/4 p3, 0x0

    .line 22
    if-nez p1, :cond_0

    .line 23
    .line 24
    invoke-static {p3, v0}, Ljava/lang/Math;->max(FF)F

    .line 25
    .line 26
    .line 27
    move-result p1

    .line 28
    iput p1, p0, Landroidx/recyclerview/widget/j;->h:F

    .line 29
    .line 30
    :cond_0
    and-int/lit8 p1, p2, 0x8

    .line 31
    .line 32
    if-nez p1, :cond_1

    .line 33
    .line 34
    iget p1, p0, Landroidx/recyclerview/widget/j;->h:F

    .line 35
    .line 36
    invoke-static {p3, p1}, Ljava/lang/Math;->min(FF)F

    .line 37
    .line 38
    .line 39
    move-result p1

    .line 40
    iput p1, p0, Landroidx/recyclerview/widget/j;->h:F

    .line 41
    .line 42
    :cond_1
    and-int/lit8 p1, p2, 0x1

    .line 43
    .line 44
    if-nez p1, :cond_2

    .line 45
    .line 46
    iget p1, p0, Landroidx/recyclerview/widget/j;->i:F

    .line 47
    .line 48
    invoke-static {p3, p1}, Ljava/lang/Math;->max(FF)F

    .line 49
    .line 50
    .line 51
    move-result p1

    .line 52
    iput p1, p0, Landroidx/recyclerview/widget/j;->i:F

    .line 53
    .line 54
    :cond_2
    and-int/lit8 p1, p2, 0x2

    .line 55
    .line 56
    if-nez p1, :cond_3

    .line 57
    .line 58
    iget p1, p0, Landroidx/recyclerview/widget/j;->i:F

    .line 59
    .line 60
    invoke-static {p3, p1}, Ljava/lang/Math;->min(FF)F

    .line 61
    .line 62
    .line 63
    move-result p1

    .line 64
    iput p1, p0, Landroidx/recyclerview/widget/j;->i:F

    .line 65
    .line 66
    :cond_3
    return-void
.end method

.method public b(Landroid/view/View;)V
    .locals 2

    .line 1
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/j;->D(Landroid/view/View;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 5
    .line 6
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->k0(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    if-nez p1, :cond_0

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 14
    .line 15
    const/4 v1, 0x0

    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    if-ne p1, v0, :cond_1

    .line 19
    .line 20
    const/4 p1, 0x0

    .line 21
    invoke-virtual {p0, p1, v1}, Landroidx/recyclerview/widget/j;->F(Landroidx/recyclerview/widget/RecyclerView$c0;I)V

    .line 22
    .line 23
    .line 24
    return-void

    .line 25
    :cond_1
    invoke-virtual {p0, p1, v1}, Landroidx/recyclerview/widget/j;->r(Landroidx/recyclerview/widget/RecyclerView$c0;Z)V

    .line 26
    .line 27
    .line 28
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->a:Ljava/util/List;

    .line 29
    .line 30
    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 31
    .line 32
    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-eqz v0, :cond_2

    .line 37
    .line 38
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 39
    .line 40
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 41
    .line 42
    invoke-virtual {v0, v1, p1}, Landroidx/recyclerview/widget/j$f;->c(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$c0;)V

    .line 43
    .line 44
    .line 45
    :cond_2
    :goto_0
    return-void
.end method

.method public d(Landroid/view/View;)V
    .locals 0

    .line 1
    return-void
.end method

.method public g(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$z;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Landroid/graphics/Rect;->setEmpty()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public i(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$z;)V
    .locals 9

    .line 1
    const/4 p3, -0x1

    .line 2
    iput p3, p0, Landroidx/recyclerview/widget/j;->y:I

    .line 3
    .line 4
    iget-object p3, p0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 5
    .line 6
    if-eqz p3, :cond_0

    .line 7
    .line 8
    iget-object p3, p0, Landroidx/recyclerview/widget/j;->b:[F

    .line 9
    .line 10
    invoke-virtual {p0, p3}, Landroidx/recyclerview/widget/j;->w([F)V

    .line 11
    .line 12
    .line 13
    iget-object p3, p0, Landroidx/recyclerview/widget/j;->b:[F

    .line 14
    .line 15
    const/4 v0, 0x0

    .line 16
    aget v0, p3, v0

    .line 17
    .line 18
    const/4 v1, 0x1

    .line 19
    aget p3, p3, v1

    .line 20
    .line 21
    move v8, p3

    .line 22
    move v7, v0

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const/4 v0, 0x0

    .line 25
    const/4 v7, 0x0

    .line 26
    const/4 v8, 0x0

    .line 27
    :goto_0
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 28
    .line 29
    iget-object v4, p0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 30
    .line 31
    iget-object v5, p0, Landroidx/recyclerview/widget/j;->p:Ljava/util/List;

    .line 32
    .line 33
    iget v6, p0, Landroidx/recyclerview/widget/j;->n:I

    .line 34
    .line 35
    move-object v2, p1

    .line 36
    move-object v3, p2

    .line 37
    invoke-virtual/range {v1 .. v8}, Landroidx/recyclerview/widget/j$f;->w(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$c0;Ljava/util/List;IFF)V

    .line 38
    .line 39
    .line 40
    return-void
.end method

.method public k(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$z;)V
    .locals 9

    .line 1
    iget-object p3, p0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 2
    .line 3
    if-eqz p3, :cond_0

    .line 4
    .line 5
    iget-object p3, p0, Landroidx/recyclerview/widget/j;->b:[F

    .line 6
    .line 7
    invoke-virtual {p0, p3}, Landroidx/recyclerview/widget/j;->w([F)V

    .line 8
    .line 9
    .line 10
    iget-object p3, p0, Landroidx/recyclerview/widget/j;->b:[F

    .line 11
    .line 12
    const/4 v0, 0x0

    .line 13
    aget v0, p3, v0

    .line 14
    .line 15
    const/4 v1, 0x1

    .line 16
    aget p3, p3, v1

    .line 17
    .line 18
    move v8, p3

    .line 19
    move v7, v0

    .line 20
    goto :goto_0

    .line 21
    :cond_0
    const/4 v0, 0x0

    .line 22
    const/4 v7, 0x0

    .line 23
    const/4 v8, 0x0

    .line 24
    :goto_0
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 25
    .line 26
    iget-object v4, p0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 27
    .line 28
    iget-object v5, p0, Landroidx/recyclerview/widget/j;->p:Ljava/util/List;

    .line 29
    .line 30
    iget v6, p0, Landroidx/recyclerview/widget/j;->n:I

    .line 31
    .line 32
    move-object v2, p1

    .line 33
    move-object v3, p2

    .line 34
    invoke-virtual/range {v1 .. v8}, Landroidx/recyclerview/widget/j$f;->x(Landroid/graphics/Canvas;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$c0;Ljava/util/List;IFF)V

    .line 35
    .line 36
    .line 37
    return-void
.end method

.method public final l()V
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x15

    .line 4
    .line 5
    if-lt v0, v1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->w:Landroidx/recyclerview/widget/RecyclerView$j;

    .line 9
    .line 10
    if-nez v0, :cond_1

    .line 11
    .line 12
    new-instance v0, Landroidx/recyclerview/widget/j$e;

    .line 13
    .line 14
    invoke-direct {v0, p0}, Landroidx/recyclerview/widget/j$e;-><init>(Landroidx/recyclerview/widget/j;)V

    .line 15
    .line 16
    .line 17
    iput-object v0, p0, Landroidx/recyclerview/widget/j;->w:Landroidx/recyclerview/widget/RecyclerView$j;

    .line 18
    .line 19
    :cond_1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 20
    .line 21
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->w:Landroidx/recyclerview/widget/RecyclerView$j;

    .line 22
    .line 23
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setChildDrawingOrderCallback(Landroidx/recyclerview/widget/RecyclerView$j;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public m(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    .line 1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 2
    .line 3
    if-ne v0, p1, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    if-eqz v0, :cond_1

    .line 7
    .line 8
    invoke-direct {p0}, Landroidx/recyclerview/widget/j;->q()V

    .line 9
    .line 10
    .line 11
    :cond_1
    iput-object p1, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 12
    .line 13
    if-eqz p1, :cond_2

    .line 14
    .line 15
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    sget v0, Lk0/b;->f:I

    .line 20
    .line 21
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    iput v0, p0, Landroidx/recyclerview/widget/j;->f:F

    .line 26
    .line 27
    sget v0, Lk0/b;->e:I

    .line 28
    .line 29
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    iput p1, p0, Landroidx/recyclerview/widget/j;->g:F

    .line 34
    .line 35
    invoke-direct {p0}, Landroidx/recyclerview/widget/j;->G()V

    .line 36
    .line 37
    .line 38
    :cond_2
    :goto_0
    return-void
.end method

.method public final n(Landroidx/recyclerview/widget/RecyclerView$c0;I)I
    .locals 7

    .line 1
    and-int/lit8 v0, p2, 0xc

    .line 2
    .line 3
    if-eqz v0, :cond_3

    .line 4
    .line 5
    iget v0, p0, Landroidx/recyclerview/widget/j;->h:F

    .line 6
    .line 7
    const/4 v1, 0x4

    .line 8
    const/16 v2, 0x8

    .line 9
    .line 10
    const/4 v3, 0x0

    .line 11
    cmpl-float v0, v0, v3

    .line 12
    .line 13
    if-lez v0, :cond_0

    .line 14
    .line 15
    const/16 v0, 0x8

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    const/4 v0, 0x4

    .line 19
    :goto_0
    iget-object v4, p0, Landroidx/recyclerview/widget/j;->t:Landroid/view/VelocityTracker;

    .line 20
    .line 21
    if-eqz v4, :cond_2

    .line 22
    .line 23
    iget v5, p0, Landroidx/recyclerview/widget/j;->l:I

    .line 24
    .line 25
    const/4 v6, -0x1

    .line 26
    if-le v5, v6, :cond_2

    .line 27
    .line 28
    iget-object v5, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 29
    .line 30
    iget v6, p0, Landroidx/recyclerview/widget/j;->g:F

    .line 31
    .line 32
    invoke-virtual {v5, v6}, Landroidx/recyclerview/widget/j$f;->n(F)F

    .line 33
    .line 34
    .line 35
    move-result v5

    .line 36
    const/16 v6, 0x3e8

    .line 37
    .line 38
    invoke-virtual {v4, v6, v5}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 39
    .line 40
    .line 41
    iget-object v4, p0, Landroidx/recyclerview/widget/j;->t:Landroid/view/VelocityTracker;

    .line 42
    .line 43
    iget v5, p0, Landroidx/recyclerview/widget/j;->l:I

    .line 44
    .line 45
    invoke-virtual {v4, v5}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    .line 46
    .line 47
    .line 48
    move-result v4

    .line 49
    iget-object v5, p0, Landroidx/recyclerview/widget/j;->t:Landroid/view/VelocityTracker;

    .line 50
    .line 51
    iget v6, p0, Landroidx/recyclerview/widget/j;->l:I

    .line 52
    .line 53
    invoke-virtual {v5, v6}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    .line 54
    .line 55
    .line 56
    move-result v5

    .line 57
    cmpl-float v3, v4, v3

    .line 58
    .line 59
    if-lez v3, :cond_1

    .line 60
    .line 61
    const/16 v1, 0x8

    .line 62
    .line 63
    :cond_1
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    .line 64
    .line 65
    .line 66
    move-result v2

    .line 67
    and-int v3, v1, p2

    .line 68
    .line 69
    if-eqz v3, :cond_2

    .line 70
    .line 71
    if-ne v0, v1, :cond_2

    .line 72
    .line 73
    iget-object v3, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 74
    .line 75
    iget v4, p0, Landroidx/recyclerview/widget/j;->f:F

    .line 76
    .line 77
    invoke-virtual {v3, v4}, Landroidx/recyclerview/widget/j$f;->l(F)F

    .line 78
    .line 79
    .line 80
    move-result v3

    .line 81
    cmpl-float v3, v2, v3

    .line 82
    .line 83
    if-ltz v3, :cond_2

    .line 84
    .line 85
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    .line 86
    .line 87
    .line 88
    move-result v3

    .line 89
    cmpl-float v2, v2, v3

    .line 90
    .line 91
    if-lez v2, :cond_2

    .line 92
    .line 93
    return v1

    .line 94
    :cond_2
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 95
    .line 96
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    .line 97
    .line 98
    .line 99
    move-result v1

    .line 100
    int-to-float v1, v1

    .line 101
    iget-object v2, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 102
    .line 103
    invoke-virtual {v2, p1}, Landroidx/recyclerview/widget/j$f;->m(Landroidx/recyclerview/widget/RecyclerView$c0;)F

    .line 104
    .line 105
    .line 106
    move-result p1

    .line 107
    mul-float v1, v1, p1

    .line 108
    .line 109
    and-int p1, p2, v0

    .line 110
    .line 111
    if-eqz p1, :cond_3

    .line 112
    .line 113
    iget p1, p0, Landroidx/recyclerview/widget/j;->h:F

    .line 114
    .line 115
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    .line 116
    .line 117
    .line 118
    move-result p1

    .line 119
    cmpl-float p1, p1, v1

    .line 120
    .line 121
    if-lez p1, :cond_3

    .line 122
    .line 123
    return v0

    .line 124
    :cond_3
    const/4 p1, 0x0

    .line 125
    return p1
.end method

.method public o(ILandroid/view/MotionEvent;I)V
    .locals 8

    .line 1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 2
    .line 3
    if-nez v0, :cond_9

    .line 4
    .line 5
    const/4 v0, 0x2

    .line 6
    if-ne p1, v0, :cond_9

    .line 7
    .line 8
    iget p1, p0, Landroidx/recyclerview/widget/j;->n:I

    .line 9
    .line 10
    if-eq p1, v0, :cond_9

    .line 11
    .line 12
    iget-object p1, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 13
    .line 14
    invoke-virtual {p1}, Landroidx/recyclerview/widget/j$f;->q()Z

    .line 15
    .line 16
    .line 17
    move-result p1

    .line 18
    if-nez p1, :cond_0

    .line 19
    .line 20
    goto/16 :goto_0

    .line 21
    .line 22
    :cond_0
    iget-object p1, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 23
    .line 24
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getScrollState()I

    .line 25
    .line 26
    .line 27
    move-result p1

    .line 28
    const/4 v1, 0x1

    .line 29
    if-ne p1, v1, :cond_1

    .line 30
    .line 31
    goto/16 :goto_0

    .line 32
    .line 33
    :cond_1
    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/j;->v(Landroid/view/MotionEvent;)Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    if-nez p1, :cond_2

    .line 38
    .line 39
    goto/16 :goto_0

    .line 40
    .line 41
    :cond_2
    iget-object v2, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 42
    .line 43
    iget-object v3, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 44
    .line 45
    invoke-virtual {v2, v3, p1}, Landroidx/recyclerview/widget/j$f;->f(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$c0;)I

    .line 46
    .line 47
    .line 48
    move-result v2

    .line 49
    const v3, 0xff00

    .line 50
    .line 51
    .line 52
    and-int/2addr v2, v3

    .line 53
    shr-int/lit8 v2, v2, 0x8

    .line 54
    .line 55
    if-nez v2, :cond_3

    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_3
    invoke-virtual {p2, p3}, Landroid/view/MotionEvent;->getX(I)F

    .line 59
    .line 60
    .line 61
    move-result v3

    .line 62
    invoke-virtual {p2, p3}, Landroid/view/MotionEvent;->getY(I)F

    .line 63
    .line 64
    .line 65
    move-result p3

    .line 66
    iget v4, p0, Landroidx/recyclerview/widget/j;->d:F

    .line 67
    .line 68
    sub-float/2addr v3, v4

    .line 69
    iget v4, p0, Landroidx/recyclerview/widget/j;->e:F

    .line 70
    .line 71
    sub-float/2addr p3, v4

    .line 72
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    .line 73
    .line 74
    .line 75
    move-result v4

    .line 76
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    .line 77
    .line 78
    .line 79
    move-result v5

    .line 80
    iget v6, p0, Landroidx/recyclerview/widget/j;->q:I

    .line 81
    .line 82
    int-to-float v7, v6

    .line 83
    cmpg-float v7, v4, v7

    .line 84
    .line 85
    if-gez v7, :cond_4

    .line 86
    .line 87
    int-to-float v6, v6

    .line 88
    cmpg-float v6, v5, v6

    .line 89
    .line 90
    if-gez v6, :cond_4

    .line 91
    .line 92
    goto :goto_0

    .line 93
    :cond_4
    const/4 v6, 0x0

    .line 94
    cmpl-float v4, v4, v5

    .line 95
    .line 96
    if-lez v4, :cond_6

    .line 97
    .line 98
    cmpg-float p3, v3, v6

    .line 99
    .line 100
    if-gez p3, :cond_5

    .line 101
    .line 102
    and-int/lit8 p3, v2, 0x4

    .line 103
    .line 104
    if-nez p3, :cond_5

    .line 105
    .line 106
    goto :goto_0

    .line 107
    :cond_5
    cmpl-float p3, v3, v6

    .line 108
    .line 109
    if-lez p3, :cond_8

    .line 110
    .line 111
    and-int/lit8 p3, v2, 0x8

    .line 112
    .line 113
    if-nez p3, :cond_8

    .line 114
    .line 115
    goto :goto_0

    .line 116
    :cond_6
    cmpg-float v3, p3, v6

    .line 117
    .line 118
    if-gez v3, :cond_7

    .line 119
    .line 120
    and-int/lit8 v3, v2, 0x1

    .line 121
    .line 122
    if-nez v3, :cond_7

    .line 123
    .line 124
    goto :goto_0

    .line 125
    :cond_7
    cmpl-float p3, p3, v6

    .line 126
    .line 127
    if-lez p3, :cond_8

    .line 128
    .line 129
    and-int/lit8 p3, v2, 0x2

    .line 130
    .line 131
    if-nez p3, :cond_8

    .line 132
    .line 133
    goto :goto_0

    .line 134
    :cond_8
    iput v6, p0, Landroidx/recyclerview/widget/j;->i:F

    .line 135
    .line 136
    iput v6, p0, Landroidx/recyclerview/widget/j;->h:F

    .line 137
    .line 138
    const/4 p3, 0x0

    .line 139
    invoke-virtual {p2, p3}, Landroid/view/MotionEvent;->getPointerId(I)I

    .line 140
    .line 141
    .line 142
    move-result p2

    .line 143
    iput p2, p0, Landroidx/recyclerview/widget/j;->l:I

    .line 144
    .line 145
    invoke-virtual {p0, p1, v1}, Landroidx/recyclerview/widget/j;->F(Landroidx/recyclerview/widget/RecyclerView$c0;I)V

    .line 146
    .line 147
    .line 148
    :cond_9
    :goto_0
    return-void
.end method

.method public final p(Landroidx/recyclerview/widget/RecyclerView$c0;I)I
    .locals 7

    .line 1
    and-int/lit8 v0, p2, 0x3

    .line 2
    .line 3
    if-eqz v0, :cond_3

    .line 4
    .line 5
    iget v0, p0, Landroidx/recyclerview/widget/j;->i:F

    .line 6
    .line 7
    const/4 v1, 0x1

    .line 8
    const/4 v2, 0x2

    .line 9
    const/4 v3, 0x0

    .line 10
    cmpl-float v0, v0, v3

    .line 11
    .line 12
    if-lez v0, :cond_0

    .line 13
    .line 14
    const/4 v0, 0x2

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const/4 v0, 0x1

    .line 17
    :goto_0
    iget-object v4, p0, Landroidx/recyclerview/widget/j;->t:Landroid/view/VelocityTracker;

    .line 18
    .line 19
    if-eqz v4, :cond_2

    .line 20
    .line 21
    iget v5, p0, Landroidx/recyclerview/widget/j;->l:I

    .line 22
    .line 23
    const/4 v6, -0x1

    .line 24
    if-le v5, v6, :cond_2

    .line 25
    .line 26
    iget-object v5, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 27
    .line 28
    iget v6, p0, Landroidx/recyclerview/widget/j;->g:F

    .line 29
    .line 30
    invoke-virtual {v5, v6}, Landroidx/recyclerview/widget/j$f;->n(F)F

    .line 31
    .line 32
    .line 33
    move-result v5

    .line 34
    const/16 v6, 0x3e8

    .line 35
    .line 36
    invoke-virtual {v4, v6, v5}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 37
    .line 38
    .line 39
    iget-object v4, p0, Landroidx/recyclerview/widget/j;->t:Landroid/view/VelocityTracker;

    .line 40
    .line 41
    iget v5, p0, Landroidx/recyclerview/widget/j;->l:I

    .line 42
    .line 43
    invoke-virtual {v4, v5}, Landroid/view/VelocityTracker;->getXVelocity(I)F

    .line 44
    .line 45
    .line 46
    move-result v4

    .line 47
    iget-object v5, p0, Landroidx/recyclerview/widget/j;->t:Landroid/view/VelocityTracker;

    .line 48
    .line 49
    iget v6, p0, Landroidx/recyclerview/widget/j;->l:I

    .line 50
    .line 51
    invoke-virtual {v5, v6}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    .line 52
    .line 53
    .line 54
    move-result v5

    .line 55
    cmpl-float v3, v5, v3

    .line 56
    .line 57
    if-lez v3, :cond_1

    .line 58
    .line 59
    const/4 v1, 0x2

    .line 60
    :cond_1
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    .line 61
    .line 62
    .line 63
    move-result v2

    .line 64
    and-int v3, v1, p2

    .line 65
    .line 66
    if-eqz v3, :cond_2

    .line 67
    .line 68
    if-ne v1, v0, :cond_2

    .line 69
    .line 70
    iget-object v3, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 71
    .line 72
    iget v5, p0, Landroidx/recyclerview/widget/j;->f:F

    .line 73
    .line 74
    invoke-virtual {v3, v5}, Landroidx/recyclerview/widget/j$f;->l(F)F

    .line 75
    .line 76
    .line 77
    move-result v3

    .line 78
    cmpl-float v3, v2, v3

    .line 79
    .line 80
    if-ltz v3, :cond_2

    .line 81
    .line 82
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    .line 83
    .line 84
    .line 85
    move-result v3

    .line 86
    cmpl-float v2, v2, v3

    .line 87
    .line 88
    if-lez v2, :cond_2

    .line 89
    .line 90
    return v1

    .line 91
    :cond_2
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 92
    .line 93
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    .line 94
    .line 95
    .line 96
    move-result v1

    .line 97
    int-to-float v1, v1

    .line 98
    iget-object v2, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 99
    .line 100
    invoke-virtual {v2, p1}, Landroidx/recyclerview/widget/j$f;->m(Landroidx/recyclerview/widget/RecyclerView$c0;)F

    .line 101
    .line 102
    .line 103
    move-result p1

    .line 104
    mul-float v1, v1, p1

    .line 105
    .line 106
    and-int p1, p2, v0

    .line 107
    .line 108
    if-eqz p1, :cond_3

    .line 109
    .line 110
    iget p1, p0, Landroidx/recyclerview/widget/j;->i:F

    .line 111
    .line 112
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    .line 113
    .line 114
    .line 115
    move-result p1

    .line 116
    cmpl-float p1, p1, v1

    .line 117
    .line 118
    if-lez p1, :cond_3

    .line 119
    .line 120
    return v0

    .line 121
    :cond_3
    const/4 p1, 0x0

    .line 122
    return p1
.end method

.method public r(Landroidx/recyclerview/widget/RecyclerView$c0;Z)V
    .locals 3

    .line 1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->p:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    add-int/lit8 v0, v0, -0x1

    .line 8
    .line 9
    :goto_0
    if-ltz v0, :cond_2

    .line 10
    .line 11
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->p:Ljava/util/List;

    .line 12
    .line 13
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    check-cast v1, Landroidx/recyclerview/widget/j$h;

    .line 18
    .line 19
    iget-object v2, v1, Landroidx/recyclerview/widget/j$h;->e:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 20
    .line 21
    if-ne v2, p1, :cond_1

    .line 22
    .line 23
    iget-boolean p1, v1, Landroidx/recyclerview/widget/j$h;->l:Z

    .line 24
    .line 25
    or-int/2addr p1, p2

    .line 26
    iput-boolean p1, v1, Landroidx/recyclerview/widget/j$h;->l:Z

    .line 27
    .line 28
    iget-boolean p1, v1, Landroidx/recyclerview/widget/j$h;->m:Z

    .line 29
    .line 30
    if-nez p1, :cond_0

    .line 31
    .line 32
    invoke-virtual {v1}, Landroidx/recyclerview/widget/j$h;->a()V

    .line 33
    .line 34
    .line 35
    :cond_0
    iget-object p1, p0, Landroidx/recyclerview/widget/j;->p:Ljava/util/List;

    .line 36
    .line 37
    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :cond_1
    add-int/lit8 v0, v0, -0x1

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_2
    return-void
.end method

.method public s(Landroid/view/MotionEvent;)Landroidx/recyclerview/widget/j$h;
    .locals 4

    .line 1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->p:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    return-object v1

    .line 11
    :cond_0
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/j;->t(Landroid/view/MotionEvent;)Landroid/view/View;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->p:Ljava/util/List;

    .line 16
    .line 17
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    add-int/lit8 v0, v0, -0x1

    .line 22
    .line 23
    :goto_0
    if-ltz v0, :cond_2

    .line 24
    .line 25
    iget-object v2, p0, Landroidx/recyclerview/widget/j;->p:Ljava/util/List;

    .line 26
    .line 27
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    check-cast v2, Landroidx/recyclerview/widget/j$h;

    .line 32
    .line 33
    iget-object v3, v2, Landroidx/recyclerview/widget/j$h;->e:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 34
    .line 35
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 36
    .line 37
    if-ne v3, p1, :cond_1

    .line 38
    .line 39
    return-object v2

    .line 40
    :cond_1
    add-int/lit8 v0, v0, -0x1

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_2
    return-object v1
.end method

.method public t(Landroid/view/MotionEvent;)Landroid/view/View;
    .locals 5

    .line 1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 10
    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    iget-object v1, v1, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 14
    .line 15
    iget v2, p0, Landroidx/recyclerview/widget/j;->j:F

    .line 16
    .line 17
    iget v3, p0, Landroidx/recyclerview/widget/j;->h:F

    .line 18
    .line 19
    add-float/2addr v2, v3

    .line 20
    iget v3, p0, Landroidx/recyclerview/widget/j;->k:F

    .line 21
    .line 22
    iget v4, p0, Landroidx/recyclerview/widget/j;->i:F

    .line 23
    .line 24
    add-float/2addr v3, v4

    .line 25
    invoke-static {v1, v0, p1, v2, v3}, Landroidx/recyclerview/widget/j;->y(Landroid/view/View;FFFF)Z

    .line 26
    .line 27
    .line 28
    move-result v2

    .line 29
    if-eqz v2, :cond_0

    .line 30
    .line 31
    return-object v1

    .line 32
    :cond_0
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->p:Ljava/util/List;

    .line 33
    .line 34
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    add-int/lit8 v1, v1, -0x1

    .line 39
    .line 40
    :goto_0
    if-ltz v1, :cond_2

    .line 41
    .line 42
    iget-object v2, p0, Landroidx/recyclerview/widget/j;->p:Ljava/util/List;

    .line 43
    .line 44
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object v2

    .line 48
    check-cast v2, Landroidx/recyclerview/widget/j$h;

    .line 49
    .line 50
    iget-object v3, v2, Landroidx/recyclerview/widget/j$h;->e:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 51
    .line 52
    iget-object v3, v3, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 53
    .line 54
    iget v4, v2, Landroidx/recyclerview/widget/j$h;->j:F

    .line 55
    .line 56
    iget v2, v2, Landroidx/recyclerview/widget/j$h;->k:F

    .line 57
    .line 58
    invoke-static {v3, v0, p1, v4, v2}, Landroidx/recyclerview/widget/j;->y(Landroid/view/View;FFFF)Z

    .line 59
    .line 60
    .line 61
    move-result v2

    .line 62
    if-eqz v2, :cond_1

    .line 63
    .line 64
    return-object v3

    .line 65
    :cond_1
    add-int/lit8 v1, v1, -0x1

    .line 66
    .line 67
    goto :goto_0

    .line 68
    :cond_2
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 69
    .line 70
    invoke-virtual {v1, v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->V(FF)Landroid/view/View;

    .line 71
    .line 72
    .line 73
    move-result-object p1

    .line 74
    return-object p1
.end method

.method public final u(Landroidx/recyclerview/widget/RecyclerView$c0;)Ljava/util/List;
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Landroidx/recyclerview/widget/j;->u:Ljava/util/List;

    .line 6
    .line 7
    if-nez v2, :cond_0

    .line 8
    .line 9
    new-instance v2, Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object v2, v0, Landroidx/recyclerview/widget/j;->u:Ljava/util/List;

    .line 15
    .line 16
    new-instance v2, Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object v2, v0, Landroidx/recyclerview/widget/j;->v:Ljava/util/List;

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 25
    .line 26
    .line 27
    iget-object v2, v0, Landroidx/recyclerview/widget/j;->v:Ljava/util/List;

    .line 28
    .line 29
    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 30
    .line 31
    .line 32
    :goto_0
    iget-object v2, v0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 33
    .line 34
    invoke-virtual {v2}, Landroidx/recyclerview/widget/j$f;->h()I

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    iget v3, v0, Landroidx/recyclerview/widget/j;->j:F

    .line 39
    .line 40
    iget v4, v0, Landroidx/recyclerview/widget/j;->h:F

    .line 41
    .line 42
    add-float/2addr v3, v4

    .line 43
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    .line 44
    .line 45
    .line 46
    move-result v3

    .line 47
    sub-int/2addr v3, v2

    .line 48
    iget v4, v0, Landroidx/recyclerview/widget/j;->k:F

    .line 49
    .line 50
    iget v5, v0, Landroidx/recyclerview/widget/j;->i:F

    .line 51
    .line 52
    add-float/2addr v4, v5

    .line 53
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    .line 54
    .line 55
    .line 56
    move-result v4

    .line 57
    sub-int/2addr v4, v2

    .line 58
    iget-object v5, v1, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 59
    .line 60
    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    .line 61
    .line 62
    .line 63
    move-result v5

    .line 64
    add-int/2addr v5, v3

    .line 65
    mul-int/lit8 v2, v2, 0x2

    .line 66
    .line 67
    add-int/2addr v5, v2

    .line 68
    iget-object v6, v1, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 69
    .line 70
    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    .line 71
    .line 72
    .line 73
    move-result v6

    .line 74
    add-int/2addr v6, v4

    .line 75
    add-int/2addr v6, v2

    .line 76
    add-int v2, v3, v5

    .line 77
    .line 78
    div-int/lit8 v2, v2, 0x2

    .line 79
    .line 80
    add-int v7, v4, v6

    .line 81
    .line 82
    div-int/lit8 v7, v7, 0x2

    .line 83
    .line 84
    iget-object v8, v0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 85
    .line 86
    invoke-virtual {v8}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$o;

    .line 87
    .line 88
    .line 89
    move-result-object v8

    .line 90
    invoke-virtual {v8}, Landroidx/recyclerview/widget/RecyclerView$o;->K()I

    .line 91
    .line 92
    .line 93
    move-result v9

    .line 94
    const/4 v11, 0x0

    .line 95
    :goto_1
    if-ge v11, v9, :cond_5

    .line 96
    .line 97
    invoke-virtual {v8, v11}, Landroidx/recyclerview/widget/RecyclerView$o;->J(I)Landroid/view/View;

    .line 98
    .line 99
    .line 100
    move-result-object v12

    .line 101
    iget-object v13, v1, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 102
    .line 103
    if-ne v12, v13, :cond_1

    .line 104
    .line 105
    goto/16 :goto_3

    .line 106
    .line 107
    :cond_1
    invoke-virtual {v12}, Landroid/view/View;->getBottom()I

    .line 108
    .line 109
    .line 110
    move-result v13

    .line 111
    if-lt v13, v4, :cond_4

    .line 112
    .line 113
    invoke-virtual {v12}, Landroid/view/View;->getTop()I

    .line 114
    .line 115
    .line 116
    move-result v13

    .line 117
    if-gt v13, v6, :cond_4

    .line 118
    .line 119
    invoke-virtual {v12}, Landroid/view/View;->getRight()I

    .line 120
    .line 121
    .line 122
    move-result v13

    .line 123
    if-lt v13, v3, :cond_4

    .line 124
    .line 125
    invoke-virtual {v12}, Landroid/view/View;->getLeft()I

    .line 126
    .line 127
    .line 128
    move-result v13

    .line 129
    if-le v13, v5, :cond_2

    .line 130
    .line 131
    goto :goto_3

    .line 132
    :cond_2
    iget-object v13, v0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 133
    .line 134
    invoke-virtual {v13, v12}, Landroidx/recyclerview/widget/RecyclerView;->k0(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 135
    .line 136
    .line 137
    move-result-object v13

    .line 138
    iget-object v14, v0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 139
    .line 140
    iget-object v15, v0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 141
    .line 142
    iget-object v10, v0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 143
    .line 144
    invoke-virtual {v14, v15, v10, v13}, Landroidx/recyclerview/widget/j$f;->a(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$c0;Landroidx/recyclerview/widget/RecyclerView$c0;)Z

    .line 145
    .line 146
    .line 147
    move-result v10

    .line 148
    if-eqz v10, :cond_4

    .line 149
    .line 150
    invoke-virtual {v12}, Landroid/view/View;->getLeft()I

    .line 151
    .line 152
    .line 153
    move-result v10

    .line 154
    invoke-virtual {v12}, Landroid/view/View;->getRight()I

    .line 155
    .line 156
    .line 157
    move-result v14

    .line 158
    add-int/2addr v10, v14

    .line 159
    div-int/lit8 v10, v10, 0x2

    .line 160
    .line 161
    sub-int v10, v2, v10

    .line 162
    .line 163
    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    .line 164
    .line 165
    .line 166
    move-result v10

    .line 167
    invoke-virtual {v12}, Landroid/view/View;->getTop()I

    .line 168
    .line 169
    .line 170
    move-result v14

    .line 171
    invoke-virtual {v12}, Landroid/view/View;->getBottom()I

    .line 172
    .line 173
    .line 174
    move-result v12

    .line 175
    add-int/2addr v14, v12

    .line 176
    div-int/lit8 v14, v14, 0x2

    .line 177
    .line 178
    sub-int v12, v7, v14

    .line 179
    .line 180
    invoke-static {v12}, Ljava/lang/Math;->abs(I)I

    .line 181
    .line 182
    .line 183
    move-result v12

    .line 184
    mul-int v10, v10, v10

    .line 185
    .line 186
    mul-int v12, v12, v12

    .line 187
    .line 188
    add-int/2addr v10, v12

    .line 189
    iget-object v12, v0, Landroidx/recyclerview/widget/j;->u:Ljava/util/List;

    .line 190
    .line 191
    invoke-interface {v12}, Ljava/util/List;->size()I

    .line 192
    .line 193
    .line 194
    move-result v12

    .line 195
    const/4 v14, 0x0

    .line 196
    const/4 v15, 0x0

    .line 197
    :goto_2
    if-ge v14, v12, :cond_3

    .line 198
    .line 199
    iget-object v1, v0, Landroidx/recyclerview/widget/j;->v:Ljava/util/List;

    .line 200
    .line 201
    invoke-interface {v1, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 202
    .line 203
    .line 204
    move-result-object v1

    .line 205
    check-cast v1, Ljava/lang/Integer;

    .line 206
    .line 207
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 208
    .line 209
    .line 210
    move-result v1

    .line 211
    if-le v10, v1, :cond_3

    .line 212
    .line 213
    add-int/lit8 v15, v15, 0x1

    .line 214
    .line 215
    add-int/lit8 v14, v14, 0x1

    .line 216
    .line 217
    move-object/from16 v1, p1

    .line 218
    .line 219
    goto :goto_2

    .line 220
    :cond_3
    iget-object v1, v0, Landroidx/recyclerview/widget/j;->u:Ljava/util/List;

    .line 221
    .line 222
    invoke-interface {v1, v15, v13}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 223
    .line 224
    .line 225
    iget-object v1, v0, Landroidx/recyclerview/widget/j;->v:Ljava/util/List;

    .line 226
    .line 227
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 228
    .line 229
    .line 230
    move-result-object v10

    .line 231
    invoke-interface {v1, v15, v10}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 232
    .line 233
    .line 234
    :cond_4
    :goto_3
    add-int/lit8 v11, v11, 0x1

    .line 235
    .line 236
    move-object/from16 v1, p1

    .line 237
    .line 238
    goto/16 :goto_1

    .line 239
    .line 240
    :cond_5
    iget-object v1, v0, Landroidx/recyclerview/widget/j;->u:Ljava/util/List;

    .line 241
    .line 242
    return-object v1
.end method

.method public final v(Landroid/view/MotionEvent;)Landroidx/recyclerview/widget/RecyclerView$c0;
    .locals 6

    .line 1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$o;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget v1, p0, Landroidx/recyclerview/widget/j;->l:I

    .line 8
    .line 9
    const/4 v2, -0x1

    .line 10
    const/4 v3, 0x0

    .line 11
    if-ne v1, v2, :cond_0

    .line 12
    .line 13
    return-object v3

    .line 14
    :cond_0
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    iget v4, p0, Landroidx/recyclerview/widget/j;->d:F

    .line 23
    .line 24
    sub-float/2addr v2, v4

    .line 25
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    iget v4, p0, Landroidx/recyclerview/widget/j;->e:F

    .line 30
    .line 31
    sub-float/2addr v1, v4

    .line 32
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    iget v4, p0, Landroidx/recyclerview/widget/j;->q:I

    .line 41
    .line 42
    int-to-float v5, v4

    .line 43
    cmpg-float v5, v2, v5

    .line 44
    .line 45
    if-gez v5, :cond_1

    .line 46
    .line 47
    int-to-float v4, v4

    .line 48
    cmpg-float v4, v1, v4

    .line 49
    .line 50
    if-gez v4, :cond_1

    .line 51
    .line 52
    return-object v3

    .line 53
    :cond_1
    cmpl-float v4, v2, v1

    .line 54
    .line 55
    if-lez v4, :cond_2

    .line 56
    .line 57
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->l()Z

    .line 58
    .line 59
    .line 60
    move-result v4

    .line 61
    if-eqz v4, :cond_2

    .line 62
    .line 63
    return-object v3

    .line 64
    :cond_2
    cmpl-float v1, v1, v2

    .line 65
    .line 66
    if-lez v1, :cond_3

    .line 67
    .line 68
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$o;->m()Z

    .line 69
    .line 70
    .line 71
    move-result v0

    .line 72
    if-eqz v0, :cond_3

    .line 73
    .line 74
    return-object v3

    .line 75
    :cond_3
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/j;->t(Landroid/view/MotionEvent;)Landroid/view/View;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    if-nez p1, :cond_4

    .line 80
    .line 81
    return-object v3

    .line 82
    :cond_4
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 83
    .line 84
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->k0(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    return-object p1
.end method

.method public final w([F)V
    .locals 3

    .line 1
    iget v0, p0, Landroidx/recyclerview/widget/j;->o:I

    .line 2
    .line 3
    and-int/lit8 v0, v0, 0xc

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    iget v0, p0, Landroidx/recyclerview/widget/j;->j:F

    .line 9
    .line 10
    iget v2, p0, Landroidx/recyclerview/widget/j;->h:F

    .line 11
    .line 12
    add-float/2addr v0, v2

    .line 13
    iget-object v2, p0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 14
    .line 15
    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 16
    .line 17
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    int-to-float v2, v2

    .line 22
    sub-float/2addr v0, v2

    .line 23
    aput v0, p1, v1

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 27
    .line 28
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 29
    .line 30
    invoke-virtual {v0}, Landroid/view/View;->getTranslationX()F

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    aput v0, p1, v1

    .line 35
    .line 36
    :goto_0
    iget v0, p0, Landroidx/recyclerview/widget/j;->o:I

    .line 37
    .line 38
    and-int/lit8 v0, v0, 0x3

    .line 39
    .line 40
    const/4 v1, 0x1

    .line 41
    if-eqz v0, :cond_1

    .line 42
    .line 43
    iget v0, p0, Landroidx/recyclerview/widget/j;->k:F

    .line 44
    .line 45
    iget v2, p0, Landroidx/recyclerview/widget/j;->i:F

    .line 46
    .line 47
    add-float/2addr v0, v2

    .line 48
    iget-object v2, p0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 49
    .line 50
    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 51
    .line 52
    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    .line 53
    .line 54
    .line 55
    move-result v2

    .line 56
    int-to-float v2, v2

    .line 57
    sub-float/2addr v0, v2

    .line 58
    aput v0, p1, v1

    .line 59
    .line 60
    return-void

    .line 61
    :cond_1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->c:Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 62
    .line 63
    iget-object v0, v0, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 64
    .line 65
    invoke-virtual {v0}, Landroid/view/View;->getTranslationY()F

    .line 66
    .line 67
    .line 68
    move-result v0

    .line 69
    aput v0, p1, v1

    .line 70
    .line 71
    return-void
.end method

.method public x()Z
    .locals 4

    .line 1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->p:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    const/4 v2, 0x0

    .line 9
    :goto_0
    if-ge v2, v0, :cond_1

    .line 10
    .line 11
    iget-object v3, p0, Landroidx/recyclerview/widget/j;->p:Ljava/util/List;

    .line 12
    .line 13
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    check-cast v3, Landroidx/recyclerview/widget/j$h;

    .line 18
    .line 19
    iget-boolean v3, v3, Landroidx/recyclerview/widget/j$h;->m:Z

    .line 20
    .line 21
    if-nez v3, :cond_0

    .line 22
    .line 23
    const/4 v0, 0x1

    .line 24
    return v0

    .line 25
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_1
    return v1
.end method

.method public z(Landroidx/recyclerview/widget/RecyclerView$c0;)V
    .locals 10

    .line 1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/View;->isLayoutRequested()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    goto/16 :goto_0

    .line 10
    .line 11
    :cond_0
    iget v0, p0, Landroidx/recyclerview/widget/j;->n:I

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    if-eq v0, v1, :cond_1

    .line 15
    .line 16
    goto/16 :goto_0

    .line 17
    .line 18
    :cond_1
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 19
    .line 20
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/j$f;->j(Landroidx/recyclerview/widget/RecyclerView$c0;)F

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    iget v1, p0, Landroidx/recyclerview/widget/j;->j:F

    .line 25
    .line 26
    iget v2, p0, Landroidx/recyclerview/widget/j;->h:F

    .line 27
    .line 28
    add-float/2addr v1, v2

    .line 29
    float-to-int v8, v1

    .line 30
    iget v1, p0, Landroidx/recyclerview/widget/j;->k:F

    .line 31
    .line 32
    iget v2, p0, Landroidx/recyclerview/widget/j;->i:F

    .line 33
    .line 34
    add-float/2addr v1, v2

    .line 35
    float-to-int v9, v1

    .line 36
    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 37
    .line 38
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    sub-int v1, v9, v1

    .line 43
    .line 44
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    int-to-float v1, v1

    .line 49
    iget-object v2, p1, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 50
    .line 51
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    .line 52
    .line 53
    .line 54
    move-result v2

    .line 55
    int-to-float v2, v2

    .line 56
    mul-float v2, v2, v0

    .line 57
    .line 58
    cmpg-float v1, v1, v2

    .line 59
    .line 60
    if-gez v1, :cond_2

    .line 61
    .line 62
    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 63
    .line 64
    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    .line 65
    .line 66
    .line 67
    move-result v1

    .line 68
    sub-int v1, v8, v1

    .line 69
    .line 70
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    .line 71
    .line 72
    .line 73
    move-result v1

    .line 74
    int-to-float v1, v1

    .line 75
    iget-object v2, p1, Landroidx/recyclerview/widget/RecyclerView$c0;->a:Landroid/view/View;

    .line 76
    .line 77
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    .line 78
    .line 79
    .line 80
    move-result v2

    .line 81
    int-to-float v2, v2

    .line 82
    mul-float v2, v2, v0

    .line 83
    .line 84
    cmpg-float v0, v1, v2

    .line 85
    .line 86
    if-gez v0, :cond_2

    .line 87
    .line 88
    goto :goto_0

    .line 89
    :cond_2
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/j;->u(Landroidx/recyclerview/widget/RecyclerView$c0;)Ljava/util/List;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 94
    .line 95
    .line 96
    move-result v1

    .line 97
    if-nez v1, :cond_3

    .line 98
    .line 99
    goto :goto_0

    .line 100
    :cond_3
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 101
    .line 102
    invoke-virtual {v1, p1, v0, v8, v9}, Landroidx/recyclerview/widget/j$f;->b(Landroidx/recyclerview/widget/RecyclerView$c0;Ljava/util/List;II)Landroidx/recyclerview/widget/RecyclerView$c0;

    .line 103
    .line 104
    .line 105
    move-result-object v6

    .line 106
    if-nez v6, :cond_4

    .line 107
    .line 108
    iget-object p1, p0, Landroidx/recyclerview/widget/j;->u:Ljava/util/List;

    .line 109
    .line 110
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 111
    .line 112
    .line 113
    iget-object p1, p0, Landroidx/recyclerview/widget/j;->v:Ljava/util/List;

    .line 114
    .line 115
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 116
    .line 117
    .line 118
    return-void

    .line 119
    :cond_4
    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView$c0;->j()I

    .line 120
    .line 121
    .line 122
    move-result v7

    .line 123
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$c0;->j()I

    .line 124
    .line 125
    .line 126
    move-result v5

    .line 127
    iget-object v0, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 128
    .line 129
    iget-object v1, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 130
    .line 131
    invoke-virtual {v0, v1, p1, v6}, Landroidx/recyclerview/widget/j$f;->y(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$c0;Landroidx/recyclerview/widget/RecyclerView$c0;)Z

    .line 132
    .line 133
    .line 134
    move-result v0

    .line 135
    if-eqz v0, :cond_5

    .line 136
    .line 137
    iget-object v2, p0, Landroidx/recyclerview/widget/j;->m:Landroidx/recyclerview/widget/j$f;

    .line 138
    .line 139
    iget-object v3, p0, Landroidx/recyclerview/widget/j;->r:Landroidx/recyclerview/widget/RecyclerView;

    .line 140
    .line 141
    move-object v4, p1

    .line 142
    invoke-virtual/range {v2 .. v9}, Landroidx/recyclerview/widget/j$f;->z(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$c0;ILandroidx/recyclerview/widget/RecyclerView$c0;III)V

    .line 143
    .line 144
    .line 145
    :cond_5
    :goto_0
    return-void
.end method
