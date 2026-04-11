.class Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$9;
.super Ljava/lang/Thread;
.source "AumeoTestSectionActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->initAumeoTestEngine()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

.field final synthetic val$commands:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;Ljava/util/ArrayList;)V
    .locals 0

    .line 969
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$9;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    iput-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$9;->val$commands:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const-wide/16 v0, 0x7d0

    .line 975
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 977
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    .line 983
    :cond_0
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$9;->val$commands:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 985
    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$9;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->access$800(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->writeCommand([B)V

    const-wide/16 v1, 0x3e8

    .line 987
    :try_start_1
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    .line 989
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    .line 992
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$9;->val$commands:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 999
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$9;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    new-instance v1, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$9$1;

    invoke-direct {v1, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$9$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$9;)V

    invoke-virtual {v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
