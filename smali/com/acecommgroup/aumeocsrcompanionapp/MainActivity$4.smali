.class Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/android/volley/Response$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->doLogin(Ljava/lang/String;Ljava/lang/String;)V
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

    .line 329
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$4;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 329
    check-cast p1, Lorg/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$4;->onResponse(Lorg/json/JSONObject;)V

    return-void
.end method

.method public onResponse(Lorg/json/JSONObject;)V
    .locals 5

    const-string v0, "result"

    .line 332
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    const/16 v2, 0xc8

    if-eq v0, v2, :cond_0

    .line 336
    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$4;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    const v4, 0x7f09003a

    invoke-virtual {v3, v4}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/view/View;->setEnabled(Z)V

    :cond_0
    if-ne v0, v2, :cond_1

    const-string v0, "username"

    .line 344
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "userId"

    .line 347
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "userLevel"

    .line 348
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    const-string v4, "token"

    .line 350
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 351
    iget-object v4, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$4;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-static {v4, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->setUserToken(Landroid/content/Context;Ljava/lang/String;)V

    .line 352
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$4;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-static {p1, v2, v3, v0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->setUser(Landroid/content/Context;IILjava/lang/String;Ljava/lang/String;)V

    .line 358
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$4;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->access$600(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0

    :cond_1
    const/16 p1, 0x190

    if-ne v0, p1, :cond_2

    .line 360
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$4;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->access$600(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0

    .line 364
    :cond_2
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$4;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->access$600(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :goto_0
    return-void
.end method
