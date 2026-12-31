.class public Lo6/b$b$d;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"

# interfaces
.implements Lk6/l$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lo6/b$b;->h(Lk6/l$b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lo6/b$b;


# direct methods
.method public constructor <init>(Lo6/b$b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lo6/b$b$d;->a:Lo6/b$b;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public bridge synthetic a(Lk6/l;Lkc/t;)V
    .locals 0

    .line 1
    check-cast p2, Lfc/b;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lo6/b$b$d;->b(Lk6/l;Lfc/b;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public b(Lk6/l;Lfc/b;)V
    .locals 0

    .line 1
    invoke-interface {p1, p2}, Lk6/l;->e(Lkc/t;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lo6/b$b$d;->a:Lo6/b$b;

    .line 5
    .line 6
    const/4 p2, 0x0

    .line 7
    invoke-static {p1, p2}, Lo6/b$b;->f(Lo6/b$b;I)I

    .line 8
    .line 9
    .line 10
    return-void
.end method
