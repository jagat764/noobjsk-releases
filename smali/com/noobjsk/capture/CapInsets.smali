.class public final Lcom/noobjsk/capture/CapInsets;
.super Ljava/lang/Object;
.source "CapInsets.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    return-void
.end method

.method public static apply(Landroid/app/Activity;Landroid/view/View;)V
    .locals 7

    .line 47
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    .line 50
    const/16 v0, 0x400

    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 52
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 54
    goto :goto_0

    .line 53
    :catchall_0
    move-exception v1

    .line 57
    :goto_0
    :try_start_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_0

    .line 58
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 59
    const/4 v2, 0x2

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 61
    invoke-virtual {p0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 65
    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    const/16 v2, 0x15

    if-lt v1, v2, :cond_1

    .line 67
    :try_start_3
    sget v1, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-virtual {p0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 68
    sget v1, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-virtual {p0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 70
    goto :goto_1

    .line 69
    :catchall_1
    move-exception v1

    .line 72
    :cond_1
    :goto_1
    :try_start_4
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_2

    .line 74
    :try_start_5
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    .line 75
    const/16 v1, 0x18

    invoke-interface {p0, v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    .line 80
    :catchall_2
    move-exception p0

    .line 81
    :goto_2
    goto :goto_3

    .line 82
    :cond_2
    :try_start_6
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    const/16 v2, 0x17

    if-lt v1, v2, :cond_3

    .line 84
    :try_start_7
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 85
    invoke-virtual {p0}, Landroid/view/View;->getSystemUiVisibility()I

    move-result v1

    .line 86
    and-int/lit16 v1, v1, -0x2001

    .line 87
    invoke-virtual {p0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 89
    goto :goto_3

    .line 88
    :catchall_3
    move-exception p0

    .line 93
    :cond_3
    :goto_3
    if-eqz p1, :cond_4

    .line 94
    :try_start_8
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    .line 95
    invoke-virtual {p1}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    .line 96
    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v5

    .line 97
    invoke-virtual {p1}, Landroid/view/View;->getPaddingBottom()I

    move-result v6

    .line 98
    const/4 p0, 0x1

    new-array v2, p0, [Z

    aput-boolean v0, v2, v0

    .line 100
    new-instance p0, Lcom/noobjsk/capture/CapInsets$1;

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/noobjsk/capture/CapInsets$1;-><init>([ZIIII)V

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 122
    invoke-virtual {p1}, Landroid/view/View;->requestApplyInsets()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 126
    :cond_4
    goto :goto_4

    .line 124
    :catchall_4
    move-exception p0

    .line 127
    :goto_4
    return-void
.end method

.method public static setContent(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 134
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    .line 135
    invoke-static {p0, p1}, Lcom/noobjsk/capture/CapInsets;->apply(Landroid/app/Activity;Landroid/view/View;)V

    .line 136
    return-void
.end method
