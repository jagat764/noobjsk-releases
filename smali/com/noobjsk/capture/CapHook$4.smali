.class Lcom/noobjsk/capture/CapHook$4;
.super Ljava/lang/Object;
.source "CapHook.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/noobjsk/capture/CapHook;->record(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "[",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$fwd:Ljava/util/Map;

.field final synthetic val$method:Ljava/lang/String;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 683
    iput-object p1, p0, Lcom/noobjsk/capture/CapHook$4;->val$url:Ljava/lang/String;

    iput-object p2, p0, Lcom/noobjsk/capture/CapHook$4;->val$method:Ljava/lang/String;

    iput-object p3, p0, Lcom/noobjsk/capture/CapHook$4;->val$fwd:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 683
    invoke-virtual {p0}, Lcom/noobjsk/capture/CapHook$4;->call()[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public call()[Ljava/lang/Object;
    .locals 3

    .line 686
    iget-object v0, p0, Lcom/noobjsk/capture/CapHook$4;->val$url:Ljava/lang/String;

    iget-object v1, p0, Lcom/noobjsk/capture/CapHook$4;->val$method:Ljava/lang/String;

    iget-object v2, p0, Lcom/noobjsk/capture/CapHook$4;->val$fwd:Ljava/util/Map;

    invoke-static {v0, v1, v2}, Lcom/noobjsk/capture/CapHook;->access$000(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
