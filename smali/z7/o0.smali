.class public final synthetic Lz7/o0;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic a:Lz7/q0;

.field public final synthetic b:Lw4/c;

.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(Lz7/q0;Lw4/c;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lz7/o0;->a:Lz7/q0;

    .line 5
    .line 6
    iput-object p2, p0, Lz7/o0;->b:Lw4/c;

    .line 7
    .line 8
    iput p3, p0, Lz7/o0;->c:I

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 8

    .line 1
    iget-object v0, p0, Lz7/o0;->a:Lz7/q0;

    .line 2
    .line 3
    iget-object v1, p0, Lz7/o0;->b:Lw4/c;

    .line 4
    .line 5
    iget v2, p0, Lz7/o0;->c:I

    .line 6
    .line 7
    move-object v3, p1

    .line 8
    move-object v4, p2

    .line 9
    move v5, p3

    .line 10
    move-wide v6, p4

    .line 11
    invoke-static/range {v0 .. v7}, Lz7/q0;->r3(Lz7/q0;Lw4/c;ILandroid/widget/AdapterView;Landroid/view/View;IJ)V

    .line 12
    .line 13
    .line 14
    return-void
.end method
