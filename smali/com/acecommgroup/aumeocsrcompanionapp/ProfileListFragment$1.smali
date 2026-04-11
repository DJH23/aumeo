.class Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$1;
.super Landroid/content/BroadcastReceiver;
.source "ProfileListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 93
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Receive: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)V

    .line 96
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    const-string p1, "TaskFinish"

    .line 99
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 102
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    new-instance p2, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;

    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    invoke-virtual {v1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-direct {p2, v0, v1, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;Landroid/content/Context;Lorg/json/JSONArray;)V

    invoke-static {p1, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->access$202(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;)Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;

    .line 103
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->access$400(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)Landroid/widget/ListView;

    move-result-object p1

    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    invoke-static {p2}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    :cond_0
    return-void
.end method
