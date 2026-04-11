.class Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity$1;
.super Ljava/lang/Object;
.source "AumeoDeviceFinderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 60
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.BLUETOOTH_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
