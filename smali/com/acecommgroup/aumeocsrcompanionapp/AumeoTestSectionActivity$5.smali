.class Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$5;
.super Ljava/lang/Thread;
.source "AumeoTestSectionActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->onClick(Landroid/view/View;)V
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

    .line 551
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$5;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 554
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    .line 555
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$5;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$800(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    move-result-object v0

    invoke-static {}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getTestEndCommand()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->writeCommand([B)V

    const-wide/16 v0, 0x1f4

    .line 558
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 560
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 563
    :goto_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$5;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$1000(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)V

    return-void
.end method
