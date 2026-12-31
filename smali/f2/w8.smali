.class public final Lf2/w8;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Ljava/util/concurrent/atomic/AtomicReference;

.field public final synthetic j:Ljava/lang/String;

.field public final synthetic k:Ljava/lang/String;

.field public final synthetic l:Lcom/google/android/gms/measurement/internal/zzq;

.field public final synthetic m:Z

.field public final synthetic n:Lf2/d9;


# direct methods
.method public constructor <init>(Lf2/d9;Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/google/android/gms/measurement/internal/zzq;Z)V
    .locals 0

    .line 1
    iput-object p1, p0, Lf2/w8;->n:Lf2/d9;

    .line 2
    .line 3
    iput-object p2, p0, Lf2/w8;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 4
    .line 5
    iput-object p4, p0, Lf2/w8;->j:Ljava/lang/String;

    .line 6
    .line 7
    iput-object p5, p0, Lf2/w8;->k:Ljava/lang/String;

    .line 8
    .line 9
    iput-object p6, p0, Lf2/w8;->l:Lcom/google/android/gms/measurement/internal/zzq;

    .line 10
    .line 11
    iput-boolean p7, p0, Lf2/w8;->m:Z

    .line 12
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 1
    iget-object v0, p0, Lf2/w8;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    const/4 v1, 0x0

    .line 5
    :try_start_0
    iget-object v2, p0, Lf2/w8;->n:Lf2/d9;

    .line 6
    .line 7
    invoke-static {v2}, Lf2/d9;->H(Lf2/d9;)Lf2/l3;

    .line 8
    .line 9
    .line 10
    move-result-object v3

    .line 11
    if-nez v3, :cond_0

    .line 12
    .line 13
    iget-object v2, v2, Lf2/a6;->a:Lf2/h5;

    .line 14
    .line 15
    invoke-virtual {v2}, Lf2/h5;->d()Lf2/v3;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    invoke-virtual {v2}, Lf2/v3;->r()Lf2/t3;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    const-string v3, "(legacy) Failed to get user properties; not connected to service"

    .line 24
    .line 25
    iget-object v4, p0, Lf2/w8;->j:Ljava/lang/String;

    .line 26
    .line 27
    iget-object v5, p0, Lf2/w8;->k:Ljava/lang/String;

    .line 28
    .line 29
    invoke-virtual {v2, v3, v1, v4, v5}, Lf2/t3;->d(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    iget-object v2, p0, Lf2/w8;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 33
    .line 34
    sget-object v3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 35
    .line 36
    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 37
    .line 38
    .line 39
    :try_start_1
    iget-object v1, p0, Lf2/w8;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 40
    .line 41
    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 42
    .line 43
    .line 44
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 45
    return-void

    .line 46
    :catchall_0
    move-exception v1

    .line 47
    goto :goto_5

    .line 48
    :catchall_1
    move-exception v1

    .line 49
    goto :goto_4

    .line 50
    :catch_0
    move-exception v2

    .line 51
    goto :goto_2

    .line 52
    :cond_0
    :try_start_2
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 53
    .line 54
    .line 55
    move-result v2

    .line 56
    if-eqz v2, :cond_1

    .line 57
    .line 58
    iget-object v2, p0, Lf2/w8;->l:Lcom/google/android/gms/measurement/internal/zzq;

    .line 59
    .line 60
    invoke-static {v2}, Lt1/f;->h(Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    iget-object v2, p0, Lf2/w8;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 64
    .line 65
    iget-object v4, p0, Lf2/w8;->j:Ljava/lang/String;

    .line 66
    .line 67
    iget-object v5, p0, Lf2/w8;->k:Ljava/lang/String;

    .line 68
    .line 69
    iget-boolean v6, p0, Lf2/w8;->m:Z

    .line 70
    .line 71
    iget-object v7, p0, Lf2/w8;->l:Lcom/google/android/gms/measurement/internal/zzq;

    .line 72
    .line 73
    invoke-interface {v3, v4, v5, v6, v7}, Lf2/l3;->Q(Ljava/lang/String;Ljava/lang/String;ZLcom/google/android/gms/measurement/internal/zzq;)Ljava/util/List;

    .line 74
    .line 75
    .line 76
    move-result-object v3

    .line 77
    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 78
    .line 79
    .line 80
    goto :goto_0

    .line 81
    :cond_1
    iget-object v2, p0, Lf2/w8;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 82
    .line 83
    iget-object v4, p0, Lf2/w8;->j:Ljava/lang/String;

    .line 84
    .line 85
    iget-object v5, p0, Lf2/w8;->k:Ljava/lang/String;

    .line 86
    .line 87
    iget-boolean v6, p0, Lf2/w8;->m:Z

    .line 88
    .line 89
    invoke-interface {v3, v1, v4, v5, v6}, Lf2/l3;->j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/List;

    .line 90
    .line 91
    .line 92
    move-result-object v3

    .line 93
    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 94
    .line 95
    .line 96
    :goto_0
    iget-object v2, p0, Lf2/w8;->n:Lf2/d9;

    .line 97
    .line 98
    invoke-static {v2}, Lf2/d9;->N(Lf2/d9;)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 99
    .line 100
    .line 101
    :try_start_3
    iget-object v1, p0, Lf2/w8;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 102
    .line 103
    :goto_1
    invoke-virtual {v1}, Ljava/lang/Object;->notify()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 104
    .line 105
    .line 106
    goto :goto_3

    .line 107
    :goto_2
    :try_start_4
    iget-object v3, p0, Lf2/w8;->n:Lf2/d9;

    .line 108
    .line 109
    iget-object v3, v3, Lf2/a6;->a:Lf2/h5;

    .line 110
    .line 111
    invoke-virtual {v3}, Lf2/h5;->d()Lf2/v3;

    .line 112
    .line 113
    .line 114
    move-result-object v3

    .line 115
    invoke-virtual {v3}, Lf2/v3;->r()Lf2/t3;

    .line 116
    .line 117
    .line 118
    move-result-object v3

    .line 119
    const-string v4, "(legacy) Failed to get user properties; remote exception"

    .line 120
    .line 121
    iget-object v5, p0, Lf2/w8;->j:Ljava/lang/String;

    .line 122
    .line 123
    invoke-virtual {v3, v4, v1, v5, v2}, Lf2/t3;->d(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 124
    .line 125
    .line 126
    iget-object v1, p0, Lf2/w8;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 127
    .line 128
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 129
    .line 130
    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 131
    .line 132
    .line 133
    :try_start_5
    iget-object v1, p0, Lf2/w8;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 134
    .line 135
    goto :goto_1

    .line 136
    :goto_3
    monitor-exit v0

    .line 137
    return-void

    .line 138
    :goto_4
    iget-object v2, p0, Lf2/w8;->e:Ljava/util/concurrent/atomic/AtomicReference;

    .line 139
    .line 140
    invoke-virtual {v2}, Ljava/lang/Object;->notify()V

    .line 141
    .line 142
    .line 143
    throw v1

    .line 144
    :goto_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 145
    goto :goto_7

    .line 146
    :goto_6
    throw v1

    .line 147
    :goto_7
    goto :goto_6
.end method
