.class Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2$1;
.super Ljava/lang/Object;
.source "CommandSetterSyncActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2;

.field final synthetic val$startTime:J


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2;J)V
    .locals 0

    .line 342
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2$1;->this$1:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2;

    iput-wide p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2$1;->val$startTime:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 346
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2$1;->this$1:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2;

    iget-object v0, v0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;)V

    .line 347
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    iget-wide v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2$1;->val$startTime:J

    .line 349
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2$1;->this$1:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2;

    iget-object v0, v0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    const v1, 0x7f10003c

    invoke-virtual {v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 352
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2$1;->this$1:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2;

    iget-object v2, v2, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    const v3, 0x7f110142

    invoke-direct {v1, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x7f10002c

    .line 355
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 356
    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2$1$1;

    invoke-direct {v1, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2$1$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2$1;)V

    const v2, 0x7f10007f

    .line 357
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x108009b

    .line 365
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setIcon(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 366
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method
