.class public Lbb/v;
.super Lmark/via/common/rx/AutoDisposeViewModel;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# instance fields
.field public final f:Ly9/a;

.field public final g:Ljava/util/List;

.field public final h:Lk8/n;

.field public i:Landroidx/lifecycle/LiveData;

.field public final j:Lk8/n;

.field public k:Landroidx/lifecycle/LiveData;

.field public final l:Lk8/n;

.field public m:Landroidx/lifecycle/LiveData;

.field public final n:Lk8/n;

.field public o:Landroidx/lifecycle/LiveData;

.field public final p:Lk8/n;

.field public q:Landroidx/lifecycle/LiveData;

.field public final r:Landroidx/lifecycle/l;

.field public s:Landroidx/lifecycle/LiveData;

.field public final t:Landroidx/lifecycle/l;

.field public u:Landroidx/lifecycle/LiveData;

.field public v:I

.field public final w:Landroidx/lifecycle/l;

.field public x:Landroidx/lifecycle/LiveData;


# direct methods
.method public constructor <init>(Ly9/a;Lo9/c;Lw9/l;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lmark/via/common/rx/AutoDisposeViewModel;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance p2, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object p2, p0, Lbb/v;->g:Ljava/util/List;

    .line 10
    .line 11
    new-instance p2, Lk8/n;

    .line 12
    .line 13
    invoke-direct {p2}, Lk8/n;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object p2, p0, Lbb/v;->h:Lk8/n;

    .line 17
    .line 18
    iput-object p2, p0, Lbb/v;->i:Landroidx/lifecycle/LiveData;

    .line 19
    .line 20
    new-instance p2, Lk8/n;

    .line 21
    .line 22
    invoke-direct {p2}, Lk8/n;-><init>()V

    .line 23
    .line 24
    .line 25
    iput-object p2, p0, Lbb/v;->j:Lk8/n;

    .line 26
    .line 27
    iput-object p2, p0, Lbb/v;->k:Landroidx/lifecycle/LiveData;

    .line 28
    .line 29
    new-instance p2, Lk8/n;

    .line 30
    .line 31
    invoke-direct {p2}, Lk8/n;-><init>()V

    .line 32
    .line 33
    .line 34
    iput-object p2, p0, Lbb/v;->l:Lk8/n;

    .line 35
    .line 36
    iput-object p2, p0, Lbb/v;->m:Landroidx/lifecycle/LiveData;

    .line 37
    .line 38
    new-instance p2, Lk8/n;

    .line 39
    .line 40
    invoke-direct {p2}, Lk8/n;-><init>()V

    .line 41
    .line 42
    .line 43
    iput-object p2, p0, Lbb/v;->n:Lk8/n;

    .line 44
    .line 45
    iput-object p2, p0, Lbb/v;->o:Landroidx/lifecycle/LiveData;

    .line 46
    .line 47
    new-instance p2, Lk8/n;

    .line 48
    .line 49
    invoke-direct {p2}, Lk8/n;-><init>()V

    .line 50
    .line 51
    .line 52
    iput-object p2, p0, Lbb/v;->p:Lk8/n;

    .line 53
    .line 54
    iput-object p2, p0, Lbb/v;->q:Landroidx/lifecycle/LiveData;

    .line 55
    .line 56
    new-instance p2, Landroidx/lifecycle/l;

    .line 57
    .line 58
    invoke-direct {p2}, Landroidx/lifecycle/l;-><init>()V

    .line 59
    .line 60
    .line 61
    iput-object p2, p0, Lbb/v;->r:Landroidx/lifecycle/l;

    .line 62
    .line 63
    iput-object p2, p0, Lbb/v;->s:Landroidx/lifecycle/LiveData;

    .line 64
    .line 65
    new-instance p2, Landroidx/lifecycle/l;

    .line 66
    .line 67
    invoke-direct {p2}, Landroidx/lifecycle/l;-><init>()V

    .line 68
    .line 69
    .line 70
    iput-object p2, p0, Lbb/v;->t:Landroidx/lifecycle/l;

    .line 71
    .line 72
    iput-object p2, p0, Lbb/v;->u:Landroidx/lifecycle/LiveData;

    .line 73
    .line 74
    const/4 p2, 0x0

    .line 75
    iput p2, p0, Lbb/v;->v:I

    .line 76
    .line 77
    new-instance p2, Landroidx/lifecycle/l;

    .line 78
    .line 79
    invoke-direct {p2}, Landroidx/lifecycle/l;-><init>()V

    .line 80
    .line 81
    .line 82
    iput-object p2, p0, Lbb/v;->w:Landroidx/lifecycle/l;

    .line 83
    .line 84
    iput-object p2, p0, Lbb/v;->x:Landroidx/lifecycle/LiveData;

    .line 85
    .line 86
    iput-object p1, p0, Lbb/v;->f:Ly9/a;

    .line 87
    .line 88
    return-void
.end method

.method public static synthetic l(Lbb/v;Ljava/lang/String;)Ljava/util/List;
    .locals 1

    .line 1
    iget-object p0, p0, Lbb/v;->f:Ly9/a;

    .line 2
    .line 3
    const/16 v0, 0x400

    .line 4
    .line 5
    invoke-interface {p0, p1, v0}, Ly9/a;->l(Ljava/lang/String;I)Ljava/util/List;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public static synthetic m(Lbb/v;I)Ljava/util/List;
    .locals 1

    .line 1
    iget-object v0, p0, Lbb/v;->f:Ly9/a;

    .line 2
    .line 3
    iget p0, p0, Lbb/v;->v:I

    .line 4
    .line 5
    invoke-interface {v0, p0, p1}, Ly9/a;->q(II)Ljava/util/List;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public static synthetic n(Lbb/v;ILjava/util/List;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    iget-object p1, p0, Lbb/v;->t:Landroidx/lifecycle/l;

    .line 11
    .line 12
    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->e()Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    if-nez p1, :cond_0

    .line 17
    .line 18
    iget-object p1, p0, Lbb/v;->t:Landroidx/lifecycle/l;

    .line 19
    .line 20
    new-instance p2, Ljava/util/ArrayList;

    .line 21
    .line 22
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p1, p2}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    :cond_0
    iget-object p0, p0, Lbb/v;->w:Landroidx/lifecycle/l;

    .line 29
    .line 30
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 31
    .line 32
    invoke-virtual {p0, p1}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    .line 37
    .line 38
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 39
    .line 40
    .line 41
    iget-object v1, p0, Lbb/v;->t:Landroidx/lifecycle/l;

    .line 42
    .line 43
    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->e()Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    if-eqz v1, :cond_2

    .line 48
    .line 49
    iget-object v1, p0, Lbb/v;->t:Landroidx/lifecycle/l;

    .line 50
    .line 51
    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->e()Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    check-cast v1, Ljava/util/Collection;

    .line 56
    .line 57
    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 58
    .line 59
    .line 60
    :cond_2
    invoke-interface {v0, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 61
    .line 62
    .line 63
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 64
    .line 65
    .line 66
    move-result v1

    .line 67
    iput v1, p0, Lbb/v;->v:I

    .line 68
    .line 69
    iget-object v1, p0, Lbb/v;->t:Landroidx/lifecycle/l;

    .line 70
    .line 71
    invoke-virtual {v1, v0}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 72
    .line 73
    .line 74
    iget-object p0, p0, Lbb/v;->w:Landroidx/lifecycle/l;

    .line 75
    .line 76
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 77
    .line 78
    .line 79
    move-result p2

    .line 80
    if-lt p2, p1, :cond_3

    .line 81
    .line 82
    const/4 p1, 0x1

    .line 83
    goto :goto_0

    .line 84
    :cond_3
    const/4 p1, 0x0

    .line 85
    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    invoke-virtual {p0, p1}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 90
    .line 91
    .line 92
    return-void
.end method

.method public static synthetic o(Lbb/v;[I)Ljava/lang/Boolean;
    .locals 0

    .line 1
    iget-object p0, p0, Lbb/v;->f:Ly9/a;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ly9/a;->g([I)V

    .line 4
    .line 5
    .line 6
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 7
    .line 8
    return-object p0
.end method

.method public static synthetic p(Lbb/v;Ljava/util/List;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lbb/v;->w:Landroidx/lifecycle/l;

    .line 2
    .line 3
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lbb/v;->t:Landroidx/lifecycle/l;

    .line 9
    .line 10
    invoke-virtual {p0, p1}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public static synthetic q(Lbb/v;Ljava/lang/Boolean;)V
    .locals 1

    .line 1
    const/4 p1, 0x0

    .line 2
    iput p1, p0, Lbb/v;->v:I

    .line 3
    .line 4
    iget-object p1, p0, Lbb/v;->t:Landroidx/lifecycle/l;

    .line 5
    .line 6
    new-instance v0, Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p1, v0}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    iget-object p1, p0, Lbb/v;->w:Landroidx/lifecycle/l;

    .line 15
    .line 16
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 17
    .line 18
    invoke-virtual {p1, v0}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0}, Lbb/v;->E()V

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public static synthetic r(Lbb/v;J)Ljava/lang/Integer;
    .locals 0

    .line 1
    iget-object p0, p0, Lbb/v;->f:Ly9/a;

    .line 2
    .line 3
    invoke-interface {p0, p1, p2}, Ly9/a;->m(J)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public static synthetic s(Lbb/v;Ljava/lang/Integer;)V
    .locals 1

    .line 1
    const/4 p1, 0x0

    .line 2
    iput p1, p0, Lbb/v;->v:I

    .line 3
    .line 4
    iget-object p1, p0, Lbb/v;->t:Landroidx/lifecycle/l;

    .line 5
    .line 6
    new-instance v0, Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p1, v0}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    iget-object p1, p0, Lbb/v;->w:Landroidx/lifecycle/l;

    .line 15
    .line 16
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 17
    .line 18
    invoke-virtual {p1, v0}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0}, Lbb/v;->E()V

    .line 22
    .line 23
    .line 24
    return-void
.end method

.method public static synthetic t(Ljava/util/List;)Ljava/util/List;
    .locals 14

    .line 1
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeZone()Ljava/util/TimeZone;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {v0}, Ljava/util/TimeZone;->getRawOffset()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    div-int/lit16 v0, v0, 0x3e8

    .line 14
    .line 15
    int-to-long v0, v0

    .line 16
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 17
    .line 18
    .line 19
    move-result-wide v2

    .line 20
    const-wide/16 v4, 0x3e8

    .line 21
    .line 22
    div-long/2addr v2, v4

    .line 23
    add-long/2addr v2, v0

    .line 24
    const-wide/32 v4, 0x15180

    .line 25
    .line 26
    .line 27
    div-long/2addr v2, v4

    .line 28
    mul-long v2, v2, v4

    .line 29
    .line 30
    sub-long/2addr v2, v0

    .line 31
    const/4 v0, 0x5

    .line 32
    new-array v1, v0, [I

    .line 33
    .line 34
    const/4 v6, 0x0

    .line 35
    invoke-interface {p0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v7

    .line 39
    check-cast v7, Lw/d;

    .line 40
    .line 41
    iget-object v7, v7, Lw/d;->b:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast v7, Ljava/lang/Integer;

    .line 44
    .line 45
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 46
    .line 47
    .line 48
    move-result v7

    .line 49
    aput v7, v1, v6

    .line 50
    .line 51
    invoke-interface {p0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v7

    .line 55
    check-cast v7, Lw/d;

    .line 56
    .line 57
    iget-object v7, v7, Lw/d;->a:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast v7, Ljava/lang/Long;

    .line 60
    .line 61
    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    .line 62
    .line 63
    .line 64
    move-result-wide v7

    .line 65
    sub-long v4, v2, v4

    .line 66
    .line 67
    const-wide/32 v9, 0x7e900

    .line 68
    .line 69
    .line 70
    sub-long v9, v2, v9

    .line 71
    .line 72
    new-array v11, v0, [J

    .line 73
    .line 74
    aput-wide v7, v11, v6

    .line 75
    .line 76
    const/4 v7, 0x1

    .line 77
    aput-wide v2, v11, v7

    .line 78
    .line 79
    const/4 v2, 0x2

    .line 80
    aput-wide v4, v11, v2

    .line 81
    .line 82
    const/4 v2, 0x3

    .line 83
    aput-wide v9, v11, v2

    .line 84
    .line 85
    const-wide/16 v2, 0x0

    .line 86
    .line 87
    const/4 v4, 0x4

    .line 88
    aput-wide v2, v11, v4

    .line 89
    .line 90
    invoke-interface {p0}, Ljava/util/List;->size()I

    .line 91
    .line 92
    .line 93
    move-result v2

    .line 94
    const/4 v3, 0x1

    .line 95
    :goto_0
    if-ge v3, v2, :cond_2

    .line 96
    .line 97
    const/4 v4, 0x1

    .line 98
    :goto_1
    if-ge v4, v0, :cond_1

    .line 99
    .line 100
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object v5

    .line 104
    check-cast v5, Lw/d;

    .line 105
    .line 106
    iget-object v5, v5, Lw/d;->a:Ljava/lang/Object;

    .line 107
    .line 108
    check-cast v5, Ljava/lang/Long;

    .line 109
    .line 110
    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    .line 111
    .line 112
    .line 113
    move-result-wide v8

    .line 114
    aget-wide v12, v11, v4

    .line 115
    .line 116
    cmp-long v5, v8, v12

    .line 117
    .line 118
    if-ltz v5, :cond_0

    .line 119
    .line 120
    aget v5, v1, v4

    .line 121
    .line 122
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 123
    .line 124
    .line 125
    move-result-object v8

    .line 126
    check-cast v8, Lw/d;

    .line 127
    .line 128
    iget-object v8, v8, Lw/d;->b:Ljava/lang/Object;

    .line 129
    .line 130
    check-cast v8, Ljava/lang/Integer;

    .line 131
    .line 132
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 133
    .line 134
    .line 135
    move-result v8

    .line 136
    add-int/2addr v5, v8

    .line 137
    aput v5, v1, v4

    .line 138
    .line 139
    :cond_0
    add-int/lit8 v4, v4, 0x1

    .line 140
    .line 141
    goto :goto_1

    .line 142
    :cond_1
    add-int/lit8 v3, v3, 0x1

    .line 143
    .line 144
    goto :goto_0

    .line 145
    :cond_2
    new-instance p0, Ljava/util/ArrayList;

    .line 146
    .line 147
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 148
    .line 149
    .line 150
    :goto_2
    if-ge v6, v0, :cond_3

    .line 151
    .line 152
    new-instance v2, Lw/d;

    .line 153
    .line 154
    aget-wide v3, v11, v6

    .line 155
    .line 156
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 157
    .line 158
    .line 159
    move-result-object v3

    .line 160
    aget v4, v1, v6

    .line 161
    .line 162
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 163
    .line 164
    .line 165
    move-result-object v4

    .line 166
    invoke-direct {v2, v3, v4}, Lw/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 167
    .line 168
    .line 169
    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    .line 171
    .line 172
    add-int/lit8 v6, v6, 0x1

    .line 173
    .line 174
    goto :goto_2

    .line 175
    :cond_3
    return-object p0
.end method

.method public static synthetic u(Lbb/v;I)V
    .locals 0

    .line 1
    iget-object p0, p0, Lbb/v;->f:Ly9/a;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ly9/a;->p(I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static synthetic v(Lbb/v;[I)V
    .locals 0

    .line 1
    iget-object p0, p0, Lbb/v;->f:Ly9/a;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Ly9/a;->g([I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public A(J)V
    .locals 1

    .line 1
    new-instance v0, Lbb/k;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1, p2}, Lbb/k;-><init>(Lbb/v;J)V

    .line 4
    .line 5
    .line 6
    invoke-static {v0}, Lx6/o;->g(Ljava/util/concurrent/Callable;)Lx6/o;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    invoke-static {}, Lg7/a;->c()Lx6/n;

    .line 11
    .line 12
    .line 13
    move-result-object p2

    .line 14
    invoke-virtual {p1, p2}, Lx6/o;->l(Lx6/n;)Lx6/o;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-static {}, Lw6/b;->b()Lx6/n;

    .line 19
    .line 20
    .line 21
    move-result-object p2

    .line 22
    invoke-virtual {p1, p2}, Lx6/o;->j(Lx6/n;)Lx6/o;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    invoke-static {p0}, Lu8/b;->c(Lautodispose2/o;)Lautodispose2/b;

    .line 27
    .line 28
    .line 29
    move-result-object p2

    .line 30
    invoke-virtual {p1, p2}, Lx6/o;->m(Lx6/p;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    check-cast p1, Lautodispose2/r;

    .line 35
    .line 36
    new-instance p2, Lbb/l;

    .line 37
    .line 38
    invoke-direct {p2, p0}, Lbb/l;-><init>(Lbb/v;)V

    .line 39
    .line 40
    .line 41
    new-instance v0, Lx7/c0;

    .line 42
    .line 43
    invoke-direct {v0}, Lx7/c0;-><init>()V

    .line 44
    .line 45
    .line 46
    invoke-interface {p1, p2, v0}, Lautodispose2/r;->a(La7/e;La7/e;)Ly6/b;

    .line 47
    .line 48
    .line 49
    return-void
.end method

.method public final B(I)V
    .locals 1

    .line 1
    new-instance v0, Lbb/p;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1}, Lbb/p;-><init>(Lbb/v;I)V

    .line 4
    .line 5
    .line 6
    invoke-static {v0}, Lz8/h;->b(Ljava/lang/Runnable;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public C(I)Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Lbb/v;->t:Landroidx/lifecycle/l;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->e()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Ljava/util/List;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    if-ltz p1, :cond_0

    .line 12
    .line 13
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-ge p1, v1, :cond_0

    .line 18
    .line 19
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    check-cast p1, Ln9/b;

    .line 24
    .line 25
    invoke-virtual {p1}, Ln9/b;->g()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    return-object p1

    .line 30
    :cond_0
    const/4 p1, 0x0

    .line 31
    return-object p1
.end method

.method public D()Ljava/util/List;
    .locals 1

    .line 1
    iget-object v0, p0, Lbb/v;->g:Ljava/util/List;

    .line 2
    .line 3
    return-object v0
.end method

.method public E()V
    .locals 1

    .line 1
    const/16 v0, 0x78

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lbb/v;->F(I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public F(I)V
    .locals 2

    .line 1
    new-instance v0, Lbb/n;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1}, Lbb/n;-><init>(Lbb/v;I)V

    .line 4
    .line 5
    .line 6
    invoke-static {v0}, Lx6/o;->g(Ljava/util/concurrent/Callable;)Lx6/o;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-static {}, Lg7/a;->c()Lx6/n;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-virtual {v0, v1}, Lx6/o;->l(Lx6/n;)Lx6/o;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-static {}, Lw6/b;->b()Lx6/n;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-virtual {v0, v1}, Lx6/o;->j(Lx6/n;)Lx6/o;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-static {p0}, Lu8/b;->c(Lautodispose2/o;)Lautodispose2/b;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    invoke-virtual {v0, v1}, Lx6/o;->m(Lx6/p;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    check-cast v0, Lautodispose2/r;

    .line 35
    .line 36
    new-instance v1, Lbb/o;

    .line 37
    .line 38
    invoke-direct {v1, p0, p1}, Lbb/o;-><init>(Lbb/v;I)V

    .line 39
    .line 40
    .line 41
    new-instance p1, Lx7/c0;

    .line 42
    .line 43
    invoke-direct {p1}, Lx7/c0;-><init>()V

    .line 44
    .line 45
    .line 46
    invoke-interface {v0, v1, p1}, Lautodispose2/r;->a(La7/e;La7/e;)Ly6/b;

    .line 47
    .line 48
    .line 49
    return-void
.end method

.method public G(II)V
    .locals 2

    .line 1
    iget-object v0, p0, Lbb/v;->t:Landroidx/lifecycle/l;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->e()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Ljava/util/List;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    if-ltz p1, :cond_0

    .line 12
    .line 13
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-ge p1, v1, :cond_0

    .line 18
    .line 19
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    check-cast p1, Ln9/b;

    .line 24
    .line 25
    invoke-virtual {p1}, Ln9/b;->g()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    invoke-virtual {p0, p1, p2}, Lbb/v;->H(Ljava/lang/String;I)V

    .line 30
    .line 31
    .line 32
    :cond_0
    return-void
.end method

.method public H(Ljava/lang/String;I)V
    .locals 1

    .line 1
    if-eqz p1, :cond_2

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    invoke-virtual {p0, p1, p2}, Lbb/v;->w(Ljava/lang/String;I)V

    .line 11
    .line 12
    .line 13
    const/4 p1, 0x2

    .line 14
    if-eq p2, p1, :cond_1

    .line 15
    .line 16
    iget-object p1, p0, Lbb/v;->j:Lk8/n;

    .line 17
    .line 18
    invoke-virtual {p1}, Lk8/n;->o()V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :cond_1
    iget-object p1, p0, Lbb/v;->l:Lk8/n;

    .line 23
    .line 24
    invoke-virtual {p1}, Lk8/n;->o()V

    .line 25
    .line 26
    .line 27
    :cond_2
    :goto_0
    return-void
.end method

.method public I(Ljava/util/List;)V
    .locals 4

    .line 1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    const/4 v0, 0x0

    .line 6
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    if-eqz v1, :cond_2

    .line 11
    .line 12
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    check-cast v1, Ll8/a;

    .line 17
    .line 18
    if-nez v0, :cond_1

    .line 19
    .line 20
    invoke-virtual {v1}, Ll8/a;->b()I

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    const/4 v3, 0x1

    .line 25
    if-eq v2, v3, :cond_0

    .line 26
    .line 27
    invoke-virtual {v1}, Ll8/a;->b()I

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    if-nez v2, :cond_1

    .line 32
    .line 33
    :cond_0
    const/4 v0, 0x1

    .line 34
    :cond_1
    invoke-virtual {v1}, Ll8/a;->a()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    invoke-virtual {v1}, Ll8/a;->b()I

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    invoke-virtual {p0, v2, v1}, Lbb/v;->w(Ljava/lang/String;I)V

    .line 43
    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_2
    if-eqz v0, :cond_3

    .line 47
    .line 48
    iget-object p1, p0, Lbb/v;->j:Lk8/n;

    .line 49
    .line 50
    invoke-virtual {p1}, Lk8/n;->o()V

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :cond_3
    iget-object p1, p0, Lbb/v;->l:Lk8/n;

    .line 55
    .line 56
    invoke-virtual {p1}, Lk8/n;->o()V

    .line 57
    .line 58
    .line 59
    return-void
.end method

.method public J([IZ)Z
    .locals 5

    .line 1
    iget-object v0, p0, Lbb/v;->t:Landroidx/lifecycle/l;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->e()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    iget-object v0, p0, Lbb/v;->t:Landroidx/lifecycle/l;

    .line 12
    .line 13
    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->e()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    check-cast v0, Ljava/util/List;

    .line 18
    .line 19
    :goto_0
    const/4 v1, 0x0

    .line 20
    if-eqz v0, :cond_5

    .line 21
    .line 22
    if-eqz p1, :cond_5

    .line 23
    .line 24
    array-length v2, p1

    .line 25
    if-eqz v2, :cond_5

    .line 26
    .line 27
    array-length v2, p1

    .line 28
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 29
    .line 30
    .line 31
    move-result v3

    .line 32
    if-le v2, v3, :cond_1

    .line 33
    .line 34
    goto :goto_3

    .line 35
    :cond_1
    iget v2, p0, Lbb/v;->v:I

    .line 36
    .line 37
    array-length v3, p1

    .line 38
    sub-int/2addr v2, v3

    .line 39
    iput v2, p0, Lbb/v;->v:I

    .line 40
    .line 41
    array-length v2, p1

    .line 42
    new-array v2, v2, [I

    .line 43
    .line 44
    const/4 v3, 0x0

    .line 45
    :goto_1
    array-length v4, p1

    .line 46
    if-ge v3, v4, :cond_2

    .line 47
    .line 48
    aget v4, p1, v3

    .line 49
    .line 50
    invoke-interface {v0, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v4

    .line 54
    check-cast v4, Ln9/b;

    .line 55
    .line 56
    invoke-virtual {v4}, Ln9/b;->c()I

    .line 57
    .line 58
    .line 59
    move-result v4

    .line 60
    aput v4, v2, v3

    .line 61
    .line 62
    add-int/lit8 v3, v3, 0x1

    .line 63
    .line 64
    goto :goto_1

    .line 65
    :cond_2
    const/4 p1, 0x1

    .line 66
    if-nez p2, :cond_3

    .line 67
    .line 68
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 69
    .line 70
    .line 71
    move-result p2

    .line 72
    if-eqz p2, :cond_3

    .line 73
    .line 74
    const/4 p2, 0x1

    .line 75
    goto :goto_2

    .line 76
    :cond_3
    const/4 p2, 0x0

    .line 77
    :goto_2
    invoke-virtual {p0, v2, p2}, Lbb/v;->z([IZ)V

    .line 78
    .line 79
    .line 80
    if-nez p2, :cond_4

    .line 81
    .line 82
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 83
    .line 84
    .line 85
    move-result v0

    .line 86
    if-eqz v0, :cond_4

    .line 87
    .line 88
    iget-object p1, p0, Lbb/v;->t:Landroidx/lifecycle/l;

    .line 89
    .line 90
    new-instance p2, Ljava/util/ArrayList;

    .line 91
    .line 92
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 93
    .line 94
    .line 95
    invoke-virtual {p1, p2}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 96
    .line 97
    .line 98
    return v1

    .line 99
    :cond_4
    xor-int/2addr p1, p2

    .line 100
    return p1

    .line 101
    :cond_5
    :goto_3
    return v1
.end method

.method public K(I)Ln9/b;
    .locals 3

    .line 1
    iget-object v0, p0, Lbb/v;->t:Landroidx/lifecycle/l;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->e()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Ljava/util/List;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    if-eqz v0, :cond_2

    .line 11
    .line 12
    if-ltz p1, :cond_2

    .line 13
    .line 14
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-lt p1, v2, :cond_0

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    iget v2, p0, Lbb/v;->v:I

    .line 22
    .line 23
    add-int/lit8 v2, v2, -0x1

    .line 24
    .line 25
    iput v2, p0, Lbb/v;->v:I

    .line 26
    .line 27
    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    check-cast p1, Ln9/b;

    .line 32
    .line 33
    invoke-virtual {p1}, Ln9/b;->c()I

    .line 34
    .line 35
    .line 36
    move-result v2

    .line 37
    invoke-virtual {p0, v2}, Lbb/v;->B(I)V

    .line 38
    .line 39
    .line 40
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 41
    .line 42
    .line 43
    move-result v2

    .line 44
    if-eqz v2, :cond_1

    .line 45
    .line 46
    iget-object p1, p0, Lbb/v;->t:Landroidx/lifecycle/l;

    .line 47
    .line 48
    invoke-virtual {p1, v0}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    return-object v1

    .line 52
    :cond_1
    return-object p1

    .line 53
    :cond_2
    :goto_0
    return-object v1
.end method

.method public L(Ljava/lang/String;)V
    .locals 2

    .line 1
    if-eqz p1, :cond_1

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    new-instance v0, Lbb/j;

    .line 11
    .line 12
    invoke-direct {v0, p0, p1}, Lbb/j;-><init>(Lbb/v;Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-static {v0}, Lx6/o;->g(Ljava/util/concurrent/Callable;)Lx6/o;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    invoke-static {}, Lg7/a;->c()Lx6/n;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-virtual {p1, v0}, Lx6/o;->l(Lx6/n;)Lx6/o;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    invoke-static {}, Lw6/b;->b()Lx6/n;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    invoke-virtual {p1, v0}, Lx6/o;->j(Lx6/n;)Lx6/o;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    invoke-static {p0}, Lu8/b;->c(Lautodispose2/o;)Lautodispose2/b;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    invoke-virtual {p1, v0}, Lx6/o;->m(Lx6/p;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    check-cast p1, Lautodispose2/r;

    .line 44
    .line 45
    new-instance v0, Lbb/m;

    .line 46
    .line 47
    invoke-direct {v0, p0}, Lbb/m;-><init>(Lbb/v;)V

    .line 48
    .line 49
    .line 50
    new-instance v1, Lx7/c0;

    .line 51
    .line 52
    invoke-direct {v1}, Lx7/c0;-><init>()V

    .line 53
    .line 54
    .line 55
    invoke-interface {p1, v0, v1}, Lautodispose2/r;->a(La7/e;La7/e;)Ly6/b;

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :cond_1
    :goto_0
    const/4 p1, 0x0

    .line 60
    iput p1, p0, Lbb/v;->v:I

    .line 61
    .line 62
    iget-object p1, p0, Lbb/v;->t:Landroidx/lifecycle/l;

    .line 63
    .line 64
    new-instance v0, Ljava/util/ArrayList;

    .line 65
    .line 66
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 67
    .line 68
    .line 69
    invoke-virtual {p1, v0}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {p0}, Lbb/v;->E()V

    .line 73
    .line 74
    .line 75
    return-void
.end method

.method public M(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Lbb/v;->r:Landroidx/lifecycle/l;

    .line 2
    .line 3
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {v0, p1}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public N()V
    .locals 1

    .line 1
    iget-object v0, p0, Lbb/v;->p:Lk8/n;

    .line 2
    .line 3
    invoke-virtual {v0}, Lk8/n;->o()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final w(Ljava/lang/String;I)V
    .locals 1

    .line 1
    new-instance v0, Ll8/a;

    .line 2
    .line 3
    invoke-direct {v0, p1, p2}, Ll8/a;-><init>(Ljava/lang/String;I)V

    .line 4
    .line 5
    .line 6
    iget-object p1, p0, Lbb/v;->g:Ljava/util/List;

    .line 7
    .line 8
    invoke-interface {p1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    if-ltz p1, :cond_0

    .line 13
    .line 14
    iget-object v0, p0, Lbb/v;->g:Ljava/util/List;

    .line 15
    .line 16
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    check-cast p1, Ll8/a;

    .line 21
    .line 22
    invoke-virtual {p1, p2}, Ll8/a;->c(I)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :cond_0
    iget-object p1, p0, Lbb/v;->g:Ljava/util/List;

    .line 27
    .line 28
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method public x(Ln9/b;)Z
    .locals 2

    .line 1
    invoke-static {}, Lw9/n;->e()Lw9/n;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x1

    .line 6
    invoke-virtual {v0, v1}, Lw9/n;->w(Z)Lw9/n;

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lbb/v;->f:Ly9/a;

    .line 10
    .line 11
    invoke-interface {v0, p1}, Ly9/a;->s(Ln9/b;)I

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    if-lez p1, :cond_0

    .line 16
    .line 17
    return v1

    .line 18
    :cond_0
    const/4 p1, 0x0

    .line 19
    return p1
.end method

.method public y()Lx6/o;
    .locals 2

    .line 1
    iget-object v0, p0, Lbb/v;->f:Ly9/a;

    .line 2
    .line 3
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    new-instance v1, Lbb/t;

    .line 7
    .line 8
    invoke-direct {v1, v0}, Lbb/t;-><init>(Ly9/a;)V

    .line 9
    .line 10
    .line 11
    invoke-static {v1}, Lx6/o;->g(Ljava/util/concurrent/Callable;)Lx6/o;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    new-instance v1, Lbb/u;

    .line 16
    .line 17
    invoke-direct {v1}, Lbb/u;-><init>()V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0, v1}, Lx6/o;->i(La7/f;)Lx6/o;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    invoke-static {}, Lg7/a;->c()Lx6/n;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    invoke-virtual {v0, v1}, Lx6/o;->l(Lx6/n;)Lx6/o;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-static {}, Lw6/b;->b()Lx6/n;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    invoke-virtual {v0, v1}, Lx6/o;->j(Lx6/n;)Lx6/o;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    return-object v0
.end method

.method public final z([IZ)V
    .locals 1

    .line 1
    if-nez p2, :cond_0

    .line 2
    .line 3
    new-instance p2, Lbb/q;

    .line 4
    .line 5
    invoke-direct {p2, p0, p1}, Lbb/q;-><init>(Lbb/v;[I)V

    .line 6
    .line 7
    .line 8
    invoke-static {p2}, Lz8/h;->b(Ljava/lang/Runnable;)V

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    iget-object p2, p0, Lbb/v;->w:Landroidx/lifecycle/l;

    .line 13
    .line 14
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 15
    .line 16
    invoke-virtual {p2, v0}, Landroidx/lifecycle/l;->m(Ljava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    new-instance p2, Lbb/r;

    .line 20
    .line 21
    invoke-direct {p2, p0, p1}, Lbb/r;-><init>(Lbb/v;[I)V

    .line 22
    .line 23
    .line 24
    invoke-static {p2}, Lx6/o;->g(Ljava/util/concurrent/Callable;)Lx6/o;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    invoke-static {}, Lg7/a;->c()Lx6/n;

    .line 29
    .line 30
    .line 31
    move-result-object p2

    .line 32
    invoke-virtual {p1, p2}, Lx6/o;->l(Lx6/n;)Lx6/o;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    invoke-static {}, Lw6/b;->b()Lx6/n;

    .line 37
    .line 38
    .line 39
    move-result-object p2

    .line 40
    invoke-virtual {p1, p2}, Lx6/o;->j(Lx6/n;)Lx6/o;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    invoke-static {p0}, Lu8/b;->c(Lautodispose2/o;)Lautodispose2/b;

    .line 45
    .line 46
    .line 47
    move-result-object p2

    .line 48
    invoke-virtual {p1, p2}, Lx6/o;->m(Lx6/p;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    check-cast p1, Lautodispose2/r;

    .line 53
    .line 54
    new-instance p2, Lbb/s;

    .line 55
    .line 56
    invoke-direct {p2, p0}, Lbb/s;-><init>(Lbb/v;)V

    .line 57
    .line 58
    .line 59
    new-instance v0, Lx7/g0;

    .line 60
    .line 61
    invoke-direct {v0}, Lx7/g0;-><init>()V

    .line 62
    .line 63
    .line 64
    invoke-interface {p1, p2, v0}, Lautodispose2/r;->a(La7/e;La7/e;)Ly6/b;

    .line 65
    .line 66
    .line 67
    return-void
.end method
