.class public final Lcom/noobjsk/capture/CapLocationFix;
.super Ljava/lang/Object;


.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


.method public static migrate(Landroid/content/Context;)V
    .locals 6

    :try_start_0
    if-nez p0, :cond_0

    return-void
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    const-string v1, "noobjsk_capture_prefs"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "loc_ask_migrated_v1"

    const/4 v0, 0x0

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void
    :cond_1
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "loc_ask_migrated_v1"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {}, Lpa/r;->j()Lw9/l;

    move-result-object v0

    invoke-interface {v0}, Lw9/l;->g2()Lw9/p;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lw9/p;->b(I)Z

    move-result v3

    if-eqz v3, :cond_2

    return-void
    :cond_2
    const-string v3, "webflag"

    invoke-virtual {v1}, Lw9/p;->a()I

    move-result v4

    or-int v4, v4, v2

    const/4 v5, 0x1

    invoke-virtual {v1, v2, v5}, Lw9/p;->c(IZ)V

    instance-of v2, v0, Lw9/k;

    if-nez v2, :cond_3

    return-void
    :cond_3
    check-cast v0, Lw9/k;

    invoke-virtual {v0, v3, v4}, Lw9/k;->i3(Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void
    :catch_0
    move-exception p0

    return-void
.end method
