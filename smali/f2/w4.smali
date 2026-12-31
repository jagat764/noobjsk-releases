.class public final Lf2/w4;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Lcom/google/android/gms/internal/measurement/ge;


# instance fields
.field public final synthetic a:Lf2/y4;


# direct methods
.method public constructor <init>(Lf2/y4;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lf2/w4;->a:Lf2/y4;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final a(ILjava/lang/String;Ljava/util/List;ZZ)V
    .locals 3

    .line 1
    add-int/lit8 p1, p1, -0x1

    .line 2
    .line 3
    const/4 v0, 0x3

    .line 4
    const/4 v1, 0x1

    .line 5
    if-eqz p1, :cond_7

    .line 6
    .line 7
    if-eq p1, v1, :cond_4

    .line 8
    .line 9
    if-eq p1, v0, :cond_3

    .line 10
    .line 11
    const/4 v2, 0x4

    .line 12
    if-eq p1, v2, :cond_0

    .line 13
    .line 14
    iget-object p1, p0, Lf2/w4;->a:Lf2/y4;

    .line 15
    .line 16
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 17
    .line 18
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    invoke-virtual {p1}, Lf2/v3;->u()Lf2/t3;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    goto/16 :goto_0

    .line 27
    .line 28
    :cond_0
    if-eqz p4, :cond_1

    .line 29
    .line 30
    iget-object p1, p0, Lf2/w4;->a:Lf2/y4;

    .line 31
    .line 32
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 33
    .line 34
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    invoke-virtual {p1}, Lf2/v3;->y()Lf2/t3;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    goto :goto_0

    .line 43
    :cond_1
    if-nez p5, :cond_2

    .line 44
    .line 45
    iget-object p1, p0, Lf2/w4;->a:Lf2/y4;

    .line 46
    .line 47
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 48
    .line 49
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    invoke-virtual {p1}, Lf2/v3;->x()Lf2/t3;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    goto :goto_0

    .line 58
    :cond_2
    iget-object p1, p0, Lf2/w4;->a:Lf2/y4;

    .line 59
    .line 60
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 61
    .line 62
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    invoke-virtual {p1}, Lf2/v3;->w()Lf2/t3;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    goto :goto_0

    .line 71
    :cond_3
    iget-object p1, p0, Lf2/w4;->a:Lf2/y4;

    .line 72
    .line 73
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 74
    .line 75
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    invoke-virtual {p1}, Lf2/v3;->v()Lf2/t3;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    goto :goto_0

    .line 84
    :cond_4
    if-eqz p4, :cond_5

    .line 85
    .line 86
    iget-object p1, p0, Lf2/w4;->a:Lf2/y4;

    .line 87
    .line 88
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 89
    .line 90
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 91
    .line 92
    .line 93
    move-result-object p1

    .line 94
    invoke-virtual {p1}, Lf2/v3;->t()Lf2/t3;

    .line 95
    .line 96
    .line 97
    move-result-object p1

    .line 98
    goto :goto_0

    .line 99
    :cond_5
    if-nez p5, :cond_6

    .line 100
    .line 101
    iget-object p1, p0, Lf2/w4;->a:Lf2/y4;

    .line 102
    .line 103
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 104
    .line 105
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    invoke-virtual {p1}, Lf2/v3;->s()Lf2/t3;

    .line 110
    .line 111
    .line 112
    move-result-object p1

    .line 113
    goto :goto_0

    .line 114
    :cond_6
    iget-object p1, p0, Lf2/w4;->a:Lf2/y4;

    .line 115
    .line 116
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 117
    .line 118
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 119
    .line 120
    .line 121
    move-result-object p1

    .line 122
    invoke-virtual {p1}, Lf2/v3;->r()Lf2/t3;

    .line 123
    .line 124
    .line 125
    move-result-object p1

    .line 126
    goto :goto_0

    .line 127
    :cond_7
    iget-object p1, p0, Lf2/w4;->a:Lf2/y4;

    .line 128
    .line 129
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 130
    .line 131
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 132
    .line 133
    .line 134
    move-result-object p1

    .line 135
    invoke-virtual {p1}, Lf2/v3;->q()Lf2/t3;

    .line 136
    .line 137
    .line 138
    move-result-object p1

    .line 139
    :goto_0
    invoke-interface {p3}, Ljava/util/List;->size()I

    .line 140
    .line 141
    .line 142
    move-result p4

    .line 143
    const/4 p5, 0x0

    .line 144
    if-eq p4, v1, :cond_a

    .line 145
    .line 146
    const/4 v2, 0x2

    .line 147
    if-eq p4, v2, :cond_9

    .line 148
    .line 149
    if-eq p4, v0, :cond_8

    .line 150
    .line 151
    invoke-virtual {p1, p2}, Lf2/t3;->a(Ljava/lang/String;)V

    .line 152
    .line 153
    .line 154
    return-void

    .line 155
    :cond_8
    invoke-interface {p3, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 156
    .line 157
    .line 158
    move-result-object p4

    .line 159
    invoke-interface {p3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object p5

    .line 163
    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    move-result-object p3

    .line 167
    invoke-virtual {p1, p2, p4, p5, p3}, Lf2/t3;->d(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 168
    .line 169
    .line 170
    return-void

    .line 171
    :cond_9
    invoke-interface {p3, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 172
    .line 173
    .line 174
    move-result-object p4

    .line 175
    invoke-interface {p3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 176
    .line 177
    .line 178
    move-result-object p3

    .line 179
    invoke-virtual {p1, p2, p4, p3}, Lf2/t3;->c(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 180
    .line 181
    .line 182
    return-void

    .line 183
    :cond_a
    invoke-interface {p3, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 184
    .line 185
    .line 186
    move-result-object p3

    .line 187
    invoke-virtual {p1, p2, p3}, Lf2/t3;->b(Ljava/lang/String;Ljava/lang/Object;)V

    .line 188
    .line 189
    .line 190
    return-void
.end method
