.class Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$8;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->doAddDevice()V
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
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V
    .locals 0

    .line 477
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$8;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 477
    check-cast p1, Lorg/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$8;->onResponse(Lorg/json/JSONObject;)V

    return-void
.end method

.method public onResponse(Lorg/json/JSONObject;)V
    .locals 2

    const-string v0, "result"

    .line 480
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_0

    const-string v0, "deviceId"

    .line 484
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    .line 485
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$8;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-static {v0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->setDeviceId(Landroid/content/Context;I)V

    .line 487
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$8;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->access$600(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    const/4 v0, 0x5

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0

    :cond_0
    const/16 p1, 0x191

    if-ne v0, p1, :cond_1

    .line 490
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$8;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->access$600(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0

    .line 494
    :cond_1
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$8;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->access$600(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :goto_0
    return-void
.end method
