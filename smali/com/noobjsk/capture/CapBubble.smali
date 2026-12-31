.class public final Lcom/noobjsk/capture/CapBubble;
.super Ljava/lang/Object;
.source "CapBubble.java"


# static fields
.field private static final AMBER:I

.field private static final BG:I

.field private static final DIM:I

.field private static final GREEN:I

.field private static INSTANCE:Lcom/noobjsk/capture/CapBubble; = null

.field private static final PAUSED:I

.field private static final TICK_MS:J = 0x1f4L


# instance fields
.field private final ctx:Landroid/content/Context;

.field private label:Landroid/widget/TextView;

.field private volatile lastCount:I

.field private lp:Landroid/view/WindowManager$LayoutParams;

.field private final prefs:Lcom/noobjsk/capture/CapPrefs;

.field private root:Landroid/widget/LinearLayout;

.field private final tick:Ljava/lang/Runnable;

.field private volatile ticking:Z

.field private final ui:Landroid/os/Handler;

.field private final wm:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-string v0, "#E605070A"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/noobjsk/capture/CapBubble;->BG:I

    .line 31
    const-string v0, "#3DFF7A"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/noobjsk/capture/CapBubble;->GREEN:I

    .line 32
    const-string v0, "#FFB020"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/noobjsk/capture/CapBubble;->AMBER:I

    .line 33
    const-string v0, "#FF2A3A2E"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/noobjsk/capture/CapBubble;->DIM:I

    .line 34
    const-string v0, "#FFFFB020"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/noobjsk/capture/CapBubble;->PAUSED:I

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/noobjsk/capture/CapBubble;->ui:Landroid/os/Handler;

    .line 51
    const/4 v0, -0x1

    iput v0, p0, Lcom/noobjsk/capture/CapBubble;->lastCount:I

    .line 53
    new-instance v0, Lcom/noobjsk/capture/CapBubble$1;

    invoke-direct {v0, p0}, Lcom/noobjsk/capture/CapBubble$1;-><init>(Lcom/noobjsk/capture/CapBubble;)V

    iput-object v0, p0, Lcom/noobjsk/capture/CapBubble;->tick:Ljava/lang/Runnable;

    .line 71
    iput-object p1, p0, Lcom/noobjsk/capture/CapBubble;->ctx:Landroid/content/Context;

    .line 72
    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/noobjsk/capture/CapBubble;->wm:Landroid/view/WindowManager;

    .line 73
    new-instance v0, Lcom/noobjsk/capture/CapPrefs;

    invoke-direct {v0, p1}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/noobjsk/capture/CapBubble;->prefs:Lcom/noobjsk/capture/CapPrefs;

    .line 74
    return-void
.end method

.method static synthetic access$000(Lcom/noobjsk/capture/CapBubble;)Z
    .locals 0

    .line 28
    iget-boolean p0, p0, Lcom/noobjsk/capture/CapBubble;->ticking:Z

    return p0
.end method

