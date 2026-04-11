.class public Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "DeviceConnectTutorialActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;,
        Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;
    }
.end annotation


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private mTutorialPagerAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 31
    const-class v0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;IZ)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->updateDotColor(IZ)V

    return-void
.end method

.method static synthetic access$100(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;)Ljava/lang/String;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->LOG_TAG:Ljava/lang/String;

    return-object p0
.end method

.method private updateDotColor(IZ)V
    .locals 3

    .line 282
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "currentIndex:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p2, :cond_0

    const/4 p2, 0x7

    .line 286
    new-array p2, p2, [I

    fill-array-data p2, :array_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x6

    .line 297
    new-array p2, p2, [I

    fill-array-data p2, :array_1

    const v0, 0x7f090064

    .line 306
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    const/4 v0, 0x0

    .line 310
    :goto_1
    array-length v1, p2

    if-ge v0, v1, :cond_2

    if-ne p1, v0, :cond_1

    .line 313
    aget v1, p2, v0

    invoke-virtual {p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f08006d

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_2

    .line 316
    :cond_1
    aget v1, p2, v0

    invoke-virtual {p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f08006e

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundResource(I)V

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    return-void

    :array_0
    .array-data 4
        0x7f09005e
        0x7f09005f
        0x7f090060
        0x7f090061
        0x7f090062
        0x7f090063
        0x7f090064
    .end array-data

    :array_1
    .array-data 4
        0x7f09005e
        0x7f09005f
        0x7f090060
        0x7f090061
        0x7f090062
        0x7f090063
    .end array-data
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 39
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0020

    .line 41
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->setContentView(I)V

    .line 46
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->finish()V

    .line 48
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 49
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const v0, 0x7f100059

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setTitle(I)V

    .line 52
    new-instance p1, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p1, p0, v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;Landroidx/fragment/app/FragmentManager;Z)V

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->mTutorialPagerAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;

    const p1, 0x7f0900c0

    .line 53
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 54
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, v1}, Landroidx/viewpager/widget/ViewPager;->setOffscreenPageLimit(I)V

    .line 55
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->mTutorialPagerAdapter:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 59
    invoke-direct {p0, v1, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->updateDotColor(IZ)V

    .line 61
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$1;

    invoke-direct {v0, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;)V

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 324
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 325
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->onBackPressed()V

    const/4 p1, 0x1

    return p1

    .line 330
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
