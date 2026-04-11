.class public Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "ProfileListActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 14
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f0c0026

    .line 16
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListActivity;->setContentView(I)V

    .line 17
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    const v1, 0x7f100076

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setTitle(I)V

    .line 18
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 20
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "btAddress"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 21
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "deviceName"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 22
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "activeProfileId"

    const-wide/16 v4, -0x1

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v2

    .line 23
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "aumeoMode"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    if-nez p1, :cond_0

    .line 39
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v5, "btAddress"

    .line 40
    invoke-virtual {p1, v5, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "deviceName"

    .line 41
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "activeProfileId"

    .line 42
    invoke-virtual {p1, v0, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    const-string v0, "aumeoMode"

    .line 43
    invoke-virtual {p1, v0, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 45
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    invoke-direct {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;-><init>()V

    .line 46
    invoke-virtual {v0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->setArguments(Landroid/os/Bundle;)V

    .line 48
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    const v1, 0x7f090084

    .line 49
    invoke-virtual {p1, v1, v0}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 50
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    :cond_0
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 57
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 58
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListActivity;->finish()V

    const/4 p1, 0x1

    return p1

    .line 61
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
