.class Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$7;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/android/volley/Response$ErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->doRegister(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)V
    .locals 0

    .line 438
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$7;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onErrorResponse(Lcom/android/volley/VolleyError;)V
    .locals 1

    .line 442
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$7;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    const v0, 0x7f09003e

    invoke-virtual {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 447
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$7;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->access$600(Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method
