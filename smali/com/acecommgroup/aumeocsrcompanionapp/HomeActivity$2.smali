.class Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$2;
.super Landroidx/appcompat/app/ActionBarDrawerToggle;
.source "HomeActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;Landroid/app/Activity;Landroidx/drawerlayout/widget/DrawerLayout;Landroidx/appcompat/widget/Toolbar;II)V
    .locals 6

    .line 223
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move v4, p5

    move v5, p6

    invoke-direct/range {v0 .. v5}, Landroidx/appcompat/app/ActionBarDrawerToggle;-><init>(Landroid/app/Activity;Landroidx/drawerlayout/widget/DrawerLayout;Landroidx/appcompat/widget/Toolbar;II)V

    return-void
.end method


# virtual methods
.method public onDrawerClosed(Landroid/view/View;)V
    .locals 0

    .line 228
    invoke-super {p0, p1}, Landroidx/appcompat/app/ActionBarDrawerToggle;->onDrawerClosed(Landroid/view/View;)V

    return-void
.end method

.method public onDrawerOpened(Landroid/view/View;)V
    .locals 3

    .line 233
    invoke-super {p0, p1}, Landroidx/appcompat/app/ActionBarDrawerToggle;->onDrawerOpened(Landroid/view/View;)V

    .line 236
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getUsername(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 237
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {v1}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getEmail(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f090124

    .line 238
    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f090117

    .line 239
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 241
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->access$700(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)Lcom/google/android/material/navigation/NavigationView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/material/navigation/NavigationView;->getMenu()Landroid/view/Menu;

    move-result-object p1

    const v0, 0x7f090011

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    const/4 v1, 0x1

    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 244
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getShouldShowCreateProfileHint(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 245
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->access$700(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)Lcom/google/android/material/navigation/NavigationView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/material/navigation/NavigationView;->getMenu()Landroid/view/Menu;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setCheckable(Z)Landroid/view/MenuItem;

    .line 246
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->access$700(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)Lcom/google/android/material/navigation/NavigationView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/material/navigation/NavigationView;->getMenu()Landroid/view/Menu;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    goto :goto_0

    .line 248
    :cond_0
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->access$700(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)Lcom/google/android/material/navigation/NavigationView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/material/navigation/NavigationView;->getMenu()Landroid/view/Menu;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setCheckable(Z)Landroid/view/MenuItem;

    .line 249
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->access$700(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)Lcom/google/android/material/navigation/NavigationView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/android/material/navigation/NavigationView;->getMenu()Landroid/view/Menu;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    :goto_0
    return-void
.end method
