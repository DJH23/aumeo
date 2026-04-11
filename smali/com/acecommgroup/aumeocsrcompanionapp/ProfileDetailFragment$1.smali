.class Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$1;
.super Ljava/lang/Object;
.source "ProfileDetailFragment.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 107
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string p2, "profileLocalId"

    .line 108
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "profileLocalId"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-virtual {p1, p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string p2, "action"

    const-string v0, "remove"

    .line 109
    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 111
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;

    invoke-virtual {p2}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const/4 v0, -0x1

    invoke-virtual {p2, v0, p1}, Landroidx/fragment/app/FragmentActivity;->setResult(ILandroid/content/Intent;)V

    .line 112
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->finish()V

    return-void
.end method
