.class Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$1;
.super Ljava/lang/Object;
.source "AumeoTestSectionActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->showConnectionFailDialog()V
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

    .line 259
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 262
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->setResult(I)V

    .line 263
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->finish()V

    return-void
.end method
