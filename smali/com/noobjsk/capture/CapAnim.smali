.class public final Lcom/noobjsk/capture/CapAnim;
.super Ljava/lang/Object;
.source "CapAnim.java"


# static fields
.field static volatile APP:Landroid/content/Context; = null

.field static final CSS:Ljava/lang/String; = "<style>@keyframes nbfade{from{opacity:0;transform:translateY(10px)}to{opacity:1;transform:none}}@keyframes nbfadefast{from{opacity:0}to{opacity:1}}@keyframes nbtype{from{max-width:0}to{max-width:15ch}}@keyframes nbgrow{to{max-width:none}}@keyframes nbblink2{0%,49%{opacity:1}50%,100%{opacity:0}}@keyframes nbflicker{0%,100%{opacity:.030}2%{opacity:.012}4%{opacity:.038}31%{opacity:.016}33%{opacity:.041}52%{opacity:.021}54%{opacity:.036}91%{opacity:.014}}@keyframes nbdrift{from{transform:translateY(0)}to{transform:translateY(6px)}}@keyframes nbglow{0%,100%{text-shadow:0 0 8px rgba(61,255,122,.45)}50%{text-shadow:0 0 16px rgba(61,255,122,.85)}}@keyframes nbscan{from{top:-8%}to{top:108%}}.nb-boot{animation:nbfade .42s ease-out both}.nb-log span{animation:nbfadefast .30s ease-out both;opacity:0}.nb-log span:nth-child(1){animation-delay:.04s}.nb-log span:nth-child(2){animation-delay:.10s}.nb-log span:nth-child(3){animation-delay:.16s}.nb-log span:nth-child(4){animation-delay:.22s}.nb-log span:nth-child(5){animation-delay:.28s}.nb-log span:nth-child(n+6){animation-delay:.34s}.search_part{animation:nbfade .45s ease-out both;animation-delay:.36s}.search_bar{animation:nbglow 3.6s ease-in-out infinite}#bookmark_part{animation:nbfade .48s ease-out both;animation-delay:.44s}.nb-credit{animation:nbfade .34s ease-out both;animation-delay:.50s}.nb-credit .nb-p{display:inline-block;overflow:hidden;white-space:nowrap;vertical-align:bottom;max-width:15ch;animation:nbtype 0.75s steps(15,end) both,nbgrow .01s linear 1.33s both;animation-delay:.58s,.58s}.nb-credit .nb-p::after{content:\'_\';color:#3dff7a;animation:nbblink2 1.05s steps(1) infinite}.nb-credit .nb-out{animation:nbfadefast .40s ease-out both,nbglow 3.2s ease-in-out infinite;animation-delay:1.30s,1.70s}body::before{animation:nbflicker 6.5s linear infinite}#content{position:relative}#content::after{content:\'\';position:fixed;left:0;right:0;height:16vh;pointer-events:none;z-index:7;background:linear-gradient(180deg,transparent,rgba(61,255,122,.055),transparent);animation:nbscan 7.5s linear infinite}body{padding-top:env(safe-area-inset-top,0px)!important}@media (prefers-reduced-motion:reduce){.nb-boot,.nb-log span,.search_part,#bookmark_part,.nb-credit,.nb-credit .nb-p,.nb-credit .nb-out{animation:none!important;opacity:1!important}.nb-credit .nb-p{max-width:none!important}.nb-credit .nb-p::after{animation:none!important;opacity:1!important}body::before,#content::after{animation:none!important;display:none!important}}</style>"

.field static final JS:Ljava/lang/String; = "<script>(function(){try{if(window.__nbanim)return;window.__nbanim=1;var m=window.matchMedia&&window.matchMedia(\'(prefers-reduced-motion:reduce)\');if(m&&m.matches)return;var h=document.querySelector(\'.nb-head\');if(!h||!h.textContent)return;var finalTxt=h.textContent,G=\'01<>/\\\\[]{}#$%&*+=~^_|\',i=0,n=0;var t=setInterval(function(){n++;var out=\'\';for(var k=0;k<finalTxt.length;k++){if(finalTxt.charAt(k)===\' \'){out+=\' \';continue}if(k<n/3){out+=finalTxt.charAt(k)}else{out+=G.charAt(Math.floor(Math.random()*G.length))}}h.textContent=out;if(n>finalTxt.length*3){clearInterval(t);h.textContent=finalTxt}},28);setTimeout(function(){clearInterval(t);h.textContent=finalTxt},900);}catch(e){}})();</script>"

.field private static final MAX_CSS:I = 0x2328


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    return-void
.end method

