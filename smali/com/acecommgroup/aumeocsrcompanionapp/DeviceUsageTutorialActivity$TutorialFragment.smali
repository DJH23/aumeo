.class public Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;
.super Landroidx/fragment/app/Fragment;
.source "DeviceUsageTutorialActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TutorialFragment"
.end annotation


# instance fields
.field private mVideoView:Landroid/widget/VideoView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 192
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method static synthetic access$200(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;)V
    .locals 0

    .line 192
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;->restartTheVideo()V

    return-void
.end method

.method private restartTheVideo()V
    .locals 2

    .line 289
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    if-eqz v0, :cond_0

    .line 291
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->seekTo(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 10
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    .line 199
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p3

    const-string v0, "movieToShow"

    .line 200
    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "imgToShow"

    .line 201
    invoke-virtual {p3, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "textToShow"

    .line 202
    invoke-virtual {p3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "showShowButton"

    .line 203
    invoke-virtual {p3, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v4, "position"

    .line 204
    invoke-virtual {p3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    const-string v5, "mode"

    .line 205
    invoke-virtual {p3, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p3

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v4, :cond_1

    if-eqz p3, :cond_0

    if-ne p3, v5, :cond_1

    :cond_0
    const p3, 0x7f0c003b

    .line 210
    invoke-virtual {p1, p3, p2, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    goto/16 :goto_0

    :cond_1
    const p3, 0x7f0c003f

    .line 212
    invoke-virtual {p1, p3, p2, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f090140

    .line 214
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/VideoView;

    iput-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    .line 215
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    new-instance p3, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment$1;

    invoke-direct {p3, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;)V

    invoke-virtual {p2, p3}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    const p2, 0x7f090098

    .line 222
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    const p3, 0x7f090116

    .line 223
    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    const v4, 0x7f090039

    .line 224
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 225
    new-instance v7, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment$2;

    invoke-direct {v7, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment$2;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;)V

    invoke-virtual {v4, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v7, -0x1

    if-eq v0, v7, :cond_2

    .line 235
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "android.resource://"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v9

    invoke-virtual {v9}, Landroidx/fragment/app/FragmentActivity;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 237
    iget-object v8, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    invoke-virtual {v8, v6}, Landroid/widget/VideoView;->setVisibility(I)V

    .line 238
    iget-object v8, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;)V

    .line 239
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    :cond_2
    if-eq v1, v7, :cond_3

    .line 243
    invoke-virtual {p2, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 244
    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_3
    if-eq v2, v7, :cond_4

    .line 247
    invoke-virtual {p3, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 248
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setText(I)V

    :cond_4
    if-ne v3, v5, :cond_5

    .line 251
    invoke-virtual {v4, v6}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_0

    :cond_5
    const/16 p2, 0x8

    .line 253
    invoke-virtual {v4, p2}, Landroid/widget/Button;->setVisibility(I)V

    :goto_0
    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 281
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    .line 282
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    if-eqz v0, :cond_0

    .line 283
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V

    :cond_0
    return-void
.end method

.method public onPause()V
    .locals 1

    .line 263
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    .line 265
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    if-eqz v0, :cond_0

    .line 266
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 1

    .line 272
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 274
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    if-eqz v0, :cond_0

    .line 275
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    :cond_0
    return-void
.end method
