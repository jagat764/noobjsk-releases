.class public final synthetic Lc8/v6;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic a:Lc8/s6$c;

.field public final synthetic b:Lv9/f;


# direct methods
.method public synthetic constructor <init>(Lc8/s6$c;Lv9/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lc8/v6;->a:Lc8/s6$c;

    .line 5
    .line 6
    iput-object p2, p0, Lc8/v6;->b:Lv9/f;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lc8/v6;->a:Lc8/s6$c;

    .line 2
    .line 3
    iget-object v1, p0, Lc8/v6;->b:Lv9/f;

    .line 4
    .line 5
    check-cast p1, Ljava/lang/String;

    .line 6
    .line 7
    invoke-static {v0, v1, p1}, Lc8/s6$c;->b(Lc8/s6$c;Lv9/f;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