.method public static describe(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 209
    :try_start_0
    new-instance v0, Lcom/noobjsk/capture/CapPrefs;

    invoke-direct {v0, p0}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/noobjsk/capture/CapPrefs;->animations()Z

    move-result p0

    .line 210
    if-eqz p0, :cond_0

    .line 211
    const-string p0, "start page animation: ON\n  typewriter credit, boot-log scramble, CRT flicker + scanline,\n  staggered element reveal. Respects the system reduced-motion setting."

    goto :goto_0

    .line 214
    :cond_0
    const-string p0, "start page animation: OFF\n  the start page is rendered exactly as in the previous build."
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 210
    :goto_0
    return-object p0

    .line 216
    :catchall_0
    move-exception p0

    .line 217
    const-string p0, "start page animation: unknown"

    return-object p0
.end method

.method public static extra()Ljava/lang/String;
    .locals 4

    .line 62
    const-string v0, ""

    :try_start_0
    sget-object v1, Lcom/noobjsk/capture/CapAnim;->APP:Landroid/content/Context;

    .line 63
    if-nez v1, :cond_0

    return-object v0

    .line 64
    :cond_0
    new-instance v2, Lcom/noobjsk/capture/CapPrefs;

    invoke-direct {v2, v1}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Lcom/noobjsk/capture/CapPrefs;->animations()Z

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    .line 65
    :cond_1
    const-string v1, "<style>@keyframes nbfade{from{opacity:0;transform:translateY(10px)}to{opacity:1;transform:none}}@keyframes nbfadefast{from{opacity:0}to{opacity:1}}@keyframes nbtype{from{max-width:0}to{max-width:15ch}}@keyframes nbgrow{to{max-width:none}}@keyframes nbblink2{0%,49%{opacity:1}50%,100%{opacity:0}}@keyframes nbflicker{0%,100%{opacity:.030}2%{opacity:.012}4%{opacity:.038}31%{opacity:.016}33%{opacity:.041}52%{opacity:.021}54%{opacity:.036}91%{opacity:.014}}@keyframes nbdrift{from{transform:translateY(0)}to{transform:translateY(6px)}}@keyframes nbglow{0%,100%{text-shadow:0 0 8px rgba(61,255,122,.45)}50%{text-shadow:0 0 16px rgba(61,255,122,.85)}}@keyframes nbscan{from{top:-8%}to{top:108%}}.nb-boot{animation:nbfade .42s ease-out both}.nb-log span{animation:nbfadefast .30s ease-out both;opacity:0}.nb-log span:nth-child(1){animation-delay:.04s}.nb-log span:nth-child(2){animation-delay:.10s}.nb-log span:nth-child(3){animation-delay:.16s}.nb-log span:nth-child(4){animation-delay:.22s}.nb-log span:nth-child(5){animation-delay:.28s}.nb-log span:nth-child(n+6){animation-delay:.34s}.search_part{animation:nbfade .45s ease-out both;animation-delay:.36s}.search_bar{animation:nbglow 3.6s ease-in-out infinite}#bookmark_part{animation:nbfade .48s ease-out both;animation-delay:.44s}.nb-credit{animation:nbfade .34s ease-out both;animation-delay:.50s}.nb-credit .nb-p{display:inline-block;overflow:hidden;white-space:nowrap;vertical-align:bottom;max-width:15ch;animation:nbtype 0.75s steps(15,end) both,nbgrow .01s linear 1.33s both;animation-delay:.58s,.58s}.nb-credit .nb-p::after{content:\'_\';color:#3dff7a;animation:nbblink2 1.05s steps(1) infinite}.nb-credit .nb-out{animation:nbfadefast .40s ease-out both,nbglow 3.2s ease-in-out infinite;animation-delay:1.30s,1.70s}body::before{animation:nbflicker 6.5s linear infinite}#content{position:relative}#content::after{content:\'\';position:fixed;left:0;right:0;height:16vh;pointer-events:none;z-index:7;background:linear-gradient(180deg,transparent,rgba(61,255,122,.055),transparent);animation:nbscan 7.5s linear infinite}body{padding-top:env(safe-area-inset-top,0px)!important}@media (prefers-reduced-motion:reduce){.nb-boot,.nb-log span,.search_part,#bookmark_part,.nb-credit,.nb-credit .nb-p,.nb-credit .nb-out{animation:none!important;opacity:1!important}.nb-credit .nb-p{max-width:none!important}.nb-credit .nb-p::after{animation:none!important;opacity:1!important}body::before,#content::after{animation:none!important;display:none!important}}</style><script>(function(){try{if(window.__nbanim)return;window.__nbanim=1;var m=window.matchMedia&&window.matchMedia(\'(prefers-reduced-motion:reduce)\');if(m&&m.matches)return;var h=document.querySelector(\'.nb-head\');if(!h||!h.textContent)return;var finalTxt=h.textContent,G=\'01<>/\\\\[]{}#$%&*+=~^_|\',i=0,n=0;var t=setInterval(function(){n++;var out=\'\';for(var k=0;k<finalTxt.length;k++){if(finalTxt.charAt(k)===\' \'){out+=\' \';continue}if(k<n/3){out+=finalTxt.charAt(k)}else{out+=G.charAt(Math.floor(Math.random()*G.length))}}h.textContent=out;if(n>finalTxt.length*3){clearInterval(t);h.textContent=finalTxt}},28);setTimeout(function(){clearInterval(t);h.textContent=finalTxt},900);}catch(e){}})();</script>"

    .line 66
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x2328

    if-le v2, v3, :cond_2

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    return-object v1

    .line 67
    :catchall_0
    move-exception v1

    .line 69
    return-object v0
.end method
