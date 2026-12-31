.class public Le8/y1;
.super Ljava/lang/Object;
.implements Le8/z0$a;


.field public final a:Le8/y0;

.field public final b:Landroid/webkit/GeolocationPermissions$Callback;

.field public final c:Ljava/lang/String;

.field public final d:Z

.field public final e:Ljava/lang/String;


.method public constructor <init>(Le8/y0;Landroid/webkit/GeolocationPermissions$Callback;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le8/y1;->a:Le8/y0;

    iput-object p2, p0, Le8/y1;->b:Landroid/webkit/GeolocationPermissions$Callback;

    iput-object p3, p0, Le8/y1;->c:Ljava/lang/String;

    iput-boolean p4, p0, Le8/y1;->d:Z

    iput-object p5, p0, Le8/y1;->e:Ljava/lang/String;

    return-void
.end method


.method public a([Ljava/lang/String;Z)V
    .locals 6

    :try_start_0
    iget-object v0, p0, Le8/y1;->a:Le8/y0;

    iget-object v0, v0, Le8/y0;->c:Le8/z0;

    invoke-interface {v0}, Le8/z0;->b()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {v0, v2}, Lg6/f;->g(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-static {v0, v2}, Lg6/f;->g(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    const/4 v1, 0x1

    :cond_1
    iget-boolean v2, p0, Le8/y1;->d:Z

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    iget-object v2, p0, Le8/y1;->a:Le8/y0;

    iget-object v3, p0, Le8/y1;->e:Ljava/lang/String;

    const/4 v4, 0x1

    if-eq v1, v4, :cond_3

    const/4 v4, 0x2

    :cond_3
    invoke-virtual {v2, v3, v4}, Le8/y0;->S(Ljava/lang/String;I)V

    :goto_1
    iget-object v2, p0, Le8/y1;->b:Landroid/webkit/GeolocationPermissions$Callback;

    iget-object v3, p0, Le8/y1;->c:Ljava/lang/String;

    iget-boolean v4, p0, Le8/y1;->d:Z

    invoke-interface {v2, v3, v1, v4}, Landroid/webkit/GeolocationPermissions$Callback;->invoke(Ljava/lang/String;ZZ)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-void
    :catch_0
    move-exception v0

    return-void
.end method
