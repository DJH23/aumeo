.class Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$3;
.super Ljava/lang/Object;
.source "ProfileListFragment.java"

# interfaces
.implements Lcom/android/volley/Response$ErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->goRemoveProfiles()V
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

    .line 550
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$3;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onErrorResponse(Lcom/android/volley/VolleyError;)V
    .locals 1

    .line 554
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$3;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->access$600(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)Landroid/os/Handler;

    move-result-object p1

    const/16 v0, 0xd

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method
