.class public final synthetic Le8/m0;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Landroid/content/Context;

.field public final synthetic j:Ljava/lang/String;

.field public final synthetic k:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Le8/m0;->e:Landroid/content/Context;

    .line 5
    .line 6
    iput-object p2, p0, Le8/m0;->j:Ljava/lang/String;

    .line 7
    .line 8
    iput-object p3, p0, Le8/m0;->k:Landroid/graphics/Bitmap;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 1
    iget-object v0, p0, Le8/m0;->e:Landroid/content/Context;

    .line 2
    .line 3
    iget-object v1, p0, Le8/m0;->j:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v2, p0, Le8/m0;->k:Landroid/graphics/Bitmap;

    .line 6
    .line 7
    invoke-static {v0, v1, v2}, Le8/n0;->G(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
