.class Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment$2;
.super Ljava/lang/Object;
.source "DeviceConnectTutorialActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 198
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->setResult(I)V

    .line 199
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->finish()V

    return-void
.end method
