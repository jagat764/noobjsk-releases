.class public Lcom/noobjsk/capture/CapPrefs;
.super Ljava/lang/Object;
.source "CapPrefs.java"


# static fields
.field public static final DEFAULT_PATTERN:Ljava/lang/String; = "noobjsk_capture_{ts}"

.field private static final FILE:Ljava/lang/String; = "noobjsk_capture_prefs"

.field private static final K_ANIM:Ljava/lang/String; = "animations"

.field private static final K_BX:Ljava/lang/String; = "bubble_x"

.field private static final K_BY:Ljava/lang/String; = "bubble_y"

.field private static final K_ENABLED:Ljava/lang/String; = "enabled"

.field private static final K_EX_BM:Ljava/lang/String; = "ex_bookmarks_only"

.field private static final K_EX_HAR:Ljava/lang/String; = "ex_har"

.field private static final K_EX_PATTERN:Ljava/lang/String; = "ex_pattern"

.field private static final K_EX_RAW:Ljava/lang/String; = "ex_raw"

.field private static final K_EX_TXT:Ljava/lang/String; = "ex_txt"

.field private static final K_HOSTS:Ljava/lang/String; = "filter_hosts"

.field private static final K_MODE:Ljava/lang/String; = "filter_mode"

.field private static final K_REDACT:Ljava/lang/String; = "redact_cookies"

.field private static final K_RETRY_EXPORT:Ljava/lang/String; = "retry_export"

.field private static final K_SAVE_DIR:Ljava/lang/String; = "save_dir"

.field private static final K_SEEDED:Ljava/lang/String; = "seeded"

.field private static final K_SORT:Ljava/lang/String; = "sort_mode"

.field private static final K_STORAGE_ASKED:Ljava/lang/String; = "storage_asked"

.field public static final MODE_BLACKLIST:I = 0x0

.field public static final MODE_WHITELIST:I = 0x1

.field public static final SORT_LARGEST:I = 0x1

.field public static final SORT_NEWEST:I = 0x0

.field public static final SORT_SLOWEST:I = 0x2

.field public static final SORT_STATUS:I = 0x3


# instance fields
.field private final sp:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "noobjsk_capture_prefs"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    .line 52
    return-void
.end method

.method public static modeLabel(I)Ljava/lang/String;
    .locals 1

    .line 106
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, "only"

    goto :goto_0

    :cond_0
    const-string p0, "hide"

    :goto_0
    return-object p0
.end method

.method public static nextSort(I)I
    .locals 2

    .line 154
    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 155
    :cond_0
    const/4 v1, 0x2

    if-ne p0, v0, :cond_1

    return v1

    .line 156
    :cond_1
    if-ne p0, v1, :cond_2

    const/4 p0, 0x3

    return p0

    .line 157
    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static sortLabel(I)Ljava/lang/String;
    .locals 1

    .line 147
    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, "largest"

    return-object p0

    .line 148
    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string p0, "slowest"

    return-object p0

    .line 149
    :cond_1
    const/4 v0, 0x3

    if-ne p0, v0, :cond_2

    const-string p0, "status"

    return-object p0

    .line 150
    :cond_2
    const-string p0, "newest"

    return-object p0
.end method


# virtual methods
.method public animations()Z
    .locals 3

    .line 225
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "animations"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public bubbleX()I
    .locals 3

    .line 126
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "bubble_x"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public bubbleY()I
    .locals 3

    .line 130
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "bubble_y"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public enabled()Z
    .locals 3

    .line 56
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "enabled"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public exBookmarksOnly()Z
    .locals 3

    .line 200
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "ex_bookmarks_only"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public exHar()Z
    .locals 3

    .line 188
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "ex_har"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public exRaw()Z
    .locals 3

    .line 196
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "ex_raw"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public exTxt()Z
    .locals 3

    .line 192
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "ex_txt"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public hosts()Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 79
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v2, "filter_hosts"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    .line 80
    if-nez v1, :cond_0

    return-object v0

    .line 81
    :cond_0
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    .line 82
    :catchall_0
    move-exception v1

    .line 83
    return-object v0
.end method

.method public mode()I
    .locals 3

    .line 98
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "filter_mode"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public pattern()Ljava/lang/String;
    .locals 3

    .line 213
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "ex_pattern"

    const-string v2, "noobjsk_capture_{ts}"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 214
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    move-object v2, v0

    :cond_1
    :goto_0
    return-object v2
.end method

.method public redact()Z
    .locals 3

    .line 180
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "redact_cookies"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public retryExport()Z
    .locals 3

    .line 241
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "retry_export"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public saveDir()Ljava/lang/String;
    .locals 3

    .line 164
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "save_dir"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 165
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    move-object v2, v0

    :cond_1
    :goto_0
    return-object v2
.end method

.method public seeded()Z
    .locals 3

    .line 110
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "seeded"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public setAnimations(Z)V
    .locals 2

    .line 229
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "animations"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 230
    return-void
.end method

.method public setBubble(II)V
    .locals 2

    .line 134
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "bubble_x"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "bubble_y"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 135
    return-void
.end method

.method public setEnabled(Z)V
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "enabled"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 61
    return-void
.end method

.method public setExportOptions(ZZZZ)V
    .locals 2

    .line 204
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 205
    const-string v1, "ex_har"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 206
    const-string v0, "ex_txt"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 207
    const-string p2, "ex_raw"

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 208
    const-string p2, "ex_bookmarks_only"

    invoke-interface {p1, p2, p4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 209
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 210
    return-void
.end method

.method public setHosts(Ljava/util/Set;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 88
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 89
    const-string v1, "filter_hosts"

    if-nez p1, :cond_0

    .line 90
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 92
    :cond_0
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    .line 94
    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 95
    return-void
.end method

.method public setMode(I)V
    .locals 2

    .line 102
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "filter_mode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 103
    return-void
.end method

.method public setPattern(Ljava/lang/String;)V
    .locals 2

    .line 218
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-nez p1, :cond_0

    const-string p1, "noobjsk_capture_{ts}"

    :cond_0
    const-string v1, "ex_pattern"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 219
    return-void
.end method

.method public setRedact(Z)V
    .locals 2

    .line 184
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "redact_cookies"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 185
    return-void
.end method

.method public setRetryExport(Z)V
    .locals 2

    .line 245
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "retry_export"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 246
    return-void
.end method

.method public setSaveDir(Ljava/lang/String;)V
    .locals 2

    .line 169
    const-string v0, "save_dir"

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 172
    :cond_0
    iget-object v1, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    .line 170
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 174
    :goto_1
    return-void
.end method

.method public setSeeded(Z)V
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "seeded"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 115
    return-void
.end method

.method public setSort(I)V
    .locals 2

    .line 142
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sort_mode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 143
    return-void
.end method

.method public setStorageAsked(Z)V
    .locals 2

    .line 122
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "storage_asked"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 123
    return-void
.end method

.method public setTestEndpoints(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 74
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "test_http"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "test_ws"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 75
    return-void
.end method

.method public sort()I
    .locals 3

    .line 138
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "sort_mode"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public storageAsked()Z
    .locals 3

    .line 118
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "storage_asked"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public testHttp()Ljava/lang/String;
    .locals 3

    .line 66
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "test_http"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public testWs()Ljava/lang/String;
    .locals 3

    .line 70
    iget-object v0, p0, Lcom/noobjsk/capture/CapPrefs;->sp:Landroid/content/SharedPreferences;

    const-string v1, "test_ws"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
