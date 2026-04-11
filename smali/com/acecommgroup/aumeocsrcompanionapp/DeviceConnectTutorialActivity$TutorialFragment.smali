.class public Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;
.super Landroidx/fragment/app/Fragment;
.source "DeviceConnectTutorialActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;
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

    .line 167
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method static synthetic access$200(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;)V
    .locals 0

    .line 167
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->restartTheVideo()V

    return-void
.end method

.method private restartTheVideo()V
    .locals 2

    .line 269
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    if-eqz v0, :cond_0

    .line 271
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->seekTo(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 11
    .annotation build Landroidx/annotation/Nullable;
    .end annotation

    const/4 p3, 0x0

    const v0, 0x7f0c003f

    .line 173
    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 174
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    const-string v0, "movieToShow"

    .line 175
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "imgToShow"

    .line 176
    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "textToShow"

    .line 177
    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    const-string v3, "showShowButton"

    .line 178
    invoke-virtual {p2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v4, "position"

    .line 179
    invoke-virtual {p2, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    const v4, 0x7f090140

    .line 182
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/VideoView;

    iput-object v4, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    .line 183
    iget-object v4, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    new-instance v5, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment$1;

    invoke-direct {v5, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;)V

    invoke-virtual {v4, v5}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    const v4, 0x7f090098

    .line 190
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    const v5, 0x7f090116

    .line 191
    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    const v6, 0x7f090119

    .line 192
    invoke-virtual {p1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    const v7, 0x7f090039

    .line 194
    invoke-virtual {p1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/Button;

    .line 195
    new-instance v8, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment$2;

    invoke-direct {v8, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment$2;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;)V

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v8, -0x1

    if-eq v0, v8, :cond_0

    .line 205
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "android.resource://"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v10

    invoke-virtual {v10}, Landroidx/fragment/app/FragmentActivity;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 207
    iget-object v10, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    invoke-virtual {v10, p3}, Landroid/widget/VideoView;->setVisibility(I)V

    .line 208
    iget-object v10, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    invoke-static {v9}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    invoke-virtual {v10, v9}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;)V

    .line 209
    iget-object v9, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    invoke-virtual {v9}, Landroid/widget/VideoView;->start()V

    :cond_0
    if-eq v1, v8, :cond_1

    .line 213
    invoke-virtual {v4, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 214
    invoke-virtual {v4, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
    const/16 v4, 0x8

    if-ne v0, v8, :cond_2

    if-ne v1, v8, :cond_2

    const v0, 0x7f0900a8

    .line 219
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 223
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const v1, 0x1030042

    invoke-virtual {v5, v0, v1}, Landroid/widget/TextView;->setTextAppearance(Landroid/content/Context;I)V

    if-nez p2, :cond_2

    .line 226
    invoke-virtual {v6, p3}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_2
    if-eq v2, v8, :cond_3

    .line 230
    invoke-virtual {v5, p3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 231
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setText(I)V

    :cond_3
    const/4 p2, 0x1

    if-ne v3, p2, :cond_4

    .line 234
    invoke-virtual {v7, p3}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_0

    .line 236
    :cond_4
    invoke-virtual {v7, v4}, Landroid/widget/Button;->setVisibility(I)V

    :goto_0
    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 263
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    .line 264
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V

    return-void
.end method

.method public onPause()V
    .locals 1

    .line 245
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    .line 247
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    if-eqz v0, :cond_0

    .line 248
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 1

    .line 254
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 256
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    if-eqz v0, :cond_0

    .line 257
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->mVideoView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    :cond_0
    return-void
.end method
