.class public Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartViewFragment;
.super Landroidx/fragment/app/Fragment;
.source "ProfileDetailFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ProfileChartViewFragment"
.end annotation


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private isRightEar:Z

.field private profileChartView:Lcom/acecommgroup/aumeoengine/view/ProfileChartView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 234
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 229
    const-class v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartViewFragment;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 232
    iput-boolean v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartViewFragment;->isRightEar:Z

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 35

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const v2, 0x7f0c0040

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    .line 241
    invoke-virtual {v3, v2, v4, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    .line 242
    invoke-virtual/range {p0 .. p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartViewFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v3

    const-string v4, "isRightEar"

    .line 243
    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartViewFragment;->isRightEar:Z

    const-string v4, "testdate"

    const-string v5, ""

    .line 244
    invoke-virtual {v3, v4, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "l125"

    .line 246
    invoke-virtual {v3, v5}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v5

    double-to-float v5, v5

    const-string v6, "l250"

    .line 247
    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v6

    double-to-float v6, v6

    const-string v7, "l500"

    .line 248
    invoke-virtual {v3, v7}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v7

    double-to-float v7, v7

    const-string v8, "l1000"

    .line 249
    invoke-virtual {v3, v8}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v8

    double-to-float v8, v8

    const-string v9, "l2000"

    .line 250
    invoke-virtual {v3, v9}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v9

    double-to-float v9, v9

    const-string v10, "l4000"

    .line 251
    invoke-virtual {v3, v10}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v10

    double-to-float v10, v10

    const-string v11, "l8000"

    .line 252
    invoke-virtual {v3, v11}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v11

    double-to-float v11, v11

    const-string v12, "l12500"

    .line 253
    invoke-virtual {v3, v12}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v12

    double-to-float v12, v12

    const-string v13, "r125"

    .line 255
    invoke-virtual {v3, v13}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v13

    double-to-float v13, v13

    const-string v14, "r250"

    .line 256
    invoke-virtual {v3, v14}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v14

    double-to-float v14, v14

    const-string v15, "r500"

    move-object/from16 v16, v2

    .line 257
    invoke-virtual {v3, v15}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-float v1, v1

    const-string v2, "r1000"

    move/from16 v17, v1

    .line 258
    invoke-virtual {v3, v2}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    const-string v1, "r2000"

    .line 259
    invoke-virtual {v3, v1}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-float v1, v1

    const-string v2, "r4000"

    move/from16 v18, v1

    .line 260
    invoke-virtual {v3, v2}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-float v1, v1

    const-string v2, "r8000"

    move/from16 v19, v1

    .line 261
    invoke-virtual {v3, v2}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-float v1, v1

    const-string v2, "r12500"

    .line 262
    invoke-virtual {v3, v2}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    double-to-float v2, v2

    # v4 patch: save v0 (r1000) and v1 (r8000) before extraction
    move/from16 v31, v0

    move/from16 v32, v1

    # v6 fix: re-fetch Bundle (v3 was corrupted by move-result-wide v2)
    invoke-virtual/range {p0 .. p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartViewFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v3

    # v4 patch: extract l50, l16000, r50, r16000
    const-string v15, "l50"

    invoke-virtual {v3, v15}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    move/from16 v33, v0

    const-string v15, "l16000"

    invoke-virtual {v3, v15}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    move/from16 v34, v0

    const-string v15, "r50"

    invoke-virtual {v3, v15}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v15, v0

    const-string v0, "r16000"

    invoke-virtual {v3, v0}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float v0, v0

    # v4 patch: now v15=r50, v0=r16000 — stash them in wide-safe temps
    # We need: v31=l50, v32=l16000, v33=r50, v34=r16000
    # Currently: v33=l50, v34=l16000, v15=r50, v0=r16000
    # Also need to restore original v0=r1000 (saved in v31) and v1=r8000 (saved in v32)
    # Rearrange: use a chain of moves
    # Step 1: save r50 and r16000 to safe places
    move/from16 v20, v15

    move/from16 v21, v0

    # Step 2: shuffle l50 and l16000 from v33/v34 to v31/v32
    # (but we need v31/v32 first for restoring v0/v1)
    # Actually restore v0 and v1 first from v31/v32
    move/from16 v0, v31

    move/from16 v1, v32

    # Now v31 and v32 are free. Move l50/l16000 there
    move/from16 v31, v33

    move/from16 v32, v34

    # Now move r50 and r16000 into v33/v34
    move/from16 v33, v20

    move/from16 v34, v21

    const/high16 v3, 0x42aa0000    # 85.0f

    sub-float/2addr v5, v3

    sub-float/2addr v6, v3

    sub-float/2addr v7, v3

    sub-float/2addr v8, v3

    sub-float/2addr v9, v3

    sub-float/2addr v10, v3

    sub-float/2addr v11, v3

    sub-float/2addr v12, v3

    sub-float/2addr v13, v3

    sub-float/2addr v14, v3

    sub-float v15, v17, v3

    sub-float/2addr v0, v3

    sub-float v17, v18, v3

    sub-float v18, v19, v3

    sub-float/2addr v1, v3

    sub-float/2addr v2, v3

    # v4 patch: subtract 85.0f from new freq values
    sub-float v31, v31, v3

    sub-float v32, v32, v3

    sub-float v33, v33, v3

    sub-float v34, v34, v3

    const/16 v3, 0xa

    .line 289
    new-array v3, v3, [I

    move-object/from16 v20, v4

    move/from16 v21, v12

    move-object/from16 v4, p0

    .line 308
    iget-boolean v12, v4, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartViewFragment;->isRightEar:Z

    const/16 v19, 0x2

    const/16 v22, 0x3

    const/16 v23, 0x4

    const/16 v24, 0x5

    const/16 v25, 0x6

    const/16 v26, 0x7

    const/16 v27, 0x8

    const/high16 v28, 0x42820000    # 65.0f

    const/high16 v29, -0x3d6a0000    # -75.0f

    const/high16 v30, 0x3f800000    # 1.0f

    if-eqz v12, :cond_0

    sub-float v13, v13, v29

    div-float v13, v13, v28

    sub-float v5, v30, v13

    .line 309
    invoke-static {v5}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v5

    aput v5, v3, v27

    sub-float v14, v14, v29

    div-float v14, v14, v28

    sub-float v5, v30, v14

    .line 310
    invoke-static {v5}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v5

    aput v5, v3, v26

    sub-float v15, v15, v29

    div-float v15, v15, v28

    sub-float v5, v30, v15

    .line 311
    invoke-static {v5}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v5

    aput v5, v3, v25

    sub-float v0, v0, v29

    div-float v0, v0, v28

    sub-float v0, v30, v0

    .line 312
    invoke-static {v0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v0

    aput v0, v3, v24

    sub-float v17, v17, v29

    div-float v17, v17, v28

    sub-float v0, v30, v17

    .line 313
    invoke-static {v0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v0

    aput v0, v3, v23

    sub-float v18, v18, v29

    div-float v18, v18, v28

    sub-float v0, v30, v18

    .line 314
    invoke-static {v0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v0

    aput v0, v3, v22

    sub-float v1, v1, v29

    div-float v1, v1, v28

    sub-float v0, v30, v1

    .line 315
    invoke-static {v0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v0

    aput v0, v3, v19

    sub-float v2, v2, v29

    div-float v2, v2, v28

    sub-float v30, v30, v2

    .line 316
    invoke-static/range {v30 .. v30}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v0

    const/4 v1, 0x1

    aput v0, v3, v1

    # v4 patch: r16000 normalization -> index 0
    const/high16 v30, 0x3f800000    # 1.0f

    sub-float v34, v34, v29

    div-float v34, v34, v28

    sub-float v0, v30, v34

    invoke-static {v0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v0

    const/4 v1, 0x0

    aput v0, v3, v1

    # v4 patch: r50 normalization -> index 9
    sub-float v33, v33, v29

    div-float v33, v33, v28

    sub-float v30, v30, v33

    invoke-static/range {v30 .. v30}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v0

    const/16 v1, 0x9

    aput v0, v3, v1

    goto :goto_0

    :cond_0
    sub-float v5, v5, v29

    div-float v5, v5, v28

    sub-float v0, v30, v5

    .line 318
    invoke-static {v0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v0

    aput v0, v3, v27

    sub-float v6, v6, v29

    div-float v6, v6, v28

    sub-float v0, v30, v6

    .line 319
    invoke-static {v0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v0

    aput v0, v3, v26

    sub-float v7, v7, v29

    div-float v7, v7, v28

    sub-float v0, v30, v7

    .line 320
    invoke-static {v0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v0

    aput v0, v3, v25

    sub-float v8, v8, v29

    div-float v8, v8, v28

    sub-float v0, v30, v8

    .line 321
    invoke-static {v0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v0

    aput v0, v3, v24

    sub-float v9, v9, v29

    div-float v9, v9, v28

    sub-float v0, v30, v9

    .line 322
    invoke-static {v0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v0

    aput v0, v3, v23

    sub-float v10, v10, v29

    div-float v10, v10, v28

    sub-float v0, v30, v10

    .line 323
    invoke-static {v0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v0

    aput v0, v3, v22

    sub-float v11, v11, v29

    div-float v11, v11, v28

    sub-float v0, v30, v11

    .line 324
    invoke-static {v0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v0

    aput v0, v3, v19

    sub-float v12, v21, v29

    div-float v12, v12, v28

    sub-float v30, v30, v12

    .line 325
    invoke-static/range {v30 .. v30}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v0

    const/4 v1, 0x1

    aput v0, v3, v1

    # v4 patch: l16000 normalization -> index 0
    const/high16 v30, 0x3f800000    # 1.0f

    sub-float v32, v32, v29

    div-float v32, v32, v28

    sub-float v0, v30, v32

    invoke-static {v0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v0

    const/4 v1, 0x0

    aput v0, v3, v1

    # v4 patch: l50 normalization -> index 9
    sub-float v31, v31, v29

    div-float v31, v31, v28

    sub-float v30, v30, v31

    invoke-static/range {v30 .. v30}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->factorToBandValue(F)I

    move-result v0

    const/16 v1, 0x9

    aput v0, v3, v1

    :goto_0
    const v0, 0x7f090116

    move-object/from16 v1, v16

    .line 329
    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 331
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v5, "yyyy-MM-dd HH:mm:ss"

    sget-object v6, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-direct {v2, v5, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v5, "gmt"

    .line 332
    invoke-static {v5}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    move-object/from16 v5, v20

    .line 334
    :try_start_0
    invoke-virtual {v2, v5}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v6

    .line 336
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 337
    invoke-virtual {v2, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 338
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 342
    :catch_0
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    const v0, 0x7f090088

    .line 347
    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 349
    new-instance v2, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;

    invoke-virtual/range {p0 .. p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartViewFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v5

    iget-boolean v6, v4, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartViewFragment;->isRightEar:Z

    invoke-direct {v2, v5, v6, v3}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;-><init>(Landroid/content/Context;Z[I)V

    iput-object v2, v4, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartViewFragment;->profileChartView:Lcom/acecommgroup/aumeoengine/view/ProfileChartView;

    .line 350
    iget-object v2, v4, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartViewFragment;->profileChartView:Lcom/acecommgroup/aumeoengine/view/ProfileChartView;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method public onStart()V
    .locals 1

    .line 360
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStart()V

    .line 361
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartViewFragment;->profileChartView:Lcom/acecommgroup/aumeoengine/view/ProfileChartView;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->onResumeMySurfaceView()V

    return-void
.end method

.method public onStop()V
    .locals 1

    .line 366
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStop()V

    .line 367
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileDetailFragment$ProfileChartViewFragment;->profileChartView:Lcom/acecommgroup/aumeoengine/view/ProfileChartView;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->onPauseMySurfaceView()V

    return-void
.end method
