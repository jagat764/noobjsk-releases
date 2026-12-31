.class Lcom/noobjsk/capture/CapInsets$1;
.super Ljava/lang/Object;
.source "CapInsets.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapInsets;->apply(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$baseB:I

.field final synthetic val$baseL:I

.field final synthetic val$baseR:I

.field final synthetic val$baseT:I

.field final synthetic val$done:[Z


# direct methods
.method constructor <init>([ZIIII)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 100
    iput-object p1, p0, Lcom/noobjsk/capture/CapInsets$1;->val$done:[Z

    iput p2, p0, Lcom/noobjsk/capture/CapInsets$1;->val$baseT:I

    iput p3, p0, Lcom/noobjsk/capture/CapInsets$1;->val$baseL:I

    iput p4, p0, Lcom/noobjsk/capture/CapInsets$1;->val$baseR:I

    iput p5, p0, Lcom/noobjsk/capture/CapInsets$1;->val$baseB:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 6

    .line 105
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 106
    nop

    .line 107
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    .line 108
    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    .line 106
    invoke-virtual {p2, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    .line 109
    iget v1, v0, Landroid/graphics/Insets;->top:I

    .line 110
    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    .line 111
    goto :goto_0

    .line 112
    :cond_0
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v1

    .line 113
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v0

    .line 115
    :goto_0
    iget-object v2, p0, Lcom/noobjsk/capture/CapInsets$1;->val$done:[Z

    const/4 v3, 0x0

    aget-boolean v2, v2, v3

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    iget v4, p0, Lcom/noobjsk/capture/CapInsets$1;->val$baseT:I

    add-int/2addr v4, v1

    if-eq v2, v4, :cond_2

    .line 116
    :cond_1
    iget v2, p0, Lcom/noobjsk/capture/CapInsets$1;->val$baseL:I

    iget v4, p0, Lcom/noobjsk/capture/CapInsets$1;->val$baseT:I

    add-int/2addr v4, v1

    iget v1, p0, Lcom/noobjsk/capture/CapInsets$1;->val$baseR:I

    iget v5, p0, Lcom/noobjsk/capture/CapInsets$1;->val$baseB:I

    add-int/2addr v5, v0

    invoke-virtual {p1, v2, v4, v1, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 117
    iget-object p1, p0, Lcom/noobjsk/capture/CapInsets$1;->val$done:[Z

    const/4 v0, 0x1

    aput-boolean v0, p1, v3

    .line 119
    :cond_2
    return-object p2
.end method
