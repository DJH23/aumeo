.class public Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;
.super Landroid/os/Handler;
.source "AumeoTestSectionActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AppHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;


# direct methods
.method public constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    .line 68
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 69
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    packed-switch v0, :pswitch_data_1

    goto/16 :goto_0

    .line 145
    :pswitch_0
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->showTimeOutDialog()V

    goto/16 :goto_0

    .line 82
    :pswitch_1
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "profileName"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 83
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {v0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 72
    :pswitch_2
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "MESSAGE_TEST_FINISH"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)V

    .line 76
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->createProfileDialog()Landroid/app/Dialog;

    move-result-object p1

    .line 77
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    goto/16 :goto_0

    .line 141
    :pswitch_3
    # Fix: extract toast string from bundle and actually show it
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "toast"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    # Show actual toast to user
    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    const/4 v3, 0x1

    invoke-static {v2, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    # Also log it
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "MESSAGE_TOAST"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 133
    :pswitch_4
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "MESSAGE_DEVICE_NAME"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "device_name"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 136
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    const v3, 0x7f100042

    invoke-virtual {v2, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->getString(I)Ljava/lang/String;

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

    .line 109
    :pswitch_5
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [B

    .line 111
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([B)V

    goto :goto_0

    .line 118
    :pswitch_6
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    .line 126
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->writeLog(Ljava/lang/String;Z)V

    .line 129
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {v0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$400(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;Ljava/lang/String;)V

    goto :goto_0

    .line 88
    :pswitch_7
    iget p1, p1, Landroid/os/Message;->arg1:I

    packed-switch p1, :pswitch_data_2

    goto :goto_0

    .line 92
    :pswitch_8
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "STATE_CONNECTED"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    # Diagnostic toast: BT Connected
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    const-string v2, "BT Connected - sending commands"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 95
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)V

    goto :goto_0

    .line 100
    :pswitch_9
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "STATE_CONNECTING"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 103
    :pswitch_a
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "STATE_LISTEN || STATE_NONE"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xa
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch
.end method
