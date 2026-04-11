.class public Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;
.super Landroidx/fragment/app/Fragment;
.source "ProfileDetailFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartViewFragment;,
        Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;
    }
.end annotation


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private final REQUEST_PROFILE_SENDER:I

.field private profileChartPagerAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;

.field private selectedProfile:Lorg/json/JSONObject;

.field private viewPager:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 37
    const-class v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x1

    .line 39
    iput v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->REQUEST_PROFILE_SENDER:I

    return-void
.end method

.method static synthetic access$000(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;)Lorg/json/JSONObject;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->selectedProfile:Lorg/json/JSONObject;

    return-object p0
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    const/4 p3, 0x1

    if-ne p1, p3, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 135
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    iget-object p3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->selectedProfile:Lorg/json/JSONObject;

    invoke-static {p2, p3}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->setActiveLocalProfile(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 137
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    const-string p3, "profileLocalId"

    .line 138
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->selectedProfile:Lorg/json/JSONObject;

    const-string v1, "profileLocalId"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-virtual {p2, p3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string p3, "action"

    const-string v0, "use"

    .line 139
    invoke-virtual {p2, p3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 141
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Landroidx/fragment/app/FragmentActivity;->setResult(ILandroid/content/Intent;)V

    .line 142
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->finish()V

    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroidx/annotation/Nullable;
        .end annotation
    .end param

    .line 47
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 49
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->setHasOptionsMenu(Z)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 1

    const v0, 0x7f0d0003

    .line 81
    invoke-virtual {p2, v0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 82
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    const-string v0, "aumeoMode"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    const p2, 0x7f090022

    .line 83
    invoke-interface {p1, p2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    :cond_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    const p3, 0x7f0c003c

    const/4 v0, 0x0

    .line 55
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 57
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    const-string p3, "selectedProfile"

    invoke-virtual {p2, p3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 59
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    iput-object p3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->selectedProfile:Lorg/json/JSONObject;

    .line 61
    :try_start_0
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object p3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->selectedProfile:Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 63
    invoke-virtual {p2}, Lorg/json/JSONException;->printStackTrace()V

    .line 66
    :goto_0
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->selectedProfile:Lorg/json/JSONObject;

    const-string p3, "profileLocalId"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 72
    new-instance p2, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p3

    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->selectedProfile:Lorg/json/JSONObject;

    invoke-direct {p2, p0, p3, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;Landroidx/fragment/app/FragmentManager;Lorg/json/JSONObject;)V

    iput-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->profileChartPagerAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;

    const p2, 0x7f0900c0

    .line 73
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/viewpager/widget/ViewPager;

    iput-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->viewPager:Landroidx/viewpager/widget/ViewPager;

    .line 74
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->viewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object p3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->profileChartPagerAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;

    invoke-virtual {p2, p3}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    return-object p1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    .line 90
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x7f090022

    if-ne v0, v1, :cond_0

    .line 92
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "btAddress"

    .line 93
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "btAddress"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "deviceName"

    .line 94
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "deviceName"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "selectedProfile"

    .line 95
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "selectedProfile"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x1

    .line 96
    invoke-virtual {p0, v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 98
    :cond_0
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x7f09001f

    if-ne v0, v1, :cond_1

    .line 100
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f100027

    .line 101
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f1000a1

    .line 102
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f10003e

    .line 103
    new-instance v2, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$1;

    invoke-direct {v2, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v1, 0x1080027

    .line 116
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f100039

    .line 117
    new-instance v2, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$2;

    invoke-direct {v2, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$2;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 123
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 125
    :cond_1
    :goto_0
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