.method static synthetic access$100(Lcom/noobjsk/capture/CapBubble;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/noobjsk/capture/CapBubble;->refreshCount()V

    return-void
.end method

.method static synthetic access$1000(Lcom/noobjsk/capture/CapBubble;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/noobjsk/capture/CapBubble;->openSettings()V

    return-void
.end method

.method static synthetic access$200(Lcom/noobjsk/capture/CapBubble;)Landroid/os/Handler;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/noobjsk/capture/CapBubble;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/noobjsk/capture/CapBubble;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/noobjsk/capture/CapBubble;->lp:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static synthetic access$400(Lcom/noobjsk/capture/CapBubble;I)I
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/noobjsk/capture/CapBubble;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lcom/noobjsk/capture/CapBubble;)Landroid/widget/LinearLayout;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/noobjsk/capture/CapBubble;->root:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$600(Lcom/noobjsk/capture/CapBubble;)Landroid/view/WindowManager;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/noobjsk/capture/CapBubble;->wm:Landroid/view/WindowManager;

    return-object p0
.end method

.method static synthetic access$700(Lcom/noobjsk/capture/CapBubble;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/noobjsk/capture/CapBubble;->openList()V

    return-void
.end method

.method static synthetic access$800(Lcom/noobjsk/capture/CapBubble;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lcom/noobjsk/capture/CapBubble;->toggle()V

    return-void
.end method

.method static synthetic access$900(Lcom/noobjsk/capture/CapBubble;)Lcom/noobjsk/capture/CapPrefs;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/noobjsk/capture/CapBubble;->prefs:Lcom/noobjsk/capture/CapPrefs;

    return-object p0
.end method

.method public static canDraw(Landroid/content/Context;)Z
    .locals 2

    .line 77
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 79
    :cond_0
    :try_start_0
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 80
    :catchall_0
    move-exception p0

    .line 81
    const/4 p0, 0x0

    return p0
.end method

.method private dp(I)I
    .locals 1

    .line 306
    int-to-float p1, p1

    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method public static declared-synchronized get(Landroid/content/Context;)Lcom/noobjsk/capture/CapBubble;
    .locals 2

    const-class v0, Lcom/noobjsk/capture/CapBubble;

    monitor-enter v0

    .line 66
    :try_start_0
    sget-object v1, Lcom/noobjsk/capture/CapBubble;->INSTANCE:Lcom/noobjsk/capture/CapBubble;

    if-nez v1, :cond_0

    new-instance v1, Lcom/noobjsk/capture/CapBubble;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapBubble;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/noobjsk/capture/CapBubble;->INSTANCE:Lcom/noobjsk/capture/CapBubble;

    .line 67
    :cond_0
    sget-object p0, Lcom/noobjsk/capture/CapBubble;->INSTANCE:Lcom/noobjsk/capture/CapBubble;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 65
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private openList()V
    .locals 3

    .line 216
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/noobjsk/capture/CapBubble;->ctx:Landroid/content/Context;

    const-class v2, Lcom/noobjsk/capture/CapListActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 217
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 218
    iget-object v1, p0, Lcom/noobjsk/capture/CapBubble;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 220
    goto :goto_0

    .line 219
    :catchall_0
    move-exception v0

    .line 221
    :goto_0
    return-void
.end method

.method private openMenu()V
    .locals 3

    .line 226
    const/4 v0, 0x3

    :try_start_0
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "capture list"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "settings"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "hide bubble"

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 227
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/noobjsk/capture/CapBubble;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Noob_JSK capture"

    .line 228
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/noobjsk/capture/CapBubble$3;

    invoke-direct {v2, p0}, Lcom/noobjsk/capture/CapBubble$3;-><init>(Lcom/noobjsk/capture/CapBubble;)V

    .line 229
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 237
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 240
    goto :goto_0

    .line 238
    :catchall_0
    move-exception v0

    .line 239
    invoke-direct {p0}, Lcom/noobjsk/capture/CapBubble;->openList()V

    .line 241
    :goto_0
    return-void
.end method

.method private openSettings()V
    .locals 3

    .line 245
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/noobjsk/capture/CapBubble;->ctx:Landroid/content/Context;

    const-class v2, Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 246
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 247
    iget-object v1, p0, Lcom/noobjsk/capture/CapBubble;->ctx:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 249
    goto :goto_0

    .line 248
    :catchall_0
    move-exception v0

    .line 250
    :goto_0
    return-void
.end method

.method private refreshCount()V
    .locals 2

    .line 254
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v0}, Lcom/noobjsk/capture/CapPrefs;->enabled()Z

    move-result v0

    .line 255
    if-nez v0, :cond_1

    .line 256
    iget v0, p0, Lcom/noobjsk/capture/CapBubble;->lastCount:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 257
    iput v1, p0, Lcom/noobjsk/capture/CapBubble;->lastCount:I

    .line 258
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapBubble;->refresh()V

    .line 260
    :cond_0
    return-void

    .line 262
    :cond_1
    invoke-static {}, Lcom/noobjsk/capture/CapHook;->store()Lcom/noobjsk/capture/CapStore;

    move-result-object v0

    .line 263
    if-nez v0, :cond_2

    return-void

    .line 264
    :cond_2
    invoke-virtual {v0}, Lcom/noobjsk/capture/CapStore;->countAll()I

    move-result v0

    .line 265
    iget v1, p0, Lcom/noobjsk/capture/CapBubble;->lastCount:I

    if-eq v0, v1, :cond_3

    .line 266
    iput v0, p0, Lcom/noobjsk/capture/CapBubble;->lastCount:I

    .line 267
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapBubble;->refresh()V

    .line 269
    :cond_3
    return-void
.end method

.method private startTicking()V
    .locals 4

    .line 192
    iget-boolean v0, p0, Lcom/noobjsk/capture/CapBubble;->ticking:Z

    if-eqz v0, :cond_0

    return-void

    .line 193
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/noobjsk/capture/CapBubble;->ticking:Z

    .line 194
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/noobjsk/capture/CapBubble;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 195
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/noobjsk/capture/CapBubble;->tick:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 196
    return-void
.end method

.method private stopTicking()V
    .locals 2

    .line 199
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/noobjsk/capture/CapBubble;->ticking:Z

    .line 200
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/noobjsk/capture/CapBubble;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 201
    return-void
.end method

.method private toggle()V
    .locals 3

    .line 204
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v0}, Lcom/noobjsk/capture/CapPrefs;->enabled()Z

    move-result v0

    .line 205
    xor-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/noobjsk/capture/CapBubble;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v1, v0}, Lcom/noobjsk/capture/CapPrefs;->setEnabled(Z)V

    .line 206
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapBubble;->refresh()V

    .line 207
    iget-object v1, p0, Lcom/noobjsk/capture/CapBubble;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/noobjsk/capture/CapInit;->notifyChanged(Landroid/content/Context;)V

    .line 209
    :try_start_0
    iget-object v1, p0, Lcom/noobjsk/capture/CapBubble;->ctx:Landroid/content/Context;

    if-eqz v0, :cond_0

    const-string v0, "CAPTURE ON"

    goto :goto_0

    :cond_0
    const-string v0, "CAPTURE OFF"

    :goto_0
    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 211
    goto :goto_1

    .line 210
    :catchall_0
    move-exception v0

    .line 212
    :goto_1
    return-void
