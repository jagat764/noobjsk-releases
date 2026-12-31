.class public final Lf2/n7;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# instance fields
.field public final synthetic e:Lf2/o7;


# direct methods
.method public constructor <init>(Lf2/o7;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lf2/n7;->e:Lf2/o7;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 7

    .line 1
    :try_start_0
    iget-object v0, p0, Lf2/n7;->e:Lf2/o7;

    .line 2
    .line 3
    iget-object v0, v0, Lf2/a6;->a:Lf2/h5;

    .line 4
    .line 5
    invoke-virtual {v0}, Lf2/h5;->d()Lf2/v3;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {v0}, Lf2/v3;->v()Lf2/t3;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    const-string v1, "onActivityCreated"

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Lf2/t3;->a(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 19
    .line 20
    .line 21
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 22
    if-nez v0, :cond_0

    .line 23
    .line 24
    iget-object v0, p0, Lf2/n7;->e:Lf2/o7;

    .line 25
    .line 26
    iget-object v0, v0, Lf2/a6;->a:Lf2/h5;

    .line 27
    .line 28
    :goto_0
    invoke-virtual {v0}, Lf2/h5;->K()Lf2/d8;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-virtual {v0, p1, p2}, Lf2/d8;->y(Landroid/app/Activity;Landroid/os/Bundle;)V

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/google/android/gms/internal/measurement/gc;->b()Z

    .line 37
    .line 38
    .line 39
    iget-object v1, p0, Lf2/n7;->e:Lf2/o7;

    .line 40
    .line 41
    iget-object v1, v1, Lf2/a6;->a:Lf2/h5;

    .line 42
    .line 43
    invoke-virtual {v1}, Lf2/h5;->z()Lf2/g;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    sget-object v2, Lf2/i3;->H0:Lf2/h3;

    .line 48
    .line 49
    const/4 v3, 0x0

    .line 50
    invoke-virtual {v1, v3, v2}, Lf2/g;->B(Ljava/lang/String;Lf2/h3;)Z

    .line 51
    .line 52
    .line 53
    move-result v1

    .line 54
    if-nez v1, :cond_2

    .line 55
    .line 56
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 57
    .line 58
    .line 59
    move-result-object v3

    .line 60
    :cond_1
    :goto_1
    move-object v4, v3

    .line 61
    goto :goto_3

    .line 62
    :catchall_0
    move-exception v0

    .line 63
    move-object v2, p0

    .line 64
    goto/16 :goto_a

    .line 65
    .line 66
    :catch_0
    move-exception v0

    .line 67
    move-object v2, p0

    .line 68
    goto/16 :goto_9

    .line 69
    .line 70
    :cond_2
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    if-eqz v1, :cond_4

    .line 75
    .line 76
    invoke-virtual {v1}, Landroid/net/Uri;->isHierarchical()Z

    .line 77
    .line 78
    .line 79
    move-result v2

    .line 80
    if-nez v2, :cond_3

    .line 81
    .line 82
    goto :goto_2

    .line 83
    :cond_3
    move-object v4, v1

    .line 84
    goto :goto_3

    .line 85
    :cond_4
    :goto_2
    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    if-eqz v1, :cond_1

    .line 90
    .line 91
    const-string v2, "com.android.vending.referral_url"

    .line 92
    .line 93
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 98
    .line 99
    .line 100
    move-result v2

    .line 101
    if-nez v2, :cond_1

    .line 102
    .line 103
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 104
    .line 105
    .line 106
    move-result-object v3

    .line 107
    goto :goto_1

    .line 108
    :goto_3
    if-eqz v4, :cond_5

    .line 109
    .line 110
    invoke-virtual {v4}, Landroid/net/Uri;->isHierarchical()Z

    .line 111
    .line 112
    .line 113
    move-result v1

    .line 114
    if-nez v1, :cond_6

    .line 115
    .line 116
    :cond_5
    move-object v2, p0

    .line 117
    goto :goto_8

    .line 118
    :cond_6
    iget-object v1, p0, Lf2/n7;->e:Lf2/o7;

    .line 119
    .line 120
    iget-object v1, v1, Lf2/a6;->a:Lf2/h5;

    .line 121
    .line 122
    invoke-virtual {v1}, Lf2/h5;->N()Lf2/wa;

    .line 123
    .line 124
    .line 125
    const-string v1, "android.intent.extra.REFERRER_NAME"

    .line 126
    .line 127
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object v0

    .line 131
    const-string v1, "android-app://com.google.android.googlequicksearchbox/https/www.google.com"

    .line 132
    .line 133
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 134
    .line 135
    .line 136
    move-result v1

    .line 137
    if-nez v1, :cond_8

    .line 138
    .line 139
    const-string v1, "https://www.google.com"

    .line 140
    .line 141
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 142
    .line 143
    .line 144
    move-result v1

    .line 145
    if-nez v1, :cond_8

    .line 146
    .line 147
    const-string v1, "android-app://com.google.appcrawler"

    .line 148
    .line 149
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 150
    .line 151
    .line 152
    move-result v0

    .line 153
    if-eqz v0, :cond_7

    .line 154
    .line 155
    goto :goto_5

    .line 156
    :cond_7
    const-string v0, "auto"

    .line 157
    .line 158
    :goto_4
    move-object v5, v0

    .line 159
    goto :goto_6

    .line 160
    :cond_8
    :goto_5
    const-string v0, "gs"

    .line 161
    .line 162
    goto :goto_4

    .line 163
    :goto_6
    const-string v0, "referrer"

    .line 164
    .line 165
    invoke-virtual {v4, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    .line 166
    .line 167
    .line 168
    move-result-object v6

    .line 169
    if-nez p2, :cond_9

    .line 170
    .line 171
    const/4 v0, 0x1

    .line 172
    const/4 v3, 0x1

    .line 173
    goto :goto_7

    .line 174
    :cond_9
    const/4 v0, 0x0

    .line 175
    const/4 v3, 0x0

    .line 176
    :goto_7
    iget-object v0, p0, Lf2/n7;->e:Lf2/o7;

    .line 177
    .line 178
    iget-object v0, v0, Lf2/a6;->a:Lf2/h5;

    .line 179
    .line 180
    invoke-virtual {v0}, Lf2/h5;->f()Lf2/e5;

    .line 181
    .line 182
    .line 183
    move-result-object v0

    .line 184
    new-instance v1, Lf2/m7;
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 185
    .line 186
    move-object v2, p0

    .line 187
    :try_start_2
    invoke-direct/range {v1 .. v6}, Lf2/m7;-><init>(Lf2/n7;ZLandroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    .line 188
    .line 189
    .line 190
    invoke-virtual {v0, v1}, Lf2/e5;->z(Ljava/lang/Runnable;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 191
    .line 192
    .line 193
    iget-object v0, v2, Lf2/n7;->e:Lf2/o7;

    .line 194
    .line 195
    iget-object v0, v0, Lf2/a6;->a:Lf2/h5;

    .line 196
    .line 197
    goto/16 :goto_0

    .line 198
    .line 199
    :catchall_1
    move-exception v0

    .line 200
    goto :goto_a

    .line 201
    :catch_1
    move-exception v0

    .line 202
    goto :goto_9

    .line 203
    :goto_8
    iget-object v0, v2, Lf2/n7;->e:Lf2/o7;

    .line 204
    .line 205
    iget-object v0, v0, Lf2/a6;->a:Lf2/h5;

    .line 206
    .line 207
    goto/16 :goto_0

    .line 208
    .line 209
    :goto_9
    :try_start_3
    iget-object v1, v2, Lf2/n7;->e:Lf2/o7;

    .line 210
    .line 211
    iget-object v1, v1, Lf2/a6;->a:Lf2/h5;

    .line 212
    .line 213
    invoke-virtual {v1}, Lf2/h5;->d()Lf2/v3;

    .line 214
    .line 215
    .line 216
    move-result-object v1

    .line 217
    invoke-virtual {v1}, Lf2/v3;->r()Lf2/t3;

    .line 218
    .line 219
    .line 220
    move-result-object v1

    .line 221
    const-string v3, "Throwable caught in onActivityCreated"

    .line 222
    .line 223
    invoke-virtual {v1, v3, v0}, Lf2/t3;->b(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 224
    .line 225
    .line 226
    iget-object v0, v2, Lf2/n7;->e:Lf2/o7;

    .line 227
    .line 228
    iget-object v0, v0, Lf2/a6;->a:Lf2/h5;

    .line 229
    .line 230
    goto/16 :goto_0

    .line 231
    .line 232
    :goto_a
    iget-object v1, v2, Lf2/n7;->e:Lf2/o7;

    .line 233
    .line 234
    iget-object v1, v1, Lf2/a6;->a:Lf2/h5;

    .line 235
    .line 236
    invoke-virtual {v1}, Lf2/h5;->K()Lf2/d8;

    .line 237
    .line 238
    .line 239
    move-result-object v1

    .line 240
    invoke-virtual {v1, p1, p2}, Lf2/d8;->y(Landroid/app/Activity;Landroid/os/Bundle;)V

    .line 241
    .line 242
    .line 243
    goto :goto_c

    .line 244
    :goto_b
    throw v0

    .line 245
    :goto_c
    goto :goto_b
.end method

.method public final onActivityDestroyed(Landroid/app/Activity;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lf2/n7;->e:Lf2/o7;

    .line 2
    .line 3
    iget-object v0, v0, Lf2/a6;->a:Lf2/h5;

    .line 4
    .line 5
    invoke-virtual {v0}, Lf2/h5;->K()Lf2/d8;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {v0, p1}, Lf2/d8;->z(Landroid/app/Activity;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public final onActivityPaused(Landroid/app/Activity;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lf2/n7;->e:Lf2/o7;

    .line 2
    .line 3
    iget-object v0, v0, Lf2/a6;->a:Lf2/h5;

    .line 4
    .line 5
    invoke-virtual {v0}, Lf2/h5;->K()Lf2/d8;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {v0, p1}, Lf2/d8;->A(Landroid/app/Activity;)V

    .line 10
    .line 11
    .line 12
    iget-object p1, p0, Lf2/n7;->e:Lf2/o7;

    .line 13
    .line 14
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 15
    .line 16
    invoke-virtual {p1}, Lf2/h5;->M()Lf2/u9;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    iget-object v0, p1, Lf2/a6;->a:Lf2/h5;

    .line 21
    .line 22
    invoke-virtual {v0}, Lf2/h5;->a()Lw1/c;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-interface {v0}, Lw1/c;->b()J

    .line 27
    .line 28
    .line 29
    move-result-wide v0

    .line 30
    iget-object v2, p1, Lf2/a6;->a:Lf2/h5;

    .line 31
    .line 32
    invoke-virtual {v2}, Lf2/h5;->f()Lf2/e5;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    new-instance v3, Lf2/n9;

    .line 37
    .line 38
    invoke-direct {v3, p1, v0, v1}, Lf2/n9;-><init>(Lf2/u9;J)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v2, v3}, Lf2/e5;->z(Ljava/lang/Runnable;)V

    .line 42
    .line 43
    .line 44
    return-void
.end method

.method public final onActivityResumed(Landroid/app/Activity;)V
    .locals 5

    .line 1
    iget-object v0, p0, Lf2/n7;->e:Lf2/o7;

    .line 2
    .line 3
    iget-object v0, v0, Lf2/a6;->a:Lf2/h5;

    .line 4
    .line 5
    invoke-virtual {v0}, Lf2/h5;->M()Lf2/u9;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    iget-object v1, v0, Lf2/a6;->a:Lf2/h5;

    .line 10
    .line 11
    invoke-virtual {v1}, Lf2/h5;->a()Lw1/c;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-interface {v1}, Lw1/c;->b()J

    .line 16
    .line 17
    .line 18
    move-result-wide v1

    .line 19
    iget-object v3, v0, Lf2/a6;->a:Lf2/h5;

    .line 20
    .line 21
    invoke-virtual {v3}, Lf2/h5;->f()Lf2/e5;

    .line 22
    .line 23
    .line 24
    move-result-object v3

    .line 25
    new-instance v4, Lf2/m9;

    .line 26
    .line 27
    invoke-direct {v4, v0, v1, v2}, Lf2/m9;-><init>(Lf2/u9;J)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v3, v4}, Lf2/e5;->z(Ljava/lang/Runnable;)V

    .line 31
    .line 32
    .line 33
    iget-object v0, p0, Lf2/n7;->e:Lf2/o7;

    .line 34
    .line 35
    iget-object v0, v0, Lf2/a6;->a:Lf2/h5;

    .line 36
    .line 37
    invoke-virtual {v0}, Lf2/h5;->K()Lf2/d8;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    invoke-virtual {v0, p1}, Lf2/d8;->B(Landroid/app/Activity;)V

    .line 42
    .line 43
    .line 44
    return-void
.end method

.method public final onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lf2/n7;->e:Lf2/o7;

    .line 2
    .line 3
    iget-object v0, v0, Lf2/a6;->a:Lf2/h5;

    .line 4
    .line 5
    invoke-virtual {v0}, Lf2/h5;->K()Lf2/d8;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {v0, p1, p2}, Lf2/d8;->C(Landroid/app/Activity;Landroid/os/Bundle;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public final onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    .line 1
    return-void
.end method
