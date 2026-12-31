.class public final Lf2/w6;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Landroid/os/Bundle;

.field public final synthetic j:Lf2/o7;


# direct methods
.method public constructor <init>(Lf2/o7;Landroid/os/Bundle;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lf2/w6;->j:Lf2/o7;

    .line 2
    .line 3
    iput-object p2, p0, Lf2/w6;->e:Landroid/os/Bundle;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const-string v1, "app_id"

    .line 4
    .line 5
    iget-object v2, v0, Lf2/w6;->j:Lf2/o7;

    .line 6
    .line 7
    iget-object v3, v0, Lf2/w6;->e:Landroid/os/Bundle;

    .line 8
    .line 9
    invoke-virtual {v2}, Lf2/a6;->h()V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v2}, Lf2/c4;->i()V

    .line 13
    .line 14
    .line 15
    invoke-static {v3}, Lt1/f;->h(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    const-string v4, "name"

    .line 19
    .line 20
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v6

    .line 24
    const-string v4, "origin"

    .line 25
    .line 26
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v11

    .line 30
    invoke-static {v6}, Lt1/f;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    invoke-static {v11}, Lt1/f;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    const-string v4, "value"

    .line 37
    .line 38
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v5

    .line 42
    invoke-static {v5}, Lt1/f;->h(Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    iget-object v5, v2, Lf2/a6;->a:Lf2/h5;

    .line 46
    .line 47
    invoke-virtual {v5}, Lf2/h5;->o()Z

    .line 48
    .line 49
    .line 50
    move-result v5

    .line 51
    if-nez v5, :cond_0

    .line 52
    .line 53
    iget-object v1, v2, Lf2/a6;->a:Lf2/h5;

    .line 54
    .line 55
    invoke-virtual {v1}, Lf2/h5;->d()Lf2/v3;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    invoke-virtual {v1}, Lf2/v3;->v()Lf2/t3;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    const-string v2, "Conditional property not set since app measurement is disabled"

    .line 64
    .line 65
    invoke-virtual {v1, v2}, Lf2/t3;->a(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    return-void

    .line 69
    :cond_0
    new-instance v5, Lcom/google/android/gms/measurement/internal/zzlk;

    .line 70
    .line 71
    const-string v7, "triggered_timestamp"

    .line 72
    .line 73
    invoke-virtual {v3, v7}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    .line 74
    .line 75
    .line 76
    move-result-wide v7

    .line 77
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v9

    .line 81
    move-object v10, v11

    .line 82
    invoke-direct/range {v5 .. v10}, Lcom/google/android/gms/measurement/internal/zzlk;-><init>(Ljava/lang/String;JLjava/lang/Object;Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    :try_start_0
    iget-object v4, v2, Lf2/a6;->a:Lf2/h5;

    .line 86
    .line 87
    invoke-virtual {v4}, Lf2/h5;->N()Lf2/wa;

    .line 88
    .line 89
    .line 90
    move-result-object v7

    .line 91
    invoke-virtual {v3, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object v8

    .line 95
    const-string v4, "triggered_event_name"

    .line 96
    .line 97
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v9

    .line 101
    const-string v4, "triggered_event_params"

    .line 102
    .line 103
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    .line 104
    .line 105
    .line 106
    move-result-object v10

    .line 107
    const/4 v14, 0x1

    .line 108
    const/4 v15, 0x1

    .line 109
    const-wide/16 v12, 0x0

    .line 110
    .line 111
    invoke-virtual/range {v7 .. v15}, Lf2/wa;->y0(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;JZZ)Lcom/google/android/gms/measurement/internal/zzau;

    .line 112
    .line 113
    .line 114
    move-result-object v18

    .line 115
    iget-object v4, v2, Lf2/a6;->a:Lf2/h5;

    .line 116
    .line 117
    invoke-virtual {v4}, Lf2/h5;->N()Lf2/wa;

    .line 118
    .line 119
    .line 120
    move-result-object v7

    .line 121
    invoke-virtual {v3, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v8

    .line 125
    const-string v4, "timed_out_event_name"

    .line 126
    .line 127
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object v9

    .line 131
    const-string v4, "timed_out_event_params"

    .line 132
    .line 133
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    .line 134
    .line 135
    .line 136
    move-result-object v10

    .line 137
    const/4 v14, 0x1

    .line 138
    const/4 v15, 0x1

    .line 139
    const-wide/16 v12, 0x0

    .line 140
    .line 141
    invoke-virtual/range {v7 .. v15}, Lf2/wa;->y0(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;JZZ)Lcom/google/android/gms/measurement/internal/zzau;

    .line 142
    .line 143
    .line 144
    move-result-object v4

    .line 145
    iget-object v6, v2, Lf2/a6;->a:Lf2/h5;

    .line 146
    .line 147
    invoke-virtual {v6}, Lf2/h5;->N()Lf2/wa;

    .line 148
    .line 149
    .line 150
    move-result-object v7

    .line 151
    invoke-virtual {v3, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v8

    .line 155
    const-string v6, "expired_event_name"

    .line 156
    .line 157
    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object v9

    .line 161
    const-string v6, "expired_event_params"

    .line 162
    .line 163
    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    .line 164
    .line 165
    .line 166
    move-result-object v10

    .line 167
    const/4 v14, 0x1

    .line 168
    const/4 v15, 0x1

    .line 169
    const-wide/16 v12, 0x0

    .line 170
    .line 171
    invoke-virtual/range {v7 .. v15}, Lf2/wa;->y0(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;JZZ)Lcom/google/android/gms/measurement/internal/zzau;

    .line 172
    .line 173
    .line 174
    move-result-object v21
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 175
    new-instance v7, Lcom/google/android/gms/measurement/internal/zzac;

    .line 176
    .line 177
    invoke-virtual {v3, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 178
    .line 179
    .line 180
    move-result-object v8

    .line 181
    const-string v1, "creation_timestamp"

    .line 182
    .line 183
    invoke-virtual {v3, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    .line 184
    .line 185
    .line 186
    move-result-wide v9

    .line 187
    const-string v1, "trigger_event_name"

    .line 188
    .line 189
    invoke-virtual {v3, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 190
    .line 191
    .line 192
    move-result-object v14

    .line 193
    const-string v1, "trigger_timeout"

    .line 194
    .line 195
    invoke-virtual {v3, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    .line 196
    .line 197
    .line 198
    move-result-wide v16

    .line 199
    const-string v1, "time_to_live"

    .line 200
    .line 201
    invoke-virtual {v3, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    .line 202
    .line 203
    .line 204
    move-result-wide v19

    .line 205
    const/4 v13, 0x0

    .line 206
    move-wide/from16 v22, v9

    .line 207
    .line 208
    move-object v9, v11

    .line 209
    move-wide/from16 v11, v22

    .line 210
    .line 211
    move-object v15, v4

    .line 212
    move-object v10, v5

    .line 213
    invoke-direct/range {v7 .. v21}, Lcom/google/android/gms/measurement/internal/zzac;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/measurement/internal/zzlk;JZLjava/lang/String;Lcom/google/android/gms/measurement/internal/zzau;JLcom/google/android/gms/measurement/internal/zzau;JLcom/google/android/gms/measurement/internal/zzau;)V

    .line 214
    .line 215
    .line 216
    iget-object v1, v2, Lf2/a6;->a:Lf2/h5;

    .line 217
    .line 218
    invoke-virtual {v1}, Lf2/h5;->L()Lf2/d9;

    .line 219
    .line 220
    .line 221
    move-result-object v1

    .line 222
    invoke-virtual {v1, v7}, Lf2/d9;->s(Lcom/google/android/gms/measurement/internal/zzac;)V

    .line 223
    .line 224
    .line 225
    :catch_0
    return-void
.end method
