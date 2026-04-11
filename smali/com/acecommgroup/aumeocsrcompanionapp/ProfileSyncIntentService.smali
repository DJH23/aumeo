.class public Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;
.super Landroid/app/IntentService;
.source "ProfileSyncIntentService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;
    }
.end annotation


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private final mHandler:Landroid/os/Handler;

.field private mIsSyncMode:Z

.field private mRetryPolicy:Lcom/android/volley/RetryPolicy;


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "ProfileSyncIntentService"

    .line 138
    invoke-direct {p0, v0}, Landroid/app/IntentService;-><init>(Ljava/lang/String;)V

    .line 28
    const-class v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->LOG_TAG:Ljava/lang/String;

    .line 30
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$1;

    invoke-direct {v0, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->mRetryPolicy:Lcom/android/volley/RetryPolicy;

    .line 134
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;

    invoke-direct {v0, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 136
    iput-boolean v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->mIsSyncMode:Z

    return-void
.end method

.method static synthetic access$000(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->goRemoveProfiles()V

    return-void
.end method

.method static synthetic access$100(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->mIsSyncMode:Z

    return p0
.end method

.method static synthetic access$200(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->goDownloadProfiles()V

    return-void
.end method

.method static synthetic access$300(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)Landroid/os/Handler;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private goDownloadProfiles()V
    .locals 8

    .line 288
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "android_id"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 290
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://app.aumeoaudio.com/hearingProfile/list?token="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getUserToken(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 292
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v0, "token"

    .line 294
    invoke-static {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getUserToken(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "deviceId"

    .line 295
    invoke-static {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getDeviceId(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 298
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 301
    :goto_0
    new-instance v0, Lcom/android/volley/toolbox/JsonObjectRequest;

    const/4 v3, 0x0

    new-instance v6, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$6;

    invoke-direct {v6, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$6;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)V

    new-instance v7, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$7;

    invoke-direct {v7, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$7;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)V

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/android/volley/toolbox/JsonObjectRequest;-><init>(ILjava/lang/String;Lorg/json/JSONObject;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;)V

    .line 414
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->mRetryPolicy:Lcom/android/volley/RetryPolicy;

    invoke-virtual {v0, v1}, Lcom/android/volley/toolbox/JsonObjectRequest;->setRetryPolicy(Lcom/android/volley/RetryPolicy;)Lcom/android/volley/Request;

    .line 415
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->getApplication()Landroid/app/Application;

    move-result-object v1

    check-cast v1, Lcom/acecommgroup/aumeocsrcompanionapp/MainApplication;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/MainApplication;->getRequestQueue(Landroid/content/Context;)Lcom/android/volley/RequestQueue;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/volley/RequestQueue;->add(Lcom/android/volley/Request;)Lcom/android/volley/Request;

    return-void
.end method

.method private goRemoveProfiles()V
    .locals 8

    .line 226
    invoke-static {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getHearingProfilesToRemove(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v0

    .line 231
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_0

    const-string v4, "https://app.aumeoaudio.com/hearingProfile/removeByProfileLocalIdBatch"

    .line 236
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "token"

    .line 238
    invoke-static {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getUserToken(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "deviceId"

    .line 239
    invoke-static {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getDeviceId(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "data"

    .line 240
    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 242
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 248
    :goto_0
    new-instance v0, Lcom/android/volley/toolbox/JsonObjectRequest;

    const/4 v3, 0x1

    new-instance v6, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$4;

    invoke-direct {v6, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$4;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)V

    new-instance v7, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$5;

    invoke-direct {v7, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$5;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)V

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/android/volley/toolbox/JsonObjectRequest;-><init>(ILjava/lang/String;Lorg/json/JSONObject;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;)V

    .line 278
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->mRetryPolicy:Lcom/android/volley/RetryPolicy;

    invoke-virtual {v0, v1}, Lcom/android/volley/toolbox/JsonObjectRequest;->setRetryPolicy(Lcom/android/volley/RetryPolicy;)Lcom/android/volley/Request;

    .line 279
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->getApplication()Landroid/app/Application;

    move-result-object v1

    check-cast v1, Lcom/acecommgroup/aumeocsrcompanionapp/MainApplication;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/MainApplication;->getRequestQueue(Landroid/content/Context;)Lcom/android/volley/RequestQueue;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/volley/RequestQueue;->add(Lcom/android/volley/Request;)Lcom/android/volley/Request;

    goto :goto_1

    .line 282
    :cond_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :goto_1
    return-void
.end method

.method private goUploadProfiles()V
    .locals 8

    .line 172
    invoke-static {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getHearingProfilesToSend(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v0

    .line 174
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_0

    const-string v4, "https://app.aumeoaudio.com/hearingProfile/addBatch"

    .line 179
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "token"

    .line 181
    invoke-static {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getUserToken(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "data"

    .line 182
    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 184
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 190
    :goto_0
    new-instance v0, Lcom/android/volley/toolbox/JsonObjectRequest;

    const/4 v3, 0x1

    new-instance v6, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$2;

    invoke-direct {v6, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$2;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)V

    new-instance v7, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$3;

    invoke-direct {v7, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$3;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)V

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/android/volley/toolbox/JsonObjectRequest;-><init>(ILjava/lang/String;Lorg/json/JSONObject;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;)V

    .line 216
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->mRetryPolicy:Lcom/android/volley/RetryPolicy;

    invoke-virtual {v0, v1}, Lcom/android/volley/toolbox/JsonObjectRequest;->setRetryPolicy(Lcom/android/volley/RetryPolicy;)Lcom/android/volley/Request;

    .line 217
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->getApplication()Landroid/app/Application;

    move-result-object v1

    check-cast v1, Lcom/acecommgroup/aumeocsrcompanionapp/MainApplication;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/MainApplication;->getRequestQueue(Landroid/content/Context;)Lcom/android/volley/RequestQueue;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/volley/RequestQueue;->add(Lcom/android/volley/Request;)Lcom/android/volley/Request;

    goto :goto_1

    .line 220
    :cond_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :goto_1
    return-void
.end method


# virtual methods
.method protected onHandleIntent(Landroid/content/Intent;)V
    .locals 1

    .line 147
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 151
    iput-boolean v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->mIsSyncMode:Z

    const-string v0, "service.upload"

    .line 153
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 154
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->goUploadProfiles()V

    goto :goto_0

    :cond_0
    const-string v0, "service.download"

    .line 155
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 156
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->goDownloadProfiles()V

    goto :goto_0

    :cond_1
    const-string v0, "service.sync"

    .line 157
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    .line 158
    iput-boolean p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->mIsSyncMode:Z

    .line 159
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->goUploadProfiles()V

    :cond_2
    :goto_0
    return-void
.end method

.method public sendLocalBroadcast(Ljava/lang/String;)V
    .locals 1

    .line 164
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 165
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 166
    invoke-static {p0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    return-void
.end method
