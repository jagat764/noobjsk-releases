.class public final Li6/t;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# static fields
.field public static final a:Li6/t;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Li6/t;

    .line 2
    .line 3
    invoke-direct {v0}, Li6/t;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Li6/t;->a:Li6/t;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "<!DOCTYPE html><html><head><meta content=\"text/html; charset=utf-8\" http-equiv=\"Content-Type\"/><meta name=\"color-scheme\" content=\"light dark\"><meta name=\"viewport\" content=\"width=device-width, initial-scale=1, user-scalable=no, minimal-ui\">"

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string v1, ""

    .line 12
    .line 13
    if-eqz p1, :cond_1

    .line 14
    .line 15
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    if-nez v2, :cond_0

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    .line 23
    .line 24
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 25
    .line 26
    .line 27
    const-string v3, "<title>"

    .line 28
    .line 29
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    const-string p1, "</title>"

    .line 36
    .line 37
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    goto :goto_1

    .line 45
    :cond_1
    :goto_0
    move-object p1, v1

    .line 46
    :goto_1
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    if-eqz p2, :cond_2

    .line 50
    .line 51
    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    .line 52
    .line 53
    .line 54
    move-result p1

    .line 55
    if-nez p1, :cond_3

    .line 56
    .line 57
    :cond_2
    move-object p2, v1

    .line 58
    :cond_3
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    const-string p1, "<style>:root{--nb-bg:#05070a;--nb-fg:#3dff7a;--nb-dim:#1f7a41;--nb-amb:#ffb020}html,body{background-color:#05070a!important;color:#3dff7a!important;font-family:ui-monospace,Menlo,Consolas,monospace!important}body{background-image:radial-gradient(140% 70% at 50% 0%,#0b1f14 0%,#05070a 62%)!important}body *{font-family:inherit!important}body::before{content:\'\';position:fixed;top:0;left:0;right:0;bottom:0;z-index:9;pointer-events:none;background:repeating-linear-gradient(180deg,rgba(61,255,122,.045) 0,rgba(61,255,122,.045) 1px,transparent 1px,transparent 3px)}body::after{content:\'\';position:fixed;top:0;left:0;right:0;bottom:0;z-index:8;pointer-events:none;background-image:linear-gradient(rgba(61,255,122,.055) 1px,transparent 1px),linear-gradient(90deg,rgba(61,255,122,.055) 1px,transparent 1px);background-size:28px 28px;-webkit-mask-image:radial-gradient(75% 55% at 50% 28%,#000 0,transparent 78%);mask-image:radial-gradient(75% 55% at 50% 28%,#000 0,transparent 78%)}#gesture-indicator{background:transparent!important}#content{color:#3dff7a!important}.nb-boot{margin:0 0 14px;padding:10px 12px;border:1px solid rgba(61,255,122,.32);border-left:2px solid #3dff7a;border-radius:4px;background:rgba(6,16,11,.92);text-align:left;font-size:10.5px;line-height:1.55;box-shadow:0 0 20px rgba(61,255,122,.08),0 0 22px rgba(61,255,122,.05) inset,0 0 14px rgba(0,0,0,.7)}.nb-head{color:#3dff7a;font-size:9.5px;letter-spacing:.09em;text-transform:uppercase;border-bottom:1px dashed rgba(61,255,122,.18);padding-bottom:5px;margin-bottom:6px;opacity:.85}.nb-log span{display:block;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;color:#2fbf63}.nb-log em{color:#175c33;font-style:normal;margin-right:5px}.nb-log i{font-style:normal;color:#3dff7a;float:right}.nb-log b{font-weight:400;color:#ffb020;float:right}.nb-credit{margin:18px auto 0;padding:0 6px;text-align:left;font-size:11px;color:#2fbf63}.nb-credit .nb-p{color:#3dff7a}.nb-credit .nb-p::after{content:\'_\';color:#3dff7a;animation:nbblink 1.05s steps(1) infinite}.nb-credit .nb-out{display:block;margin:5px 0 0 14px;color:#9dffc0;letter-spacing:.2em;font-size:12px;text-shadow:0 0 10px rgba(61,255,122,.5)}@keyframes nbblink{0%,49%{opacity:1}50%,100%{opacity:0}}.search_part{margin-bottom:8px!important}.search_bar_wrapper{margin-top:10px!important}.search_bar{background-color:rgba(7,19,13,.9)!important;border:1px solid rgba(61,255,122,.34)!important;border-radius:3px!important;box-shadow:0 0 16px rgba(61,255,122,.09),0 0 0 1px rgba(61,255,122,.05)!important}.search_bar_active,.sug-form-active .search_bar{background-color:rgba(7,19,13,.97)!important;border-color:rgba(61,255,122,.6)!important}#search_input{color:#3dff7a!important;caret-color:#3dff7a!important;font-size:13px!important}#search_input::placeholder{color:#1f7a41}#search_submit{color:#3dff7a!important;font-weight:400!important}.logo img{opacity:.5;filter:hue-rotate(55deg) saturate(1.3)}#bookmark_part{background-color:transparent!important}.box .title{background-color:#08130d!important;color:#3dff7a!important;border:1px solid rgba(61,255,122,.22)!important;box-shadow:none!important}.box .overlay{border:1px solid rgba(61,255,122,.18)!important}.box .url{color:#1f7a41!important}.opSug_wpr{background-color:#07120c!important;border:1px solid rgba(61,255,122,.28)!important}.sug-item{color:#3dff7a!important;background-color:transparent!important}</style></head>"

    .line 62
    .line 63
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/noobjsk/capture/CapAnim;->extra()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    return-object p1
.end method
