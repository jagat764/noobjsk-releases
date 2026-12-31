.class public Lcom/noobjsk/capture/CapSetupActivity;
.super Landroid/app/Activity;
.source "CapSetupActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 19
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 21
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 22
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 23
    sget v1, Lcom/noobjsk/capture/Ui;->BG:I

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 24
    const/16 v1, 0x10

    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v3, 0x18

    invoke-static {p0, v3}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 26
    const/16 v2, 0xd

    sget v3, Lcom/noobjsk/capture/Ui;->GREEN:I

    const-string v4, "root@noobjsk:~$ capture --setup"

    invoke-static {p0, v4, v2, v3, v0}, Lcom/noobjsk/capture/Ui;->mono(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 28
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 29
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 30
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 31
    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-static {p0, v1}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v0, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 33
    const-string v0, "The capture toggle floats over the browser, so it needs the\n\"display over other apps\" permission.\n\n1. Tap GRANT below\n2. Enable it for Via (Noob_JSK)\n3. Come back - the CAP bubble appears\n\nTap the bubble to toggle capture on/off.\nLong-press it to open the capture list.\nWhile capture is on the bubble shows a live count."

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 43
    const-string v0, "WHAT IS CAPTURED"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->section(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 44
    const-string v0, "SUBRESOURCES (scripts, xhr/fetch, css, images, fonts, media):\nURL, method, request headers, status, response\nheaders and body.\n\nMAIN-FRAME NAVIGATIONS: metadata only. Documents are\nleft to WebView so a page can never render blank.\n\nREQUEST BODIES: XHR/fetch bodies are recovered by a JS\nbridge and marked \"captured, not replayed\". Bodies the\nWebView API cannot expose (form submits, beacons) are\nrecorded as unavailable - never guessed.\n\nNOT captured: traffic from other apps."

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 56
    const-string v0, "EXPORT"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->section(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 57
    const-string v0, "[zip+har] writes one zip containing:\n  manifest.json, index.jsonl, capture.har\n  and one .txt per entry.\n\ncapture.har is HAR 1.2 - drag it into Chrome DevTools\n(Network > import HAR) or any HAR viewer."

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 64
    const-string v0, "PRIVACY"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->section(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 65
    const-string v0, "Captured data can contain credentials, session tokens and\npersonal information. Only capture traffic you own or\nare authorised to inspect, and handle exports carefully.\nExports are plain text inside a zip - not encrypted."

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 71
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 72
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    const-string v0, "[ GRANT OVERLAY PERMISSION ]"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 76
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 77
    const/16 v2, 0xc

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0xe

    invoke-static {p0, v4}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v4}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 78
    new-instance v3, Lcom/noobjsk/capture/CapSetupActivity$1;

    invoke-direct {v3, p0}, Lcom/noobjsk/capture/CapSetupActivity$1;-><init>(Lcom/noobjsk/capture/CapSetupActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 94
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 96
    const-string v0, "[ OPEN CAPTURE LIST ]"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 97
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 98
    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/Button;->setPadding(IIII)V

    .line 99
    new-instance v3, Lcom/noobjsk/capture/CapSetupActivity$2;

    invoke-direct {v3, p0}, Lcom/noobjsk/capture/CapSetupActivity$2;-><init>(Lcom/noobjsk/capture/CapSetupActivity;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    const-string v0, "[ HOST STATS ]"

    invoke-static {p0, v0}, Lcom/noobjsk/capture/Ui;->btn(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 108
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 109
    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v2}, Lcom/noobjsk/capture/Ui;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/widget/Button;->setPadding(IIII)V

    .line 110
    new-instance v1, Lcom/noobjsk/capture/CapSetupActivity$3;

    invoke-direct {v1, p0}, Lcom/noobjsk/capture/CapSetupActivity$3;-><init>(Lcom/noobjsk/capture/CapSetupActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 118
    invoke-static {p0, p1}, Lcom/noobjsk/capture/Ui;->addCredit(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    .line 119
    invoke-static {p0, p1}, Lcom/noobjsk/capture/CapInsets;->setContent(Landroid/app/Activity;Landroid/view/View;)V

    .line 120
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 124
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 125
    invoke-static {p0}, Lcom/noobjsk/capture/CapInit;->refresh(Landroid/content/Context;)V

    .line 126
    return-void
.end method
