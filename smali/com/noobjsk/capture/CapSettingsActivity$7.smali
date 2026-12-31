.class Lcom/noobjsk/capture/CapSettingsActivity$7;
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

    .line 163
    iput-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$7;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 166
    iget-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$7;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-static {p1}, Lcom/noobjsk/capture/CapSettingsActivity;->access$100(Lcom/noobjsk/capture/CapSettingsActivity;)Lcom/noobjsk/capture/CapPrefs;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/noobjsk/capture/CapPrefs;->setRedact(Z)V

    .line 167
    return-void
.end method
