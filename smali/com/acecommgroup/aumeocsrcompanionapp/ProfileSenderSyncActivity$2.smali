.class Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2;
.super Ljava/lang/Thread;
.source "ProfileSenderSyncActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->writeProfileToDevice()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;)V
    .locals 0

    .line 287
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 291
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    iget-object v0, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "writeProfileToDevice()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 293
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 295
    new-instance v2, Ljava/util/Hashtable;

    invoke-direct {v2}, Ljava/util/Hashtable;-><init>()V

    .line 296
    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    invoke-static {v3}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    .line 297
    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 298
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v5, "t_"

    .line 299
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 301
    iget-object v5, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    invoke-static {v5}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    const-string v7, "t_"

    const-string v8, ""

    .line 303
    invoke-virtual {v4, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    double-to-float v5, v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 307
    :cond_1
    new-instance v3, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;

    invoke-direct {v3}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;-><init>()V

    .line 308
    invoke-virtual {v3, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->getCommandsFromData(Ljava/util/Hashtable;)Ljava/util/ArrayList;

    move-result-object v2

    .line 310
    invoke-static {}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getAumeoOnCommand()[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    .line 312
    :goto_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_4

    .line 313
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    if-eqz v4, :cond_3

    .line 314
    array-length v5, v4

    if-nez v5, :cond_2

    goto :goto_2

    .line 319
    :cond_2
    iget-object v5, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    invoke-static {v5}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;)Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->writeCommand([B)V

    add-int/lit8 v3, v3, 0x1

    const-wide/16 v4, 0x1f4

    .line 324
    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v4

    .line 326
    invoke-virtual {v4}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_1

    :cond_3
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 332
    :cond_4
    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    new-instance v3, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2;J)V

    invoke-virtual {v2, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
