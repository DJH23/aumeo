.class public Lcom/acecommgroup/aumeoengine/view/KnobView;
.super Landroid/view/View;
.source "KnobView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/acecommgroup/aumeoengine/view/KnobView$OnValueChangeListener;
    }
.end annotation


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private b:Landroid/graphics/Bitmap;

.field private currentColor:Landroid/graphics/Paint;

.field private degreeInDegree:D

.field private degreeOfRotation:D

.field private emptyPaint:Landroid/graphics/Paint;

.field private gray:Landroid/graphics/Paint;

.field private lastPoint:Landroid/graphics/Point;

.field private mOnValueChangeListener:Lcom/acecommgroup/aumeoengine/view/KnobView$OnValueChangeListener;

.field private previousDegree:D

.field private rotateMatrix:Landroid/graphics/Matrix;

.field private score:D

.field private scoreHigherLimit:D

.field private scoreLowerLimit:D

.field private shape:Landroid/graphics/drawable/shapes/Shape;

.field private tx:F

.field private ty:F

.field private white:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 55
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 28
    const-class p1, Lcom/acecommgroup/aumeoengine/view/KnobView;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->LOG_TAG:Ljava/lang/String;

    const/4 p1, 0x0

    .line 30
    iput p1, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->tx:F

    iput p1, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->ty:F

    const/4 p1, 0x0

    .line 31
    iput-object p1, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->b:Landroid/graphics/Bitmap;

    const-wide/16 v0, 0x0

    .line 34
    iput-wide v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->previousDegree:D

    const-wide/high16 v2, 0x4044000000000000L    # 40.0

    .line 35
    iput-wide v2, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreLowerLimit:D

    const-wide/high16 v2, 0x4074000000000000L    # 320.0

    .line 36
    iput-wide v2, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreHigherLimit:D

    .line 50
    iput-object p1, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->lastPoint:Landroid/graphics/Point;

    .line 52
    iput-object p1, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->mOnValueChangeListener:Lcom/acecommgroup/aumeoengine/view/KnobView$OnValueChangeListener;

    .line 56
    invoke-virtual {p0}, Lcom/acecommgroup/aumeoengine/view/KnobView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v2, 0x7f080078

    invoke-static {p1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->b:Landroid/graphics/Bitmap;

    .line 58
    invoke-direct {p0}, Lcom/acecommgroup/aumeoengine/view/KnobView;->initPen()V

    .line 61
    invoke-virtual {p0, v0, v1}, Lcom/acecommgroup/aumeoengine/view/KnobView;->setValue(D)V

    return-void
.end method

.method private degreeToScore(D)D
    .locals 5

    const-wide v0, 0x4056800000000000L    # 90.0

    cmpl-double v2, p1, v0

    if-ltz v2, :cond_0

    const-wide v2, 0x4066800000000000L    # 180.0

    cmpg-double v4, p1, v2

    if-gtz v4, :cond_0

    sub-double/2addr p1, v0

    return-wide p1

    :cond_0
    const-wide v0, -0x3f99800000000000L    # -180.0

    const-wide v2, 0x4070e00000000000L    # 270.0

    cmpl-double v4, p1, v0

    if-ltz v4, :cond_1

    const-wide/16 v0, 0x0

    cmpg-double v4, p1, v0

    if-gez v4, :cond_1

    add-double/2addr p1, v2

    return-wide p1

    :cond_1
    const/4 v0, 0x0

    add-double/2addr p1, v2

    return-wide p1
.end method

.method private dpToPixel(I)F
    .locals 2

    .line 380
    invoke-virtual {p0}, Lcom/acecommgroup/aumeoengine/view/KnobView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    .line 381
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method private getAngleWithPoint(Landroid/graphics/Point;Landroid/graphics/Point;)F
    .locals 4

    .line 391
    invoke-direct {p0, p1, p2}, Lcom/acecommgroup/aumeoengine/view/KnobView;->makePoint(Landroid/graphics/Point;Landroid/graphics/Point;)Landroid/graphics/Point;

    move-result-object v0

    .line 392
    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v2, v0, Landroid/graphics/Point;->x:I

    mul-int v1, v1, v2

    iget v2, v0, Landroid/graphics/Point;->y:I

    iget v3, v0, Landroid/graphics/Point;->y:I

    mul-int v2, v2, v3

    add-int/2addr v1, v2

    int-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v1, v1

    .line 393
    iget v0, v0, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    div-float/2addr v0, v1

    float-to-double v0, v0

    .line 394
    invoke-static {v0, v1}, Ljava/lang/Math;->acos(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 396
    iget p1, p1, Landroid/graphics/Point;->y:I

    iget p2, p2, Landroid/graphics/Point;->y:I

    if-le p1, p2, :cond_0

    const-wide p1, 0x401920f3cb3e5754L    # 6.28218

    float-to-double v0, v0

    .line 397
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr p1, v0

    double-to-float v0, p1

    :cond_0
    return v0
.end method

.method private initPen()V
    .locals 1

    .line 69
    new-instance v0, Landroid/graphics/drawable/shapes/RectShape;

    invoke-direct {v0}, Landroid/graphics/drawable/shapes/RectShape;-><init>()V

    iput-object v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->shape:Landroid/graphics/drawable/shapes/Shape;

    .line 70
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->white:Landroid/graphics/Paint;

    .line 71
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->rotateMatrix:Landroid/graphics/Matrix;

    .line 72
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->currentColor:Landroid/graphics/Paint;

    .line 73
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->gray:Landroid/graphics/Paint;

    .line 74
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->emptyPaint:Landroid/graphics/Paint;

    return-void
.end method

.method private makePoint(Landroid/graphics/Point;Landroid/graphics/Point;)Landroid/graphics/Point;
    .locals 3

    .line 388
    new-instance v0, Landroid/graphics/Point;

    iget v1, p1, Landroid/graphics/Point;->x:I

    iget v2, p2, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, v2

    iget p1, p1, Landroid/graphics/Point;->y:I

    iget p2, p2, Landroid/graphics/Point;->y:I

    sub-int/2addr p1, p2

    invoke-direct {v0, v1, p1}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method private scoreToDegree(D)D
    .locals 5

    const-wide v0, 0x4056800000000000L    # 90.0

    cmpg-double v2, p1, v0

    if-gtz v2, :cond_0

    add-double/2addr p1, v0

    return-wide p1

    :cond_0
    const-wide v2, 0x4070e00000000000L    # 270.0

    cmpl-double v4, p1, v0

    if-ltz v4, :cond_1

    cmpg-double v0, p1, v2

    if-gez v0, :cond_1

    sub-double/2addr p1, v2

    return-wide p1

    :cond_1
    const/4 v0, 0x0

    sub-double/2addr p1, v2

    return-wide p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 241
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 246
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->white:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 247
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->white:Landroid/graphics/Paint;

    const/16 v1, 0xf

    invoke-direct {p0, v1}, Lcom/acecommgroup/aumeoengine/view/KnobView;->dpToPixel(I)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 248
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->white:Landroid/graphics/Paint;

    const/16 v1, 0x12

    invoke-direct {p0, v1}, Lcom/acecommgroup/aumeoengine/view/KnobView;->dpToPixel(I)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 272
    invoke-virtual {p0}, Lcom/acecommgroup/aumeoengine/view/KnobView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f10006f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0xa

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0xa

    mul-int/lit8 v2, v2, 0x9

    int-to-float v2, v2

    iget-object v3, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->white:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 273
    invoke-virtual {p0}, Lcom/acecommgroup/aumeoengine/view/KnobView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f10006c

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0xa

    mul-int/lit8 v1, v1, 0x8

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0xa

    mul-int/lit8 v2, v2, 0x9

    int-to-float v2, v2

    iget-object v3, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->white:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 286
    iget-wide v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->degreeOfRotation:D

    iput-wide v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->previousDegree:D

    .line 296
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->rotateMatrix:Landroid/graphics/Matrix;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 297
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->rotateMatrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    neg-int v2, v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    mul-float v2, v2, v1

    iget-object v3, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    neg-int v3, v3

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    mul-float v3, v3, v1

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 298
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->rotateMatrix:Landroid/graphics/Matrix;

    iget-wide v1, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->degreeOfRotation:D

    invoke-static {v1, v2}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v1

    double-to-float v1, v1

    iget-object v2, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->shape:Landroid/graphics/drawable/shapes/Shape;

    invoke-virtual {v2}, Landroid/graphics/drawable/shapes/Shape;->getWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget-object v4, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->shape:Landroid/graphics/drawable/shapes/Shape;

    invoke-virtual {v4}, Landroid/graphics/drawable/shapes/Shape;->getHeight()F

    move-result v4

    div-float/2addr v4, v3

    invoke-virtual {v0, v1, v2, v4}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    .line 299
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->rotateMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 305
    iget-wide v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->score:D

    iget-wide v2, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreLowerLimit:D

    sub-double/2addr v0, v2

    iget-wide v2, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreHigherLimit:D

    iget-wide v4, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreLowerLimit:D

    sub-double/2addr v2, v4

    div-double/2addr v0, v2

    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x113

    if-ge v2, v3, :cond_1

    int-to-double v4, v2

    const-wide v6, 0x4060900000000000L    # 132.5

    .line 308
    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    .line 313
    invoke-virtual {p0}, Lcom/acecommgroup/aumeoengine/view/KnobView;->getWidth()I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x40400000    # 3.0f

    div-float/2addr v6, v7

    float-to-double v8, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v8, v8, v10

    double-to-int v6, v8

    .line 314
    invoke-virtual {p0}, Lcom/acecommgroup/aumeoengine/view/KnobView;->getWidth()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v8, v7

    float-to-double v7, v8

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v4

    double-to-int v4, v7

    int-to-float v5, v2

    int-to-float v3, v3

    div-float/2addr v5, v3

    const/high16 v3, 0x42d60000    # 107.0f

    const/high16 v7, 0x42f20000    # 121.0f

    mul-float v7, v7, v5

    add-float/2addr v7, v3

    const/high16 v3, 0x42340000    # 45.0f

    const/high16 v8, -0x3e780000    # -17.0f

    mul-float v8, v8, v5

    add-float/2addr v8, v3

    const/high16 v3, 0x430e0000    # 142.0f

    const/high16 v9, -0x3e700000    # -18.0f

    mul-float v9, v9, v5

    add-float/2addr v9, v3

    .line 327
    iget-object v3, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->currentColor:Landroid/graphics/Paint;

    float-to-int v7, v7

    float-to-int v8, v8

    float-to-int v9, v9

    invoke-static {v7, v8, v9}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 329
    iget-object v3, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->currentColor:Landroid/graphics/Paint;

    const/high16 v7, 0x41700000    # 15.0f

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 332
    iget-object v3, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->gray:Landroid/graphics/Paint;

    const v8, -0x777778

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 333
    iget-object v3, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->gray:Landroid/graphics/Paint;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    float-to-double v7, v5

    const v3, 0x3f8ccccd    # 1.1f

    cmpl-double v5, v7, v0

    if-lez v5, :cond_0

    .line 338
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v5, v6

    int-to-float v8, v5

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v5, v4

    int-to-float v9, v5

    int-to-float v5, v6

    mul-float v5, v5, v3

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    add-float v10, v5, v6

    int-to-float v4, v4

    mul-float v4, v4, v3

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    add-float v11, v4, v3

    iget-object v12, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->gray:Landroid/graphics/Paint;

    move-object v7, p1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_1

    .line 344
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v5, v6

    int-to-float v8, v5

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v5, v4

    int-to-float v9, v5

    int-to-float v5, v6

    mul-float v5, v5, v3

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    add-float v10, v5, v6

    int-to-float v4, v4

    mul-float v4, v4, v3

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    add-float v11, v4, v3

    iget-object v12, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->currentColor:Landroid/graphics/Paint;

    move-object v7, p1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 351
    :cond_1
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->b:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->rotateMatrix:Landroid/graphics/Matrix;

    iget-object v2, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->emptyPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 19

    move-object/from16 v0, p0

    .line 81
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iput v1, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->tx:F

    .line 82
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->ty:F

    .line 85
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 99
    new-instance v1, Landroid/graphics/Point;

    iget v3, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->tx:F

    float-to-int v3, v3

    iget v4, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->ty:F

    float-to-int v4, v4

    invoke-direct {v1, v3, v4}, Landroid/graphics/Point;-><init>(II)V

    iput-object v1, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->lastPoint:Landroid/graphics/Point;

    goto/16 :goto_1

    .line 101
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_6

    .line 103
    new-instance v1, Landroid/graphics/Point;

    invoke-virtual/range {p0 .. p0}, Lcom/acecommgroup/aumeoengine/view/KnobView;->getX()F

    move-result v4

    float-to-int v4, v4

    invoke-virtual/range {p0 .. p0}, Lcom/acecommgroup/aumeoengine/view/KnobView;->getWidth()I

    move-result v5

    div-int/2addr v5, v3

    add-int/2addr v4, v5

    invoke-virtual/range {p0 .. p0}, Lcom/acecommgroup/aumeoengine/view/KnobView;->getY()F

    move-result v5

    float-to-int v5, v5

    invoke-virtual/range {p0 .. p0}, Lcom/acecommgroup/aumeoengine/view/KnobView;->getHeight()I

    move-result v6

    div-int/2addr v6, v3

    add-int/2addr v5, v6

    invoke-direct {v1, v4, v5}, Landroid/graphics/Point;-><init>(II)V

    .line 106
    new-instance v4, Landroid/graphics/Point;

    iget v5, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->tx:F

    float-to-int v5, v5

    iget v6, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->ty:F

    float-to-int v6, v6

    invoke-direct {v4, v5, v6}, Landroid/graphics/Point;-><init>(II)V

    .line 108
    invoke-direct {v0, v4, v1}, Lcom/acecommgroup/aumeoengine/view/KnobView;->getAngleWithPoint(Landroid/graphics/Point;Landroid/graphics/Point;)F

    move-result v5

    .line 112
    iget-object v6, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->lastPoint:Landroid/graphics/Point;

    invoke-direct {v0, v6, v1}, Lcom/acecommgroup/aumeoengine/view/KnobView;->getAngleWithPoint(Landroid/graphics/Point;Landroid/graphics/Point;)F

    move-result v1

    sub-float v6, v1, v5

    .line 118
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v7

    const/high16 v8, 0x40a00000    # 5.0f

    cmpl-float v7, v7, v8

    if-lez v7, :cond_2

    const/4 v7, 0x0

    cmpl-float v7, v6, v7

    if-lez v7, :cond_1

    float-to-double v6, v6

    const-wide v8, 0x40192007dd441355L    # 6.28128

    .line 120
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v6, v8

    double-to-float v6, v6

    goto :goto_0

    :cond_1
    float-to-double v6, v6

    const-wide v8, 0x4018df84cad57bc8L    # 6.21828

    .line 123
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v6, v8

    double-to-float v6, v6

    .line 130
    :cond_2
    :goto_0
    iget-wide v7, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->degreeOfRotation:D

    float-to-double v9, v6

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v7, v9

    .line 131
    invoke-static {v7, v8}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v9

    .line 132
    invoke-direct {v0, v9, v10}, Lcom/acecommgroup/aumeoengine/view/KnobView;->degreeToScore(D)D

    move-result-wide v11

    .line 150
    iget-wide v13, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreLowerLimit:D

    cmpg-double v15, v11, v13

    if-gez v15, :cond_3

    .line 152
    iget-object v7, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "score < scoreLowerLimit :"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    iget-wide v11, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreLowerLimit:D

    .line 156
    invoke-direct {v0, v11, v12}, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreToDegree(D)D

    move-result-wide v9

    .line 157
    invoke-static {v9, v10}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v7

    const-wide/high16 v13, 0x4049000000000000L    # 50.0

    .line 158
    invoke-static {v13, v14}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v13

    cmpl-double v15, v7, v13

    if-lez v15, :cond_3

    const-wide v13, 0x401921fb54442d18L    # 6.283185307179586

    sub-double/2addr v7, v13

    .line 166
    :cond_3
    iget-wide v13, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreHigherLimit:D

    cmpl-double v15, v11, v13

    if-lez v15, :cond_4

    .line 168
    iget-object v7, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->LOG_TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "score > scoreHigherLimit: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11, v12}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    iget-wide v11, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreHigherLimit:D

    .line 172
    invoke-direct {v0, v11, v12}, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreToDegree(D)D

    move-result-wide v9

    .line 173
    invoke-static {v9, v10}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v7

    .line 180
    :cond_4
    iget-object v13, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->LOG_TAG:Ljava/lang/String;

    sget-object v14, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const-string v15, "KnobView %.2f - %.2f - %.2f - %.2f -  %.2f - %.2f"

    const/4 v3, 0x6

    new-array v3, v3, [Ljava/lang/Object;

    const/16 v16, 0x0

    move-wide/from16 v17, v7

    iget-wide v7, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->degreeOfRotation:D

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    aput-object v7, v3, v16

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aput-object v1, v3, v2

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v5, 0x2

    aput-object v1, v3, v5

    const/4 v1, 0x3

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v3, v1

    const/4 v1, 0x4

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v3, v1

    const/4 v1, 0x5

    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    aput-object v5, v3, v1

    invoke-static {v14, v15, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v13, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    iput-object v4, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->lastPoint:Landroid/graphics/Point;

    move-wide/from16 v7, v17

    .line 184
    iput-wide v7, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->degreeOfRotation:D

    .line 185
    iput-wide v9, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->degreeInDegree:D

    .line 186
    iput-wide v11, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->score:D

    .line 190
    iget-object v1, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->mOnValueChangeListener:Lcom/acecommgroup/aumeoengine/view/KnobView$OnValueChangeListener;

    if-eqz v1, :cond_5

    .line 193
    iget-wide v3, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->score:D

    iget-wide v5, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreLowerLimit:D

    sub-double/2addr v3, v5

    iget-wide v5, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreHigherLimit:D

    iget-wide v7, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreLowerLimit:D

    sub-double/2addr v5, v7

    div-double/2addr v3, v5

    const-wide/high16 v5, 0x4059000000000000L    # 100.0

    mul-double v3, v3, v5

    .line 195
    iget-object v1, v0, Lcom/acecommgroup/aumeoengine/view/KnobView;->mOnValueChangeListener:Lcom/acecommgroup/aumeoengine/view/KnobView$OnValueChangeListener;

    invoke-interface {v1, v3, v4, v2}, Lcom/acecommgroup/aumeoengine/view/KnobView$OnValueChangeListener;->onValueChange(DZ)V

    .line 199
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/acecommgroup/aumeoengine/view/KnobView;->postInvalidate()V

    goto :goto_1

    .line 203
    :cond_6
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    :goto_1
    return v2
.end method

.method public setOnValueChangeListener(Lcom/acecommgroup/aumeoengine/view/KnobView$OnValueChangeListener;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->mOnValueChangeListener:Lcom/acecommgroup/aumeoengine/view/KnobView$OnValueChangeListener;

    return-void
.end method

.method public setValue(D)V
    .locals 6

    const-wide/16 v0, 0x0

    cmpg-double v2, p1, v0

    if-gez v2, :cond_0

    move-wide p1, v0

    :cond_0
    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    cmpl-double v2, p1, v0

    if-lez v2, :cond_1

    move-wide p1, v0

    :cond_1
    div-double/2addr p1, v0

    .line 223
    iget-wide v2, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreHigherLimit:D

    iget-wide v4, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreLowerLimit:D

    sub-double/2addr v2, v4

    mul-double p1, p1, v2

    iget-wide v2, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreLowerLimit:D

    add-double/2addr p1, v2

    iput-wide p1, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->score:D

    .line 227
    iget-wide p1, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->score:D

    invoke-direct {p0, p1, p2}, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreToDegree(D)D

    move-result-wide p1

    iput-wide p1, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->degreeInDegree:D

    .line 228
    iget-wide p1, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->degreeInDegree:D

    invoke-static {p1, p2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p1

    iput-wide p1, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->degreeOfRotation:D

    .line 231
    iget-object p1, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->mOnValueChangeListener:Lcom/acecommgroup/aumeoengine/view/KnobView$OnValueChangeListener;

    if-eqz p1, :cond_2

    .line 232
    iget-wide p1, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->score:D

    iget-wide v2, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreLowerLimit:D

    sub-double/2addr p1, v2

    iget-wide v2, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreHigherLimit:D

    iget-wide v4, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->scoreLowerLimit:D

    sub-double/2addr v2, v4

    div-double/2addr p1, v2

    mul-double p1, p1, v0

    .line 233
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/view/KnobView;->mOnValueChangeListener:Lcom/acecommgroup/aumeoengine/view/KnobView$OnValueChangeListener;

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, v1}, Lcom/acecommgroup/aumeoengine/view/KnobView$OnValueChangeListener;->onValueChange(DZ)V

    .line 236
    :cond_2
    invoke-virtual {p0}, Lcom/acecommgroup/aumeoengine/view/KnobView;->postInvalidate()V

    return-void
.end method