.end method


# virtual methods
.method public hide()V
    .locals 2

    .line 183
    invoke-direct {p0}, Lcom/noobjsk/capture/CapBubble;->stopTicking()V

    .line 185
    :try_start_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->root:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/noobjsk/capture/CapBubble;->root:Landroid/widget/LinearLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 187
    :cond_0
    goto :goto_0

    .line 186
    :catchall_0
    move-exception v0

    .line 188
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/noobjsk/capture/CapBubble;->root:Landroid/widget/LinearLayout;

    .line 189
    return-void
.end method

.method public isShowing()Z
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->root:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public refresh()V
    .locals 5

    .line 273
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->root:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->label:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_3

    .line 275
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v0}, Lcom/noobjsk/capture/CapPrefs;->enabled()Z

    move-result v0

    .line 280
    if-eqz v0, :cond_2

    .line 281
    invoke-static {}, Lcom/noobjsk/capture/CapHook;->store()Lcom/noobjsk/capture/CapStore;

    move-result-object v0

    .line 282
    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/noobjsk/capture/CapStore;->countAll()I

    move-result v0

    .line 283
    :goto_0
    iput v0, p0, Lcom/noobjsk/capture/CapBubble;->lastCount:I

    .line 284
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u25cf CAP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 285
    sget v1, Lcom/noobjsk/capture/CapBubble;->GREEN:I

    .line 286
    nop

    .line 287
    nop

    .line 288
    const/4 v2, 0x2

    move v2, v1

    const/4 v3, 0x2

    goto :goto_1

    .line 289
    :cond_2
    const-string v0, "\u25cb CAP"

    .line 290
    sget v1, Lcom/noobjsk/capture/CapBubble;->PAUSED:I

    .line 291
    nop

    .line 292
    sget v2, Lcom/noobjsk/capture/CapBubble;->DIM:I

    const/4 v3, 0x1

    .line 294
    :goto_1
    iget-object v4, p0, Lcom/noobjsk/capture/CapBubble;->label:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 295
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->label:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 296
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 297
    sget v1, Lcom/noobjsk/capture/CapBubble;->BG:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 298
    const/16 v1, 0xe

    invoke-direct {p0, v1}, Lcom/noobjsk/capture/CapBubble;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 299
    invoke-direct {p0, v3}, Lcom/noobjsk/capture/CapBubble;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 300
    iget-object v1, p0, Lcom/noobjsk/capture/CapBubble;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 302
    goto :goto_2

    .line 301
    :catchall_0
    move-exception v0

    .line 303
    :goto_2
    return-void

    .line 273
    :cond_3
    :goto_3
    return-void
.end method

