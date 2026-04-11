.class Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$6;
.super Ljava/lang/Object;
.source "ProfileSyncIntentService.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->goDownloadProfiles()V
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

    .line 301
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$6;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 301
    check-cast p1, Lorg/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$6;->onResponse(Lorg/json/JSONObject;)V

    return-void
.end method

.method public onResponse(Lorg/json/JSONObject;)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "result"

    .line 304
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x4

    const/4 v4, 0x0

    const/16 v5, 0xc8

    if-ne v2, v5, :cond_2

    const-string v2, "data"

    .line 308
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 309
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 311
    iget-object v0, v1, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$6;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 313
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/16 v7, 0xa

    if-lez v0, :cond_1

    const/4 v8, 0x0

    .line 316
    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v8, v0, :cond_1

    .line 317
    invoke-virtual {v2, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 319
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v10, "profileLocalId"

    .line 322
    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v10

    const-wide/16 v12, 0x0

    cmp-long v14, v10, v12

    if-nez v14, :cond_0

    .line 324
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    :cond_0
    const/16 v12, 0x10

    .line 328
    new-array v12, v12, [F

    const-string v13, "l125"

    .line 329
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v13

    double-to-float v13, v13

    aput v13, v12, v4

    const-string v13, "l250"

    .line 330
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v13

    double-to-float v13, v13

    const/4 v14, 0x1

    aput v13, v12, v14

    const-string v13, "l500"

    .line 331
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v14

    double-to-float v13, v14

    const/4 v14, 0x2

    aput v13, v12, v14

    const-string v13, "l1000"

    .line 332
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v14

    double-to-float v13, v14

    const/4 v14, 0x3

    aput v13, v12, v14

    const-string v13, "l2000"

    .line 333
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v14

    double-to-float v13, v14

    aput v13, v12, v3

    const-string v13, "l4000"

    .line 334
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v13

    double-to-float v13, v13

    const/4 v14, 0x5

    aput v13, v12, v14

    const-string v13, "l8000"

    .line 335
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v14

    double-to-float v13, v14

    const/4 v14, 0x6

    aput v13, v12, v14

    const-string v13, "l12500"

    .line 336
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v14

    double-to-float v13, v14

    const/4 v14, 0x7

    aput v13, v12, v14

    const-string v13, "r125"

    .line 337
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v14

    double-to-float v13, v14

    const/16 v14, 0x8

    aput v13, v12, v14

    const-string v13, "r250"

    .line 338
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v14

    double-to-float v13, v14

    const/16 v14, 0x9

    aput v13, v12, v14

    const-string v13, "r500"

    .line 339
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v14

    double-to-float v13, v14

    aput v13, v12, v7

    const-string v13, "r1000"

    .line 340
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v13

    double-to-float v13, v13

    const/16 v14, 0xb

    aput v13, v12, v14

    const-string v13, "r2000"

    .line 341
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v14

    double-to-float v13, v14

    const/16 v14, 0xc

    aput v13, v12, v14

    const-string v13, "r4000"

    .line 342
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v14

    double-to-float v13, v14

    const/16 v14, 0xd

    aput v13, v12, v14

    const-string v13, "r8000"

    .line 343
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v14

    double-to-float v13, v14

    const/16 v14, 0xe

    aput v13, v12, v14

    const/16 v13, 0xf

    const-string v15, "r12500"

    .line 344
    invoke-virtual {v0, v15}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v14

    double-to-float v14, v14

    aput v14, v12, v13

    const-string v13, "profileLocalId"

    .line 348
    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v9, v13, v10}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "profileName"

    const-string v11, "name"

    .line 349
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "t_l125"

    .line 350
    aget v11, v12, v4

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "t_l250"

    const/4 v11, 0x1

    .line 351
    aget v13, v12, v11

    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "t_l500"

    const/4 v11, 0x2

    .line 352
    aget v11, v12, v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "t_l1000"

    const/4 v11, 0x3

    .line 353
    aget v11, v12, v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "t_l2000"

    .line 354
    aget v11, v12, v3

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "t_l4000"

    const/4 v11, 0x5

    .line 355
    aget v11, v12, v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "t_l8000"

    const/4 v11, 0x6

    .line 356
    aget v11, v12, v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "t_l12500"

    const/4 v11, 0x7

    .line 357
    aget v11, v12, v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "t_r125"

    const/16 v11, 0x8

    .line 358
    aget v11, v12, v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "t_r250"

    const/16 v11, 0x9

    .line 359
    aget v11, v12, v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "t_r500"

    .line 360
    aget v11, v12, v7

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "t_r1000"

    const/16 v11, 0xb

    .line 361
    aget v11, v12, v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "t_r2000"

    const/16 v11, 0xc

    .line 362
    aget v11, v12, v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "t_r4000"

    const/16 v11, 0xd

    .line 363
    aget v11, v12, v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "t_r8000"

    const/16 v11, 0xe

    .line 364
    aget v11, v12, v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "t_r12500"

    const/16 v11, 0xf

    .line 365
    aget v11, v12, v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "testdate"

    const-string v11, "testdate"

    .line 366
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v10, v0}, Lorg/json/JSONObject;->putOpt(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 369
    invoke-virtual {v5, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    const-string v0, "validProfile"

    const/4 v9, 0x1

    .line 376
    invoke-interface {v6, v0, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 381
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    :cond_1
    const-string v0, "hearingProfileList"

    .line 388
    invoke-virtual {v5}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v6, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 390
    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 393
    iget-object v0, v1, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$6;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_2

    :cond_2
    const/16 v0, 0x191

    if-ne v2, v0, :cond_3

    .line 398
    iget-object v0, v1, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$6;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_2

    .line 402
    :cond_3
    iget-object v0, v1, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$6;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :goto_2
    return-void
.end method
