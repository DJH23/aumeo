.class Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$3;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->onResume()V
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

    .line 373
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$3;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 376
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$3;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$3;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-static {v1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->access$800(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;Ljava/lang/String;)V

    return-void
.end method
