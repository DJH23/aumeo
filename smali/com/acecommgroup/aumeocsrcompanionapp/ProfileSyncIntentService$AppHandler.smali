.class public Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;
.super Landroid/os/Handler;
.source "ProfileSyncIntentService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AppHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;


# direct methods
.method public constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 54
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    .line 56
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    const v0, 0x7f100046

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 58
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    const-string v0, "TaskFinish"

    invoke-virtual {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->sendLocalBroadcast(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 61
    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    if-nez v0, :cond_1

    .line 63
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    const v0, 0x7f10009c

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 65
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    const-string v0, "TaskFinish"

    invoke-virtual {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->sendLocalBroadcast(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 66
    :cond_1
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x4

    if-ne v0, v2, :cond_2

    .line 68
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    const v0, 0x7f100066

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 71
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    const-string v0, "TaskFinish"

    invoke-virtual {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->sendLocalBroadcast(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 72
    :cond_2
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_3

    .line 75
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->clearProfilesToSend(Landroid/content/Context;)V

    .line 78
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)V

    goto/16 :goto_0

    .line 80
    :cond_3
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_4

    .line 83
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    const-string v0, ""

    invoke-static {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->setUserToken(Landroid/content/Context;Ljava/lang/String;)V

    .line 86
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    const-string v0, "TaskFinish"

    invoke-virtual {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->sendLocalBroadcast(Ljava/lang/String;)V

    goto :goto_0

    .line 88
    :cond_4
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_5

    .line 90
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)V

    goto :goto_0

    .line 93
    :cond_5
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_6

    .line 98
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    const-string v0, "TaskFinish"

    invoke-virtual {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->sendLocalBroadcast(Ljava/lang/String;)V

    goto :goto_0

    .line 99
    :cond_6
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0xc

    if-ne v0, v1, :cond_8

    .line 102
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->clearProfilesToRemove(Landroid/content/Context;)V

    .line 105
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 108
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;)V

    goto :goto_0

    .line 114
    :cond_7
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    const-string v0, "TaskFinish"

    invoke-virtual {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->sendLocalBroadcast(Ljava/lang/String;)V

    goto :goto_0

    .line 118
    :cond_8
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0xd

    if-ne v0, v1, :cond_9

    .line 122
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    const-string v0, "TaskFinish"

    invoke-virtual {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->sendLocalBroadcast(Ljava/lang/String;)V

    goto :goto_0

    .line 124
    :cond_9
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0xe

    if-ne p1, v0, :cond_a

    .line 126
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    const-string v0, ""

    invoke-static {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->setUserToken(Landroid/content/Context;Ljava/lang/String;)V

    .line 128
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;

    const-string v0, "TaskFinish"

    invoke-virtual {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSyncIntentService;->sendLocalBroadcast(Ljava/lang/String;)V

    :cond_a
    :goto_0
    return-void
.end method
