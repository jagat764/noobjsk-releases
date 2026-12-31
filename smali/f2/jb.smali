.class public final Lf2/jb;
.super Lf2/ib;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# instance fields
.field public final g:Lcom/google/android/gms/internal/measurement/i3;

.field public final synthetic h:Lf2/b;


# direct methods
.method public constructor <init>(Lf2/b;Ljava/lang/String;ILcom/google/android/gms/internal/measurement/i3;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lf2/jb;->h:Lf2/b;

    .line 2
    .line 3
    invoke-direct {p0, p2, p3}, Lf2/ib;-><init>(Ljava/lang/String;I)V

    .line 4
    .line 5
    .line 6
    iput-object p4, p0, Lf2/jb;->g:Lcom/google/android/gms/internal/measurement/i3;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    .line 1
    iget-object v0, p0, Lf2/jb;->g:Lcom/google/android/gms/internal/measurement/i3;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/google/android/gms/internal/measurement/i3;->D()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method

.method public final b()Z
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    return v0
.end method

.method public final c()Z
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    return v0
.end method

.method public final k(Ljava/lang/Long;Ljava/lang/Long;Lcom/google/android/gms/internal/measurement/d5;Z)Z
    .locals 10

    .line 1
    invoke-static {}, Lcom/google/android/gms/internal/measurement/cc;->b()Z

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lf2/jb;->h:Lf2/b;

    .line 5
    .line 6
    iget-object v0, v0, Lf2/a6;->a:Lf2/h5;

    .line 7
    .line 8
    invoke-virtual {v0}, Lf2/h5;->z()Lf2/g;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    iget-object v1, p0, Lf2/ib;->a:Ljava/lang/String;

    .line 13
    .line 14
    sget-object v2, Lf2/i3;->Y:Lf2/h3;

    .line 15
    .line 16
    invoke-virtual {v0, v1, v2}, Lf2/g;->B(Ljava/lang/String;Lf2/h3;)Z

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    iget-object v1, p0, Lf2/jb;->g:Lcom/google/android/gms/internal/measurement/i3;

    .line 21
    .line 22
    invoke-virtual {v1}, Lcom/google/android/gms/internal/measurement/i3;->J()Z

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    iget-object v2, p0, Lf2/jb;->g:Lcom/google/android/gms/internal/measurement/i3;

    .line 27
    .line 28
    invoke-virtual {v2}, Lcom/google/android/gms/internal/measurement/i3;->K()Z

    .line 29
    .line 30
    .line 31
    move-result v2

    .line 32
    iget-object v3, p0, Lf2/jb;->g:Lcom/google/android/gms/internal/measurement/i3;

    .line 33
    .line 34
    invoke-virtual {v3}, Lcom/google/android/gms/internal/measurement/i3;->L()Z

    .line 35
    .line 36
    .line 37
    move-result v3

    .line 38
    const/4 v4, 0x0

    .line 39
    const/4 v5, 0x1

    .line 40
    if-nez v1, :cond_0

    .line 41
    .line 42
    if-nez v2, :cond_0

    .line 43
    .line 44
    if-eqz v3, :cond_1

    .line 45
    .line 46
    :cond_0
    const/4 v1, 0x1

    .line 47
    goto :goto_0

    .line 48
    :cond_1
    const/4 v1, 0x0

    .line 49
    :goto_0
    const/4 v2, 0x0

    .line 50
    if-eqz p4, :cond_3

    .line 51
    .line 52
    if-nez v1, :cond_3

    .line 53
    .line 54
    iget-object p1, p0, Lf2/jb;->h:Lf2/b;

    .line 55
    .line 56
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 57
    .line 58
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    invoke-virtual {p1}, Lf2/v3;->v()Lf2/t3;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    iget p2, p0, Lf2/ib;->b:I

    .line 67
    .line 68
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 69
    .line 70
    .line 71
    move-result-object p2

    .line 72
    iget-object p3, p0, Lf2/jb;->g:Lcom/google/android/gms/internal/measurement/i3;

    .line 73
    .line 74
    invoke-virtual {p3}, Lcom/google/android/gms/internal/measurement/i3;->M()Z

    .line 75
    .line 76
    .line 77
    move-result p3

    .line 78
    if-eqz p3, :cond_2

    .line 79
    .line 80
    iget-object p3, p0, Lf2/jb;->g:Lcom/google/android/gms/internal/measurement/i3;

    .line 81
    .line 82
    invoke-virtual {p3}, Lcom/google/android/gms/internal/measurement/i3;->D()I

    .line 83
    .line 84
    .line 85
    move-result p3

    .line 86
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 87
    .line 88
    .line 89
    move-result-object v2

    .line 90
    :cond_2
    const-string p3, "Property filter already evaluated true and it is not associated with an enhanced audience. audience ID, filter ID"

    .line 91
    .line 92
    invoke-virtual {p1, p3, p2, v2}, Lf2/t3;->c(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 93
    .line 94
    .line 95
    return v5

    .line 96
    :cond_3
    iget-object v6, p0, Lf2/jb;->g:Lcom/google/android/gms/internal/measurement/i3;

    .line 97
    .line 98
    invoke-virtual {v6}, Lcom/google/android/gms/internal/measurement/i3;->E()Lcom/google/android/gms/internal/measurement/b3;

    .line 99
    .line 100
    .line 101
    move-result-object v6

    .line 102
    invoke-virtual {v6}, Lcom/google/android/gms/internal/measurement/b3;->J()Z

    .line 103
    .line 104
    .line 105
    move-result v7

    .line 106
    invoke-virtual {p3}, Lcom/google/android/gms/internal/measurement/d5;->T()Z

    .line 107
    .line 108
    .line 109
    move-result v8

    .line 110
    if-eqz v8, :cond_5

    .line 111
    .line 112
    invoke-virtual {v6}, Lcom/google/android/gms/internal/measurement/b3;->L()Z

    .line 113
    .line 114
    .line 115
    move-result v8

    .line 116
    if-nez v8, :cond_4

    .line 117
    .line 118
    iget-object v6, p0, Lf2/jb;->h:Lf2/b;

    .line 119
    .line 120
    iget-object v6, v6, Lf2/a6;->a:Lf2/h5;

    .line 121
    .line 122
    invoke-virtual {v6}, Lf2/h5;->d()Lf2/v3;

    .line 123
    .line 124
    .line 125
    move-result-object v6

    .line 126
    invoke-virtual {v6}, Lf2/v3;->w()Lf2/t3;

    .line 127
    .line 128
    .line 129
    move-result-object v6

    .line 130
    iget-object v7, p0, Lf2/jb;->h:Lf2/b;

    .line 131
    .line 132
    iget-object v7, v7, Lf2/a6;->a:Lf2/h5;

    .line 133
    .line 134
    invoke-virtual {v7}, Lf2/h5;->D()Lf2/q3;

    .line 135
    .line 136
    .line 137
    move-result-object v7

    .line 138
    invoke-virtual {p3}, Lcom/google/android/gms/internal/measurement/d5;->I()Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v8

    .line 142
    invoke-virtual {v7, v8}, Lf2/q3;->f(Ljava/lang/String;)Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object v7

    .line 146
    const-string v8, "No number filter for long property. property"

    .line 147
    .line 148
    invoke-virtual {v6, v8, v7}, Lf2/t3;->b(Ljava/lang/String;Ljava/lang/Object;)V

    .line 149
    .line 150
    .line 151
    goto/16 :goto_1

    .line 152
    .line 153
    :cond_4
    invoke-virtual {p3}, Lcom/google/android/gms/internal/measurement/d5;->E()J

    .line 154
    .line 155
    .line 156
    move-result-wide v8

    .line 157
    invoke-virtual {v6}, Lcom/google/android/gms/internal/measurement/b3;->F()Lcom/google/android/gms/internal/measurement/g3;

    .line 158
    .line 159
    .line 160
    move-result-object v2

    .line 161
    invoke-static {v8, v9, v2}, Lf2/ib;->h(JLcom/google/android/gms/internal/measurement/g3;)Ljava/lang/Boolean;

    .line 162
    .line 163
    .line 164
    move-result-object v2

    .line 165
    invoke-static {v2, v7}, Lf2/ib;->j(Ljava/lang/Boolean;Z)Ljava/lang/Boolean;

    .line 166
    .line 167
    .line 168
    move-result-object v2

    .line 169
    goto/16 :goto_1

    .line 170
    .line 171
    :cond_5
    invoke-virtual {p3}, Lcom/google/android/gms/internal/measurement/d5;->S()Z

    .line 172
    .line 173
    .line 174
    move-result v8

    .line 175
    if-eqz v8, :cond_7

    .line 176
    .line 177
    invoke-virtual {v6}, Lcom/google/android/gms/internal/measurement/b3;->L()Z

    .line 178
    .line 179
    .line 180
    move-result v8

    .line 181
    if-nez v8, :cond_6

    .line 182
    .line 183
    iget-object v6, p0, Lf2/jb;->h:Lf2/b;

    .line 184
    .line 185
    iget-object v6, v6, Lf2/a6;->a:Lf2/h5;

    .line 186
    .line 187
    invoke-virtual {v6}, Lf2/h5;->d()Lf2/v3;

    .line 188
    .line 189
    .line 190
    move-result-object v6

    .line 191
    invoke-virtual {v6}, Lf2/v3;->w()Lf2/t3;

    .line 192
    .line 193
    .line 194
    move-result-object v6

    .line 195
    iget-object v7, p0, Lf2/jb;->h:Lf2/b;

    .line 196
    .line 197
    iget-object v7, v7, Lf2/a6;->a:Lf2/h5;

    .line 198
    .line 199
    invoke-virtual {v7}, Lf2/h5;->D()Lf2/q3;

    .line 200
    .line 201
    .line 202
    move-result-object v7

    .line 203
    invoke-virtual {p3}, Lcom/google/android/gms/internal/measurement/d5;->I()Ljava/lang/String;

    .line 204
    .line 205
    .line 206
    move-result-object v8

    .line 207
    invoke-virtual {v7, v8}, Lf2/q3;->f(Ljava/lang/String;)Ljava/lang/String;

    .line 208
    .line 209
    .line 210
    move-result-object v7

    .line 211
    const-string v8, "No number filter for double property. property"

    .line 212
    .line 213
    invoke-virtual {v6, v8, v7}, Lf2/t3;->b(Ljava/lang/String;Ljava/lang/Object;)V

    .line 214
    .line 215
    .line 216
    goto/16 :goto_1

    .line 217
    .line 218
    :cond_6
    invoke-virtual {p3}, Lcom/google/android/gms/internal/measurement/d5;->D()D

    .line 219
    .line 220
    .line 221
    move-result-wide v8

    .line 222
    invoke-virtual {v6}, Lcom/google/android/gms/internal/measurement/b3;->F()Lcom/google/android/gms/internal/measurement/g3;

    .line 223
    .line 224
    .line 225
    move-result-object v2

    .line 226
    invoke-static {v8, v9, v2}, Lf2/ib;->g(DLcom/google/android/gms/internal/measurement/g3;)Ljava/lang/Boolean;

    .line 227
    .line 228
    .line 229
    move-result-object v2

    .line 230
    invoke-static {v2, v7}, Lf2/ib;->j(Ljava/lang/Boolean;Z)Ljava/lang/Boolean;

    .line 231
    .line 232
    .line 233
    move-result-object v2

    .line 234
    goto/16 :goto_1

    .line 235
    .line 236
    :cond_7
    invoke-virtual {p3}, Lcom/google/android/gms/internal/measurement/d5;->V()Z

    .line 237
    .line 238
    .line 239
    move-result v8

    .line 240
    if-eqz v8, :cond_b

    .line 241
    .line 242
    invoke-virtual {v6}, Lcom/google/android/gms/internal/measurement/b3;->N()Z

    .line 243
    .line 244
    .line 245
    move-result v8

    .line 246
    if-nez v8, :cond_a

    .line 247
    .line 248
    invoke-virtual {v6}, Lcom/google/android/gms/internal/measurement/b3;->L()Z

    .line 249
    .line 250
    .line 251
    move-result v8

    .line 252
    if-nez v8, :cond_8

    .line 253
    .line 254
    iget-object v6, p0, Lf2/jb;->h:Lf2/b;

    .line 255
    .line 256
    iget-object v6, v6, Lf2/a6;->a:Lf2/h5;

    .line 257
    .line 258
    invoke-virtual {v6}, Lf2/h5;->d()Lf2/v3;

    .line 259
    .line 260
    .line 261
    move-result-object v6

    .line 262
    invoke-virtual {v6}, Lf2/v3;->w()Lf2/t3;

    .line 263
    .line 264
    .line 265
    move-result-object v6

    .line 266
    iget-object v7, p0, Lf2/jb;->h:Lf2/b;

    .line 267
    .line 268
    iget-object v7, v7, Lf2/a6;->a:Lf2/h5;

    .line 269
    .line 270
    invoke-virtual {v7}, Lf2/h5;->D()Lf2/q3;

    .line 271
    .line 272
    .line 273
    move-result-object v7

    .line 274
    invoke-virtual {p3}, Lcom/google/android/gms/internal/measurement/d5;->I()Ljava/lang/String;

    .line 275
    .line 276
    .line 277
    move-result-object v8

    .line 278
    invoke-virtual {v7, v8}, Lf2/q3;->f(Ljava/lang/String;)Ljava/lang/String;

    .line 279
    .line 280
    .line 281
    move-result-object v7

    .line 282
    const-string v8, "No string or number filter defined. property"

    .line 283
    .line 284
    invoke-virtual {v6, v8, v7}, Lf2/t3;->b(Ljava/lang/String;Ljava/lang/Object;)V

    .line 285
    .line 286
    .line 287
    goto/16 :goto_1

    .line 288
    .line 289
    :cond_8
    invoke-virtual {p3}, Lcom/google/android/gms/internal/measurement/d5;->J()Ljava/lang/String;

    .line 290
    .line 291
    .line 292
    move-result-object v8

    .line 293
    invoke-static {v8}, Lf2/ra;->P(Ljava/lang/String;)Z

    .line 294
    .line 295
    .line 296
    move-result v8

    .line 297
    if-eqz v8, :cond_9

    .line 298
    .line 299
    invoke-virtual {p3}, Lcom/google/android/gms/internal/measurement/d5;->J()Ljava/lang/String;

    .line 300
    .line 301
    .line 302
    move-result-object v2

    .line 303
    invoke-virtual {v6}, Lcom/google/android/gms/internal/measurement/b3;->F()Lcom/google/android/gms/internal/measurement/g3;

    .line 304
    .line 305
    .line 306
    move-result-object v6

    .line 307
    invoke-static {v2, v6}, Lf2/ib;->i(Ljava/lang/String;Lcom/google/android/gms/internal/measurement/g3;)Ljava/lang/Boolean;

    .line 308
    .line 309
    .line 310
    move-result-object v2

    .line 311
    invoke-static {v2, v7}, Lf2/ib;->j(Ljava/lang/Boolean;Z)Ljava/lang/Boolean;

    .line 312
    .line 313
    .line 314
    move-result-object v2

    .line 315
    goto :goto_1

    .line 316
    :cond_9
    iget-object v6, p0, Lf2/jb;->h:Lf2/b;

    .line 317
    .line 318
    iget-object v6, v6, Lf2/a6;->a:Lf2/h5;

    .line 319
    .line 320
    invoke-virtual {v6}, Lf2/h5;->d()Lf2/v3;

    .line 321
    .line 322
    .line 323
    move-result-object v6

    .line 324
    invoke-virtual {v6}, Lf2/v3;->w()Lf2/t3;

    .line 325
    .line 326
    .line 327
    move-result-object v6

    .line 328
    iget-object v7, p0, Lf2/jb;->h:Lf2/b;

    .line 329
    .line 330
    iget-object v7, v7, Lf2/a6;->a:Lf2/h5;

    .line 331
    .line 332
    invoke-virtual {v7}, Lf2/h5;->D()Lf2/q3;

    .line 333
    .line 334
    .line 335
    move-result-object v7

    .line 336
    invoke-virtual {p3}, Lcom/google/android/gms/internal/measurement/d5;->I()Ljava/lang/String;

    .line 337
    .line 338
    .line 339
    move-result-object v8

    .line 340
    invoke-virtual {v7, v8}, Lf2/q3;->f(Ljava/lang/String;)Ljava/lang/String;

    .line 341
    .line 342
    .line 343
    move-result-object v7

    .line 344
    invoke-virtual {p3}, Lcom/google/android/gms/internal/measurement/d5;->J()Ljava/lang/String;

    .line 345
    .line 346
    .line 347
    move-result-object v8

    .line 348
    const-string v9, "Invalid user property value for Numeric number filter. property, value"

    .line 349
    .line 350
    invoke-virtual {v6, v9, v7, v8}, Lf2/t3;->c(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 351
    .line 352
    .line 353
    goto :goto_1

    .line 354
    :cond_a
    invoke-virtual {p3}, Lcom/google/android/gms/internal/measurement/d5;->J()Ljava/lang/String;

    .line 355
    .line 356
    .line 357
    move-result-object v2

    .line 358
    invoke-virtual {v6}, Lcom/google/android/gms/internal/measurement/b3;->G()Lcom/google/android/gms/internal/measurement/n3;

    .line 359
    .line 360
    .line 361
    move-result-object v6

    .line 362
    iget-object v8, p0, Lf2/jb;->h:Lf2/b;

    .line 363
    .line 364
    iget-object v8, v8, Lf2/a6;->a:Lf2/h5;

    .line 365
    .line 366
    invoke-virtual {v8}, Lf2/h5;->d()Lf2/v3;

    .line 367
    .line 368
    .line 369
    move-result-object v8

    .line 370
    invoke-static {v2, v6, v8}, Lf2/ib;->f(Ljava/lang/String;Lcom/google/android/gms/internal/measurement/n3;Lf2/v3;)Ljava/lang/Boolean;

    .line 371
    .line 372
    .line 373
    move-result-object v2

    .line 374
    invoke-static {v2, v7}, Lf2/ib;->j(Ljava/lang/Boolean;Z)Ljava/lang/Boolean;

    .line 375
    .line 376
    .line 377
    move-result-object v2

    .line 378
    goto :goto_1

    .line 379
    :cond_b
    iget-object v6, p0, Lf2/jb;->h:Lf2/b;

    .line 380
    .line 381
    iget-object v6, v6, Lf2/a6;->a:Lf2/h5;

    .line 382
    .line 383
    invoke-virtual {v6}, Lf2/h5;->d()Lf2/v3;

    .line 384
    .line 385
    .line 386
    move-result-object v6

    .line 387
    invoke-virtual {v6}, Lf2/v3;->w()Lf2/t3;

    .line 388
    .line 389
    .line 390
    move-result-object v6

    .line 391
    iget-object v7, p0, Lf2/jb;->h:Lf2/b;

    .line 392
    .line 393
    iget-object v7, v7, Lf2/a6;->a:Lf2/h5;

    .line 394
    .line 395
    invoke-virtual {v7}, Lf2/h5;->D()Lf2/q3;

    .line 396
    .line 397
    .line 398
    move-result-object v7

    .line 399
    invoke-virtual {p3}, Lcom/google/android/gms/internal/measurement/d5;->I()Ljava/lang/String;

    .line 400
    .line 401
    .line 402
    move-result-object v8

    .line 403
    invoke-virtual {v7, v8}, Lf2/q3;->f(Ljava/lang/String;)Ljava/lang/String;

    .line 404
    .line 405
    .line 406
    move-result-object v7

    .line 407
    const-string v8, "User property has no value, property"

    .line 408
    .line 409
    invoke-virtual {v6, v8, v7}, Lf2/t3;->b(Ljava/lang/String;Ljava/lang/Object;)V

    .line 410
    .line 411
    .line 412
    :goto_1
    iget-object v6, p0, Lf2/jb;->h:Lf2/b;

    .line 413
    .line 414
    iget-object v6, v6, Lf2/a6;->a:Lf2/h5;

    .line 415
    .line 416
    invoke-virtual {v6}, Lf2/h5;->d()Lf2/v3;

    .line 417
    .line 418
    .line 419
    move-result-object v6

    .line 420
    invoke-virtual {v6}, Lf2/v3;->v()Lf2/t3;

    .line 421
    .line 422
    .line 423
    move-result-object v6

    .line 424
    if-nez v2, :cond_c

    .line 425
    .line 426
    const-string v7, "null"

    .line 427
    .line 428
    goto :goto_2

    .line 429
    :cond_c
    move-object v7, v2

    .line 430
    :goto_2
    const-string v8, "Property filter result"

    .line 431
    .line 432
    invoke-virtual {v6, v8, v7}, Lf2/t3;->b(Ljava/lang/String;Ljava/lang/Object;)V

    .line 433
    .line 434
    .line 435
    if-nez v2, :cond_d

    .line 436
    .line 437
    return v4

    .line 438
    :cond_d
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 439
    .line 440
    iput-object v4, p0, Lf2/ib;->c:Ljava/lang/Boolean;

    .line 441
    .line 442
    if-eqz v3, :cond_f

    .line 443
    .line 444
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 445
    .line 446
    .line 447
    move-result v3

    .line 448
    if-eqz v3, :cond_e

    .line 449
    .line 450
    goto :goto_3

    .line 451
    :cond_e
    return v5

    .line 452
    :cond_f
    :goto_3
    if-eqz p4, :cond_10

    .line 453
    .line 454
    iget-object p4, p0, Lf2/jb;->g:Lcom/google/android/gms/internal/measurement/i3;

    .line 455
    .line 456
    invoke-virtual {p4}, Lcom/google/android/gms/internal/measurement/i3;->J()Z

    .line 457
    .line 458
    .line 459
    move-result p4

    .line 460
    if-eqz p4, :cond_11

    .line 461
    .line 462
    :cond_10
    iput-object v2, p0, Lf2/ib;->d:Ljava/lang/Boolean;

    .line 463
    .line 464
    :cond_11
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 465
    .line 466
    .line 467
    move-result p4

    .line 468
    if-eqz p4, :cond_15

    .line 469
    .line 470
    if-eqz v1, :cond_15

    .line 471
    .line 472
    invoke-virtual {p3}, Lcom/google/android/gms/internal/measurement/d5;->U()Z

    .line 473
    .line 474
    .line 475
    move-result p4

    .line 476
    if-eqz p4, :cond_15

    .line 477
    .line 478
    invoke-virtual {p3}, Lcom/google/android/gms/internal/measurement/d5;->F()J

    .line 479
    .line 480
    .line 481
    move-result-wide p3

    .line 482
    if-eqz p1, :cond_12

    .line 483
    .line 484
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    .line 485
    .line 486
    .line 487
    move-result-wide p3

    .line 488
    :cond_12
    if-eqz v0, :cond_13

    .line 489
    .line 490
    iget-object p1, p0, Lf2/jb;->g:Lcom/google/android/gms/internal/measurement/i3;

    .line 491
    .line 492
    invoke-virtual {p1}, Lcom/google/android/gms/internal/measurement/i3;->J()Z

    .line 493
    .line 494
    .line 495
    move-result p1

    .line 496
    if-eqz p1, :cond_13

    .line 497
    .line 498
    iget-object p1, p0, Lf2/jb;->g:Lcom/google/android/gms/internal/measurement/i3;

    .line 499
    .line 500
    invoke-virtual {p1}, Lcom/google/android/gms/internal/measurement/i3;->K()Z

    .line 501
    .line 502
    .line 503
    move-result p1

    .line 504
    if-nez p1, :cond_13

    .line 505
    .line 506
    if-eqz p2, :cond_13

    .line 507
    .line 508
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    .line 509
    .line 510
    .line 511
    move-result-wide p3

    .line 512
    :cond_13
    iget-object p1, p0, Lf2/jb;->g:Lcom/google/android/gms/internal/measurement/i3;

    .line 513
    .line 514
    invoke-virtual {p1}, Lcom/google/android/gms/internal/measurement/i3;->K()Z

    .line 515
    .line 516
    .line 517
    move-result p1

    .line 518
    if-eqz p1, :cond_14

    .line 519
    .line 520
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 521
    .line 522
    .line 523
    move-result-object p1

    .line 524
    iput-object p1, p0, Lf2/ib;->f:Ljava/lang/Long;

    .line 525
    .line 526
    goto :goto_4

    .line 527
    :cond_14
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 528
    .line 529
    .line 530
    move-result-object p1

    .line 531
    iput-object p1, p0, Lf2/ib;->e:Ljava/lang/Long;

    .line 532
    .line 533
    :cond_15
    :goto_4
    return v5
.end method
