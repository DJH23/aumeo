.class Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 162
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 165
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    const v0, 0x7f0900a6

    invoke-virtual {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 166
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity$2;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;

    const v0, 0x7f0900a9

    invoke-virtual {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
