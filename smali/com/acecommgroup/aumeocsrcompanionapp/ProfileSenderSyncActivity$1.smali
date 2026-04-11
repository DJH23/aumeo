.class Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$1;
.super Ljava/lang/Object;
.source "ProfileSenderSyncActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->showConnectionFailDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;)V
    .locals 0

    .line 247
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 250
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->setResult(I)V

    .line 251
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->finish()V

    return-void
.end method
