.class public Landroidx/constraintlayout/widget/helper/Layer;
.super Landroidx/constraintlayout/widget/ConstraintHelper;
.source "Layer.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "Layer"


# instance fields
.field protected mComputedCenterX:F

.field protected mComputedCenterY:F

.field protected mComputedMaxX:F

.field protected mComputedMaxY:F

.field protected mComputedMinX:F

.field protected mComputedMinY:F

.field mContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

.field private mGroupRotateAngle:F

.field mNeedBounds:Z

.field private mRotationCenterX:F

.field private mRotationCenterY:F

.field private mScaleX:F

.field private mScaleY:F

.field private mShiftX:F

.field private mShiftY:F

.field mViews:[Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 38
    invoke-direct {p0, p1}, Landroidx/constraintlayout/widget/ConstraintHelper;-><init>(Landroid/content/Context;)V

    const/high16 p1, 0x7fc00000    # Float.NaN

    .line 19
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mRotationCenterX:F

    .line 20
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mRotationCenterY:F

    .line 21
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mGroupRotateAngle:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 23
    iput v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mScaleX:F

    .line 24
    iput v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mScaleY:F

    .line 25
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedCenterX:F

    .line 26
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedCenterY:F

    .line 28
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMaxX:F

    .line 29
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMaxY:F

    .line 30
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMinX:F

    .line 31
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMinY:F

    const/4 p1, 0x1

    .line 32
    iput-boolean p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mNeedBounds:Z

    const/4 p1, 0x0

    .line 33
    iput-object p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mViews:[Landroid/view/View;

    const/4 p1, 0x0

    .line 34
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mShiftX:F

    .line 35
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mShiftY:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1, p2}, Landroidx/constraintlayout/widget/ConstraintHelper;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/high16 p1, 0x7fc00000    # Float.NaN

    .line 19
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mRotationCenterX:F

    .line 20
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mRotationCenterY:F

    .line 21
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mGroupRotateAngle:F

    const/high16 p2, 0x3f800000    # 1.0f

    .line 23
    iput p2, p0, Landroidx/constraintlayout/widget/helper/Layer;->mScaleX:F

    .line 24
    iput p2, p0, Landroidx/constraintlayout/widget/helper/Layer;->mScaleY:F

    .line 25
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedCenterX:F

    .line 26
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedCenterY:F

    .line 28
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMaxX:F

    .line 29
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMaxY:F

    .line 30
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMinX:F

    .line 31
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMinY:F

    const/4 p1, 0x1

    .line 32
    iput-boolean p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mNeedBounds:Z

    const/4 p1, 0x0

    .line 33
    iput-object p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mViews:[Landroid/view/View;

    const/4 p1, 0x0

    .line 34
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mShiftX:F

    .line 35
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mShiftY:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2, p3}, Landroidx/constraintlayout/widget/ConstraintHelper;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/high16 p1, 0x7fc00000    # Float.NaN

    .line 19
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mRotationCenterX:F

    .line 20
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mRotationCenterY:F

    .line 21
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mGroupRotateAngle:F

    const/high16 p2, 0x3f800000    # 1.0f

    .line 23
    iput p2, p0, Landroidx/constraintlayout/widget/helper/Layer;->mScaleX:F

    .line 24
    iput p2, p0, Landroidx/constraintlayout/widget/helper/Layer;->mScaleY:F

    .line 25
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedCenterX:F

    .line 26
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedCenterY:F

    .line 28
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMaxX:F

    .line 29
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMaxY:F

    .line 30
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMinX:F

    .line 31
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMinY:F

    const/4 p1, 0x1

    .line 32
    iput-boolean p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mNeedBounds:Z

    const/4 p1, 0x0

    .line 33
    iput-object p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mViews:[Landroid/view/View;

    const/4 p1, 0x0

    .line 34
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mShiftX:F

    .line 35
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mShiftY:F

    return-void
.end method

.method private reCacheViews()V
    .locals 4

    .line 199
    iget-object v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-nez v0, :cond_0

    return-void

    .line 202
    :cond_0
    iget v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mCount:I

    if-nez v0, :cond_1

    return-void

    .line 206
    :cond_1
    iget-object v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mViews:[Landroid/view/View;

    if-eqz v0, :cond_2

    iget-object v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mViews:[Landroid/view/View;

    array-length v0, v0

    iget v1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mCount:I

    if-eq v0, v1, :cond_3

    .line 207
    :cond_2
    iget v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mCount:I

    new-array v0, v0, [Landroid/view/View;

    iput-object v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mViews:[Landroid/view/View;

    :cond_3
    const/4 v0, 0x0

    .line 209
    :goto_0
    iget v1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mCount:I

    if-ge v0, v1, :cond_4

    .line 210
    iget-object v1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mIds:[I

    aget v1, v1, v0

    .line 211
    iget-object v2, p0, Landroidx/constraintlayout/widget/helper/Layer;->mViews:[Landroid/view/View;

    iget-object v3, p0, Landroidx/constraintlayout/widget/helper/Layer;->mContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v3, v1}, Landroidx/constraintlayout/widget/ConstraintLayout;->getViewById(I)Landroid/view/View;

    move-result-object v1

    aput-object v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private transform()V
    .locals 10

    .line 265
    iget-object v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-nez v0, :cond_0

    return-void

    .line 268
    :cond_0
    iget-object v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mViews:[Landroid/view/View;

    if-nez v0, :cond_1

    .line 269
    invoke-direct {p0}, Landroidx/constraintlayout/widget/helper/Layer;->reCacheViews()V

    .line 271
    :cond_1
    invoke-virtual {p0}, Landroidx/constraintlayout/widget/helper/Layer;->calcCenters()V

    .line 273
    iget v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mGroupRotateAngle:F

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    .line 274
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 275
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 276
    iget v1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mScaleX:F

    mul-float v1, v1, v0

    .line 277
    iget v3, p0, Landroidx/constraintlayout/widget/helper/Layer;->mScaleY:F

    neg-float v3, v3

    mul-float v3, v3, v2

    .line 278
    iget v4, p0, Landroidx/constraintlayout/widget/helper/Layer;->mScaleX:F

    mul-float v4, v4, v2

    .line 279
    iget v2, p0, Landroidx/constraintlayout/widget/helper/Layer;->mScaleY:F

    mul-float v2, v2, v0

    const/4 v0, 0x0

    .line 281
    :goto_0
    iget v5, p0, Landroidx/constraintlayout/widget/helper/Layer;->mCount:I

    if-ge v0, v5, :cond_2

    .line 282
    iget-object v5, p0, Landroidx/constraintlayout/widget/helper/Layer;->mViews:[Landroid/view/View;

    aget-object v5, v5, v0

    .line 283
    invoke-virtual {v5}, Landroid/view/View;->getLeft()I

    move-result v6

    invoke-virtual {v5}, Landroid/view/View;->getRight()I

    move-result v7

    add-int/2addr v6, v7

    div-int/lit8 v6, v6, 0x2

    .line 284
    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v7

    invoke-virtual {v5}, Landroid/view/View;->getBottom()I

    move-result v8

    add-int/2addr v7, v8

    div-int/lit8 v7, v7, 0x2

    int-to-float v6, v6

    .line 285
    iget v8, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedCenterX:F

    sub-float/2addr v6, v8

    int-to-float v7, v7

    .line 286
    iget v8, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedCenterY:F

    sub-float/2addr v7, v8

    mul-float v8, v1, v6

    mul-float v9, v3, v7

    add-float/2addr v8, v9

    sub-float/2addr v8, v6

    .line 287
    iget v9, p0, Landroidx/constraintlayout/widget/helper/Layer;->mShiftX:F

    add-float/2addr v8, v9

    mul-float v6, v6, v4

    mul-float v9, v2, v7

    add-float/2addr v6, v9

    sub-float/2addr v6, v7

    .line 288
    iget v7, p0, Landroidx/constraintlayout/widget/helper/Layer;->mShiftY:F

    add-float/2addr v6, v7

    .line 290
    invoke-virtual {v5, v8}, Landroid/view/View;->setTranslationX(F)V

    .line 291
    invoke-virtual {v5, v6}, Landroid/view/View;->setTranslationY(F)V

    .line 292
    iget v6, p0, Landroidx/constraintlayout/widget/helper/Layer;->mScaleY:F

    invoke-virtual {v5, v6}, Landroid/view/View;->setScaleY(F)V

    .line 293
    iget v6, p0, Landroidx/constraintlayout/widget/helper/Layer;->mScaleX:F

    invoke-virtual {v5, v6}, Landroid/view/View;->setScaleX(F)V

    .line 294
    iget v6, p0, Landroidx/constraintlayout/widget/helper/Layer;->mGroupRotateAngle:F

    invoke-virtual {v5, v6}, Landroid/view/View;->setRotation(F)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method protected calcCenters()V
    .locals 8

    .line 216
    iget-object v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-nez v0, :cond_0

    return-void

    .line 219
    :cond_0
    iget-boolean v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mNeedBounds:Z

    if-nez v0, :cond_1

    .line 220
    iget v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedCenterX:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedCenterY:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 224
    :cond_1
    iget v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mRotationCenterX:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_3

    iget v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mRotationCenterY:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 258
    :cond_2
    iget v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mRotationCenterY:F

    iput v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedCenterY:F

    .line 259
    iget v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mRotationCenterX:F

    iput v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedCenterX:F

    goto/16 :goto_3

    .line 225
    :cond_3
    :goto_0
    iget-object v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {p0, v0}, Landroidx/constraintlayout/widget/helper/Layer;->getViews(Landroidx/constraintlayout/widget/ConstraintLayout;)[Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    .line 227
    aget-object v2, v0, v1

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v2

    .line 228
    aget-object v3, v0, v1

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    .line 229
    aget-object v4, v0, v1

    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v4

    .line 230
    aget-object v5, v0, v1

    invoke-virtual {v5}, Landroid/view/View;->getBottom()I

    move-result v5

    .line 232
    :goto_1
    iget v6, p0, Landroidx/constraintlayout/widget/helper/Layer;->mCount:I

    if-ge v1, v6, :cond_4

    .line 233
    aget-object v6, v0, v1

    .line 234
    invoke-virtual {v6}, Landroid/view/View;->getLeft()I

    move-result v7

    invoke-static {v2, v7}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 235
    invoke-virtual {v6}, Landroid/view/View;->getTop()I

    move-result v7

    invoke-static {v3, v7}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 236
    invoke-virtual {v6}, Landroid/view/View;->getRight()I

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 237
    invoke-virtual {v6}, Landroid/view/View;->getBottom()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    int-to-float v0, v4

    .line 240
    iput v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMaxX:F

    int-to-float v0, v5

    .line 241
    iput v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMaxY:F

    int-to-float v0, v2

    .line 242
    iput v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMinX:F

    int-to-float v0, v3

    .line 243
    iput v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMinY:F

    .line 245
    iget v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mRotationCenterX:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_5

    add-int/2addr v2, v4

    .line 246
    div-int/lit8 v2, v2, 0x2

    int-to-float v0, v2

    iput v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedCenterX:F

    goto :goto_2

    .line 248
    :cond_5
    iget v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mRotationCenterX:F

    iput v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedCenterX:F

    .line 250
    :goto_2
    iget v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mRotationCenterY:F

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_6

    add-int/2addr v3, v5

    .line 251
    div-int/lit8 v3, v3, 0x2

    int-to-float v0, v3

    iput v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedCenterY:F

    goto :goto_3

    .line 254
    :cond_6
    iget v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mRotationCenterY:F

    iput v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedCenterY:F

    :goto_3
    return-void
.end method

.method protected init(Landroid/util/AttributeSet;)V
    .locals 0

    .line 54
    invoke-super {p0, p1}, Landroidx/constraintlayout/widget/ConstraintHelper;->init(Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 55
    iput-boolean p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mUseViewMeasure:Z

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 1

    .line 60
    invoke-super {p0}, Landroidx/constraintlayout/widget/ConstraintHelper;->onAttachedToWindow()V

    .line 61
    invoke-virtual {p0}, Landroidx/constraintlayout/widget/helper/Layer;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout;

    iput-object v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    return-void
.end method

.method public setPivotX(F)V
    .locals 0

    .line 136
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mRotationCenterX:F

    .line 137
    invoke-direct {p0}, Landroidx/constraintlayout/widget/helper/Layer;->transform()V

    return-void
.end method

.method public setPivotY(F)V
    .locals 0

    .line 147
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mRotationCenterY:F

    .line 148
    invoke-direct {p0}, Landroidx/constraintlayout/widget/helper/Layer;->transform()V

    return-void
.end method

.method public setRotation(F)V
    .locals 0

    .line 104
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mGroupRotateAngle:F

    .line 105
    invoke-direct {p0}, Landroidx/constraintlayout/widget/helper/Layer;->transform()V

    return-void
.end method

.method public setScaleX(F)V
    .locals 0

    .line 114
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mScaleX:F

    .line 115
    invoke-direct {p0}, Landroidx/constraintlayout/widget/helper/Layer;->transform()V

    return-void
.end method

.method public setScaleY(F)V
    .locals 0

    .line 125
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mScaleY:F

    .line 126
    invoke-direct {p0}, Landroidx/constraintlayout/widget/helper/Layer;->transform()V

    return-void
.end method

.method public setTranslationX(F)V
    .locals 0

    .line 157
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mShiftX:F

    .line 158
    invoke-direct {p0}, Landroidx/constraintlayout/widget/helper/Layer;->transform()V

    return-void
.end method

.method public setTranslationY(F)V
    .locals 0

    .line 167
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mShiftY:F

    .line 168
    invoke-direct {p0}, Landroidx/constraintlayout/widget/helper/Layer;->transform()V

    return-void
.end method

.method public updatePostLayout(Landroidx/constraintlayout/widget/ConstraintLayout;)V
    .locals 4

    .line 177
    invoke-direct {p0}, Landroidx/constraintlayout/widget/helper/Layer;->reCacheViews()V

    const/high16 p1, 0x7fc00000    # Float.NaN

    .line 179
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedCenterX:F

    .line 180
    iput p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedCenterY:F

    .line 181
    invoke-virtual {p0}, Landroidx/constraintlayout/widget/helper/Layer;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;

    .line 182
    invoke-virtual {p1}, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->getConstraintWidget()Landroidx/constraintlayout/solver/widgets/ConstraintWidget;

    move-result-object p1

    const/4 v0, 0x0

    .line 183
    invoke-virtual {p1, v0}, Landroidx/constraintlayout/solver/widgets/ConstraintWidget;->setWidth(I)V

    .line 184
    invoke-virtual {p1, v0}, Landroidx/constraintlayout/solver/widgets/ConstraintWidget;->setHeight(I)V

    .line 185
    invoke-virtual {p0}, Landroidx/constraintlayout/widget/helper/Layer;->calcCenters()V

    .line 186
    iget p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMinX:F

    float-to-int p1, p1

    invoke-virtual {p0}, Landroidx/constraintlayout/widget/helper/Layer;->getPaddingLeft()I

    move-result v0

    sub-int/2addr p1, v0

    .line 187
    iget v0, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMinY:F

    float-to-int v0, v0

    invoke-virtual {p0}, Landroidx/constraintlayout/widget/helper/Layer;->getPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    .line 188
    iget v1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMaxX:F

    float-to-int v1, v1

    invoke-virtual {p0}, Landroidx/constraintlayout/widget/helper/Layer;->getPaddingRight()I

    move-result v2

    add-int/2addr v1, v2

    .line 189
    iget v2, p0, Landroidx/constraintlayout/widget/helper/Layer;->mComputedMaxY:F

    float-to-int v2, v2

    invoke-virtual {p0}, Landroidx/constraintlayout/widget/helper/Layer;->getPaddingBottom()I

    move-result v3

    add-int/2addr v2, v3

    .line 190
    invoke-virtual {p0, p1, v0, v1, v2}, Landroidx/constraintlayout/widget/helper/Layer;->layout(IIII)V

    .line 192
    iget p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mGroupRotateAngle:F

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p1

    if-nez p1, :cond_0

    .line 193
    invoke-direct {p0}, Landroidx/constraintlayout/widget/helper/Layer;->transform()V

    :cond_0
    return-void
.end method

.method public updatePreLayout(Landroidx/constraintlayout/widget/ConstraintLayout;)V
    .locals 7

    .line 70
    iput-object p1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mContainer:Landroidx/constraintlayout/widget/ConstraintLayout;

    .line 71
    invoke-virtual {p0}, Landroidx/constraintlayout/widget/helper/Layer;->getVisibility()I

    move-result v0

    .line 72
    invoke-virtual {p0}, Landroidx/constraintlayout/widget/helper/Layer;->getRotation()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v3, v1, v2

    if-nez v3, :cond_0

    .line 74
    iget v3, p0, Landroidx/constraintlayout/widget/helper/Layer;->mGroupRotateAngle:F

    invoke-static {v3}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_1

    .line 75
    iput v1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mGroupRotateAngle:F

    goto :goto_0

    .line 78
    :cond_0
    iput v1, p0, Landroidx/constraintlayout/widget/helper/Layer;->mGroupRotateAngle:F

    .line 82
    :cond_1
    :goto_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x15

    if-lt v1, v3, :cond_2

    .line 83
    invoke-virtual {p0}, Landroidx/constraintlayout/widget/helper/Layer;->getElevation()F

    move-result v1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    const/4 v4, 0x0

    .line 85
    :goto_2
    iget v5, p0, Landroidx/constraintlayout/widget/helper/Layer;->mCount:I

    if-ge v4, v5, :cond_4

    .line 86
    iget-object v5, p0, Landroidx/constraintlayout/widget/helper/Layer;->mIds:[I

    aget v5, v5, v4

    .line 87
    invoke-virtual {p1, v5}, Landroidx/constraintlayout/widget/ConstraintLayout;->getViewById(I)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 89
    invoke-virtual {v5, v0}, Landroid/view/View;->setVisibility(I)V

    cmpl-float v6, v1, v2

    if-lez v6, :cond_3

    .line 90
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v6, v3, :cond_3

    .line 91
    invoke-virtual {v5, v1}, Landroid/view/View;->setElevation(F)V

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_4
    return-void
.end method
