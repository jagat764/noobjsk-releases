.class public final synthetic Lc8/c1;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field public final synthetic e:Lc8/s6;

.field public final synthetic j:Z

.field public final synthetic k:I


# direct methods
.method public synthetic constructor <init>(Lc8/s6;ZI)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lc8/c1;->e:Lc8/s6;

    .line 5
    .line 6
    iput-boolean p2, p0, Lc8/c1;->j:Z

    .line 7
    .line 8
    iput p3, p0, Lc8/c1;->k:I

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final onCancel(Landroid/content/DialogInterface;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lc8/c1;->e:Lc8/s6;

    .line 2
    .line 3
    iget-boolean v1, p0, Lc8/c1;->j:Z

    .line 4
    .line 5
    iget v2, p0, Lc8/c1;->k:I

    .line 6
    .line 7
    invoke-static {v0, v1, v2, p1}, Lc8/s6;->W2(Lc8/s6;ZILandroid/content/DialogInterface;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
