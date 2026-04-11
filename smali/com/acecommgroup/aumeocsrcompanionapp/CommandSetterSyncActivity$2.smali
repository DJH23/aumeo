.class Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2;
.super Ljava/lang/Thread;
.source "CommandSetterSyncActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->writeProfileToDevice()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;)V
    .locals 0

    .line 292
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 296
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    iget-object v0, v0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "writeProfileToDevice()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 298
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 318
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    .line 322
    :goto_0
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 323
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    if-eqz v4, :cond_1

    .line 324
    array-length v5, v4

    if-nez v5, :cond_0

    goto :goto_1

    .line 329
    :cond_0
    iget-object v5, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    invoke-static {v5}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;)Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->writeCommand([B)V

    add-int/lit8 v3, v3, 0x1

    const-wide/16 v4, 0x1f4

    .line 334
    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v4

    .line 336
    invoke-virtual {v4}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 342
    :cond_2
    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    new-instance v3, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2;J)V

    invoke-virtual {v2, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
