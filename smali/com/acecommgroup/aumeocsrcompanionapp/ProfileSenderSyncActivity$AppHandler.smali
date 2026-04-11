.class public Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$AppHandler;
.super Landroid/os/Handler;
.source "ProfileSenderSyncActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AppHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;


# direct methods
.method public constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    .line 51
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 53
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    goto/16 :goto_0

    .line 108
    :pswitch_0
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->showTimeOutNotRecoverableDialog()V

    goto/16 :goto_0

    .line 111
    :pswitch_1
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->showTimeOutDialog()V

    goto/16 :goto_0

    .line 104
    :pswitch_2
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    iget-object p1, p1, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "MESSAGE_TOAST"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 96
    :pswitch_3
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    iget-object v0, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "MESSAGE_DEVICE_NAME"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "device_name"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 99
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    const v3, 0x7f100042

    invoke-virtual {v2, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 76
    :pswitch_4
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [B

    .line 78
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([B)V

    goto :goto_0

    .line 85
    :pswitch_5
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    goto :goto_0

    .line 57
    :pswitch_6
    iget p1, p1, Landroid/os/Message;->arg1:I

    packed-switch p1, :pswitch_data_2

    goto :goto_0

    .line 61
    :pswitch_7
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    iget-object p1, p1, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "STATE_CONNECTED"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;)V

    goto :goto_0

    .line 67
    :pswitch_8
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    iget-object p1, p1, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "STATE_CONNECTING"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 70
    :pswitch_9
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    iget-object p1, p1, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "STATE_LISTEN || STATE_NONE"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xc
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch
.end method
