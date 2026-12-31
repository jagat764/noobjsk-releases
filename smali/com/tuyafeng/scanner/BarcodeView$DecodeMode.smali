.class final enum Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;
.super Ljava/lang/Enum;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tuyafeng/scanner/BarcodeView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DecodeMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum CONTINUOUS:Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;

.field public static final enum NONE:Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;

.field public static final enum SINGLE:Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;

.field public static final synthetic e:[Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    new-instance v0, Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;

    .line 2
    .line 3
    const-string v1, "NONE"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2}, Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;-><init>(Ljava/lang/String;I)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;->NONE:Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;

    .line 10
    .line 11
    new-instance v1, Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;

    .line 12
    .line 13
    const-string v3, "SINGLE"

    .line 14
    .line 15
    const/4 v4, 0x1

    .line 16
    invoke-direct {v1, v3, v4}, Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;-><init>(Ljava/lang/String;I)V

    .line 17
    .line 18
    .line 19
    sput-object v1, Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;->SINGLE:Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;

    .line 20
    .line 21
    new-instance v3, Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;

    .line 22
    .line 23
    const-string v5, "CONTINUOUS"

    .line 24
    .line 25
    const/4 v6, 0x2

    .line 26
    invoke-direct {v3, v5, v6}, Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;-><init>(Ljava/lang/String;I)V

    .line 27
    .line 28
    .line 29
    sput-object v3, Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;->CONTINUOUS:Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;

    .line 30
    .line 31
    const/4 v5, 0x3

    .line 32
    new-array v5, v5, [Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;

    .line 33
    .line 34
    aput-object v0, v5, v2

    .line 35
    .line 36
    aput-object v1, v5, v4

    .line 37
    .line 38
    aput-object v3, v5, v6

    .line 39
    .line 40
    sput-object v5, Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;->e:[Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;

    .line 41
    .line 42
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;
    .locals 1

    .line 1
    const-class v0, Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;
    .locals 1

    .line 1
    sget-object v0, Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;->e:[Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lcom/tuyafeng/scanner/BarcodeView$DecodeMode;

    .line 8
    .line 9
    return-object v0
.end method
