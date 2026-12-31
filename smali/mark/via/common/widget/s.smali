.class public final synthetic Lmark/via/common/widget/s;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic a:Lmark/via/common/widget/t;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(Lmark/via/common/widget/t;Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lmark/via/common/widget/s;->a:Lmark/via/common/widget/t;

    .line 5
    .line 6
    iput-object p2, p0, Lmark/via/common/widget/s;->b:Ljava/lang/String;

    .line 7
    .line 8
    iput p3, p0, Lmark/via/common/widget/s;->c:I

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 8

    .line 1
    iget-object v0, p0, Lmark/via/common/widget/s;->a:Lmark/via/common/widget/t;

    .line 2
    .line 3
    iget-object v1, p0, Lmark/via/common/widget/s;->b:Ljava/lang/String;

    .line 4
    .line 5
    iget v2, p0, Lmark/via/common/widget/s;->c:I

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
    invoke-static/range {v0 .. v7}, Lmark/via/common/widget/t;->d(Lmark/via/common/widget/t;Ljava/lang/String;ILandroid/widget/AdapterView;Landroid/view/View;IJ)V

    .line 12
    .line 13
    .line 14
    return-void
.end method
