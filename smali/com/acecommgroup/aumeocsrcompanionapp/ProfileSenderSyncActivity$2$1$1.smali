.class Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2$1$1;
.super Ljava/lang/Object;
.source "ProfileSenderSyncActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2$1;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2$1;)V
    .locals 0

    .line 347
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2$1$1;->this$2:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 349
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 350
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2$1$1;->this$2:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2$1;

    iget-object p1, p1, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2$1;->this$1:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2;

    iget-object p1, p1, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->setResult(I)V

    .line 351
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2$1$1;->this$2:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2$1;

    iget-object p1, p1, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2$1;->this$1:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2;

    iget-object p1, p1, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->finish()V

    return-void
.end method
