.class public final synthetic Ly8/c;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:Landroid/app/Activity;

.field public final synthetic j:Ly8/h$a;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ly8/h$a;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ly8/c;->e:Landroid/app/Activity;

    .line 5
    .line 6
    iput-object p2, p0, Ly8/c;->j:Ly8/h$a;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    iget-object v0, p0, Ly8/c;->e:Landroid/app/Activity;

    .line 2
    .line 3
    iget-object v1, p0, Ly8/c;->j:Ly8/h$a;

    .line 4
    .line 5
    invoke-static {v0, v1}, Ly8/h;->b(Landroid/app/Activity;Ly8/h$a;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
