.class Lcom/noobjsk/capture/CapPermissionsActivity$1;
.super Ljava/lang/Object;
.source "CapPermissionsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapPermissionsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapPermissionsActivity;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapPermissionsActivity;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/noobjsk/capture/CapPermissionsActivity$1;->this$0:Lcom/noobjsk/capture/CapPermissionsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 58
    iget-object p1, p0, Lcom/noobjsk/capture/CapPermissionsActivity$1;->this$0:Lcom/noobjsk/capture/CapPermissionsActivity;

    invoke-virtual {p1}, Lcom/noobjsk/capture/CapPermissionsActivity;->finish()V

    .line 59
    return-void
.end method
