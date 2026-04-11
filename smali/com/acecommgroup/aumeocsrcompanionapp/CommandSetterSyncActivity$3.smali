.class Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$3;
.super Ljava/lang/Object;
.source "CommandSetterSyncActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->showTimeOutNotRecoverableDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;)V
    .locals 0

    .line 388
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$3;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 390
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 391
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$3;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->finish()V

    return-void
.end method
