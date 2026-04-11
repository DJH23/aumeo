.class Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$7;
.super Ljava/lang/Object;
.source "AumeoTestSectionActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->showConfirmDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)V
    .locals 0

    .line 650
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$7;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 654
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$7;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$800(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 655
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$7;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$1100(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 656
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$7;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$800(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    move-result-object p1

    invoke-static {}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getTestEndCommand()[B

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->writeCommand([B)V

    .line 661
    :cond_0
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$7;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->finish()V

    return-void
.end method
