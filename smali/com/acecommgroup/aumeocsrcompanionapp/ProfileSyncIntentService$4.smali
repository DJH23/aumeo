.class Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$4;
.super Ljava/lang/Object;
.source "ProfileSyncIntentService.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->goRemoveProfiles()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/android/volley/Response$Listener<",
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)V
    .locals 0

    .line 248
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$4;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 248
    check-cast p1, Lorg/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$4;->onResponse(Lorg/json/JSONObject;)V

    return-void
.end method

.method public onResponse(Lorg/json/JSONObject;)V
    .locals 1

    const-string v0, "result"

    .line 252
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    const/16 v0, 0xc8

    if-ne p1, v0, :cond_0

    .line 256
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$4;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)Landroid/os/Handler;

    move-result-object p1

    const/16 v0, 0xc

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0

    :cond_0
    const/16 v0, 0x191

    if-ne p1, v0, :cond_1

    .line 261
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$4;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)Landroid/os/Handler;

    move-result-object p1

    const/16 v0, 0xe

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0

    .line 265
    :cond_1
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$4;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)Landroid/os/Handler;

    move-result-object p1

    const/16 v0, 0xd

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :goto_0
    return-void
.end method
