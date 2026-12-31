.class public final Lf2/i8;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Ljava/util/concurrent/atomic/AtomicReference;

.field public final synthetic j:Lcom/google/android/gms/measurement/internal/zzq;

.field public final synthetic k:Lf2/d9;


# direct methods
.method public constructor <init>(Lf2/d9;Ljava/util/concurrent/atomic/AtomicReference;Lcom/google/android/gms/measurement/internal/zzq;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lf2/i8;->k:Lf2/d9;

    .line 2
    .line 3
    iput-object p2, p0, Lf2/i8;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 4
    .line 5
    iput-object p3, p0, Lf2/i8;->j:Lcom/google/android/gms/measurement/internal/zzq;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget-object v0, p0, Lf2/i8;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object v1, p0, Lf2/i8;->k:Lf2/d9;

    .line 5
    .line 6
    iget-object v1, v1, Lf2/a6;->a:Lf2/h5;

    .line 7
    .line 8
    invoke-virtual {v1}, Lf2/h5;->F()Lf2/l4;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v1}, Lf2/l4;->q()Lf2/f6;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    sget-object v2, Lcom/google/android/gms/measurement/internal/zzha;->zzb:Lcom/google/android/gms/measurement/internal/zzha;

    .line 17
    .line 18
    invoke-virtual {v1, v2}, Lf2/f6;->j(Lcom/google/android/gms/measurement/internal/zzha;)Z

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    if-nez v1, :cond_0

    .line 23
    .line 24
    iget-object v1, p0, Lf2/i8;->k:Lf2/d9;

    .line 25
    .line 26
    iget-object v1, v1, Lf2/a6;->a:Lf2/h5;

    .line 27
    .line 28
    invoke-virtual {v1}, Lf2/h5;->d()Lf2/v3;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    invoke-virtual {v1}, Lf2/v3;->x()Lf2/t3;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    const-string v2, "Analytics storage consent denied; will not get app instance id"

    .line 37
    .line 38
    invoke-virtual {v1, v2}, Lf2/t3;->a(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    iget-object v1, p0, Lf2/i8;->k:Lf2/d9;

    .line 42
    .line 43
    iget-object v1, v1, Lf2/a6;->a:Lf2/h5;

    .line 44
    .line 45
    invoke-virtual {v1}, Lf2/h5;->I()Lf2/o7;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    const/4 v2, 0x0

    .line 50
    invoke-virtual {v1, v2}, Lf2/o7;->C(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    iget-object v1, p0, Lf2/i8;->k:Lf2/d9;

    .line 54
    .line 55
    iget-object v1, v1, Lf2/a6;->a:Lf2/h5;

    .line 56
    .line 57
    invoke-virtual {v1}, Lf2/h5;->F()Lf2/l4;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    iget-object v1, v1, Lf2/l4;->g:Lf2/k4;

    .line 62
    .line 63
    invoke-virtual {v1, v2}, Lf2/k4;->b(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    iget-object v1, p0, Lf2/i8;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 67
    .line 68
    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 69
    .line 70
    .line 71
    :try_start_1
    iget-object v1, p0, Lf2/i8;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 72
    .line 73
    :goto_0
    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 74
    .line 75
    .line 76
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 77
    return-void

    .line 78
    :catchall_0
    move-exception v1

    .line 79
    goto/16 :goto_4

    .line 80
    .line 81
    :catchall_1
    move-exception v1

    .line 82
    goto :goto_3

    .line 83
    :catch_0
    move-exception v1

    .line 84
    goto :goto_1

    .line 85
    :cond_0
    :try_start_2
    iget-object v1, p0, Lf2/i8;->k:Lf2/d9;

    .line 86
    .line 87
    invoke-static {v1}, Lf2/d9;->H(Lf2/d9;)Lf2/l3;

    .line 88
    .line 89
    .line 90
    move-result-object v2

    .line 91
    if-nez v2, :cond_1

    .line 92
    .line 93
    iget-object v1, v1, Lf2/a6;->a:Lf2/h5;

    .line 94
    .line 95
    invoke-virtual {v1}, Lf2/h5;->d()Lf2/v3;

    .line 96
    .line 97
    .line 98
    move-result-object v1

    .line 99
    invoke-virtual {v1}, Lf2/v3;->r()Lf2/t3;

    .line 100
    .line 101
    .line 102
    move-result-object v1

    .line 103
    const-string v2, "Failed to get app instance id"

    .line 104
    .line 105
    invoke-virtual {v1, v2}, Lf2/t3;->a(Ljava/lang/String;)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 106
    .line 107
    .line 108
    :try_start_3
    iget-object v1, p0, Lf2/i8;->e:Ljava/util/concurrent/atomic/AtomicReference;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 109
    .line 110
    goto :goto_0

    .line 111
    :cond_1
    :try_start_4
    iget-object v1, p0, Lf2/i8;->j:Lcom/google/android/gms/measurement/internal/zzq;

    .line 112
    .line 113
    invoke-static {v1}, Lt1/f;->h(Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    iget-object v1, p0, Lf2/i8;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 117
    .line 118
    iget-object v3, p0, Lf2/i8;->j:Lcom/google/android/gms/measurement/internal/zzq;

    .line 119
    .line 120
    invoke-interface {v2, v3}, Lf2/l3;->o(Lcom/google/android/gms/measurement/internal/zzq;)Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v2

    .line 124
    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 125
    .line 126
    .line 127
    iget-object v1, p0, Lf2/i8;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 128
    .line 129
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object v1

    .line 133
    check-cast v1, Ljava/lang/String;

    .line 134
    .line 135
    if-eqz v1, :cond_2

    .line 136
    .line 137
    iget-object v2, p0, Lf2/i8;->k:Lf2/d9;

    .line 138
    .line 139
    iget-object v2, v2, Lf2/a6;->a:Lf2/h5;

    .line 140
    .line 141
    invoke-virtual {v2}, Lf2/h5;->I()Lf2/o7;

    .line 142
    .line 143
    .line 144
    move-result-object v2

    .line 145
    invoke-virtual {v2, v1}, Lf2/o7;->C(Ljava/lang/String;)V

    .line 146
    .line 147
    .line 148
    iget-object v2, p0, Lf2/i8;->k:Lf2/d9;

    .line 149
    .line 150
    iget-object v2, v2, Lf2/a6;->a:Lf2/h5;

    .line 151
    .line 152
    invoke-virtual {v2}, Lf2/h5;->F()Lf2/l4;

    .line 153
    .line 154
    .line 155
    move-result-object v2

    .line 156
    iget-object v2, v2, Lf2/l4;->g:Lf2/k4;

    .line 157
    .line 158
    invoke-virtual {v2, v1}, Lf2/k4;->b(Ljava/lang/String;)V

    .line 159
    .line 160
    .line 161
    :cond_2
    iget-object v1, p0, Lf2/i8;->k:Lf2/d9;

    .line 162
    .line 163
    invoke-static {v1}, Lf2/d9;->N(Lf2/d9;)V
    :try_end_4
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 164
    .line 165
    .line 166
    :try_start_5
    iget-object v1, p0, Lf2/i8;->e:Ljava/util/concurrent/atomic/AtomicReference;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 167
    .line 168
    goto :goto_2

    .line 169
    :goto_1
    :try_start_6
    iget-object v2, p0, Lf2/i8;->k:Lf2/d9;

    .line 170
    .line 171
    iget-object v2, v2, Lf2/a6;->a:Lf2/h5;

    .line 172
    .line 173
    invoke-virtual {v2}, Lf2/h5;->d()Lf2/v3;

    .line 174
    .line 175
    .line 176
    move-result-object v2

    .line 177
    invoke-virtual {v2}, Lf2/v3;->r()Lf2/t3;

    .line 178
    .line 179
    .line 180
    move-result-object v2

    .line 181
    const-string v3, "Failed to get app instance id"

    .line 182
    .line 183
    invoke-virtual {v2, v3, v1}, Lf2/t3;->b(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 184
    .line 185
    .line 186
    :try_start_7
    iget-object v1, p0, Lf2/i8;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 187
    .line 188
    :goto_2
    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 189
    .line 190
    .line 191
    monitor-exit v0

    .line 192
    return-void

    .line 193
    :goto_3
    iget-object v2, p0, Lf2/i8;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 194
    .line 195
    invoke-virtual {v2}, Ljava/lang/Object;->notify()V

    .line 196
    .line 197
    .line 198
    throw v1

    .line 199
    :goto_4
    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 200
    goto :goto_6

    .line 201
    :goto_5
    throw v1

    .line 202
    :goto_6
    goto :goto_5
.end method
