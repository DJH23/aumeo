.class public Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "AumeoTestActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private startBt:Landroid/widget/Button;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 67
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f090101

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    .line 69
    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    const/4 p1, -0x1

    .line 70
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestActivity;->setResult(I)V

    .line 71
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestActivity;->finish()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 20
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c001c

    .line 22
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestActivity;->setContentView(I)V

    .line 26
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 27
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const v0, 0x7f100072

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setTitle(I)V

    const p1, 0x7f090101

    .line 31
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestActivity;->startBt:Landroid/widget/Button;

    .line 32
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestActivity;->startBt:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 35
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "com.acecommgroup.aumeoplayerpro.app.ACTION_RELOAD_DESTROY"

    .line 36
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 37
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 44
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "android.resource://"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v0, 0x7f0f0001

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 78
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 79
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestActivity;->finish()V

    const/4 p1, 0x1

    return p1

    .line 82
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method protected onPause()V
    .locals 0

    .line 61
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 54
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    return-void
.end method
