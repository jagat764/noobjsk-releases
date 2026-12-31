.class Lcom/noobjsk/capture/CapSettingsActivity$5;
.super Ljava/lang/Object;
.source "CapSettingsActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapSettingsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapSettingsActivity;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapSettingsActivity;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$5;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 128
    new-instance p1, Lcom/noobjsk/capture/CapPrefs;

    iget-object v0, p0, Lcom/noobjsk/capture/CapSettingsActivity$5;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-direct {p1, v0}, Lcom/noobjsk/capture/CapPrefs;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Lcom/noobjsk/capture/CapPrefs;->setAnimations(Z)V

    .line 129
    iget-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$5;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    .line 130
    if-eqz p2, :cond_0

    const-string p2, "animation on - reload a new tab"

    goto :goto_0

    :cond_0
    const-string p2, "animation off - reload a new tab"

    .line 129
    :goto_0
    invoke-static {p1, p2}, Lcom/noobjsk/capture/Ui;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 131
    return-void
.end method
