.class Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$4$1;
.super Ljava/lang/Object;
.source "AumeoTestSectionActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$4;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$4;)V
    .locals 0

    .line 528
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$4$1;->this$1:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 532
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$4$1;->this$1:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$4;

    iget-object v0, v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$4;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)V

    .line 533
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$4$1;->this$1:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$4;

    iget-object v0, v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$4;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$900(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)V

    .line 535
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$4$1;->this$1:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$4;

    iget-object v0, v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$4;->val$v:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method
