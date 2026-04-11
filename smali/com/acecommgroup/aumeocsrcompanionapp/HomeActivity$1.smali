.class Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lcom/google/android/material/navigation/NavigationView$OnNavigationItemSelectedListener;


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
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)V
    .locals 0

    .line 162
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNavigationItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    .line 169
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawers()V

    .line 172
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    sparse-switch p1, :sswitch_data_0

    .line 210
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v2, 0x7f10002c

    invoke-static {p1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return v1

    .line 188
    :sswitch_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    const-class v2, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListActivity;

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "btAddress"

    .line 189
    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "deviceName"

    .line 190
    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->access$400(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "activeProfileId"

    .line 191
    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->access$500(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)J

    move-result-wide v2

    invoke-virtual {p1, v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string v0, "aumeoMode"

    .line 192
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 194
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    const/4 v2, 0x6

    invoke-virtual {v0, p1, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return v1

    .line 206
    :sswitch_1
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->access$600(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)V

    return v1

    .line 179
    :sswitch_2
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->setShouldShowCreateProfileHint(Landroid/content/Context;Z)V

    .line 181
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    const-class v2, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestActivity;

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 182
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    const/4 v2, 0x7

    invoke-virtual {v0, p1, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return v1

    .line 198
    :sswitch_3
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    const-class v2, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "btAddress"

    .line 199
    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "deviceName"

    .line 200
    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->access$400(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 201
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-virtual {v0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f09000e -> :sswitch_3
        0x7f090011 -> :sswitch_2
        0x7f090018 -> :sswitch_1
        0x7f090019 -> :sswitch_0
    .end sparse-switch
.end method
