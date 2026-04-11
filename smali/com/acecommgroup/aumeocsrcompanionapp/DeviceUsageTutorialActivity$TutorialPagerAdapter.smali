.class public Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;
.super Landroidx/fragment/app/FragmentStatePagerAdapter;
.source "DeviceUsageTutorialActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;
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

.field private mode:I

.field private movieToShow:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private textToShow:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;


# direct methods
.method public constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;Landroidx/fragment/app/FragmentManager;I)V
    .locals 2

    .line 105
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;

    .line 106
    invoke-direct {p0, p2}, Landroidx/fragment/app/FragmentStatePagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    .line 97
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->movieToShow:Ljava/util/ArrayList;

    .line 98
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->imgToShow:Ljava/util/ArrayList;

    .line 99
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    const/4 p1, -0x1

    .line 103
    iput p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->currentPosition:I

    .line 107
    iput p3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->mode:I

    const/4 p2, 0x1

    if-eqz p3, :cond_0

    if-ne p3, p2, :cond_1

    .line 114
    :cond_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->movieToShow:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 115
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->imgToShow:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 116
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    if-eq p3, p2, :cond_2

    const/4 v0, 0x2

    if-ne p3, v0, :cond_3

    .line 121
    :cond_2
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->movieToShow:Ljava/util/ArrayList;

    const v1, 0x7f0f0002

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 122
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->imgToShow:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 123
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    const v1, 0x7f1000be

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 125
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->movieToShow:Ljava/util/ArrayList;

    const v1, 0x7f0f0003

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 126
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->imgToShow:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 127
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    const v1, 0x7f1000bf

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 129
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->movieToShow:Ljava/util/ArrayList;

    const v1, 0x7f0f0009

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 130
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->imgToShow:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 131
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    const v1, 0x7f1000c0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    if-eq p3, p2, :cond_4

    const/4 p2, 0x3

    if-ne p3, p2, :cond_5

    .line 136
    :cond_4
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->movieToShow:Ljava/util/ArrayList;

    const p3, 0x7f0f0004

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->imgToShow:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 138
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    const p3, 0x7f1000c1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 140
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->movieToShow:Ljava/util/ArrayList;

    const p3, 0x7f0f0005

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 141
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->imgToShow:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 142
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    const p3, 0x7f1000c2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 147
    :cond_5
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->movieToShow:Ljava/util/ArrayList;

    const p3, 0x7f0f0006

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 148
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->imgToShow:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 149
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    const p2, 0x7f1000c3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
    .locals 4

    .line 155
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;

    invoke-direct {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;-><init>()V

    .line 156
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "movieToShow"

    .line 157
    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->movieToShow:Ljava/util/ArrayList;

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "imgToShow"

    .line 158
    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->imgToShow:Ljava/util/ArrayList;

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "textToShow"

    .line 159
    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->textToShow:Ljava/util/ArrayList;

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "position"

    .line 160
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "mode"

    .line 161
    iget v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->mode:I

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "showShowButton"

    const/4 v3, 0x0

    .line 162
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 164
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->getCount()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    if-ne p1, v2, :cond_0

    const-string p1, "showShowButton"

    .line 165
    invoke-virtual {v1, p1, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 168
    :cond_0
    invoke-virtual {v0, v1}, Landroidx/fragment/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method public setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 3

    .line 180
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;)Ljava/lang/String;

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

    .line 182
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentStatePagerAdapter;->setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V

    .line 184
    iget p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->currentPosition:I

    if-eq p1, p2, :cond_0

    .line 186
    check-cast p3, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;

    invoke-static {p3}, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialFragment;)V

    .line 187
    iput p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity$TutorialPagerAdapter;->currentPosition:I

    :cond_0
    return-void
.end method
