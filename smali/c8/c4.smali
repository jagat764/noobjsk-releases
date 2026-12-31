.class public final synthetic Lc8/c4;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lc8/s6;

.field public final synthetic b:Landroid/app/PendingIntent;


# direct methods
.method public synthetic constructor <init>(Lc8/s6;Landroid/app/PendingIntent;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lc8/c4;->a:Lc8/s6;

    .line 5
    .line 6
    iput-object p2, p0, Lc8/c4;->b:Landroid/app/PendingIntent;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lc8/c4;->a:Lc8/s6;

    .line 2
    .line 3
    iget-object v1, p0, Lc8/c4;->b:Landroid/app/PendingIntent;

    .line 4
    .line 5
    invoke-static {v0, v1, p1}, Lc8/s6;->X4(Lc8/s6;Landroid/app/PendingIntent;Landroid/view/View;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
