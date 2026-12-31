.class public Lautodispose2/lifecycle/LifecycleEndedException;
.super Lautodispose2/OutsideScopeException;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    const-string v0, "Lifecycle has ended!"

    invoke-direct {p0, v0}, Lautodispose2/lifecycle/LifecycleEndedException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 2
    invoke-direct {p0, p1}, Lautodispose2/OutsideScopeException;-><init>(Ljava/lang/String;)V

    return-void
.end method
