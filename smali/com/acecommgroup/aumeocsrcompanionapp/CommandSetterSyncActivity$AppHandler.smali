.class public Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$AppHandler;
.super Landroid/os/Handler;
.source "CommandSetterSyncActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AppHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;


# direct methods
.method public constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    .line 49
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 51
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    goto/16 :goto_0

    .line 106
    :pswitch_0
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->showTimeOutNotRecoverableDialog()V

    goto/16 :goto_0

    .line 109
    :pswitch_1
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->showTimeOutDialog()V

    goto/16 :goto_0

    .line 102
    :pswitch_2
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    iget-object p1, p1, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "MESSAGE_TOAST"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 94
    :pswitch_3
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    iget-object v0, v0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "MESSAGE_DEVICE_NAME"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "device_name"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 97
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    const v3, 0x7f100042

    invoke-virtual {v2, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->getString(I)Ljava/lang/String;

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

    .line 74
    :pswitch_4
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [B

    .line 76
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([B)V

    goto :goto_0

    .line 83
    :pswitch_5
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    goto :goto_0

    .line 55
    :pswitch_6
    iget p1, p1, Landroid/os/Message;->arg1:I

    packed-switch p1, :pswitch_data_2

    goto :goto_0

    .line 59
    :pswitch_7
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    iget-object p1, p1, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "STATE_CONNECTED"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;)V

    goto :goto_0

    .line 65
    :pswitch_8
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    iget-object p1, p1, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "STATE_CONNECTING"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 68
    :pswitch_9
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    iget-object p1, p1, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->LOG_TAG:Ljava/lang/String;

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
