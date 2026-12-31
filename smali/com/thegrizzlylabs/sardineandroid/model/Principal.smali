.class public Lcom/thegrizzlylabs/sardineandroid/model/Principal;
.super Ljava/lang/Object;
.source "r8-map-id-72e9e9c5589f18e1ed13a69d3e7c73b2e3d9ffd57fb58e63d1f1ce592633c5db"


# annotations
.annotation runtime Lorg/simpleframework/xml/Namespace;
    prefix = "D"
    reference = "DAV:"
.end annotation

.annotation runtime Lorg/simpleframework/xml/Root;
.end annotation


# instance fields
.field private all:Lcom/thegrizzlylabs/sardineandroid/model/All;
    .annotation runtime Lorg/simpleframework/xml/Element;
        required = false
    .end annotation
.end field

.field private authenticated:Lcom/thegrizzlylabs/sardineandroid/model/Authenticated;
    .annotation runtime Lorg/simpleframework/xml/Element;
        required = false
    .end annotation
.end field

.field private href:Ljava/lang/String;
    .annotation runtime Lorg/simpleframework/xml/Element;
        required = false
    .end annotation
.end field

.field private property:Lcom/thegrizzlylabs/sardineandroid/model/Property;
    .annotation runtime Lorg/simpleframework/xml/Element;
        required = false
    .end annotation
.end field

.field private self:Lcom/thegrizzlylabs/sardineandroid/model/Self;
    .annotation runtime Lorg/simpleframework/xml/Element;
        required = false
    .end annotation
.end field

.field private unauthenticated:Lcom/thegrizzlylabs/sardineandroid/model/Unauthenticated;
    .annotation runtime Lorg/simpleframework/xml/Element;
        required = false
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public getAll()Lcom/thegrizzlylabs/sardineandroid/model/All;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/thegrizzlylabs/sardineandroid/model/Principal;->all:Lcom/thegrizzlylabs/sardineandroid/model/All;

    .line 2
    .line 3
    return-object v0
.end method

.method public getAuthenticated()Lcom/thegrizzlylabs/sardineandroid/model/Authenticated;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/thegrizzlylabs/sardineandroid/model/Principal;->authenticated:Lcom/thegrizzlylabs/sardineandroid/model/Authenticated;

    .line 2
    .line 3
    return-object v0
.end method

.method public getHref()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/thegrizzlylabs/sardineandroid/model/Principal;->href:Ljava/lang/String;

    .line 2
    .line 3
    return-object v0
.end method

.method public getProperty()Lcom/thegrizzlylabs/sardineandroid/model/Property;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/thegrizzlylabs/sardineandroid/model/Principal;->property:Lcom/thegrizzlylabs/sardineandroid/model/Property;

    .line 2
    .line 3
    return-object v0
.end method

.method public getSelf()Lcom/thegrizzlylabs/sardineandroid/model/Self;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/thegrizzlylabs/sardineandroid/model/Principal;->self:Lcom/thegrizzlylabs/sardineandroid/model/Self;

    .line 2
    .line 3
    return-object v0
.end method

.method public getUnauthenticated()Lcom/thegrizzlylabs/sardineandroid/model/Unauthenticated;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/thegrizzlylabs/sardineandroid/model/Principal;->unauthenticated:Lcom/thegrizzlylabs/sardineandroid/model/Unauthenticated;

    .line 2
    .line 3
    return-object v0
.end method

.method public setAll(Lcom/thegrizzlylabs/sardineandroid/model/All;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/thegrizzlylabs/sardineandroid/model/Principal;->all:Lcom/thegrizzlylabs/sardineandroid/model/All;

    .line 2
    .line 3
    return-void
.end method

.method public setAuthenticated(Lcom/thegrizzlylabs/sardineandroid/model/Authenticated;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/thegrizzlylabs/sardineandroid/model/Principal;->authenticated:Lcom/thegrizzlylabs/sardineandroid/model/Authenticated;

    .line 2
    .line 3
    return-void
.end method

.method public setHref(Ljava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/thegrizzlylabs/sardineandroid/model/Principal;->href:Ljava/lang/String;

    .line 2
    .line 3
    return-void
.end method

.method public setProperty(Lcom/thegrizzlylabs/sardineandroid/model/Property;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/thegrizzlylabs/sardineandroid/model/Principal;->property:Lcom/thegrizzlylabs/sardineandroid/model/Property;

    .line 2
    .line 3
    return-void
.end method

.method public setSelf(Lcom/thegrizzlylabs/sardineandroid/model/Self;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/thegrizzlylabs/sardineandroid/model/Principal;->self:Lcom/thegrizzlylabs/sardineandroid/model/Self;

    .line 2
    .line 3
    return-void
.end method

.method public setUnauthenticated(Lcom/thegrizzlylabs/sardineandroid/model/Unauthenticated;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/thegrizzlylabs/sardineandroid/model/Principal;->unauthenticated:Lcom/thegrizzlylabs/sardineandroid/model/Unauthenticated;

    .line 2
    .line 3
    return-void
.end method
