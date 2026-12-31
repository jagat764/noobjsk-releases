.class public Ld9/t;
.super Landroidx/lifecycle/x;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# instance fields
.field public final d:Landroidx/lifecycle/l;

.field public e:Landroidx/lifecycle/LiveData;

.field public final f:Landroidx/lifecycle/l;

.field public g:Landroidx/lifecycle/LiveData;

.field public final h:Landroidx/lifecycle/l;

.field public i:Landroidx/lifecycle/LiveData;

.field public final j:Landroidx/lifecycle/l;

.field public k:Landroidx/lifecycle/LiveData;

.field public final l:Lw9/l;

.field public final m:Li9/c;

.field public final n:Li9/d;

.field public final o:Li9/e;

.field public final p:Li9/b;

.field public final q:Li9/a;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Landroidx/lifecycle/x;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroidx/lifecycle/l;

    .line 5
    .line 6
    invoke-direct {v0}, Landroidx/lifecycle/l;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Ld9/t;->d:Landroidx/lifecycle/l;

    .line 10
    .line 11
    iput-object v0, p0, Ld9/t;->e:Landroidx/lifecycle/LiveData;

    .line 12
    .line 13
    new-instance v0, Landroidx/lifecycle/l;

    .line 14
    .line 15
    invoke-direct {v0}, Landroidx/lifecycle/l;-><init>()V

    .line 16
    .line 17
    .line 18
    iput-object v0, p0, Ld9/t;->f:Landroidx/lifecycle/l;

    .line 19
    .line 20
    iput-object v0, p0, Ld9/t;->g:Landroidx/lifecycle/LiveData;

    .line 21
    .line 22
    new-instance v0, Landroidx/lifecycle/l;

    .line 23
    .line 24
    invoke-direct {v0}, Landroidx/lifecycle/l;-><init>()V

    .line 25
    .line 26
    .line 27
    iput-object v0, p0, Ld9/t;->h:Landroidx/lifecycle/l;

    .line 28
    .line 29
    iput-object v0, p0, Ld9/t;->i:Landroidx/lifecycle/LiveData;

    .line 30
    .line 31
    new-instance v0, Landroidx/lifecycle/l;

    .line 32
    .line 33
    invoke-direct {v0}, Landroidx/lifecycle/l;-><init>()V

    .line 34
    .line 35
    .line 36
    iput-object v0, p0, Ld9/t;->j:Landroidx/lifecycle/l;

    .line 37
    .line 38
    iput-object v0, p0, Ld9/t;->k:Landroidx/lifecycle/LiveData;

    .line 39
    .line 40
    invoke-static {}, Lpa/r;->j()Lw9/l;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    iput-object v0, p0, Ld9/t;->l:Lw9/l;

    .line 45
    .line 46
    invoke-interface {v0}, Lw9/l;->P2()Li9/c;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    iput-object v1, p0, Ld9/t;->m:Li9/c;

    .line 51
    .line 52
    invoke-interface {v0}, Lw9/l;->r0()Li9/d;

    .line 53
    .line 54
    .line 55
    move-result-object v1

    .line 56
    iput-object v1, p0, Ld9/t;->n:Li9/d;

    .line 57
    .line 58
    invoke-interface {v0}, Lw9/l;->N2()Li9/e;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    iput-object v1, p0, Ld9/t;->o:Li9/e;

    .line 63
    .line 64
    invoke-interface {v0}, Lw9/l;->X()Li9/b;

    .line 65
    .line 66
    .line 67
    move-result-object v1

    .line 68
    iput-object v1, p0, Ld9/t;->p:Li9/b;

    .line 69
    .line 70
    invoke-interface {v0}, Lw9/l;->E2()Li9/a;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    iput-object v0, p0, Ld9/t;->q:Li9/a;

    .line 75
    .line 76
    return-void
.end method


# virtual methods
.method public j()V
    .locals 2

    .line 1
    iget-object v0, p0, Ld9/t;->h:Landroidx/lifecycle/l;

    .line 2
    .line 3
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public k()Li9/a;
    .locals 1

    .line 1
    iget-object v0, p0, Ld9/t;->q:Li9/a;

    .line 2
    .line 3
    return-object v0
