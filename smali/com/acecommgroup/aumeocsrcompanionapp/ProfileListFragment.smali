.class public Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;
.super Landroidx/fragment/app/Fragment;
.source "ProfileListFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;,
        Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$AppHandler;
    }
.end annotation


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private final REQUEST_VIEW_PROFILE_DETAIL:I

.field private activeProfileId:J

.field private final mHandler:Landroid/os/Handler;

.field private final mReceiver:Landroid/content/BroadcastReceiver;

.field private profileAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;

.field private profileListView:Landroid/widget/ListView;

.field private progress:Landroid/app/ProgressDialog;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 47
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 48
    const-class v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->LOG_TAG:Ljava/lang/String;

    const-wide/16 v0, -0x1

    .line 50
    iput-wide v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->activeProfileId:J

    const/4 v0, 0x1

    .line 52
    iput v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->REQUEST_VIEW_PROFILE_DETAIL:I

    .line 88
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$AppHandler;

    invoke-direct {v0, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$AppHandler;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->mHandler:Landroid/os/Handler;

    .line 90
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$1;

    invoke-direct {v0, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)Ljava/lang/String;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->LOG_TAG:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->dismissProgress()V

    return-void
.end method

.method static synthetic access$200(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->profileAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;

    return-object p0
.end method

.method static synthetic access$202(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;)Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->profileAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;

    return-object p1
.end method

.method static synthetic access$300(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)Lorg/json/JSONArray;
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getProfiles()Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)Landroid/widget/ListView;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->profileListView:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic access$500(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)J
    .locals 2

    .line 47
    iget-wide v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->activeProfileId:J

    return-wide v0
.end method

.method static synthetic access$600(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)Landroid/os/Handler;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private dismissProgress()V
    .locals 1

    .line 599
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->progress:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    .line 600
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->progress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method private getProfiles()Lorg/json/JSONArray;
    .locals 7

    .line 183
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getLocalProfiles(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v0

    .line 186
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getHearingProfilesToSend(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v1

    .line 187
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    if-eqz v1, :cond_0

    .line 189
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_0

    const/4 v3, 0x0

    .line 190
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 191
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "profileLocalId"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 192
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 196
    :cond_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 197
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_1

    .line 199
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 200
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    :goto_1
    if-ltz v3, :cond_1

    .line 201
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "profileLocalId"

    .line 205
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    xor-int/lit8 v5, v5, 0x1

    :try_start_0
    const-string v6, "synced"

    .line 211
    invoke-virtual {v4, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v5

    .line 213
    invoke-virtual {v5}, Lorg/json/JSONException;->printStackTrace()V

    .line 217
    :goto_2
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v3, v3, -0x1

    goto :goto_1

    :cond_1
    return-object v1
.end method

.method private goRemoveProfiles()V
    .locals 8

    .line 511
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getHearingProfilesToRemove(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v0

    .line 513
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_0

    const-string v4, "https://app.aumeoaudio.com/hearingProfile/removeBatch"

    .line 518
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "token"

    .line 520
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getUserToken(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "deviceId"

    .line 521
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getDeviceId(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v5, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "data"

    .line 522
    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 524
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 530
    :goto_0
    new-instance v0, Lcom/android/volley/toolbox/JsonObjectRequest;

    const/4 v3, 0x1

    new-instance v6, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$2;

    invoke-direct {v6, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$2;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)V

    new-instance v7, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$3;

    invoke-direct {v7, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$3;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)V

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/android/volley/toolbox/JsonObjectRequest;-><init>(ILjava/lang/String;Lorg/json/JSONObject;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;)V

    .line 560
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->getApplication()Landroid/app/Application;

    move-result-object v1

    check-cast v1, Lcom/acecommgroup/aumeocsrcompanionapp/MainApplication;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/MainApplication;->getRequestQueue(Landroid/content/Context;)Lcom/android/volley/RequestQueue;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/volley/RequestQueue;->add(Lcom/android/volley/Request;)Lcom/android/volley/Request;

    goto :goto_1

    .line 563
    :cond_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->mHandler:Landroid/os/Handler;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :goto_1
    return-void
.end method

.method private goSyncProfiles()V
    .locals 3

    .line 587
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "service.sync"

    .line 588
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 589
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/fragment/app/FragmentActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method private showProgress()V
    .locals 4

    .line 594
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v1, ""

    const v2, 0x7f100068

    invoke-virtual {p0, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->progress:Landroid/app/ProgressDialog;

    .line 595
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->progress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 12

    const/4 v0, 0x1

    if-ne p1, v0, :cond_b

    const/4 v1, -0x1

    if-ne p2, v1, :cond_b

    if-eqz p3, :cond_b

    const-string v2, "action"

    .line 251
    invoke-virtual {p3, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "use"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-wide/16 v3, -0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_0

    const-string v0, "profileLocalId"

    .line 253
    invoke-virtual {p3, v0, v3, v4}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->activeProfileId:J

    .line 256
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v2, "profileLocalId"

    .line 257
    iget-wide v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->activeProfileId:J

    invoke-virtual {v0, v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 258
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Landroidx/fragment/app/FragmentActivity;->setResult(ILandroid/content/Intent;)V

    .line 261
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getProfiles()Lorg/json/JSONArray;

    move-result-object v3

    invoke-direct {v0, p0, v2, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;Landroid/content/Context;Lorg/json/JSONArray;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->profileAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;

    .line 262
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->profileListView:Landroid/widget/ListView;

    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->profileAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 265
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getProfiles()Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_a

    .line 266
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getProfiles()Lorg/json/JSONArray;

    move-result-object v0

    .line 267
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v5, v2, :cond_a

    .line 268
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "profileLocalId"

    .line 270
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    const-string v2, "action"

    .line 282
    invoke-virtual {p3, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v6, "remove"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    const-string v2, "profileLocalId"

    .line 283
    invoke-virtual {p3, v2, v3, v4}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v6

    .line 284
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 287
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 288
    iget-wide v8, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->activeProfileId:J

    cmp-long v2, v8, v6

    if-nez v2, :cond_1

    .line 291
    iput-wide v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->activeProfileId:J

    .line 298
    :cond_1
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getLocalProfiles(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v2

    .line 299
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    const/4 v4, 0x0

    .line 301
    :goto_1
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v4, v8, :cond_3

    .line 302
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "profileLocalId"

    .line 303
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    cmp-long v10, v8, v6

    if-eqz v10, :cond_2

    .line 305
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    invoke-virtual {v3, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 323
    :cond_3
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->setLocalProfiles(Landroid/content/Context;Lorg/json/JSONArray;)V

    .line 326
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getHearingProfilesToSend(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v2

    .line 327
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 329
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_5

    const/4 v4, 0x0

    .line 330
    :goto_2
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v4, v8, :cond_5

    .line 331
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "profileLocalId"

    .line 332
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    int-to-long v9, v9

    cmp-long v11, v9, v6

    if-eqz v11, :cond_4

    .line 335
    invoke-virtual {v3, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 340
    :cond_5
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->setHearingProfilesToSend(Landroid/content/Context;Lorg/json/JSONArray;)V

    .line 343
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getHearingProfilesToRemove(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v2

    .line 345
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_8

    const/4 v0, 0x0

    const/4 v3, 0x1

    .line 346
    :goto_3
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v0, v4, :cond_7

    .line 347
    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->optLong(I)J

    move-result-wide v8

    cmp-long v4, v8, v6

    if-nez v4, :cond_6

    const/4 v3, 0x0

    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_7
    move v0, v3

    :cond_8
    if-eqz v0, :cond_9

    .line 357
    invoke-virtual {v2, v6, v7}, Lorg/json/JSONArray;->put(J)Lorg/json/JSONArray;

    .line 361
    :cond_9
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->setHearingProfilesToRemove(Landroid/content/Context;Lorg/json/JSONArray;)V

    .line 364
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->goRemoveProfiles()V

    .line 367
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getProfiles()Lorg/json/JSONArray;

    move-result-object v3

    invoke-direct {v0, p0, v2, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;Landroid/content/Context;Lorg/json/JSONArray;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->profileAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;

    .line 368
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->profileListView:Landroid/widget/ListView;

    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->profileAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 371
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getProfiles()Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_a

    .line 372
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getProfiles()Lorg/json/JSONArray;

    move-result-object v0

    .line 373
    :goto_4
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v5, v2, :cond_a

    .line 374
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "profileLocalId"

    .line 376
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 390
    :cond_a
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v2, "com.acecommgroup.aumeoplayerpro.app.ACTION_RELOAD_PROFILE"

    .line 391
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 392
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroidx/fragment/app/FragmentActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 396
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v2, "profileLocalId"

    .line 397
    iget-wide v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->activeProfileId:J

    invoke-virtual {v0, v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 398
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v2, v1, v0}, Landroidx/fragment/app/FragmentActivity;->setResult(ILandroid/content/Intent;)V

    .line 401
    :cond_b
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 111
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 113
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->setHasOptionsMenu(Z)V

    .line 116
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "TaskFinish"

    .line 117
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "TaskFinish"

    .line 118
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "TaskFinish"

    .line 119
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "TaskFinish"

    .line 120
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 122
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1, p1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 1

    const v0, 0x7f0d0004

    .line 569
    invoke-virtual {p2, v0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    const p3, 0x7f0c003d

    const/4 v0, 0x0

    .line 134
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f0900ad

    .line 136
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ListView;

    iput-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->profileListView:Landroid/widget/ListView;

    .line 137
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->profileListView:Landroid/widget/ListView;

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/widget/ListView;->setChoiceMode(I)V

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 127
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    .line 128
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 228
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->profileListView:Landroid/widget/ListView;

    const/4 p2, 0x1

    invoke-virtual {p1, p3, p2}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 231
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->profileAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;

    invoke-virtual {p1, p3}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;->getItem(I)Lorg/json/JSONObject;

    move-result-object p1

    .line 232
    iget-object p3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->LOG_TAG:Ljava/lang/String;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "SelectedProfile: "

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p3, p4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    new-instance p3, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p4

    const-class p5, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailActivity;

    invoke-direct {p3, p4, p5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p4, "btAddress"

    .line 236
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p5

    const-string v0, "btAddress"

    invoke-virtual {p5, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p3, p4, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p4, "deviceName"

    .line 237
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p5

    const-string v0, "deviceName"

    invoke-virtual {p5, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p3, p4, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p4, "selectedProfile"

    .line 238
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "aumeoMode"

    .line 239
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p4

    const-string p5, "aumeoMode"

    invoke-virtual {p4, p5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p4

    invoke-virtual {p3, p1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 242
    invoke-virtual {p0, p3, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 574
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x7f090020

    if-ne v0, v1, :cond_0

    .line 576
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->showProgress()V

    .line 577
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->goSyncProfiles()V

    const/4 p1, 0x1

    return p1

    .line 582
    :cond_0
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 2
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 144
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 146
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "activeProfileId"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->activeProfileId:J

    .line 147
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "activeProfileId: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->activeProfileId:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getProfiles()Lorg/json/JSONArray;

    move-result-object p1

    .line 155
    new-instance p2, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p2, p0, v0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;Landroid/content/Context;Lorg/json/JSONArray;)V

    iput-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->profileAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;

    .line 156
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->profileListView:Landroid/widget/ListView;

    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->profileAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;

    invoke-virtual {p1, p2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 158
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->profileListView:Landroid/widget/ListView;

    invoke-virtual {p1, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method
