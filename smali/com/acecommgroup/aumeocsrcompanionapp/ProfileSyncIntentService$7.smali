.class Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$7;
.super Ljava/lang/Object;
.source "ProfileSyncIntentService.java"

# interfaces
.implements Lcom/android/volley/Response$ErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->goDownloadProfiles()V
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

    .line 405
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$7;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onErrorResponse(Lcom/android/volley/VolleyError;)V
    .locals 1

    .line 411
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$7;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)Landroid/os/Handler;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method