.end method

.method public l()Li9/b;
    .locals 1

    .line 1
    iget-object v0, p0, Ld9/t;->p:Li9/b;

    .line 2
    .line 3
    return-object v0
.end method

.method public m()Li9/c;
    .locals 1

    .line 1
    iget-object v0, p0, Ld9/t;->m:Li9/c;

    .line 2
    .line 3
    return-object v0
.end method

.method public n()Li9/d;
    .locals 1

    .line 1
    iget-object v0, p0, Ld9/t;->n:Li9/d;

    .line 2
    .line 3
    return-object v0
.end method

.method public o()Li9/e;
    .locals 1

    .line 1
    iget-object v0, p0, Ld9/t;->o:Li9/e;

    .line 2
    .line 3
    return-object v0
.end method

.method public p()V
    .locals 2

    .line 1
    iget-object v0, p0, Ld9/t;->d:Landroidx/lifecycle/l;

    .line 2
    .line 3
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public q()V
    .locals 4

    .line 1
    iget-object v0, p0, Ld9/t;->l:Lw9/l;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-interface {v0, v1}, Lw9/l;->x0(Ljava/lang/String;)V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Ld9/t;->l:Lw9/l;

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    invoke-interface {v0, v2}, Lw9/l;->k(I)V

    .line 11
    .line 12
    .line 13
    iget-object v0, p0, Ld9/t;->n:Li9/d;

    .line 14
    .line 15
    const v3, 0xb8ca400

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0, v3}, Li9/d;->i(I)V

    .line 19
    .line 20
    .line 21
    iget-object v0, p0, Ld9/t;->l:Lw9/l;

    .line 22
    .line 23
    iget-object v3, p0, Ld9/t;->n:Li9/d;

    .line 24
    .line 25
    invoke-interface {v0, v3}, Lw9/l;->S1(Li9/d;)V

    .line 26
    .line 27
    .line 28
    iget-object v0, p0, Ld9/t;->l:Lw9/l;

    .line 29
    .line 30
    iget-object v3, p0, Ld9/t;->m:Li9/c;

    .line 31
    .line 32
    invoke-interface {v0, v3}, Lw9/l;->r(Li9/c;)V

    .line 33
    .line 34
    .line 35
    iget-object v0, p0, Ld9/t;->o:Li9/e;

    .line 36
    .line 37
    const v3, 0x260064

    .line 38
    .line 39
    .line 40
    invoke-virtual {v0, v3}, Li9/e;->g(I)V

    .line 41
    .line 42
    .line 43
    iget-object v0, p0, Ld9/t;->l:Lw9/l;

    .line 44
    .line 45
    iget-object v3, p0, Ld9/t;->o:Li9/e;

    .line 46
    .line 47
    invoke-interface {v0, v3}, Lw9/l;->U0(Li9/e;)V

    .line 48
    .line 49
    .line 50
    iget-object v0, p0, Ld9/t;->l:Lw9/l;

    .line 51
    .line 52
    invoke-interface {v0, v1}, Lw9/l;->B1(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    iget-object v0, p0, Ld9/t;->l:Lw9/l;

    .line 56
    .line 57
    const/4 v3, -0x1

    .line 58
    invoke-interface {v0, v3}, Lw9/l;->b0(I)V

    .line 59
    .line 60
    .line 61
    iget-object v0, p0, Ld9/t;->m:Li9/c;

    .line 62
    .line 63
    const v3, 0x19002e

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0, v3}, Li9/c;->g(I)V

    .line 67
    .line 68
    .line 69
    iget-object v0, p0, Ld9/t;->l:Lw9/l;

    .line 70
    .line 71
    iget-object v3, p0, Ld9/t;->m:Li9/c;

    .line 72
    .line 73
    invoke-interface {v0, v3}, Lw9/l;->r(Li9/c;)V

    .line 74
    .line 75
    .line 76
    iget-object v0, p0, Ld9/t;->p:Li9/b;

    .line 77
    .line 78
    invoke-virtual {v0, v2}, Li9/b;->f(I)V

    .line 79
    .line 80
    .line 81
    iget-object v0, p0, Ld9/t;->l:Lw9/l;

    .line 82
    .line 83
    iget-object v3, p0, Ld9/t;->p:Li9/b;

    .line 84
    .line 85
    invoke-interface {v0, v3}, Lw9/l;->e1(Li9/b;)V

    .line 86
    .line 87
    .line 88
    iget-object v0, p0, Ld9/t;->q:Li9/a;

    .line 89
    .line 90
    invoke-virtual {v0, v2}, Li9/a;->f(I)V

    .line 91
    .line 92
    .line 93
    iget-object v0, p0, Ld9/t;->l:Lw9/l;

    .line 94
    .line 95
    iget-object v2, p0, Ld9/t;->q:Li9/a;

    .line 96
    .line 97
    invoke-interface {v0, v2}, Lw9/l;->C1(Li9/a;)V

    .line 98
    .line 99
    .line 100
    iget-object v0, p0, Ld9/t;->l:Lw9/l;

    .line 101
    .line 102
    invoke-interface {v0, v1}, Lw9/l;->W1(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    invoke-static {}, Lw9/n;->e()Lw9/n;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    const/4 v1, 0x1

    .line 110
    invoke-virtual {v0, v1}, Lw9/n;->v(Z)Lw9/n;

    .line 111
    .line 112
    .line 113
    move-result-object v0

    .line 114
    invoke-virtual {v0, v1}, Lw9/n;->w(Z)Lw9/n;

    .line 115
    .line 116
    .line 117
    iget-object v0, p0, Ld9/t;->h:Landroidx/lifecycle/l;

    .line 118
    .line 119
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 120
    .line 121
    invoke-virtual {v0, v1}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 122
    .line 123
    .line 124
    iget-object v0, p0, Ld9/t;->d:Landroidx/lifecycle/l;

    .line 125
    .line 126
    invoke-virtual {v0, v1}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 127
    .line 128
    .line 129
    iget-object v0, p0, Ld9/t;->j:Landroidx/lifecycle/l;

    .line 130
    .line 131
    invoke-virtual {v0, v1}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 132
    .line 133
    .line 134
    invoke-virtual {p0}, Ld9/t;->w()V

    .line 135
    .line 136
    .line 137
    return-void
.end method

.method public r(Li9/a;Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Ld9/t;->q:Li9/a;

    .line 2
    .line 3
    invoke-virtual {p1}, Li9/a;->a()I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    invoke-virtual {v0, p1}, Li9/a;->f(I)V

    .line 8
    .line 9
    .line 10
    iget-object p1, p0, Ld9/t;->l:Lw9/l;

    .line 11
    .line 12
    iget-object v0, p0, Ld9/t;->q:Li9/a;

    .line 13
    .line 14
    invoke-interface {p1, v0}, Lw9/l;->C1(Li9/a;)V

    .line 15
    .line 16
    .line 17
    invoke-static {}, Lw9/n;->e()Lw9/n;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    const/4 v0, 0x1

    .line 22
    invoke-virtual {p1, v0}, Lw9/n;->v(Z)Lw9/n;

    .line 23
    .line 24
    .line 25
    if-eqz p2, :cond_0

    .line 26
    .line 27
    iget-object p1, p0, Ld9/t;->d:Landroidx/lifecycle/l;

    .line 28
    .line 29
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 30
    .line 31
    invoke-virtual {p1, p2}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    :cond_0
    return-void
.end method

.method public s(Li9/b;)V
    .locals 1

    .line 1
    iget-object v0, p0, Ld9/t;->p:Li9/b;

    .line 2
    .line 3
    invoke-virtual {p1}, Li9/b;->b()I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    invoke-virtual {v0, p1}, Li9/b;->f(I)V

    .line 8
    .line 9
    .line 10
    iget-object p1, p0, Ld9/t;->l:Lw9/l;

    .line 11
    .line 12
    iget-object v0, p0, Ld9/t;->p:Li9/b;

    .line 13
    .line 14
    invoke-interface {p1, v0}, Lw9/l;->e1(Li9/b;)V

    .line 15
    .line 16
    .line 17
    invoke-static {}, Lw9/n;->e()Lw9/n;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    const/4 v0, 0x1

    .line 22
    invoke-virtual {p1, v0}, Lw9/n;->v(Z)Lw9/n;

    .line 23
    .line 24
    .line 25
    iget-object p1, p0, Ld9/t;->d:Landroidx/lifecycle/l;

    .line 26
    .line 27
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 28
    .line 29
    invoke-virtual {p1, v0}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public t(Li9/c;)V
    .locals 1

    .line 1
    iget-object v0, p0, Ld9/t;->m:Li9/c;

    .line 2
    .line 3
    invoke-virtual {p1}, Li9/c;->a()I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    invoke-virtual {v0, p1}, Li9/c;->g(I)V

    .line 8
    .line 9
    .line 10
    iget-object p1, p0, Ld9/t;->l:Lw9/l;

    .line 11
    .line 12
    iget-object v0, p0, Ld9/t;->m:Li9/c;

    .line 13
    .line 14
    invoke-interface {p1, v0}, Lw9/l;->r(Li9/c;)V

    .line 15
    .line 16
    .line 17
    invoke-static {}, Lw9/n;->e()Lw9/n;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    const/4 v0, 0x1

    .line 22
    invoke-virtual {p1, v0}, Lw9/n;->v(Z)Lw9/n;

    .line 23
    .line 24
    .line 25
    iget-object p1, p0, Ld9/t;->d:Landroidx/lifecycle/l;

    .line 26
    .line 27
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 28
    .line 29
    invoke-virtual {p1, v0}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public u(Li9/d;)V
    .locals 1

    .line 1
    iget-object v0, p0, Ld9/t;->n:Li9/d;

    .line 2
    .line 3
    invoke-virtual {p1}, Li9/d;->a()I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    invoke-virtual {v0, p1}, Li9/d;->i(I)V

    .line 8
    .line 9
    .line 10
    iget-object p1, p0, Ld9/t;->l:Lw9/l;

    .line 11
    .line 12
    iget-object v0, p0, Ld9/t;->n:Li9/d;

    .line 13
    .line 14
    invoke-interface {p1, v0}, Lw9/l;->S1(Li9/d;)V

    .line 15
    .line 16
    .line 17
    invoke-static {}, Lw9/n;->e()Lw9/n;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    const/4 v0, 0x1

    .line 22
    invoke-virtual {p1, v0}, Lw9/n;->v(Z)Lw9/n;

    .line 23
    .line 24
    .line 25
    iget-object p1, p0, Ld9/t;->d:Landroidx/lifecycle/l;

    .line 26
    .line 27
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 28
    .line 29
    invoke-virtual {p1, v0}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public v(Li9/e;)V
    .locals 1

    .line 1
    iget-object v0, p0, Ld9/t;->o:Li9/e;

    .line 2
    .line 3
    invoke-virtual {p1}, Li9/e;->b()I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    invoke-virtual {v0, p1}, Li9/e;->g(I)V

    .line 8
    .line 9
    .line 10
    iget-object p1, p0, Ld9/t;->l:Lw9/l;

    .line 11
    .line 12
    iget-object v0, p0, Ld9/t;->o:Li9/e;

    .line 13
    .line 14
    invoke-interface {p1, v0}, Lw9/l;->U0(Li9/e;)V

    .line 15
    .line 16
    .line 17
    invoke-static {}, Lw9/n;->e()Lw9/n;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    const/4 v0, 0x1

    .line 22
    invoke-virtual {p1, v0}, Lw9/n;->v(Z)Lw9/n;

    .line 23
    .line 24
    .line 25
    iget-object p1, p0, Ld9/t;->d:Landroidx/lifecycle/l;

    .line 26
    .line 27
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 28
    .line 29
    invoke-virtual {p1, v0}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public w()V
    .locals 2

    .line 1
    iget-object v0, p0, Ld9/t;->f:Landroidx/lifecycle/l;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-virtual {v0, v1}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 5
    .line 6
    .line 7
    return-void
.end method
