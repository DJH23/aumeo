.class Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$1;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 88
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->access$400(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Receive: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string p1, "TaskFinish"

    .line 94
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "TaskFinish"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "TaskFinish"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "TaskFinish"

    .line 96
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 98
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    const-string p2, ""

    invoke-static {p1, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->setUserToken(Landroid/content/Context;Ljava/lang/String;)V

    .line 99
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->finish()V

    goto :goto_1

    .line 95
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->access$500(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V

    :cond_2
    :goto_1
    return-void
.end method
