.class Lcom/noobjsk/capture/Ui$7;
.super Ljava/lang/Object;
.source "Ui.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/Ui;->check(Landroid/content/Context;Ljava/lang/String;[Z)Landroid/widget/CheckBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$v:[Z


# direct methods
.method constructor <init>([Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 562
    iput-object p1, p0, Lcom/noobjsk/capture/Ui$7;->val$v:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 565
    iget-object p1, p0, Lcom/noobjsk/capture/Ui$7;->val$v:[Z

    const/4 v0, 0x0

    aput-boolean p2, p1, v0

    .line 566
    return-void
.end method
