.class Lcom/noobjsk/capture/CapPermissionsActivity$3;
.super Ljava/lang/Object;
.source "CapPermissionsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapPermissionsActivity;->row(Lcom/noobjsk/capture/CapPerms$Item;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/noobjsk/capture/CapPermissionsActivity;

.field final synthetic val$it:Lcom/noobjsk/capture/CapPerms$Item;


# direct methods
.method constructor <init>(Lcom/noobjsk/capture/CapPermissionsActivity;Lcom/noobjsk/capture/CapPerms$Item;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 178
    iput-object p1, p0, Lcom/noobjsk/capture/CapPermissionsActivity$3;->this$0:Lcom/noobjsk/capture/CapPermissionsActivity;

    iput-object p2, p0, Lcom/noobjsk/capture/CapPermissionsActivity$3;->val$it:Lcom/noobjsk/capture/CapPerms$Item;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 181
    iget-object p1, p0, Lcom/noobjsk/capture/CapPermissionsActivity$3;->this$0:Lcom/noobjsk/capture/CapPermissionsActivity;

    iget-object v0, p0, Lcom/noobjsk/capture/CapPermissionsActivity$3;->val$it:Lcom/noobjsk/capture/CapPerms$Item;

    invoke-static {p1, v0}, Lcom/noobjsk/capture/CapPermissionsActivity;->access$100(Lcom/noobjsk/capture/CapPermissionsActivity;Lcom/noobjsk/capture/CapPerms$Item;)V

    .line 182
    return-void
.end method
