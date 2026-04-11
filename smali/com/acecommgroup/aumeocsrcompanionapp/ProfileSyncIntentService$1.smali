.class Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$1;
.super Ljava/lang/Object;
.source "ProfileSyncIntentService.java"

# interfaces
.implements Lcom/android/volley/RetryPolicy;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCurrentRetryCount()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getCurrentTimeout()I
    .locals 1

    const/16 v0, 0x2710

    return v0
.end method

.method public retry(Lcom/android/volley/VolleyError;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/volley/VolleyError;
        }
    .end annotation

    .line 43
    invoke-virtual {p1}, Lcom/android/volley/VolleyError;->printStackTrace()V

    .line 44
    throw p1
.end method
