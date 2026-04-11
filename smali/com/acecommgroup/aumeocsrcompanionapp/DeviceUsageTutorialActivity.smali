.class public Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "DeviceUsageTutorialActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;,
        Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;
    }
.end annotation


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private mTutorialPagerAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 31
    const-class v0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;II)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->updateDotColor(II)V

    return-void
.end method

.method static synthetic access$100(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;)Ljava/lang/String;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->LOG_TAG:Ljava/lang/String;

    return-object p0
.end method

.method private updateDotColor(II)V
    .locals 6

    .line 302
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "currentIndex:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const v0, 0x7f090061

    const/4 v1, 0x2

    const v2, 0x7f090064

    const v3, 0x7f090063

    const v4, 0x7f090062

    const/16 v5, 0x8

    if-nez p2, :cond_0

    .line 306
    new-array p2, v1, [I

    fill-array-data p2, :array_0

    const v1, 0x7f090060

    .line 311
    invoke-virtual {p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 312
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 313
    invoke-virtual {p0, v4}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 314
    invoke-virtual {p0, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 315
    invoke-virtual {p0, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_0
    if-ne p2, v1, :cond_1

    const/4 p2, 0x4

    .line 317
    new-array p2, p2, [I

    fill-array-data p2, :array_1

    .line 323
    invoke-virtual {p0, v4}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 324
    invoke-virtual {p0, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 325
    invoke-virtual {p0, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-ne p2, v1, :cond_2

    .line 327
    new-array p2, v1, [I

    fill-array-data p2, :array_2

    .line 332
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 333
    invoke-virtual {p0, v4}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 334
    invoke-virtual {p0, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 335
    invoke-virtual {p0, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_2
    const/4 p2, 0x7

    .line 338
    new-array p2, p2, [I

    fill-array-data p2, :array_3

    :goto_0
    const/4 v0, 0x0

    .line 349
    :goto_1
    array-length v1, p2

    if-ge v0, v1, :cond_4

    if-ne p1, v0, :cond_3

    .line 352
    aget v1, p2, v0

    invoke-virtual {p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f08006d

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_2

    .line 355
    :cond_3
    aget v1, p2, v0

    invoke-virtual {p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f08006e

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    return-void

    nop

    :array_0
    .array-data 4
        0x7f09005e
        0x7f09005f
    .end array-data

    :array_1
    .array-data 4
        0x7f09005e
        0x7f09005f
        0x7f090060
        0x7f090061
    .end array-data

    :array_2
    .array-data 4
        0x7f09005e
        0x7f09005f
        0x7f090060
    .end array-data

    :array_3
    .array-data 4
        0x7f09005e
        0x7f09005f
        0x7f090060
        0x7f090061
        0x7f090062
        0x7f090063
        0x7f090064
    .end array-data
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 39
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0021

    .line 41
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->setContentView(I)V

    .line 46
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->finish()V

    .line 49
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 50
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const v1, 0x7f10005b

    invoke-virtual {p1, v1}, Landroidx/appcompat/app/ActionBar;->setTitle(I)V

    .line 53
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "showSimpleInstructionOnly"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    .line 54
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "mode"

    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    :cond_0
    const/4 p1, 0x2

    if-ne v0, p1, :cond_1

    .line 61
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const v1, 0x7f10005c

    invoke-virtual {p1, v1}, Landroidx/appcompat/app/ActionBar;->setTitle(I)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x3

    if-ne v0, p1, :cond_2

    .line 63
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const v1, 0x7f10005d

    invoke-virtual {p1, v1}, Landroidx/appcompat/app/ActionBar;->setTitle(I)V

    .line 68
    :cond_2
    :goto_0
    new-instance p1, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-direct {p1, p0, v1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;Landroidx/fragment/app/FragmentManager;I)V

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->mTutorialPagerAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;

    const p1, 0x7f0900c0

    .line 69
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 70
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, v2}, Landroidx/viewpager/widget/ViewPager;->setOffscreenPageLimit(I)V

    .line 71
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->mTutorialPagerAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;

    invoke-virtual {p1, v1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 74
    invoke-direct {p0, v2, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->updateDotColor(II)V

    .line 77
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$1;

    invoke-direct {v1, p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;I)V

    invoke-virtual {p1, v1}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 365
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 366
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->onBackPressed()V

    const/4 p1, 0x1

    return p1

    .line 369
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
