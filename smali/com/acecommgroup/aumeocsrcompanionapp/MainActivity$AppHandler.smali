.class Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$AppHandler;
.super Landroid/os/Handler;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AppHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;


# direct methods
.method private constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$1;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$AppHandler;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 43
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 45
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    .line 47
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    const v0, 0x7f100046

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto/16 :goto_0

    .line 48
    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    if-nez v0, :cond_1

    .line 50
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    const v0, 0x7f10009c

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto/16 :goto_0

    .line 51
    :cond_1
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2

    .line 54
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->clearProfilesToSend(Landroid/content/Context;)V

    .line 55
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->clearLocalProfiles(Landroid/content/Context;)V

    .line 57
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V

    goto :goto_0

    .line 58
    :cond_2
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_3

    .line 60
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    const v0, 0x7f10006b

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 61
    :cond_3
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_4

    .line 63
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    const v0, 0x7f100097

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 64
    :cond_4
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x4

    if-ne v0, v2, :cond_5

    .line 66
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    const v0, 0x7f100066

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 67
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    const-string v0, ""

    invoke-static {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->setUserToken(Landroid/content/Context;Ljava/lang/String;)V

    .line 68
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->finish()V

    goto :goto_0

    .line 69
    :cond_5
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_6

    .line 72
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V

    goto :goto_0

    .line 74
    :cond_6
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_7

    .line 77
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "username"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 78
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "password"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 80
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-static {v1, v0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    :goto_0
    return-void
.end method
