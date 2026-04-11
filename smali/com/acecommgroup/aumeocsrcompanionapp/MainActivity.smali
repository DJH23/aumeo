.class public Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$AppHandler;
    }
.end annotation


# static fields
.field private static final PLAY_SERVICES_RESOLUTION_REQUEST:I = 0x2328


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private mHandler:Landroid/os/Handler;

.field private final mReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 33
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 35
    const-class v0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->LOG_TAG:Ljava/lang/String;

    .line 38
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$AppHandler;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$AppHandler;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$1;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->mHandler:Landroid/os/Handler;

    .line 85
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$100(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->doAddDevice()V

    return-void
.end method

.method static synthetic access$200(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->goDownloadProfiles()V

    return-void
.end method

.method static synthetic access$300(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->doLogin(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)Ljava/lang/String;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->LOG_TAG:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->goHomeActivity()V

    return-void
.end method

.method static synthetic access$600(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)Landroid/os/Handler;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private doAddDevice()V
    .locals 10

    const-string v0, "AumeoHub"

    const-string v1, "AumeoHub"

    const-string v2, "Aumeo"

    const-string v3, "1"

    const-string v6, "https://app.aumeoaudio.com/device/add"

    .line 464
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v4, "token"

    .line 466
    invoke-static {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getUserToken(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "name"

    .line 467
    invoke-virtual {v7, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "uid"

    .line 468
    invoke-virtual {v7, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "brand"

    .line 469
    invoke-virtual {v7, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "model"

    .line 470
    invoke-virtual {v7, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "osVersion"

    .line 471
    invoke-virtual {v7, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 474
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 477
    :goto_0
    new-instance v0, Lcom/android/volley/toolbox/JsonObjectRequest;

    const/4 v5, 0x1

    new-instance v8, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$8;

    invoke-direct {v8, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$8;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V

    new-instance v9, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$9;

    invoke-direct {v9, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$9;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V

    move-object v4, v0

    invoke-direct/range {v4 .. v9}, Lcom/android/volley/toolbox/JsonObjectRequest;-><init>(ILjava/lang/String;Lorg/json/JSONObject;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;)V

    .line 506
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->getApplication()Landroid/app/Application;

    move-result-object v1

    check-cast v1, Lcom/acecommgroup/aumeocsrcompanionapp/MainApplication;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/MainApplication;->getRequestQueue(Landroid/content/Context;)Lcom/android/volley/RequestQueue;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/volley/RequestQueue;->add(Lcom/android/volley/Request;)Lcom/android/volley/Request;

    return-void
.end method

.method private doLogin(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const v0, 0x7f09003a

    .line 316
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    const-string v4, "https://app.aumeoaudio.com/auth/signIn"

    .line 320
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v0, "username"

    .line 322
    invoke-virtual {v5, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "password"

    .line 323
    invoke-virtual {v5, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "client"

    const-string p2, "android"

    .line 324
    invoke-virtual {v5, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 326
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 329
    :goto_0
    new-instance p1, Lcom/android/volley/toolbox/JsonObjectRequest;

    const/4 v3, 0x1

    new-instance v6, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$4;

    invoke-direct {v6, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$4;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V

    new-instance v7, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$5;

    invoke-direct {v7, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$5;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V

    move-object v2, p1

    invoke-direct/range {v2 .. v7}, Lcom/android/volley/toolbox/JsonObjectRequest;-><init>(ILjava/lang/String;Lorg/json/JSONObject;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;)V

    .line 379
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->getApplication()Landroid/app/Application;

    move-result-object p2

    check-cast p2, Lcom/acecommgroup/aumeocsrcompanionapp/MainApplication;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainApplication;->getRequestQueue(Landroid/content/Context;)Lcom/android/volley/RequestQueue;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/android/volley/RequestQueue;->add(Lcom/android/volley/Request;)Lcom/android/volley/Request;

    return-void
.end method

.method private doRegister(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const v0, 0x7f09003e

    .line 385
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    const-string v4, "https://app.aumeoaudio.com/auth/signUp"

    .line 389
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v0, "email"

    .line 391
    invoke-virtual {v5, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "username"

    .line 392
    invoke-virtual {v5, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "password"

    .line 393
    invoke-virtual {v5, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "firstname"

    .line 394
    invoke-virtual {v5, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "lastname"

    .line 395
    invoke-virtual {v5, p1, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "client"

    const-string p2, "android"

    .line 396
    invoke-virtual {v5, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 399
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 402
    :goto_0
    new-instance p1, Lcom/android/volley/toolbox/JsonObjectRequest;

    const/4 v3, 0x1

    new-instance v6, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$6;

    invoke-direct {v6, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$6;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V

    new-instance v7, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$7;

    invoke-direct {v7, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$7;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V

    move-object v2, p1

    invoke-direct/range {v2 .. v7}, Lcom/android/volley/toolbox/JsonObjectRequest;-><init>(ILjava/lang/String;Lorg/json/JSONObject;Lcom/android/volley/Response$Listener;Lcom/android/volley/Response$ErrorListener;)V

    .line 450
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->getApplication()Landroid/app/Application;

    move-result-object p2

    check-cast p2, Lcom/acecommgroup/aumeocsrcompanionapp/MainApplication;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/acecommgroup/aumeocsrcompanionapp/MainApplication;->getRequestQueue(Landroid/content/Context;)Lcom/android/volley/RequestQueue;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/android/volley/RequestQueue;->add(Lcom/android/volley/Request;)Lcom/android/volley/Request;

    return-void
.end method

.method private goDownloadProfiles()V
    .locals 2

    .line 189
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "service.download"

    .line 190
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 191
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method private goHomeActivity()V
    .locals 3

    .line 212
    invoke-static {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getShouldShowDeviceConnectionTutorial(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 214
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "action"

    const-string v2, "Home"

    .line 215
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x1

    .line 216
    invoke-virtual {p0, v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 219
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "action"

    const-string v2, "Home"

    .line 220
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 221
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 222
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->finish()V

    :goto_0
    return-void
.end method

.method private goSyncProfiles()V
    .locals 0

    # Patched: skip dead server sync, go directly to home
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->goHomeActivity()V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 233
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p3, 0x1

    if-ne p1, p3, :cond_0

    .line 238
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "action"

    const-string p3, "Home"

    .line 239
    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 240
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 241
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->finish()V

    goto :goto_0

    :cond_0
    const/16 p3, 0x2328

    if-ne p1, p3, :cond_1

    if-nez p2, :cond_1

    .line 245
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->finish()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 12

    .line 254
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f09011c

    if-ne v0, v1, :cond_0

    const-string p1, "https://app.aumeoaudio.com/UCP"

    .line 256
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 257
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 258
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_2

    .line 260
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f09003a

    const v2, 0x7f100050

    const/4 v3, 0x0

    if-ne v0, v1, :cond_3

    const p1, 0x7f09006f

    .line 262
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f090070

    .line 263
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 265
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 266
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 268
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 274
    :cond_1
    invoke-direct {p0, p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->doLogin(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_2

    .line 270
    :cond_2
    :goto_0
    invoke-static {p0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 278
    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09003e

    if-ne p1, v0, :cond_8

    const p1, 0x7f090072

    .line 280
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f090075

    .line 281
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f090076

    .line 282
    invoke-virtual {p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v4, 0x7f090073

    .line 283
    invoke-virtual {p0, v4}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    const v5, 0x7f090074

    .line 284
    invoke-virtual {p0, v5}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 286
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    .line 287
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 288
    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 289
    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 290
    invoke-virtual {v5}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 293
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_7

    .line 294
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_7

    .line 295
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_7

    .line 296
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_7

    .line 297
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    .line 301
    :cond_4
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x6

    if-ge v0, v1, :cond_5

    const p1, 0x7f100084

    .line 302
    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 304
    :cond_5
    invoke-virtual {v9, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    const p1, 0x7f100085

    .line 305
    invoke-static {p0, p1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_6
    move-object v6, p0

    move-object v7, v8

    .line 309
    invoke-direct/range {v6 .. v11}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->doRegister(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 299
    :cond_7
    :goto_1
    invoke-static {p0, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_8
    :goto_2
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 107
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0024

    .line 110
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->setContentView(I)V

    .line 115
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "TaskFinish"

    .line 116
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "TaskFinish"

    .line 117
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "TaskFinish"

    .line 118
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "TaskFinish"

    .line 119
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 121
    invoke-static {p0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1, p1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 131
    invoke-static {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->isUserRegistered(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 145
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->goSyncProfiles()V

    goto :goto_0

    :cond_0
    const p1, 0x7f0c0028

    .line 152
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->setContentView(I)V

    const p1, 0x7f09011f

    .line 154
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 156
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    const p1, 0x7f09003a

    .line 159
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09003e

    .line 160
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09011c

    .line 161
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09011d

    .line 162
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$2;

    invoke-direct {v0, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$2;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090121

    .line 169
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$3;

    invoke-direct {v0, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$3;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 177
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const v0, 0x7f10002b

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setTitle(I)V

    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 204
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 205
    invoke-static {p0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method
