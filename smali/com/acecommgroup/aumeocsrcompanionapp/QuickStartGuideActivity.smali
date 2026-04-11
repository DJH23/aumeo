.class public Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "QuickStartGuideActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private currentIndex:I

.field private descs:[I

.field private videoView:Landroid/widget/VideoView;

.field private videos:[I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 16
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x4

    .line 19
    new-array v1, v0, [I

    fill-array-data v1, :array_0

    iput-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->descs:[I

    .line 21
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->videos:[I

    const/4 v0, -0x1

    .line 23
    iput v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->currentIndex:I

    return-void

    :array_0
    .array-data 4
        0x7f10002c
        0x7f10002a
        0x7f10002b
        0x7f100030
    .end array-data

    :array_1
    .array-data 4
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 58
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f090039

    if-ne v0, v1, :cond_0

    .line 60
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->finish()V

    goto/16 :goto_0

    .line 61
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09003b

    if-ne p1, v0, :cond_3

    .line 63
    invoke-virtual {p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_1

    .line 65
    invoke-virtual {p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    const p1, 0x7f090098

    .line 66
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    const p1, 0x7f090140

    .line 67
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 69
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    const v1, 0x7f10007a

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(I)V

    .line 73
    :cond_1
    iget p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->currentIndex:I

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->descs:[I

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    if-lt p1, v1, :cond_2

    .line 75
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->finish()V

    return-void

    .line 80
    :cond_2
    iget p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->currentIndex:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->currentIndex:I

    const p1, 0x7f090116

    .line 82
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->descs:[I

    iget v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->currentIndex:I

    aget v1, v1, v2

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(I)V

    .line 83
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "android.resource://"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->videos:[I

    iget v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->currentIndex:I

    aget v1, v1, v2

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 85
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->videoView:Landroid/widget/VideoView;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;)V

    .line 86
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->videoView:Landroid/widget/VideoView;

    invoke-virtual {p1}, Landroid/widget/VideoView;->start()V

    .line 89
    iget p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->currentIndex:I

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->descs:[I

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    if-ne p1, v1, :cond_3

    .line 91
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f10004c

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    :cond_3
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 26
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0027

    .line 28
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->setContentView(I)V

    .line 33
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->finish()V

    const p1, 0x7f090039

    .line 36
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09003b

    .line 37
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090140

    .line 39
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/VideoView;

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->videoView:Landroid/widget/VideoView;

    .line 44
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->videoView:Landroid/widget/VideoView;

    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity$1;

    invoke-direct {v0, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 99
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 101
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->videoView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 106
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 107
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/QuickStartGuideActivity;->videoView:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    return-void
.end method
