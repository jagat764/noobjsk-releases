.class public final Lcom/google/android/gms/internal/measurement/h8;
.super Lcom/google/android/gms/internal/measurement/j8;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# instance fields
.field public final b:[B

.field public c:I

.field public d:I

.field public e:I


# direct methods
.method public synthetic constructor <init>([BIIZLcom/google/android/gms/internal/measurement/g8;)V
    .locals 0

    .line 1
    const/4 p2, 0x0

    .line 2
    invoke-direct {p0, p2}, Lcom/google/android/gms/internal/measurement/j8;-><init>(Lcom/google/android/gms/internal/measurement/i8;)V

    .line 3
    .line 4
    .line 5
    const p2, 0x7fffffff

    .line 6
    .line 7
    .line 8
    iput p2, p0, Lcom/google/android/gms/internal/measurement/h8;->e:I

    .line 9
    .line 10
    iput-object p1, p0, Lcom/google/android/gms/internal/measurement/h8;->b:[B

    .line 11
    .line 12
    const/4 p1, 0x0

    .line 13
    iput p1, p0, Lcom/google/android/gms/internal/measurement/h8;->c:I

    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final c(I)I
    .locals 3

    .line 1
    iget p1, p0, Lcom/google/android/gms/internal/measurement/h8;->e:I

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    iput v0, p0, Lcom/google/android/gms/internal/measurement/h8;->e:I

    .line 5
    .line 6
    iget v1, p0, Lcom/google/android/gms/internal/measurement/h8;->c:I

    .line 7
    .line 8
    iget v2, p0, Lcom/google/android/gms/internal/measurement/h8;->d:I

    .line 9
    .line 10
    add-int/2addr v1, v2

    .line 11
    iput v1, p0, Lcom/google/android/gms/internal/measurement/h8;->c:I

    .line 12
    .line 13
    if-lez v1, :cond_0

    .line 14
    .line 15
    iput v1, p0, Lcom/google/android/gms/internal/measurement/h8;->d:I

    .line 16
    .line 17
    iput v0, p0, Lcom/google/android/gms/internal/measurement/h8;->c:I

    .line 18
    .line 19
    return p1

    .line 20
    :cond_0
    iput v0, p0, Lcom/google/android/gms/internal/measurement/h8;->d:I

    .line 21
    .line 22
    return p1
.end method
