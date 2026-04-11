.class Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$3;
.super Ljava/lang/Object;
.source "AumeoTestSectionActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 304
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$3;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 308
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$3;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$500(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 309
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$3;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$600(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 310
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$3;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$700(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    const/4 p1, 0x1

    return p1
.end method
