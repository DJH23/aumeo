.class public Landroidx/constraintlayout/utils/widget/ImageFilterView;
.super Landroidx/appcompat/widget/AppCompatImageView;
.source "ImageFilterView.java"


# instance fields
.field m:[F

.field mColorMatrix:Landroid/graphics/ColorMatrix;

.field private mContrast:F

.field private mCrossfade:F

.field mLayer:Landroid/graphics/drawable/LayerDrawable;

.field mLayers:[Landroid/graphics/drawable/Drawable;

.field private mSaturation:F

.field mTmpColorMatrix:Landroid/graphics/ColorMatrix;

.field private mWarmth:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 45
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x14

    .line 34
    new-array v0, v0, [F

    iput-object v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    .line 35
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mColorMatrix:Landroid/graphics/ColorMatrix;

    .line 36
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mTmpColorMatrix:Landroid/graphics/ColorMatrix;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 37
    iput v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mSaturation:F

    .line 38
    iput v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mContrast:F

    .line 39
    iput v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mWarmth:F

    const/4 v0, 0x0

    .line 40
    iput v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mCrossfade:F

    const/4 v0, 0x0

    .line 46
    invoke-direct {p0, p1, v0}, Landroidx/constraintlayout/utils/widget/ImageFilterView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 50
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 v0, 0x14

    .line 34
    new-array v0, v0, [F

    iput-object v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    .line 35
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mColorMatrix:Landroid/graphics/ColorMatrix;

    .line 36
    new-instance v0, Landroid/graphics/ColorMatrix;

    invoke-direct {v0}, Landroid/graphics/ColorMatrix;-><init>()V

    iput-object v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mTmpColorMatrix:Landroid/graphics/ColorMatrix;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 37
    iput v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mSaturation:F

    .line 38
    iput v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mContrast:F

    .line 39
    iput v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mWarmth:F

    const/4 v0, 0x0

    .line 40
    iput v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mCrossfade:F

    .line 51
    invoke-direct {p0, p1, p2}, Landroidx/constraintlayout/utils/widget/ImageFilterView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 55
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p3, 0x14

    .line 34
    new-array p3, p3, [F

    iput-object p3, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    .line 35
    new-instance p3, Landroid/graphics/ColorMatrix;

    invoke-direct {p3}, Landroid/graphics/ColorMatrix;-><init>()V

    iput-object p3, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mColorMatrix:Landroid/graphics/ColorMatrix;

    .line 36
    new-instance p3, Landroid/graphics/ColorMatrix;

    invoke-direct {p3}, Landroid/graphics/ColorMatrix;-><init>()V

    iput-object p3, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mTmpColorMatrix:Landroid/graphics/ColorMatrix;

    const/high16 p3, 0x3f800000    # 1.0f

    .line 37
    iput p3, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mSaturation:F

    .line 38
    iput p3, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mContrast:F

    .line 39
    iput p3, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mWarmth:F

    const/4 p3, 0x0

    .line 40
    iput p3, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mCrossfade:F

    .line 56
    invoke-direct {p0, p1, p2}, Landroidx/constraintlayout/utils/widget/ImageFilterView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5

    if-eqz p2, :cond_2

    .line 61
    invoke-virtual {p0}, Landroidx/constraintlayout/utils/widget/ImageFilterView;->getContext()Landroid/content/Context;

    move-result-object p1

    sget-object v0, Landroidx/constraintlayout/widget/R$styleable;->ImageFilterView:[I

    .line 62
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 63
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result p2

    .line 64
    sget v0, Landroidx/constraintlayout/widget/R$styleable;->ImageFilterView_altSrc:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p2, :cond_1

    .line 67
    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v3

    .line 68
    sget v4, Landroidx/constraintlayout/widget/R$styleable;->ImageFilterView_crossfade:I

    if-ne v3, v4, :cond_0

    const/4 v4, 0x0

    .line 69
    invoke-virtual {p1, v3, v4}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v3

    iput v3, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mCrossfade:F

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 72
    :cond_1
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz v0, :cond_2

    const/4 p1, 0x2

    .line 75
    new-array p1, p1, [Landroid/graphics/drawable/Drawable;

    iput-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mLayers:[Landroid/graphics/drawable/Drawable;

    .line 76
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mLayers:[Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroidx/constraintlayout/utils/widget/ImageFilterView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    aput-object p2, p1, v1

    .line 77
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mLayers:[Landroid/graphics/drawable/Drawable;

    const/4 p2, 0x1

    aput-object v0, p1, p2

    .line 79
    new-instance p1, Landroid/graphics/drawable/LayerDrawable;

    iget-object v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mLayers:[Landroid/graphics/drawable/Drawable;

    invoke-direct {p1, v0}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    iput-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mLayer:Landroid/graphics/drawable/LayerDrawable;

    .line 80
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mLayer:Landroid/graphics/drawable/LayerDrawable;

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/high16 p2, 0x437f0000    # 255.0f

    iget v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mCrossfade:F

    mul-float v0, v0, p2

    float-to-int p2, v0

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 81
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mLayer:Landroid/graphics/drawable/LayerDrawable;

    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    return-void
.end method

.method private saturation(F)V
    .locals 8

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float v1, v0, p1

    const v2, 0x3e998c7e    # 0.2999f

    mul-float v2, v2, v1

    const v3, 0x3f1645a2    # 0.587f

    mul-float v3, v3, v1

    const v4, 0x3de978d5    # 0.114f

    mul-float v1, v1, v4

    .line 178
    iget-object v4, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    add-float v5, v2, p1

    const/4 v6, 0x0

    aput v5, v4, v6

    .line 179
    iget-object v4, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/4 v5, 0x1

    aput v3, v4, v5

    .line 180
    iget-object v4, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/4 v5, 0x2

    aput v1, v4, v5

    .line 181
    iget-object v4, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/4 v5, 0x0

    const/4 v6, 0x3

    aput v5, v4, v6

    .line 182
    iget-object v4, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/4 v6, 0x4

    aput v5, v4, v6

    .line 184
    iget-object v4, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/4 v6, 0x5

    aput v2, v4, v6

    .line 185
    iget-object v4, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    add-float v6, v3, p1

    const/4 v7, 0x6

    aput v6, v4, v7

    .line 186
    iget-object v4, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/4 v6, 0x7

    aput v1, v4, v6

    .line 187
    iget-object v4, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v6, 0x8

    aput v5, v4, v6

    .line 188
    iget-object v4, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v6, 0x9

    aput v5, v4, v6

    .line 190
    iget-object v4, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v6, 0xa

    aput v2, v4, v6

    .line 191
    iget-object v2, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v4, 0xb

    aput v3, v2, v4

    .line 192
    iget-object v2, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    add-float/2addr v1, p1

    const/16 p1, 0xc

    aput v1, v2, p1

    .line 193
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v1, 0xd

    aput v5, p1, v1

    .line 194
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v1, 0xe

    aput v5, p1, v1

    .line 196
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v1, 0xf

    aput v5, p1, v1

    .line 197
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v1, 0x10

    aput v5, p1, v1

    .line 198
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v1, 0x11

    aput v5, p1, v1

    .line 199
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v1, 0x12

    aput v0, p1, v1

    .line 200
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v0, 0x13

    aput v5, p1, v0

    return-void
.end method

.method private updateMatrix()V
    .locals 6

    .line 296
    iget-object v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mColorMatrix:Landroid/graphics/ColorMatrix;

    invoke-virtual {v0}, Landroid/graphics/ColorMatrix;->reset()V

    .line 298
    iget v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mSaturation:F

    const/4 v1, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_0

    .line 299
    iget v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mSaturation:F

    invoke-direct {p0, v0}, Landroidx/constraintlayout/utils/widget/ImageFilterView;->saturation(F)V

    .line 300
    iget-object v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mColorMatrix:Landroid/graphics/ColorMatrix;

    iget-object v3, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    invoke-virtual {v0, v3}, Landroid/graphics/ColorMatrix;->set([F)V

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 303
    :goto_0
    iget v3, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mContrast:F

    cmpl-float v3, v3, v2

    if-eqz v3, :cond_1

    .line 304
    iget-object v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mTmpColorMatrix:Landroid/graphics/ColorMatrix;

    iget v3, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mContrast:F

    iget v4, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mContrast:F

    iget v5, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mContrast:F

    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/graphics/ColorMatrix;->setScale(FFFF)V

    .line 305
    iget-object v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mColorMatrix:Landroid/graphics/ColorMatrix;

    iget-object v3, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mTmpColorMatrix:Landroid/graphics/ColorMatrix;

    invoke-virtual {v0, v3}, Landroid/graphics/ColorMatrix;->postConcat(Landroid/graphics/ColorMatrix;)V

    const/4 v0, 0x1

    .line 308
    :cond_1
    iget v3, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mWarmth:F

    cmpl-float v2, v3, v2

    if-eqz v2, :cond_2

    .line 309
    iget v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mWarmth:F

    invoke-direct {p0, v0}, Landroidx/constraintlayout/utils/widget/ImageFilterView;->warmth(F)V

    .line 310
    iget-object v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mTmpColorMatrix:Landroid/graphics/ColorMatrix;

    iget-object v2, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    invoke-virtual {v0, v2}, Landroid/graphics/ColorMatrix;->set([F)V

    .line 311
    iget-object v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mColorMatrix:Landroid/graphics/ColorMatrix;

    iget-object v2, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mTmpColorMatrix:Landroid/graphics/ColorMatrix;

    invoke-virtual {v0, v2}, Landroid/graphics/ColorMatrix;->postConcat(Landroid/graphics/ColorMatrix;)V

    const/4 v0, 0x1

    :cond_2
    if-eqz v0, :cond_3

    .line 316
    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    iget-object v1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mColorMatrix:Landroid/graphics/ColorMatrix;

    invoke-direct {v0, v1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {p0, v0}, Landroidx/constraintlayout/utils/widget/ImageFilterView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    goto :goto_1

    .line 318
    :cond_3
    invoke-virtual {p0}, Landroidx/constraintlayout/utils/widget/ImageFilterView;->clearColorFilter()V

    :goto_1
    return-void
.end method

.method private warmth(F)V
    .locals 11

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_0

    const p1, 0x3c23d70a    # 0.01f

    :cond_0
    const v1, 0x459c4000    # 5000.0f

    div-float/2addr v1, p1

    const/high16 p1, 0x42c80000    # 100.0f

    div-float/2addr v1, p1

    const p1, 0x43211e9c

    const v2, 0x42c6f10d

    const/high16 v3, 0x42840000    # 66.0f

    const/high16 v4, 0x437f0000    # 255.0f

    cmpl-float v5, v1, v3

    if-lez v5, :cond_1

    const/high16 v5, 0x42700000    # 60.0f

    sub-float v5, v1, v5

    const v6, 0x43a4d970

    float-to-double v7, v5

    const-wide v9, -0x403ef32580000000L    # -0.13320475816726685

    .line 216
    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v9

    double-to-float v5, v9

    mul-float v5, v5, v6

    const v6, 0x43900fa3

    const-wide v9, 0x3fb354f0e0000000L

    .line 217
    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v7

    double-to-float v7, v7

    mul-float v7, v7, v6

    goto :goto_0

    :cond_1
    float-to-double v5, v1

    .line 220
    invoke-static {v5, v6}, Ljava/lang/Math;->log(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float v5, v5, v2

    sub-float v7, v5, p1

    const/high16 v5, 0x437f0000    # 255.0f

    :goto_0
    const v6, 0x439885bc

    const v8, 0x430a848a

    cmpg-float v3, v1, v3

    if-gez v3, :cond_3

    const/high16 v3, 0x41980000    # 19.0f

    cmpl-float v3, v1, v3

    if-lez v3, :cond_2

    const/high16 v3, 0x41200000    # 10.0f

    sub-float/2addr v1, v3

    float-to-double v9, v1

    .line 225
    invoke-static {v9, v10}, Ljava/lang/Math;->log(D)D

    move-result-wide v9

    double-to-float v1, v9

    mul-float v1, v1, v8

    sub-float/2addr v1, v6

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    goto :goto_1

    :cond_3
    const/high16 v1, 0x437f0000    # 255.0f

    .line 232
    :goto_1
    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 233
    invoke-static {v7, v0}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 234
    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v7, 0x42480000    # 50.0f

    float-to-double v9, v7

    .line 250
    invoke-static {v9, v10}, Ljava/lang/Math;->log(D)D

    move-result-wide v9

    double-to-float v7, v9

    mul-float v7, v7, v2

    sub-float/2addr v7, p1

    const/high16 p1, 0x42200000    # 40.0f

    float-to-double v9, p1

    .line 255
    invoke-static {v9, v10}, Ljava/lang/Math;->log(D)D

    move-result-wide v9

    double-to-float p1, v9

    mul-float p1, p1, v8

    sub-float/2addr p1, v6

    .line 262
    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 263
    invoke-static {v7, v0}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 264
    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {v4, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    div-float/2addr v3, v2

    div-float/2addr v5, v6

    div-float/2addr v1, p1

    .line 270
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/4 v2, 0x0

    aput v3, p1, v2

    .line 271
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/4 v2, 0x1

    aput v0, p1, v2

    .line 272
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/4 v2, 0x2

    aput v0, p1, v2

    .line 273
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/4 v2, 0x3

    aput v0, p1, v2

    .line 274
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/4 v2, 0x4

    aput v0, p1, v2

    .line 276
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/4 v2, 0x5

    aput v0, p1, v2

    .line 277
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/4 v2, 0x6

    aput v5, p1, v2

    .line 278
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/4 v2, 0x7

    aput v0, p1, v2

    .line 279
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v2, 0x8

    aput v0, p1, v2

    .line 280
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v2, 0x9

    aput v0, p1, v2

    .line 282
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v2, 0xa

    aput v0, p1, v2

    .line 283
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v2, 0xb

    aput v0, p1, v2

    .line 284
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v2, 0xc

    aput v1, p1, v2

    .line 285
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v1, 0xd

    aput v0, p1, v1

    .line 286
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v1, 0xe

    aput v0, p1, v1

    .line 288
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v1, 0xf

    aput v0, p1, v1

    .line 289
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v1, 0x10

    aput v0, p1, v1

    .line 290
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v1, 0x11

    aput v0, p1, v1

    .line 291
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v1, 0x12

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, p1, v1

    .line 292
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->m:[F

    const/16 v1, 0x13

    aput v0, p1, v1

    return-void
.end method


# virtual methods
.method public getContrast()F
    .locals 1

    .line 123
    iget v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mContrast:F

    return v0
.end method

.method public getCrossfade()F
    .locals 1

    .line 164
    iget v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mCrossfade:F

    return v0
.end method

.method public getSaturation()F
    .locals 1

    .line 104
    iget v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mSaturation:F

    return v0
.end method

.method public getWarmth()F
    .locals 1

    .line 142
    iget v0, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mWarmth:F

    return v0
.end method

.method public setContrast(F)V
    .locals 0

    .line 113
    iput p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mContrast:F

    .line 114
    invoke-direct {p0}, Landroidx/constraintlayout/utils/widget/ImageFilterView;->updateMatrix()V

    return-void
.end method

.method public setCrossfade(F)V
    .locals 2

    .line 151
    iput p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mCrossfade:F

    .line 152
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mLayers:[Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_0

    .line 153
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mLayer:Landroid/graphics/drawable/LayerDrawable;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/high16 v0, 0x437f0000    # 255.0f

    iget v1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mCrossfade:F

    mul-float v1, v1, v0

    float-to-int v0, v1

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 154
    iget-object p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mLayer:Landroid/graphics/drawable/LayerDrawable;

    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method public setSaturation(F)V
    .locals 0

    .line 94
    iput p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mSaturation:F

    .line 95
    invoke-direct {p0}, Landroidx/constraintlayout/utils/widget/ImageFilterView;->updateMatrix()V

    return-void
.end method

.method public setWarmth(F)V
    .locals 0

    .line 132
    iput p1, p0, Landroidx/constraintlayout/utils/widget/ImageFilterView;->mWarmth:F

    .line 133
    invoke-direct {p0}, Landroidx/constraintlayout/utils/widget/ImageFilterView;->updateMatrix()V

    return-void
.end method
