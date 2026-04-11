.class Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$5;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->showLogoutDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)V
    .locals 0

    .line 414
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$5;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 417
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$5;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->setShouldShowDeviceConnectionTutorial(Landroid/content/Context;Z)V

    .line 418
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$5;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {p1, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->setShouldShowCreateProfileHint(Landroid/content/Context;Z)V

    .line 419
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$5;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {p1, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->setShouldShowDeviceUsageTutorial(Landroid/content/Context;Z)V

    .line 426
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$5;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    const-string p2, ""

    invoke-static {p1, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->setUserToken(Landroid/content/Context;Ljava/lang/String;)V

    .line 427
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$5;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    const-class v0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 428
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$5;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-virtual {p2, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->startActivity(Landroid/content/Intent;)V

    .line 430
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$5;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->finish()V

    return-void
.end method
