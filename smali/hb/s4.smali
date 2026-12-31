.class public final synthetic Lhb/s4;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lhb/u4;

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(Lhb/u4;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lhb/s4;->a:Lhb/u4;

    .line 5
    .line 6
    iput p2, p0, Lhb/s4;->b:I

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lhb/s4;->a:Lhb/u4;

    .line 2
    .line 3
    iget v1, p0, Lhb/s4;->b:I

    .line 4
    .line 5
    invoke-static {v0, v1, p1}, Lhb/u4;->e3(Lhb/u4;ILandroid/view/View;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
