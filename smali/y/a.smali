.class public final Ly/a;
.super Landroid/text/style/ClickableSpan;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# instance fields
.field public final e:I

.field public final j:Ly/d0;

.field public final k:I


# direct methods
.method public constructor <init>(ILy/d0;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Ly/a;->e:I

    .line 5
    .line 6
    iput-object p2, p0, Ly/a;->j:Ly/d0;

    .line 7
    .line 8
    iput p3, p0, Ly/a;->k:I

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    new-instance p1, Landroid/os/Bundle;

    .line 2
    .line 3
    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v0, "ACCESSIBILITY_CLICKABLE_SPAN_ID"

    .line 7
    .line 8
    iget v1, p0, Ly/a;->e:I

    .line 9
    .line 10
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 11
    .line 12
    .line 13
    iget-object v0, p0, Ly/a;->j:Ly/d0;

    .line 14
    .line 15
    iget v1, p0, Ly/a;->k:I

    .line 16
    .line 17
    invoke-virtual {v0, v1, p1}, Ly/d0;->L(ILandroid/os/Bundle;)Z

    .line 18
    .line 19
    .line 20
    return-void
.end method
