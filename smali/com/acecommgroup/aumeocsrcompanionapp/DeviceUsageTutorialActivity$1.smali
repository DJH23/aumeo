.class Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$1;
.super Ljava/lang/Object;
.source "DeviceUsageTutorialActivity.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;

.field final synthetic val$finalMode:I


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;I)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;

    iput p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$1;->val$finalMode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    return-void
.end method

.method public onPageSelected(I)V
    .locals 2

    .line 85
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;

    iget v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$1;->val$finalMode:I

    invoke-static {v0, p1, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;II)V

    return-void
.end method
