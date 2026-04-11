.class public Lcom/acecommgroup/aumeoengine/view/ProfileChartView;
.super Landroid/view/SurfaceView;
.source "ProfileChartView.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private bandStringId:[I

.field private blue:Landroid/graphics/Paint;

.field private currentColor:Landroid/graphics/Paint;

.field private limits:[I

.field private mirrored:Z

.field private volatile running:Z

.field private surfaceHolder:Landroid/view/SurfaceHolder;

.field private textPaint:Landroid/graphics/Paint;

.field private thread:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Landroid/content/Context;Z[I)V
    .locals 2

    .line 82
    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 17
    const-class p1, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->LOG_TAG:Ljava/lang/String;

    const/4 p1, 0x0

    .line 19
    iput-object p1, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->thread:Ljava/lang/Thread;

    const/4 p1, 0x0

    .line 21
    iput-boolean p1, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->mirrored:Z

    .line 22
    iput-boolean p1, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->running:Z

    const/16 v0, 0xa

    .line 39
    new-array v1, v0, [I

    fill-array-data v1, :array_0

    iput-object v1, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->bandStringId:[I

    .line 51
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->limits:[I

    .line 83
    invoke-virtual {p0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->surfaceHolder:Landroid/view/SurfaceHolder;

    .line 84
    iput-boolean p2, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->mirrored:Z

    .line 87
    iget-object p2, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->limits:[I

    aget v0, p3, p1

    aput v0, p2, p1

    .line 88
    iget-object p1, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->limits:[I

    const/4 p2, 0x1

    aget v0, p3, p2

    aput v0, p1, p2

    .line 89
    iget-object p1, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->limits:[I

    const/4 p2, 0x2

    aget v0, p3, p2

    aput v0, p1, p2

    .line 90
    iget-object p1, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->limits:[I

    const/4 p2, 0x3

    aget v0, p3, p2

    aput v0, p1, p2

    .line 91
    iget-object p1, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->limits:[I

    const/4 p2, 0x4

    aget v0, p3, p2

    aput v0, p1, p2

    .line 92
    iget-object p1, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->limits:[I

    const/4 p2, 0x5

    aget v0, p3, p2

    aput v0, p1, p2

    .line 93
    iget-object p1, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->limits:[I

    const/4 p2, 0x6

    aget v0, p3, p2

    aput v0, p1, p2

    .line 94
    iget-object p1, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->limits:[I

    const/4 p2, 0x7

    aget v0, p3, p2

    aput v0, p1, p2

    .line 95
    iget-object p1, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->limits:[I

    const/16 p2, 0x8

    aget v0, p3, p2

    aput v0, p1, p2

    .line 96
    iget-object p1, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->limits:[I

    const/16 p2, 0x9

    aget p3, p3, p2

    aput p3, p1, p2

    .line 98
    invoke-direct {p0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->initPen()V

    return-void

    :array_0
    .array-data 4
        0x7f1000ab
        0x7f1000bc
        0x7f1000ba
        0x7f1000b8
        0x7f1000b6
        0x7f1000b4
        0x7f1000b2
        0x7f1000b0
        0x7f1000ae
        0x7f1000ac
    .end array-data

    :array_1
    .array-data 4
        0xb6
        0xb6
        0xb6
        0xb6
        0xb6
        0xb6
        0xb6
        0xb6
        0xb6
        0xb6
    .end array-data
.end method

.method private dpToPixel(I)F
    .locals 2

    .line 226
    invoke-virtual {p0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    .line 227
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method public static factorToBandValue(F)I
    .locals 2

    const/high16 v0, 0x43360000    # 182.0f

    mul-float p0, p0, v0

    float-to-double v0, p0

    .line 221
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int p0, v0

    return p0
.end method

.method private initPen()V
    .locals 2

    .line 107
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->blue:Landroid/graphics/Paint;

    .line 108
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->currentColor:Landroid/graphics/Paint;

    .line 110
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->textPaint:Landroid/graphics/Paint;

    .line 111
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->textPaint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 112
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->textPaint:Landroid/graphics/Paint;

    const/16 v1, 0x12

    invoke-direct {p0, v1}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->dpToPixel(I)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 113
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->textPaint:Landroid/graphics/Paint;

    const/16 v1, 0xf

    invoke-direct {p0, v1}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->dpToPixel(I)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method


# virtual methods
.method public onPauseMySurfaceView()V
    .locals 3

    const/4 v0, 0x0

    .line 119
    iput-boolean v0, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->running:Z

    const/4 v1, 0x1

    :goto_0
    if-eqz v1, :cond_0

    .line 122
    :try_start_0
    iget-object v2, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->thread:Ljava/lang/Thread;

    invoke-virtual {v2}, Ljava/lang/Thread;->join()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 125
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onResumeMySurfaceView()V
    .locals 1

    const/4 v0, 0x1

    .line 100
    iput-boolean v0, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->running:Z

    .line 101
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->thread:Ljava/lang/Thread;

    .line 102
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->thread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public run()V
    .locals 18

    move-object/from16 v0, p0

    .line 132
    :cond_0
    :goto_0
    iget-boolean v1, v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->running:Z

    if-eqz v1, :cond_b

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x5

    .line 135
    invoke-direct {v0, v2}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->dpToPixel(I)F

    move-result v3

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    const/16 v4, 0xaa

    .line 136
    invoke-direct {v0, v4}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->dpToPixel(I)F

    move-result v4

    .line 139
    iget-object v5, v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->blue:Landroid/graphics/Paint;

    const v6, -0xb45a20

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 143
    iget-object v5, v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->surfaceHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v5}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/Surface;->isValid()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 146
    iget-object v5, v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->surfaceHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v5}, Landroid/view/SurfaceHolder;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v5

    const/4 v7, 0x0

    :goto_1
    const-wide v8, 0x3fb999999999999aL    # 0.1

    const/16 v11, 0xb6

    const/4 v12, 0x1

    if-ge v7, v11, :cond_6

    .line 148
    iget-boolean v11, v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->mirrored:Z

    if-eqz v11, :cond_1

    const/4 v10, -0x1

    goto :goto_2

    :cond_1
    const/4 v10, 0x1

    :goto_2
    mul-int v10, v10, v7

    add-int/lit8 v10, v10, 0x5a

    int-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v10

    float-to-double v12, v4

    .line 150
    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v14, v14, v12

    double-to-int v14, v14

    .line 151
    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v12, v12, v10

    double-to-int v10, v12

    const/4 v11, 0x0

    .line 155
    :goto_3
    iget-object v12, v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->limits:[I

    array-length v12, v12

    if-ge v11, v12, :cond_5

    int-to-double v12, v11

    .line 156
    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v12, v12, v8

    double-to-float v12, v12

    sub-float v12, v1, v12

    int-to-float v13, v14

    mul-float v13, v13, v12

    .line 158
    invoke-virtual {v5}, Landroid/graphics/Canvas;->getWidth()I

    move-result v15

    div-int/lit8 v15, v15, 0x2

    int-to-float v15, v15

    add-float/2addr v13, v15

    int-to-float v15, v10

    mul-float v12, v12, v15

    .line 159
    invoke-virtual {v5}, Landroid/graphics/Canvas;->getHeight()I

    move-result v15

    div-int/lit8 v15, v15, 0x2

    int-to-float v15, v15

    add-float/2addr v12, v15

    .line 161
    iget-object v15, v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->limits:[I

    aget v15, v15, v11

    add-int/lit8 v15, v15, -0x2

    if-le v7, v15, :cond_2

    int-to-float v15, v3

    .line 162
    iget-object v6, v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->blue:Landroid/graphics/Paint;

    invoke-virtual {v5, v13, v12, v15, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_2
    const/16 v6, 0xb5

    if-ne v7, v6, :cond_4

    .line 168
    invoke-direct {v0, v2}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->dpToPixel(I)F

    move-result v6

    add-float/2addr v12, v6

    .line 169
    iget-boolean v6, v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->mirrored:Z

    if-eqz v6, :cond_3

    const/16 v6, 0x3c

    .line 170
    invoke-direct {v0, v6}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->dpToPixel(I)F

    move-result v6

    sub-float/2addr v13, v6

    goto :goto_4

    :cond_3
    const/16 v6, 0x14

    .line 172
    invoke-direct {v0, v6}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->dpToPixel(I)F

    move-result v6

    add-float/2addr v13, v6

    .line 174
    :goto_4
    invoke-virtual/range {p0 .. p0}, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    iget-object v15, v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->bandStringId:[I

    aget v15, v15, v11

    invoke-virtual {v6, v15}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget-object v15, v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, v6, v13, v12, v15}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_4
    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_1

    :cond_6
    const/4 v2, 0x0

    :goto_5
    if-ge v2, v11, :cond_a

    .line 180
    iget-boolean v6, v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->mirrored:Z

    if-eqz v6, :cond_7

    const/4 v6, -0x1

    goto :goto_6

    :cond_7
    const/4 v6, 0x1

    :goto_6
    mul-int v6, v6, v2

    add-int/lit8 v6, v6, 0x5a

    int-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    float-to-double v13, v4

    .line 182
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v16

    invoke-static {v13, v14}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v10, v13, v16

    double-to-int v10, v10

    .line 183
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    invoke-static {v13, v14}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v13, v13, v6

    double-to-int v6, v13

    int-to-float v7, v2

    const/high16 v11, 0x43360000    # 182.0f

    div-float/2addr v7, v11

    const/high16 v11, 0x42d60000    # 107.0f

    const/high16 v13, 0x42f20000    # 121.0f

    mul-float v13, v13, v7

    add-float/2addr v13, v11

    const/high16 v11, 0x42340000    # 45.0f

    const/high16 v14, -0x3e780000    # -17.0f

    mul-float v14, v14, v7

    add-float/2addr v14, v11

    const/high16 v11, 0x430e0000    # 142.0f

    const/high16 v15, -0x3e700000    # -18.0f

    mul-float v7, v7, v15

    add-float/2addr v7, v11

    .line 197
    iget-object v11, v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->currentColor:Landroid/graphics/Paint;

    float-to-int v13, v13

    float-to-int v14, v14

    float-to-int v7, v7

    invoke-static {v13, v14, v7}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v11, v7}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v7, 0x0

    .line 201
    :goto_7
    iget-object v11, v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->limits:[I

    array-length v11, v11

    if-ge v7, v11, :cond_9

    int-to-double v13, v7

    .line 202
    invoke-static {v13, v14}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v13, v13, v8

    double-to-float v11, v13

    sub-float v11, v1, v11

    .line 203
    iget-object v13, v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->limits:[I

    aget v13, v13, v7

    if-ge v2, v13, :cond_8

    int-to-float v13, v10

    mul-float v13, v13, v11

    .line 204
    invoke-virtual {v5}, Landroid/graphics/Canvas;->getWidth()I

    move-result v14

    div-int/lit8 v14, v14, 0x2

    int-to-float v14, v14

    add-float/2addr v13, v14

    int-to-float v14, v6

    mul-float v11, v11, v14

    .line 205
    invoke-virtual {v5}, Landroid/graphics/Canvas;->getHeight()I

    move-result v14

    div-int/lit8 v14, v14, 0x2

    int-to-float v14, v14

    add-float/2addr v11, v14

    int-to-float v14, v3

    .line 206
    iget-object v15, v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->currentColor:Landroid/graphics/Paint;

    invoke-virtual {v5, v13, v11, v14, v15}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_8
    add-int/lit8 v7, v7, 0x1

    goto :goto_7

    :cond_9
    add-int/lit8 v2, v2, 0x1

    const/16 v11, 0xb6

    goto/16 :goto_5

    .line 211
    :cond_a
    iget-object v1, v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->surfaceHolder:Landroid/view/SurfaceHolder;

    invoke-interface {v1, v5}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    const/4 v1, 0x0

    .line 214
    iput-boolean v1, v0, Lcom/acecommgroup/aumeoengine/view/ProfileChartView;->running:Z

    goto/16 :goto_0

    :cond_b
    return-void
.end method
