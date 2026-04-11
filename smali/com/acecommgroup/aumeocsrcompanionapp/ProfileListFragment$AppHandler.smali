.class public Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$AppHandler;
.super Landroid/os/Handler;
.source "ProfileListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AppHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;


# direct methods
.method public constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 63
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 64
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 66
    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    if-nez v0, :cond_1

    goto :goto_0

    .line 68
    :cond_1
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_2

    goto :goto_0

    .line 70
    :cond_2
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_3

    goto :goto_0

    .line 72
    :cond_3
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0xc

    if-ne v0, v1, :cond_4

    .line 75
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$AppHandler;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->clearProfilesToRemove(Landroid/content/Context;)V

    goto :goto_0

    .line 77
    :cond_4
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0xd

    if-ne v0, v1, :cond_5

    goto :goto_0

    .line 81
    :cond_5
    iget p1, p1, Landroid/os/Message;->what:I

    :goto_0
    return-void
.end method
