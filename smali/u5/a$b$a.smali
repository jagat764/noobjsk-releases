.class public Lu5/a$b$a;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lu5/a$b;->onAutoFocus(ZLandroid/hardware/Camera;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic e:Lu5/a$b;


# direct methods
.method public constructor <init>(Lu5/a$b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lu5/a$b$a;->e:Lu5/a$b;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lu5/a$b$a;->e:Lu5/a$b;

    .line 2
    .line 3
    iget-object v0, v0, Lu5/a$b;->a:Lu5/a;

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-static {v0, v1}, Lu5/a;->c(Lu5/a;Z)Z

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lu5/a$b$a;->e:Lu5/a$b;

    .line 10
    .line 11
    iget-object v0, v0, Lu5/a$b;->a:Lu5/a;

    .line 12
    .line 13
    invoke-static {v0}, Lu5/a;->d(Lu5/a;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method
