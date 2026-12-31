.class public final Lf2/j;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# instance fields
.field public final synthetic e:Lf2/k;


# direct methods
.method public constructor <init>(Lf2/k;Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lf2/j;->e:Lf2/k;

    .line 2
    .line 3
    const/4 p1, 0x0

    .line 4
    const/4 p3, 0x1

    .line 5
    const-string v0, "google_app_measurement.db"

    .line 6
    .line 7
    invoke-direct {p0, p2, v0, p1, p3}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;
    .locals 4

    .line 1
    iget-object v0, p0, Lf2/j;->e:Lf2/k;

    .line 2
    .line 3
    invoke-static {v0}, Lf2/k;->W(Lf2/k;)Lf2/v9;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    iget-object v0, v0, Lf2/a6;->a:Lf2/h5;

    .line 8
    .line 9
    invoke-virtual {v0}, Lf2/h5;->z()Lf2/g;

    .line 10
    .line 11
    .line 12
    const-wide/32 v2, 0x36ee80

    .line 13
    .line 14
    .line 15
    invoke-virtual {v1, v2, v3}, Lf2/v9;->c(J)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    :try_start_0
    invoke-super {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 22
    .line 23
    .line 24
    move-result-object v0
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 25
    return-object v0

    .line 26
    :catch_0
    iget-object v0, p0, Lf2/j;->e:Lf2/k;

    .line 27
    .line 28
    invoke-static {v0}, Lf2/k;->W(Lf2/k;)Lf2/v9;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-virtual {v0}, Lf2/v9;->b()V

    .line 33
    .line 34
    .line 35
    iget-object v0, p0, Lf2/j;->e:Lf2/k;

    .line 36
    .line 37
    iget-object v0, v0, Lf2/a6;->a:Lf2/h5;

    .line 38
    .line 39
    invoke-virtual {v0}, Lf2/h5;->d()Lf2/v3;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    invoke-virtual {v0}, Lf2/v3;->r()Lf2/t3;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    const-string v1, "Opening the database failed, dropping and recreating it"

    .line 48
    .line 49
    invoke-virtual {v0, v1}, Lf2/t3;->a(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    iget-object v0, p0, Lf2/j;->e:Lf2/k;

    .line 53
    .line 54
    iget-object v0, v0, Lf2/a6;->a:Lf2/h5;

    .line 55
    .line 56
    invoke-virtual {v0}, Lf2/h5;->z()Lf2/g;

    .line 57
    .line 58
    .line 59
    iget-object v0, p0, Lf2/j;->e:Lf2/k;

    .line 60
    .line 61
    iget-object v0, v0, Lf2/a6;->a:Lf2/h5;

    .line 62
    .line 63
    invoke-virtual {v0}, Lf2/h5;->c()Landroid/content/Context;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    const-string v1, "google_app_measurement.db"

    .line 68
    .line 69
    invoke-virtual {v0, v1}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 74
    .line 75
    .line 76
    move-result v0

    .line 77
    if-nez v0, :cond_0

    .line 78
    .line 79
    iget-object v0, p0, Lf2/j;->e:Lf2/k;

    .line 80
    .line 81
    iget-object v0, v0, Lf2/a6;->a:Lf2/h5;

    .line 82
    .line 83
    invoke-virtual {v0}, Lf2/h5;->d()Lf2/v3;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    invoke-virtual {v0}, Lf2/v3;->r()Lf2/t3;

    .line 88
    .line 89
    .line 90
    move-result-object v0

    .line 91
    const-string v2, "Failed to delete corrupted db file"

    .line 92
    .line 93
    invoke-virtual {v0, v2, v1}, Lf2/t3;->b(Ljava/lang/String;Ljava/lang/Object;)V

    .line 94
    .line 95
    .line 96
    :cond_0
    :try_start_1
    invoke-super {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    iget-object v1, p0, Lf2/j;->e:Lf2/k;

    .line 101
    .line 102
    invoke-static {v1}, Lf2/k;->W(Lf2/k;)Lf2/v9;

    .line 103
    .line 104
    .line 105
    move-result-object v1

    .line 106
    invoke-virtual {v1}, Lf2/v9;->a()V
    :try_end_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1 .. :try_end_1} :catch_1

    .line 107
    .line 108
    .line 109
    return-object v0

    .line 110
    :catch_1
    move-exception v0

    .line 111
    iget-object v1, p0, Lf2/j;->e:Lf2/k;

    .line 112
    .line 113
    iget-object v1, v1, Lf2/a6;->a:Lf2/h5;

    .line 114
    .line 115
    invoke-virtual {v1}, Lf2/h5;->d()Lf2/v3;

    .line 116
    .line 117
    .line 118
    move-result-object v1

    .line 119
    invoke-virtual {v1}, Lf2/v3;->r()Lf2/t3;

    .line 120
    .line 121
    .line 122
    move-result-object v1

    .line 123
    const-string v2, "Failed to open freshly created database"

    .line 124
    .line 125
    invoke-virtual {v1, v2, v0}, Lf2/t3;->b(Ljava/lang/String;Ljava/lang/Object;)V

    .line 126
    .line 127
    .line 128
    throw v0

    .line 129
    :cond_1
    new-instance v0, Landroid/database/sqlite/SQLiteException;

    .line 130
    .line 131
    const-string v1, "Database open failed"

    .line 132
    .line 133
    invoke-direct {v0, v1}, Landroid/database/sqlite/SQLiteException;-><init>(Ljava/lang/String;)V

    .line 134
    .line 135
    .line 136
    throw v0
.end method

.method public final onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lf2/j;->e:Lf2/k;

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
    invoke-static {v0, p1}, Lf2/l;->b(Lf2/v3;Landroid/database/sqlite/SQLiteDatabase;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public final onDowngrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onOpen(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 13

    .line 1
    iget-object v0, p0, Lf2/j;->e:Lf2/k;

    .line 2
    .line 3
    iget-object v0, v0, Lf2/a6;->a:Lf2/h5;

    .line 4
    .line 5
    invoke-virtual {v0}, Lf2/h5;->d()Lf2/v3;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    const-string v5, "app_id,name,lifetime_count,current_bundle_count,last_fire_timestamp"

    .line 10
    .line 11
    invoke-static {}, Lf2/k;->A()[Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v6

    .line 15
    const-string v3, "events"

    .line 16
    .line 17
    const-string v4, "CREATE TABLE IF NOT EXISTS events ( app_id TEXT NOT NULL, name TEXT NOT NULL, lifetime_count INTEGER NOT NULL, current_bundle_count INTEGER NOT NULL, last_fire_timestamp INTEGER NOT NULL, PRIMARY KEY (app_id, name)) ;"

    .line 18
    .line 19
    move-object v2, p1

    .line 20
    invoke-static/range {v1 .. v6}, Lf2/l;->a(Lf2/v3;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    move-object v8, v2

    .line 24
    iget-object p1, p0, Lf2/j;->e:Lf2/k;

    .line 25
    .line 26
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 27
    .line 28
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 29
    .line 30
    .line 31
    move-result-object v7

    .line 32
    const-string v11, "app_id,origin,name,value,active,trigger_event_name,trigger_timeout,creation_timestamp,timed_out_event,triggered_event,triggered_timestamp,time_to_live,expired_event"

    .line 33
    .line 34
    const/4 v12, 0x0

    .line 35
    const-string v9, "conditional_properties"

    .line 36
    .line 37
    const-string v10, "CREATE TABLE IF NOT EXISTS conditional_properties ( app_id TEXT NOT NULL, origin TEXT NOT NULL, name TEXT NOT NULL, value BLOB NOT NULL, creation_timestamp INTEGER NOT NULL, active INTEGER NOT NULL, trigger_event_name TEXT, trigger_timeout INTEGER NOT NULL, timed_out_event BLOB,triggered_event BLOB, triggered_timestamp INTEGER NOT NULL, time_to_live INTEGER NOT NULL, expired_event BLOB, PRIMARY KEY (app_id, name)) ;"

    .line 38
    .line 39
    invoke-static/range {v7 .. v12}, Lf2/l;->a(Lf2/v3;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    iget-object p1, p0, Lf2/j;->e:Lf2/k;

    .line 43
    .line 44
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 45
    .line 46
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 47
    .line 48
    .line 49
    move-result-object v7

    .line 50
    const-string v11, "app_id,name,set_timestamp,value"

    .line 51
    .line 52
    invoke-static {}, Lf2/k;->F()[Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v12

    .line 56
    const-string v9, "user_attributes"

    .line 57
    .line 58
    const-string v10, "CREATE TABLE IF NOT EXISTS user_attributes ( app_id TEXT NOT NULL, name TEXT NOT NULL, set_timestamp INTEGER NOT NULL, value BLOB NOT NULL, PRIMARY KEY (app_id, name)) ;"

    .line 59
    .line 60
    invoke-static/range {v7 .. v12}, Lf2/l;->a(Lf2/v3;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    iget-object p1, p0, Lf2/j;->e:Lf2/k;

    .line 64
    .line 65
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 66
    .line 67
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 68
    .line 69
    .line 70
    move-result-object v7

    .line 71
    const-string v11, "app_id,app_instance_id,gmp_app_id,resettable_device_id_hash,last_bundle_index,last_bundle_end_timestamp"

    .line 72
    .line 73
    invoke-static {}, Lf2/k;->z()[Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v12

    .line 77
    const-string v9, "apps"

    .line 78
    .line 79
    const-string v10, "CREATE TABLE IF NOT EXISTS apps ( app_id TEXT NOT NULL, app_instance_id TEXT, gmp_app_id TEXT, resettable_device_id_hash TEXT, last_bundle_index INTEGER NOT NULL, last_bundle_end_timestamp INTEGER NOT NULL, PRIMARY KEY (app_id)) ;"

    .line 80
    .line 81
    invoke-static/range {v7 .. v12}, Lf2/l;->a(Lf2/v3;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    iget-object p1, p0, Lf2/j;->e:Lf2/k;

    .line 85
    .line 86
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 87
    .line 88
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 89
    .line 90
    .line 91
    move-result-object v7

    .line 92
    const-string v11, "app_id,bundle_end_timestamp,data"

    .line 93
    .line 94
    invoke-static {}, Lf2/k;->D()[Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v12

    .line 98
    const-string v9, "queue"

    .line 99
    .line 100
    const-string v10, "CREATE TABLE IF NOT EXISTS queue ( app_id TEXT NOT NULL, bundle_end_timestamp INTEGER NOT NULL, data BLOB NOT NULL);"

    .line 101
    .line 102
    invoke-static/range {v7 .. v12}, Lf2/l;->a(Lf2/v3;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    iget-object p1, p0, Lf2/j;->e:Lf2/k;

    .line 106
    .line 107
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 108
    .line 109
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 110
    .line 111
    .line 112
    move-result-object v7

    .line 113
    const-string v11, "app_id,metadata_fingerprint,metadata"

    .line 114
    .line 115
    const/4 v12, 0x0

    .line 116
    const-string v9, "raw_events_metadata"

    .line 117
    .line 118
    const-string v10, "CREATE TABLE IF NOT EXISTS raw_events_metadata ( app_id TEXT NOT NULL, metadata_fingerprint INTEGER NOT NULL, metadata BLOB NOT NULL, PRIMARY KEY (app_id, metadata_fingerprint));"

    .line 119
    .line 120
    invoke-static/range {v7 .. v12}, Lf2/l;->a(Lf2/v3;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 121
    .line 122
    .line 123
    iget-object p1, p0, Lf2/j;->e:Lf2/k;

    .line 124
    .line 125
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 126
    .line 127
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 128
    .line 129
    .line 130
    move-result-object v7

    .line 131
    const-string v11, "app_id,name,timestamp,metadata_fingerprint,data"

    .line 132
    .line 133
    invoke-static {}, Lf2/k;->E()[Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object v12

    .line 137
    const-string v9, "raw_events"

    .line 138
    .line 139
    const-string v10, "CREATE TABLE IF NOT EXISTS raw_events ( app_id TEXT NOT NULL, name TEXT NOT NULL, timestamp INTEGER NOT NULL, metadata_fingerprint INTEGER NOT NULL, data BLOB NOT NULL);"

    .line 140
    .line 141
    invoke-static/range {v7 .. v12}, Lf2/l;->a(Lf2/v3;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 142
    .line 143
    .line 144
    iget-object p1, p0, Lf2/j;->e:Lf2/k;

    .line 145
    .line 146
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 147
    .line 148
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 149
    .line 150
    .line 151
    move-result-object v7

    .line 152
    const-string v11, "app_id,audience_id,filter_id,event_name,data"

    .line 153
    .line 154
    invoke-static {}, Lf2/k;->B()[Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object v12

    .line 158
    const-string v9, "event_filters"

    .line 159
    .line 160
    const-string v10, "CREATE TABLE IF NOT EXISTS event_filters ( app_id TEXT NOT NULL, audience_id INTEGER NOT NULL, filter_id INTEGER NOT NULL, event_name TEXT NOT NULL, data BLOB NOT NULL, PRIMARY KEY (app_id, event_name, audience_id, filter_id));"

    .line 161
    .line 162
    invoke-static/range {v7 .. v12}, Lf2/l;->a(Lf2/v3;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 163
    .line 164
    .line 165
    iget-object p1, p0, Lf2/j;->e:Lf2/k;

    .line 166
    .line 167
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 168
    .line 169
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 170
    .line 171
    .line 172
    move-result-object v7

    .line 173
    const-string v11, "app_id,audience_id,filter_id,property_name,data"

    .line 174
    .line 175
    invoke-static {}, Lf2/k;->C()[Ljava/lang/String;

    .line 176
    .line 177
    .line 178
    move-result-object v12

    .line 179
    const-string v9, "property_filters"

    .line 180
    .line 181
    const-string v10, "CREATE TABLE IF NOT EXISTS property_filters ( app_id TEXT NOT NULL, audience_id INTEGER NOT NULL, filter_id INTEGER NOT NULL, property_name TEXT NOT NULL, data BLOB NOT NULL, PRIMARY KEY (app_id, property_name, audience_id, filter_id));"

    .line 182
    .line 183
    invoke-static/range {v7 .. v12}, Lf2/l;->a(Lf2/v3;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 184
    .line 185
    .line 186
    iget-object p1, p0, Lf2/j;->e:Lf2/k;

    .line 187
    .line 188
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 189
    .line 190
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 191
    .line 192
    .line 193
    move-result-object v7

    .line 194
    const-string v11, "app_id,audience_id,current_results"

    .line 195
    .line 196
    const/4 v12, 0x0

    .line 197
    const-string v9, "audience_filter_values"

    .line 198
    .line 199
    const-string v10, "CREATE TABLE IF NOT EXISTS audience_filter_values ( app_id TEXT NOT NULL, audience_id INTEGER NOT NULL, current_results BLOB, PRIMARY KEY (app_id, audience_id));"

    .line 200
    .line 201
    invoke-static/range {v7 .. v12}, Lf2/l;->a(Lf2/v3;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 202
    .line 203
    .line 204
    iget-object p1, p0, Lf2/j;->e:Lf2/k;

    .line 205
    .line 206
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 207
    .line 208
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 209
    .line 210
    .line 211
    move-result-object v7

    .line 212
    const-string v11, "app_id,first_open_count"

    .line 213
    .line 214
    invoke-static {}, Lf2/k;->y()[Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object v12

    .line 218
    const-string v9, "app2"

    .line 219
    .line 220
    const-string v10, "CREATE TABLE IF NOT EXISTS app2 ( app_id TEXT NOT NULL, first_open_count INTEGER NOT NULL, PRIMARY KEY (app_id));"

    .line 221
    .line 222
    invoke-static/range {v7 .. v12}, Lf2/l;->a(Lf2/v3;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 223
    .line 224
    .line 225
    iget-object p1, p0, Lf2/j;->e:Lf2/k;

    .line 226
    .line 227
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 228
    .line 229
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 230
    .line 231
    .line 232
    move-result-object v7

    .line 233
    const-string v11, "app_id,event_id,children_to_process,main_event"

    .line 234
    .line 235
    const/4 v12, 0x0

    .line 236
    const-string v9, "main_event_params"

    .line 237
    .line 238
    const-string v10, "CREATE TABLE IF NOT EXISTS main_event_params ( app_id TEXT NOT NULL, event_id TEXT NOT NULL, children_to_process INTEGER NOT NULL, main_event BLOB NOT NULL, PRIMARY KEY (app_id));"

    .line 239
    .line 240
    invoke-static/range {v7 .. v12}, Lf2/l;->a(Lf2/v3;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 241
    .line 242
    .line 243
    iget-object p1, p0, Lf2/j;->e:Lf2/k;

    .line 244
    .line 245
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 246
    .line 247
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 248
    .line 249
    .line 250
    move-result-object v7

    .line 251
    const-string v11, "app_id,parameters"

    .line 252
    .line 253
    const-string v9, "default_event_params"

    .line 254
    .line 255
    const-string v10, "CREATE TABLE IF NOT EXISTS default_event_params ( app_id TEXT NOT NULL, parameters BLOB NOT NULL, PRIMARY KEY (app_id));"

    .line 256
    .line 257
    invoke-static/range {v7 .. v12}, Lf2/l;->a(Lf2/v3;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 258
    .line 259
    .line 260
    iget-object p1, p0, Lf2/j;->e:Lf2/k;

    .line 261
    .line 262
    iget-object p1, p1, Lf2/a6;->a:Lf2/h5;

    .line 263
    .line 264
    invoke-virtual {p1}, Lf2/h5;->d()Lf2/v3;

    .line 265
    .line 266
    .line 267
    move-result-object v7

    .line 268
    const-string v11, "app_id,consent_state"

    .line 269
    .line 270
    const-string v9, "consent_settings"

    .line 271
    .line 272
    const-string v10, "CREATE TABLE IF NOT EXISTS consent_settings ( app_id TEXT NOT NULL, consent_state TEXT NOT NULL, PRIMARY KEY (app_id));"

    .line 273
    .line 274
    invoke-static/range {v7 .. v12}, Lf2/l;->a(Lf2/v3;Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V

    .line 275
    .line 276
    .line 277
    return-void
.end method

.method public final onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    .line 1
    return-void
.end method