.method public show()V
    .locals 13

    .line 90
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapBubble;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 91
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapBubble;->refresh()V

    .line 92
    return-void

    .line 94
    :cond_0
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/noobjsk/capture/CapBubble;->canDraw(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 96
    :cond_1
    :try_start_0
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/noobjsk/capture/CapBubble;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/noobjsk/capture/CapBubble;->root:Landroid/widget/LinearLayout;

    .line 97
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 98
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->root:Landroid/widget/LinearLayout;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 100
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 101
    sget v1, Lcom/noobjsk/capture/CapBubble;->BG:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 102
    const/16 v1, 0xe

    invoke-direct {p0, v1}, Lcom/noobjsk/capture/CapBubble;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 103
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/noobjsk/capture/CapBubble;->dp(I)I

    move-result v2

    sget v3, Lcom/noobjsk/capture/CapBubble;->GREEN:I

    invoke-virtual {v0, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 104
    iget-object v2, p0, Lcom/noobjsk/capture/CapBubble;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 105
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->root:Landroid/widget/LinearLayout;

    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lcom/noobjsk/capture/CapBubble;->dp(I)I

    move-result v2

    const/4 v4, 0x7

    invoke-direct {p0, v4}, Lcom/noobjsk/capture/CapBubble;->dp(I)I

    move-result v5

    const/16 v6, 0xc

    invoke-direct {p0, v6}, Lcom/noobjsk/capture/CapBubble;->dp(I)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/noobjsk/capture/CapBubble;->dp(I)I

    move-result v4

    invoke-virtual {v0, v2, v5, v7, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 107
    new-instance v0, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/noobjsk/capture/CapBubble;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/noobjsk/capture/CapBubble;->label:Landroid/widget/TextView;

    .line 108
    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 109
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->label:Landroid/widget/TextView;

    const/4 v1, 0x2

    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 110
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->label:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 111
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->root:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/noobjsk/capture/CapBubble;->label:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 113
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/4 v8, -0x2

    const/4 v9, -0x2

    .line 116
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_2

    .line 117
    const/16 v1, 0x7f6

    const/16 v10, 0x7f6

    goto :goto_0

    .line 118
    :cond_2
    const/16 v1, 0x7d2

    const/16 v10, 0x7d2

    :goto_0
    const/16 v11, 0x208

    const/4 v12, -0x3

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v0, p0, Lcom/noobjsk/capture/CapBubble;->lp:Landroid/view/WindowManager$LayoutParams;

    .line 122
    const v1, 0x800033

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 124
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v0}, Lcom/noobjsk/capture/CapPrefs;->bubbleX()I

    move-result v0

    .line 125
    iget-object v1, p0, Lcom/noobjsk/capture/CapBubble;->prefs:Lcom/noobjsk/capture/CapPrefs;

    invoke-virtual {v1}, Lcom/noobjsk/capture/CapPrefs;->bubbleY()I

    move-result v1

    .line 126
    iget-object v2, p0, Lcom/noobjsk/capture/CapBubble;->lp:Landroid/view/WindowManager$LayoutParams;

    if-ltz v0, :cond_3

    goto :goto_1

    :cond_3
    invoke-direct {p0, v6}, Lcom/noobjsk/capture/CapBubble;->dp(I)I

    move-result v0

    :goto_1
    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 127
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->lp:Landroid/view/WindowManager$LayoutParams;

    if-ltz v1, :cond_4

    goto :goto_2

    :cond_4
    const/16 v1, 0xa0

    invoke-direct {p0, v1}, Lcom/noobjsk/capture/CapBubble;->dp(I)I

    move-result v1

    :goto_2
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 129
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->root:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/noobjsk/capture/CapBubble$2;

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapBubble$2;-><init>(Lcom/noobjsk/capture/CapBubble;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 174
    iget-object v0, p0, Lcom/noobjsk/capture/CapBubble;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/noobjsk/capture/CapBubble;->root:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/noobjsk/capture/CapBubble;->lp:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    invoke-direct {p0}, Lcom/noobjsk/capture/CapBubble;->startTicking()V

    .line 176
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapBubble;->refresh()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 179
    goto :goto_3

    .line 177
    :catchall_0
    move-exception v0

    .line 178
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/noobjsk/capture/CapBubble;->root:Landroid/widget/LinearLayout;

    .line 180
    :goto_3
    return-void
.end method
