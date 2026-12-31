.class Lcom/noobjsk/capture/CapSettingsActivity$10;
.super Ljava/lang/Object;
.source "CapSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 234
    iput-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$10;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 237
    iget-object p1, p0, Lcom/noobjsk/capture/CapSettingsActivity$10;->this$0:Lcom/noobjsk/capture/CapSettingsActivity;

    invoke-virtual {p1}, Lcom/noobjsk/capture/CapSettingsActivity;->finish()V

    .line 238
    return-void
.end method
