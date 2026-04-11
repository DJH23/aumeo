.class Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity$1;
.super Ljava/lang/Object;
.source "QuickStartGuideActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 1

    const/4 v0, 0x1

    .line 47
    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setLooping(Z)V

    return-void
.end method
