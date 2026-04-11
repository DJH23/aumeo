.class public Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;
.super Landroidx/fragment/app/FragmentStatePagerAdapter;
.source "DeviceConnectTutorialActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TutorialPagerAdapter"
.end annotation


# instance fields
.field private currentPosition:I

.field private imgToShow:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private movieToShow:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private showIntroImage:Z

.field private textToShow:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;


# direct methods
.method public constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;Landroidx/fragment/app/FragmentManager;Z)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;

    .line 91
    invoke-direct {p0, p2}, Landroidx/fragment/app/FragmentStatePagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    .line 83
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->movieToShow:Ljava/util/ArrayList;

    .line 84
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->imgToShow:Ljava/util/ArrayList;

    .line 85
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    const/4 p1, -0x1

    .line 87
    iput p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->currentPosition:I

    const/4 p2, 0x1

    .line 88
    iput-boolean p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->showIntroImage:Z

    .line 92
    iput-boolean p3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->showIntroImage:Z

    if-eqz p3, :cond_0

    .line 96
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->movieToShow:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 97
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->imgToShow:Ljava/util/ArrayList;

    const p3, 0x7f08008f

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 98
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    const p3, 0x7f1000cb

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 101
    :cond_0
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->movieToShow:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 102
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->imgToShow:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 103
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    const p3, 0x7f1000cc

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 105
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->movieToShow:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 106
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->imgToShow:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 107
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    const p3, 0x7f1000cd

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->movieToShow:Ljava/util/ArrayList;

    const p3, 0x7f0f0007

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 112
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->movieToShow:Ljava/util/ArrayList;

    const p3, 0x7f0f0008

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 113
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->movieToShow:Ljava/util/ArrayList;

    const p3, 0x7f0f0009

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 114
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->movieToShow:Ljava/util/ArrayList;

    const p3, 0x7f0f000a

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 116
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->imgToShow:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 117
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->imgToShow:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->imgToShow:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 119
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->imgToShow:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 121
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    const p2, 0x7f1000c7

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 122
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    const p2, 0x7f1000c8

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 123
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    const p2, 0x7f1000c9

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 124
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    const p2, 0x7f1000ca

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
    .locals 4

    .line 131
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;

    invoke-direct {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;-><init>()V

    .line 132
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "movieToShow"

    .line 133
    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->movieToShow:Ljava/util/ArrayList;

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "imgToShow"

    .line 134
    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->imgToShow:Ljava/util/ArrayList;

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "textToShow"

    .line 135
    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "position"

    .line 136
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "showShowButton"

    const/4 v3, 0x0

    .line 137
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 139
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->getCount()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    if-ne p1, v2, :cond_0

    const-string p1, "showShowButton"

    .line 140
    invoke-virtual {v1, p1, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 143
    :cond_0
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method public setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 3

    .line 155
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setPrimaryItem() "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentStatePagerAdapter;->setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    .line 159
    iget p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->currentPosition:I

    if-eq p1, p2, :cond_0

    .line 161
    check-cast p3, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;

    invoke-static {p3}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialFragment;)V

    .line 162
    iput p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity$TutorialPagerAdapter;->currentPosition:I

    :cond_0
    return-void
.end method
