.class public abstract Lcom/google/android/gms/internal/measurement/u5;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# static fields
.field public static a:Landroid/os/UserManager;

.field public static volatile b:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    invoke-static {}, Lcom/google/android/gms/internal/measurement/u5;->b()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    xor-int/lit8 v0, v0, 0x1

    .line 6
    .line 7
    sput-boolean v0, Lcom/google/android/gms/internal/measurement/u5;->b:Z

    .line 8
    .line 9
    return-void
.end method

.method public static a(Landroid/content/Context;)Z
    .locals 8

    .line 1
    invoke-static {}, Lcom/google/android/gms/internal/measurement/u5;->b()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_8

    .line 7
    .line 8
    sget-boolean v0, Lcom/google/android/gms/internal/measurement/u5;->b:Z

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    goto :goto_4

    .line 13
    :cond_0
    const-class v0, Lcom/google/android/gms/internal/measurement/u5;

    .line 14
    .line 15
    monitor-enter v0

    .line 16
    :try_start_0
    sget-boolean v2, Lcom/google/android/gms/internal/measurement/u5;->b:Z

    .line 17
    .line 18
    if-eqz v2, :cond_1

    .line 19
    .line 20
    monitor-exit v0

    .line 21
    goto :goto_4

    .line 22
    :catchall_0
    move-exception p0

    .line 23
    goto :goto_3

    .line 24
    :cond_1
    const/4 v2, 0x1

    .line 25
    const/4 v3, 0x1

    .line 26
    :goto_0
    const/4 v4, 0x2

    .line 27
    const/4 v5, 0x0

    .line 28
    if-gt v3, v4, :cond_5

    .line 29
    .line 30
    sget-object v4, Lcom/google/android/gms/internal/measurement/u5;->a:Landroid/os/UserManager;

    .line 31
    .line 32
    if-nez v4, :cond_2

    .line 33
    .line 34
    const-class v4, Landroid/os/UserManager;

    .line 35
    .line 36
    invoke-static {p0, v4}, Lp/u;->a(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v4

    .line 40
    check-cast v4, Landroid/os/UserManager;

    .line 41
    .line 42
    sput-object v4, Lcom/google/android/gms/internal/measurement/u5;->a:Landroid/os/UserManager;

    .line 43
    .line 44
    :cond_2
    sget-object v4, Lcom/google/android/gms/internal/measurement/u5;->a:Landroid/os/UserManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    .line 46
    if-nez v4, :cond_3

    .line 47
    .line 48
    const/4 p0, 0x1

    .line 49
    goto :goto_2

    .line 50
    :cond_3
    :try_start_1
    invoke-static {v4}, Lcom/google/android/gms/internal/measurement/t5;->a(Landroid/os/UserManager;)Z

    .line 51
    .line 52
    .line 53
    move-result v6

    .line 54
    if-nez v6, :cond_4

    .line 55
    .line 56
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    .line 57
    .line 58
    .line 59
    move-result-object v6

    .line 60
    invoke-virtual {v4, v6}, Landroid/os/UserManager;->isUserRunning(Landroid/os/UserHandle;)Z

    .line 61
    .line 62
    .line 63
    move-result p0
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 64
    if-nez p0, :cond_5

    .line 65
    .line 66
    :cond_4
    const/4 p0, 0x1

    .line 67
    goto :goto_1

    .line 68
    :cond_5
    const/4 p0, 0x0

    .line 69
    goto :goto_1

    .line 70
    :catch_0
    move-exception v4

    .line 71
    :try_start_2
    const-string v6, "DirectBootUtils"

    .line 72
    .line 73
    const-string v7, "Failed to check if user is unlocked."

    .line 74
    .line 75
    invoke-static {v6, v7, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 76
    .line 77
    .line 78
    sput-object v5, Lcom/google/android/gms/internal/measurement/u5;->a:Landroid/os/UserManager;

    .line 79
    .line 80
    add-int/lit8 v3, v3, 0x1

    .line 81
    .line 82
    goto :goto_0

    .line 83
    :goto_1
    if-eqz p0, :cond_6

    .line 84
    .line 85
    sput-object v5, Lcom/google/android/gms/internal/measurement/u5;->a:Landroid/os/UserManager;

    .line 86
    .line 87
    :cond_6
    :goto_2
    if-eqz p0, :cond_7

    .line 88
    .line 89
    sput-boolean v2, Lcom/google/android/gms/internal/measurement/u5;->b:Z

    .line 90
    .line 91
    :cond_7
    monitor-exit v0

    .line 92
    if-nez p0, :cond_8

    .line 93
    .line 94
    return v2

    .line 95
    :goto_3
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 96
    throw p0

    .line 97
    :cond_8
    :goto_4
    return v1
.end method

.method public static b()Z
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x18

    .line 4
    .line 5
    if-lt v0, v1, :cond_0

    .line 6
    .line 7
    const/4 v0, 0x1

    .line 8
    return v0

    .line 9
    :cond_0
    const/4 v0, 0x0

    .line 10
    return v0
.end method
