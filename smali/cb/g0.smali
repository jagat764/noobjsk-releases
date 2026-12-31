.class public final synthetic Lcb/g0;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic a:Lcb/h0;

.field public final synthetic b:Lb6/g;


# direct methods
.method public synthetic constructor <init>(Lcb/h0;Lb6/g;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcb/g0;->a:Lcb/h0;

    .line 5
    .line 6
    iput-object p2, p0, Lcb/g0;->b:Lb6/g;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 1
    iget-object v0, p0, Lcb/g0;->a:Lcb/h0;

    .line 2
    .line 3
    iget-object v1, p0, Lcb/g0;->b:Lb6/g;

    .line 4
    .line 5
    invoke-static {v0, v1, p1, p2}, Lcb/h0;->l(Lcb/h0;Lb6/g;Landroid/view/View;Landroid/view/MotionEvent;)Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    return p1
.end method
