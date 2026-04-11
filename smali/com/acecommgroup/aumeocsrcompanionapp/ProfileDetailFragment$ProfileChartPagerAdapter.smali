.class public Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;
.super Landroidx/fragment/app/FragmentPagerAdapter;
.source "ProfileDetailFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ProfileChartPagerAdapter"
.end annotation


# instance fields
.field private dataObj:Lorg/json/JSONObject;

.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;

.field private title:[I


# direct methods
.method public constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;Landroidx/fragment/app/FragmentManager;Lorg/json/JSONObject;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;

    .line 154
    invoke-direct {p0, p2}, Landroidx/fragment/app/FragmentPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    const/4 p1, 0x2

    .line 150
    new-array p1, p1, [I

    fill-array-data p1, :array_0

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->title:[I

    .line 155
    iput-object p3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    return-void

    :array_0
    .array-data 4
        0x7f100067
        0x7f100098
    .end array-data
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 217
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->title:[I

    array-length v0, v0

    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
    .locals 45

    move-object/from16 v0, p0

    const/4 v1, 0x1

    move/from16 v2, p1

    if-ne v2, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 165
    :goto_0
    iget-object v2, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    const-string v3, "testdate"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 166
    iget-object v3, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    const-string v4, "profileName"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 169
    iget-object v3, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    const-string v4, "t_l125"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v3

    .line 170
    iget-object v5, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    const-string v6, "t_l250"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v5

    .line 171
    iget-object v7, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    const-string v8, "t_l500"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v7

    .line 172
    iget-object v9, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    const-string v10, "t_l1000"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v9

    .line 173
    iget-object v11, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    const-string v12, "t_l2000"

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v11

    .line 174
    iget-object v13, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    const-string v14, "t_l4000"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v13

    .line 175
    iget-object v15, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    move-wide/from16 v16, v13

    const-string v13, "t_l8000"

    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v13

    .line 176
    iget-object v15, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    move-wide/from16 v18, v13

    const-string v13, "t_l12500"

    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v13

    move-wide/from16 v20, v13

    # v4 patch: extract l50
    iget-object v15, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    const-string v13, "t_l50"

    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v13

    move-wide/from16 v37, v13

    # v4 patch: extract l16000
    iget-object v15, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    const-string v13, "t_l16000"

    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v13

    move-wide/from16 v39, v13

    .line 178
    iget-object v15, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    const-string v13, "t_r125"

    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v13

    .line 179
    iget-object v15, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    move-wide/from16 v22, v13

    const-string v13, "t_r250"

    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v13

    .line 180
    iget-object v15, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    move-wide/from16 v24, v13

    const-string v13, "t_r500"

    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v13

    .line 181
    iget-object v15, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    move-wide/from16 v26, v13

    const-string v13, "t_r1000"

    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v13

    .line 182
    iget-object v15, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    move-wide/from16 v28, v13

    const-string v13, "t_r2000"

    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v13

    .line 183
    iget-object v15, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    move-wide/from16 v30, v13

    const-string v13, "t_r4000"

    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v13

    .line 184
    iget-object v15, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    move-wide/from16 v32, v13

    const-string v13, "t_r8000"

    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v13

    .line 185
    iget-object v15, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    const-string v0, "t_r12500"

    move-wide/from16 v34, v13

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v13

    # v4 patch: extract r50
    move-object/from16 v15, p0

    iget-object v15, v15, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    const-string v0, "t_r50"

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v41

    # v4 patch: extract r16000
    move-object/from16 v15, p0

    iget-object v15, v15, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->dataObj:Lorg/json/JSONObject;

    const-string v0, "t_r16000"

    invoke-virtual {v15, v0}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D

    move-result-wide v43

    .line 188
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartViewFragment;

    invoke-direct {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartViewFragment;-><init>()V

    .line 189
    new-instance v15, Landroid/os/Bundle;

    invoke-direct {v15}, Landroid/os/Bundle;-><init>()V

    move-object/from16 v36, v0

    const-string v0, "isRightEar"

    .line 190
    invoke-virtual {v15, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "testdate"

    .line 191
    invoke-virtual {v15, v0, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "l125"

    .line 193
    invoke-virtual {v15, v0, v3, v4}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "l250"

    .line 194
    invoke-virtual {v15, v0, v5, v6}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "l500"

    .line 195
    invoke-virtual {v15, v0, v7, v8}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "l1000"

    .line 196
    invoke-virtual {v15, v0, v9, v10}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "l2000"

    .line 197
    invoke-virtual {v15, v0, v11, v12}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "l4000"

    move-wide/from16 v1, v16

    .line 198
    invoke-virtual {v15, v0, v1, v2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "l8000"

    move-wide/from16 v1, v18

    .line 199
    invoke-virtual {v15, v0, v1, v2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "l12500"

    move-wide/from16 v1, v20

    .line 200
    invoke-virtual {v15, v0, v1, v2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "r125"

    move-wide/from16 v1, v22

    .line 202
    invoke-virtual {v15, v0, v1, v2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "r250"

    move-wide/from16 v1, v24

    .line 203
    invoke-virtual {v15, v0, v1, v2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "r500"

    move-wide/from16 v1, v26

    .line 204
    invoke-virtual {v15, v0, v1, v2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "r1000"

    move-wide/from16 v1, v28

    .line 205
    invoke-virtual {v15, v0, v1, v2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "r2000"

    move-wide/from16 v1, v30

    .line 206
    invoke-virtual {v15, v0, v1, v2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "r4000"

    move-wide/from16 v1, v32

    .line 207
    invoke-virtual {v15, v0, v1, v2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "r8000"

    move-wide/from16 v1, v34

    .line 208
    invoke-virtual {v15, v0, v1, v2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "r12500"

    .line 209
    invoke-virtual {v15, v0, v13, v14}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    # v4 patch: put l50, l16000, r50, r16000
    const-string v0, "l50"

    move-wide/from16 v1, v37

    invoke-virtual {v15, v0, v1, v2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "l16000"

    move-wide/from16 v1, v39

    invoke-virtual {v15, v0, v1, v2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "r50"

    move-wide/from16 v1, v41

    invoke-virtual {v15, v0, v1, v2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v0, "r16000"

    move-wide/from16 v1, v43

    invoke-virtual {v15, v0, v1, v2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    move-object/from16 v0, v36

    .line 211
    invoke-virtual {v0, v15}, Landroidx/fragment/app/Fragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .locals 2

    .line 222
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartPagerAdapter;->title:[I

    aget p1, v1, p1

    invoke-virtual {v0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
