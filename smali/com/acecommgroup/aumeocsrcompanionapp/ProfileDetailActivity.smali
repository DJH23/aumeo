.class public Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "ProfileDetailActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 18
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f0c0025

    .line 20
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailActivity;->setContentView(I)V

    .line 22
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    const v1, 0x7f100092

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setTitle(I)V

    .line 23
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 25
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "btAddress"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 26
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "deviceName"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 27
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "aumeoMode"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    if-nez p1, :cond_0

    .line 42
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v3, "selectedProfile"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 44
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    const-string v4, "selectedProfile"

    .line 45
    invoke-virtual {v3, v4, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "btAddress"

    .line 46
    invoke-virtual {v3, v4, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "deviceName"

    .line 47
    invoke-virtual {v3, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "aumeoMode"

    .line 48
    invoke-virtual {v3, v0, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 52
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 53
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const-string v1, "profileName"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 55
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 58
    :goto_0
    new-instance p1, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;

    invoke-direct {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;-><init>()V

    .line 59
    invoke-virtual {p1, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->setArguments(Landroid/os/Bundle;)V

    .line 61
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    const v1, 0x7f090084

    .line 62
    invoke-virtual {v0, v1, p1}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 63
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    :cond_0
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 69
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 70
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailActivity;->finish()V

    const/4 p1, 0x1

    return p1

    .line 73
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
