.class Landroidx/constraintlayout/motion/widget/MotionPaths;
.super Ljava/lang/Object;
.source "MotionPaths.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Landroidx/constraintlayout/motion/widget/MotionPaths;",
        ">;"
    }
.end annotation


# static fields
.field static final CARTESIAN:I = 0x2

.field public static final DEBUG:Z = false

.field static final OFF_HEIGHT:I = 0x4

.field static final OFF_PATH_ROTATE:I = 0x5

.field static final OFF_POSITION:I = 0x0

.field static final OFF_WIDTH:I = 0x3

.field static final OFF_X:I = 0x1

.field static final OFF_Y:I = 0x2

.field static final PERPENDICULAR:I = 0x1

.field static final SCREEN:I = 0x3

.field public static final TAG:Ljava/lang/String; = "MotionPaths"

.field static names:[Ljava/lang/String;


# instance fields
.field attributes:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Landroidx/constraintlayout/widget/ConstraintAttribute;",
            ">;"
        }
    .end annotation
.end field

.field height:F

.field mDrawPath:I

.field mKeyFrameEasing:Landroidx/constraintlayout/motion/utils/Easing;

.field mMode:I

.field mPathMotionArc:I

.field mPathRotate:F

.field mProgress:F

.field mTempDelta:[D

.field mTempValue:[D

.field position:F

.field time:F

.field width:F

.field x:F

.field y:F


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x6

    .line 49
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "position"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "x"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "y"

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "width"

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const-string v1, "height"

    const/4 v2, 0x4

    aput-object v1, v0, v2

    const-string v1, "pathRotate"

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sput-object v0, Landroidx/constraintlayout/motion/widget/MotionPaths;->names:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 51
    iput v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mDrawPath:I

    const/high16 v1, 0x7fc00000    # Float.NaN

    .line 58
    iput v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mPathRotate:F

    .line 59
    iput v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mProgress:F

    .line 60
    sget v1, Landroidx/constraintlayout/motion/widget/Key;->UNSET:I

    iput v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mPathMotionArc:I

    .line 62
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->attributes:Ljava/util/LinkedHashMap;

    .line 63
    iput v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mMode:I

    const/16 v0, 0x12

    .line 272
    new-array v1, v0, [D

    iput-object v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mTempValue:[D

    .line 273
    new-array v0, v0, [D

    iput-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mTempDelta:[D

    return-void
.end method

.method public constructor <init>(IILandroidx/constraintlayout/motion/widget/KeyPosition;Landroidx/constraintlayout/motion/widget/MotionPaths;Landroidx/constraintlayout/motion/widget/MotionPaths;)V
    .locals 2

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 51
    iput v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mDrawPath:I

    const/high16 v1, 0x7fc00000    # Float.NaN

    .line 58
    iput v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mPathRotate:F

    .line 59
    iput v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mProgress:F

    .line 60
    sget v1, Landroidx/constraintlayout/motion/widget/Key;->UNSET:I

    iput v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mPathMotionArc:I

    .line 62
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->attributes:Ljava/util/LinkedHashMap;

    .line 63
    iput v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mMode:I

    const/16 v0, 0x12

    .line 272
    new-array v1, v0, [D

    iput-object v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mTempValue:[D

    .line 273
    new-array v0, v0, [D

    iput-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mTempDelta:[D

    .line 121
    iget v0, p3, Landroidx/constraintlayout/motion/widget/KeyPosition;->mPositionType:I

    packed-switch v0, :pswitch_data_0

    .line 130
    invoke-virtual {p0, p3, p4, p5}, Landroidx/constraintlayout/motion/widget/MotionPaths;->initCartesian(Landroidx/constraintlayout/motion/widget/KeyPosition;Landroidx/constraintlayout/motion/widget/MotionPaths;Landroidx/constraintlayout/motion/widget/MotionPaths;)V

    return-void

    .line 123
    :pswitch_0
    invoke-virtual/range {p0 .. p5}, Landroidx/constraintlayout/motion/widget/MotionPaths;->initScreen(IILandroidx/constraintlayout/motion/widget/KeyPosition;Landroidx/constraintlayout/motion/widget/MotionPaths;Landroidx/constraintlayout/motion/widget/MotionPaths;)V

    return-void

    .line 126
    :pswitch_1
    invoke-virtual {p0, p3, p4, p5}, Landroidx/constraintlayout/motion/widget/MotionPaths;->initPath(Landroidx/constraintlayout/motion/widget/KeyPosition;Landroidx/constraintlayout/motion/widget/MotionPaths;Landroidx/constraintlayout/motion/widget/MotionPaths;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private diff(FF)Z
    .locals 3

    .line 228
    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_2

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sub-float/2addr p1, p2

    .line 231
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const p2, 0x358637bd    # 1.0E-6f

    cmpl-float p1, p1, p2

    if-lez p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 229
    :cond_2
    :goto_0
    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p1

    invoke-static {p2}, Ljava/lang/Float;->isNaN(F)Z

    move-result p2

    if-eq p1, p2, :cond_3

    const/4 v1, 0x1

    :cond_3
    return v1
.end method

.method private static final xRotate(FFFFFF)F
    .locals 0

    sub-float/2addr p4, p2

    sub-float/2addr p5, p3

    mul-float p4, p4, p1

    mul-float p5, p5, p0

    sub-float/2addr p4, p5

    add-float/2addr p4, p2

    return p4
.end method

.method private static final yRotate(FFFFFF)F
    .locals 0

    sub-float/2addr p4, p2

    sub-float/2addr p5, p3

    mul-float p4, p4, p0

    mul-float p5, p5, p1

    add-float/2addr p4, p5

    add-float/2addr p4, p3

    return p4
.end method


# virtual methods
.method public applyParameters(Landroidx/constraintlayout/widget/ConstraintSet$Constraint;)V
    .locals 1

    .line 632
    iget-object v0, p1, Landroidx/constraintlayout/widget/ConstraintSet$Constraint;->mTransitionEasing:Ljava/lang/String;

    invoke-static {v0}, Landroidx/constraintlayout/motion/utils/Easing;->getInterpolator(Ljava/lang/String;)Landroidx/constraintlayout/motion/utils/Easing;

    move-result-object v0

    iput-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mKeyFrameEasing:Landroidx/constraintlayout/motion/utils/Easing;

    .line 633
    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintSet$Constraint;->mPathMotionArc:I

    iput v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mPathMotionArc:I

    .line 634
    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintSet$Constraint;->mPathRotate:F

    iput v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mPathRotate:F

    .line 635
    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintSet$Constraint;->mDrawPath:I

    iput v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mDrawPath:I

    .line 636
    iget v0, p1, Landroidx/constraintlayout/widget/ConstraintSet$Constraint;->mProgress:F

    iput v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mProgress:F

    .line 637
    iget-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->attributes:Ljava/util/LinkedHashMap;

    iget-object p1, p1, Landroidx/constraintlayout/widget/ConstraintSet$Constraint;->mCustomConstraints:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->putAll(Ljava/util/Map;)V

    return-void
.end method

.method public compareTo(Landroidx/constraintlayout/motion/widget/MotionPaths;)I
    .locals 1
    .param p1    # Landroidx/constraintlayout/motion/widget/MotionPaths;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 627
    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->position:F

    iget p1, p1, Landroidx/constraintlayout/motion/widget/MotionPaths;->position:F

    invoke-static {v0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroidx/annotation/NonNull;
        .end annotation
    .end param

    .line 36
    check-cast p1, Landroidx/constraintlayout/motion/widget/MotionPaths;

    invoke-virtual {p0, p1}, Landroidx/constraintlayout/motion/widget/MotionPaths;->compareTo(Landroidx/constraintlayout/motion/widget/MotionPaths;)I

    move-result p1

    return p1
.end method

.method different(Landroidx/constraintlayout/motion/widget/MotionPaths;[Z[Ljava/lang/String;)V
    .locals 3

    const/4 p3, 0x0

    .line 236
    aget-boolean v0, p2, p3

    iget v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->position:F

    iget v2, p1, Landroidx/constraintlayout/motion/widget/MotionPaths;->position:F

    invoke-direct {p0, v1, v2}, Landroidx/constraintlayout/motion/widget/MotionPaths;->diff(FF)Z

    move-result v1

    or-int/2addr v0, v1

    aput-boolean v0, p2, p3

    const/4 p3, 0x1

    .line 237
    aget-boolean v0, p2, p3

    iget v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    iget v2, p1, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    invoke-direct {p0, v1, v2}, Landroidx/constraintlayout/motion/widget/MotionPaths;->diff(FF)Z

    move-result v1

    or-int/2addr v0, v1

    aput-boolean v0, p2, p3

    const/4 p3, 0x2

    .line 238
    aget-boolean v0, p2, p3

    iget v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    iget v2, p1, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    invoke-direct {p0, v1, v2}, Landroidx/constraintlayout/motion/widget/MotionPaths;->diff(FF)Z

    move-result v1

    or-int/2addr v0, v1

    aput-boolean v0, p2, p3

    const/4 p3, 0x3

    .line 239
    aget-boolean v0, p2, p3

    iget v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    iget v2, p1, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    invoke-direct {p0, v1, v2}, Landroidx/constraintlayout/motion/widget/MotionPaths;->diff(FF)Z

    move-result v1

    or-int/2addr v0, v1

    aput-boolean v0, p2, p3

    const/4 p3, 0x4

    .line 240
    aget-boolean v0, p2, p3

    iget v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    iget p1, p1, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    invoke-direct {p0, v1, p1}, Landroidx/constraintlayout/motion/widget/MotionPaths;->diff(FF)Z

    move-result p1

    or-int/2addr p1, v0

    aput-boolean p1, p2, p3

    return-void
.end method

.method fillStandard([D[I)V
    .locals 6

    const/4 v0, 0x6

    .line 585
    new-array v0, v0, [F

    iget v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->position:F

    const/4 v2, 0x0

    aput v1, v0, v2

    iget v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    const/4 v3, 0x1

    aput v1, v0, v3

    iget v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    const/4 v3, 0x2

    aput v1, v0, v3

    iget v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    const/4 v3, 0x3

    aput v1, v0, v3

    iget v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    const/4 v3, 0x4

    aput v1, v0, v3

    iget v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mPathRotate:F

    const/4 v3, 0x5

    aput v1, v0, v3

    const/4 v1, 0x0

    .line 587
    :goto_0
    array-length v3, p2

    if-ge v2, v3, :cond_1

    .line 588
    aget v3, p2, v2

    array-length v4, v0

    if-ge v3, v4, :cond_0

    add-int/lit8 v3, v1, 0x1

    .line 589
    aget v4, p2, v2

    aget v4, v0, v4

    float-to-double v4, v4

    aput-wide v4, p1, v1

    move v1, v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method getCenter([I[D[FI)V
    .locals 7

    .line 245
    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    .line 246
    iget v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    .line 247
    iget v2, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    .line 248
    iget v3, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    const/4 v4, 0x0

    .line 250
    :goto_0
    array-length v5, p1

    if-ge v4, v5, :cond_0

    .line 251
    aget-wide v5, p2, v4

    double-to-float v5, v5

    .line 253
    aget v6, p1, v4

    packed-switch v6, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    move v3, v5

    goto :goto_1

    :pswitch_1
    move v2, v5

    goto :goto_1

    :pswitch_2
    move v1, v5

    goto :goto_1

    :pswitch_3
    move v0, v5

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr v2, p1

    add-float/2addr v0, v2

    const/4 p2, 0x0

    add-float/2addr v0, p2

    .line 268
    aput v0, p3, p4

    add-int/lit8 p4, p4, 0x1

    div-float/2addr v3, p1

    add-float/2addr v1, v3

    add-float/2addr v1, p2

    .line 269
    aput v1, p3, p4

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method getCustomData(Ljava/lang/String;[DI)I
    .locals 5

    .line 603
    iget-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->attributes:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/constraintlayout/widget/ConstraintAttribute;

    .line 604
    invoke-virtual {p1}, Landroidx/constraintlayout/widget/ConstraintAttribute;->noOfInterpValues()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 605
    invoke-virtual {p1}, Landroidx/constraintlayout/widget/ConstraintAttribute;->getValueToInterpolate()F

    move-result p1

    float-to-double v2, p1

    aput-wide v2, p2, p3

    return v1

    .line 608
    :cond_0
    invoke-virtual {p1}, Landroidx/constraintlayout/widget/ConstraintAttribute;->noOfInterpValues()I

    move-result v0

    .line 609
    new-array v1, v0, [F

    .line 610
    invoke-virtual {p1, v1}, Landroidx/constraintlayout/widget/ConstraintAttribute;->getValuesToInterpolate([F)V

    const/4 p1, 0x0

    :goto_0
    if-ge p1, v0, :cond_1

    add-int/lit8 v2, p3, 0x1

    .line 612
    aget v3, v1, p1

    float-to-double v3, v3

    aput-wide v3, p2, p3

    add-int/lit8 p1, p1, 0x1

    move p3, v2

    goto :goto_0

    :cond_1
    return v0
.end method

.method getCustomDataCount(Ljava/lang/String;)I
    .locals 1

    .line 599
    iget-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->attributes:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/constraintlayout/widget/ConstraintAttribute;

    invoke-virtual {p1}, Landroidx/constraintlayout/widget/ConstraintAttribute;->noOfInterpValues()I

    move-result p1

    return p1
.end method

.method getRect([I[D[FI)V
    .locals 7

    .line 383
    iget v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    .line 384
    iget v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    .line 385
    iget v2, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    .line 386
    iget v3, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    const/4 v4, 0x0

    .line 401
    :goto_0
    array-length v5, p1

    if-ge v4, v5, :cond_0

    .line 402
    aget-wide v5, p2, v4

    double-to-float v5, v5

    .line 404
    aget v6, p1, v4

    packed-switch v6, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    move v3, v5

    goto :goto_1

    :pswitch_1
    move v2, v5

    goto :goto_1

    :pswitch_2
    move v1, v5

    goto :goto_1

    :pswitch_3
    move v0, v5

    :goto_1
    :pswitch_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    add-float/2addr v2, v0

    add-float/2addr v3, v1

    const/high16 p1, 0x7fc00000    # Float.NaN

    .line 437
    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p2

    .line 440
    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p1

    const/4 p1, 0x0

    add-float p2, v0, p1

    add-float v4, v1, p1

    add-float v5, v2, p1

    add-float/2addr v1, p1

    add-float/2addr v2, p1

    add-float v6, v3, p1

    add-float/2addr v0, p1

    add-float/2addr v3, p1

    add-int/lit8 p1, p4, 0x1

    .line 488
    aput p2, p3, p4

    add-int/lit8 p2, p1, 0x1

    .line 489
    aput v4, p3, p1

    add-int/lit8 p1, p2, 0x1

    .line 490
    aput v5, p3, p2

    add-int/lit8 p2, p1, 0x1

    .line 491
    aput v1, p3, p1

    add-int/lit8 p1, p2, 0x1

    .line 492
    aput v2, p3, p2

    add-int/lit8 p2, p1, 0x1

    .line 493
    aput v6, p3, p1

    add-int/lit8 p1, p2, 0x1

    .line 494
    aput v0, p3, p2

    .line 495
    aput v3, p3, p1

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method hasCustomData(Ljava/lang/String;)Z
    .locals 1

    .line 595
    iget-object v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->attributes:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method initCartesian(Landroidx/constraintlayout/motion/widget/KeyPosition;Landroidx/constraintlayout/motion/widget/MotionPaths;Landroidx/constraintlayout/motion/widget/MotionPaths;)V
    .locals 9

    .line 77
    iget v0, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mFramePosition:I

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    .line 79
    iput v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->time:F

    .line 81
    iget v1, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mDrawPath:I

    iput v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mDrawPath:I

    .line 82
    iget v1, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mSizePercent:F

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    iget v1, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mSizePercent:F

    .line 83
    :goto_0
    iget v2, p3, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    iget v3, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    sub-float/2addr v2, v3

    .line 84
    iget v3, p3, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    iget v4, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    sub-float/2addr v3, v4

    .line 86
    iget v4, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->time:F

    iput v4, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->position:F

    .line 90
    iget v4, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    iget v5, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 91
    iget v5, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    iget v7, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    div-float/2addr v7, v6

    add-float/2addr v5, v7

    .line 92
    iget v7, p3, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    iget v8, p3, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    div-float/2addr v8, v6

    add-float/2addr v7, v8

    .line 93
    iget v8, p3, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    iget p3, p3, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    div-float/2addr p3, v6

    add-float/2addr v8, p3

    sub-float/2addr v7, v4

    sub-float/2addr v8, v5

    .line 96
    iget p3, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    mul-float v4, v7, v0

    add-float/2addr p3, v4

    mul-float v2, v2, v1

    div-float v4, v2, v6

    sub-float/2addr p3, v4

    float-to-int p3, p3

    int-to-float p3, p3

    iput p3, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    .line 97
    iget p3, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    mul-float v5, v8, v0

    add-float/2addr p3, v5

    mul-float v3, v3, v1

    div-float v1, v3, v6

    sub-float/2addr p3, v1

    float-to-int p3, p3

    int-to-float p3, p3

    iput p3, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    .line 98
    iget p3, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    add-float/2addr p3, v2

    float-to-int p3, p3

    int-to-float p3, p3

    iput p3, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    .line 99
    iget p3, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    add-float/2addr p3, v3

    float-to-int p3, p3

    int-to-float p3, p3

    iput p3, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    .line 101
    iget p3, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mPercentX:F

    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-eqz p3, :cond_1

    move p3, v0

    goto :goto_1

    :cond_1
    iget p3, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mPercentX:F

    .line 102
    :goto_1
    iget v2, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mAltPercentY:F

    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    const/4 v2, 0x0

    goto :goto_2

    :cond_2
    iget v2, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mAltPercentY:F

    .line 103
    :goto_2
    iget v5, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mPercentY:F

    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_3

    :cond_3
    iget v0, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mPercentY:F

    .line 104
    :goto_3
    iget v5, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mAltPercentX:F

    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_4

    :cond_4
    iget v3, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mAltPercentX:F

    :goto_4
    const/4 v5, 0x2

    .line 105
    iput v5, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mMode:I

    .line 106
    iget v5, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    mul-float p3, p3, v7

    add-float/2addr v5, p3

    mul-float v3, v3, v8

    add-float/2addr v5, v3

    sub-float/2addr v5, v4

    float-to-int p3, v5

    int-to-float p3, p3

    iput p3, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    .line 107
    iget p2, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    mul-float v7, v7, v2

    add-float/2addr p2, v7

    mul-float v8, v8, v0

    add-float/2addr p2, v8

    sub-float/2addr p2, v1

    float-to-int p2, p2

    int-to-float p2, p2

    iput p2, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    .line 109
    iget-object p2, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mTransitionEasing:Ljava/lang/String;

    invoke-static {p2}, Landroidx/constraintlayout/motion/utils/Easing;->getInterpolator(Ljava/lang/String;)Landroidx/constraintlayout/motion/utils/Easing;

    move-result-object p2

    iput-object p2, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mKeyFrameEasing:Landroidx/constraintlayout/motion/utils/Easing;

    .line 110
    iget p1, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mPathMotionArc:I

    iput p1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mPathMotionArc:I

    return-void
.end method

.method initPath(Landroidx/constraintlayout/motion/widget/KeyPosition;Landroidx/constraintlayout/motion/widget/MotionPaths;Landroidx/constraintlayout/motion/widget/MotionPaths;)V
    .locals 9

    .line 176
    iget v0, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mFramePosition:I

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    .line 178
    iput v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->time:F

    .line 180
    iget v1, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mDrawPath:I

    iput v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mDrawPath:I

    .line 181
    iget v1, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mSizePercent:F

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    iget v1, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mSizePercent:F

    .line 182
    :goto_0
    iget v2, p3, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    iget v3, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    sub-float/2addr v2, v3

    .line 183
    iget v3, p3, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    iget v4, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    sub-float/2addr v3, v4

    .line 185
    iget v4, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->time:F

    iput v4, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->position:F

    .line 187
    iget v4, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mPercentX:F

    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    iget v0, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mPercentX:F

    .line 189
    :goto_1
    iget v4, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    iget v5, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 190
    iget v5, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    iget v7, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    div-float/2addr v7, v6

    add-float/2addr v5, v7

    .line 191
    iget v7, p3, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    iget v8, p3, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    div-float/2addr v8, v6

    add-float/2addr v7, v8

    .line 192
    iget v8, p3, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    iget p3, p3, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    div-float/2addr p3, v6

    add-float/2addr v8, p3

    sub-float/2addr v7, v4

    sub-float/2addr v8, v5

    .line 195
    iget p3, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    mul-float v4, v7, v0

    add-float/2addr p3, v4

    mul-float v2, v2, v1

    div-float v5, v2, v6

    sub-float/2addr p3, v5

    float-to-int p3, p3

    int-to-float p3, p3

    iput p3, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    .line 196
    iget p3, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    mul-float v0, v0, v8

    add-float/2addr p3, v0

    mul-float v3, v3, v1

    div-float v1, v3, v6

    sub-float/2addr p3, v1

    float-to-int p3, p3

    int-to-float p3, p3

    iput p3, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    .line 197
    iget p3, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    add-float/2addr p3, v2

    float-to-int p3, p3

    int-to-float p3, p3

    iput p3, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    .line 198
    iget p3, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    add-float/2addr p3, v3

    float-to-int p3, p3

    int-to-float p3, p3

    iput p3, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    .line 199
    iget p3, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mPercentY:F

    invoke-static {p3}, Ljava/lang/Float;->isNaN(F)Z

    move-result p3

    if-eqz p3, :cond_2

    const/4 p3, 0x0

    goto :goto_2

    :cond_2
    iget p3, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mPercentY:F

    :goto_2
    neg-float v2, v8

    mul-float v2, v2, p3

    mul-float v7, v7, p3

    const/4 p3, 0x1

    .line 205
    iput p3, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mMode:I

    .line 206
    iget p3, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    add-float/2addr p3, v4

    sub-float/2addr p3, v5

    float-to-int p3, p3

    int-to-float p3, p3

    iput p3, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    .line 207
    iget p2, p2, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    add-float/2addr p2, v0

    sub-float/2addr p2, v1

    float-to-int p2, p2

    int-to-float p2, p2

    iput p2, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    .line 208
    iget p2, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    add-float/2addr p2, v2

    iput p2, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    .line 209
    iget p2, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    add-float/2addr p2, v7

    iput p2, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    .line 211
    iget-object p2, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mTransitionEasing:Ljava/lang/String;

    invoke-static {p2}, Landroidx/constraintlayout/motion/utils/Easing;->getInterpolator(Ljava/lang/String;)Landroidx/constraintlayout/motion/utils/Easing;

    move-result-object p2

    iput-object p2, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mKeyFrameEasing:Landroidx/constraintlayout/motion/utils/Easing;

    .line 212
    iget p1, p1, Landroidx/constraintlayout/motion/widget/KeyPosition;->mPathMotionArc:I

    iput p1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mPathMotionArc:I

    return-void
.end method

.method initScreen(IILandroidx/constraintlayout/motion/widget/KeyPosition;Landroidx/constraintlayout/motion/widget/MotionPaths;Landroidx/constraintlayout/motion/widget/MotionPaths;)V
    .locals 9

    .line 136
    iget v0, p3, Landroidx/constraintlayout/motion/widget/KeyPosition;->mFramePosition:I

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    .line 138
    iput v0, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->time:F

    .line 140
    iget v1, p3, Landroidx/constraintlayout/motion/widget/KeyPosition;->mDrawPath:I

    iput v1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mDrawPath:I

    .line 141
    iget v1, p3, Landroidx/constraintlayout/motion/widget/KeyPosition;->mSizePercent:F

    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    iget v1, p3, Landroidx/constraintlayout/motion/widget/KeyPosition;->mSizePercent:F

    .line 142
    :goto_0
    iget v2, p5, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    iget v3, p4, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    sub-float/2addr v2, v3

    .line 143
    iget v3, p5, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    iget v4, p4, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    sub-float/2addr v3, v4

    .line 145
    iget v4, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->time:F

    iput v4, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->position:F

    .line 149
    iget v4, p4, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    iget v5, p4, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    .line 150
    iget v5, p4, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    iget v7, p4, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    div-float/2addr v7, v6

    add-float/2addr v5, v7

    .line 151
    iget v7, p5, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    iget v8, p5, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    div-float/2addr v8, v6

    add-float/2addr v7, v8

    .line 152
    iget v8, p5, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    iget p5, p5, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    div-float/2addr p5, v6

    add-float/2addr v8, p5

    sub-float/2addr v7, v4

    sub-float/2addr v8, v5

    .line 155
    iget p5, p4, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    mul-float v7, v7, v0

    add-float/2addr p5, v7

    mul-float v2, v2, v1

    div-float v4, v2, v6

    sub-float/2addr p5, v4

    float-to-int p5, p5

    int-to-float p5, p5

    iput p5, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    .line 156
    iget p5, p4, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    mul-float v8, v8, v0

    add-float/2addr p5, v8

    mul-float v3, v3, v1

    div-float v0, v3, v6

    sub-float/2addr p5, v0

    float-to-int p5, p5

    int-to-float p5, p5

    iput p5, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    .line 157
    iget p5, p4, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    add-float/2addr p5, v2

    float-to-int p5, p5

    int-to-float p5, p5

    iput p5, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    .line 158
    iget p4, p4, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    add-float/2addr p4, v3

    float-to-int p4, p4

    int-to-float p4, p4

    iput p4, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    const/4 p4, 0x3

    .line 160
    iput p4, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mMode:I

    .line 161
    iget p4, p3, Landroidx/constraintlayout/motion/widget/KeyPosition;->mPercentX:F

    invoke-static {p4}, Ljava/lang/Float;->isNaN(F)Z

    move-result p4

    if-nez p4, :cond_1

    int-to-float p1, p1

    .line 162
    iget p4, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    sub-float/2addr p1, p4

    float-to-int p1, p1

    .line 163
    iget p4, p3, Landroidx/constraintlayout/motion/widget/KeyPosition;->mPercentX:F

    int-to-float p1, p1

    mul-float p4, p4, p1

    sub-float/2addr p4, v4

    float-to-int p1, p4

    int-to-float p1, p1

    iput p1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    .line 165
    :cond_1
    iget p1, p3, Landroidx/constraintlayout/motion/widget/KeyPosition;->mPercentY:F

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result p1

    if-nez p1, :cond_2

    int-to-float p1, p2

    .line 166
    iget p2, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    sub-float/2addr p1, p2

    float-to-int p1, p1

    .line 167
    iget p2, p3, Landroidx/constraintlayout/motion/widget/KeyPosition;->mPercentY:F

    int-to-float p1, p1

    mul-float p2, p2, p1

    sub-float/2addr p2, v0

    float-to-int p1, p2

    int-to-float p1, p1

    iput p1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    .line 170
    :cond_2
    iget-object p1, p3, Landroidx/constraintlayout/motion/widget/KeyPosition;->mTransitionEasing:Ljava/lang/String;

    invoke-static {p1}, Landroidx/constraintlayout/motion/utils/Easing;->getInterpolator(Ljava/lang/String;)Landroidx/constraintlayout/motion/utils/Easing;

    move-result-object p1

    iput-object p1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mKeyFrameEasing:Landroidx/constraintlayout/motion/utils/Easing;

    .line 171
    iget p1, p3, Landroidx/constraintlayout/motion/widget/KeyPosition;->mPathMotionArc:I

    iput p1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mPathMotionArc:I

    return-void
.end method

.method setBounds(FFFF)V
    .locals 0

    .line 619
    iput p1, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    .line 620
    iput p2, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    .line 621
    iput p3, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    .line 622
    iput p4, p0, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    return-void
.end method

.method setDpDt(FF[F[I[D[D)V
    .locals 14

    move-object/from16 v1, p4

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 523
    :goto_0
    array-length v9, v1

    if-ge v4, v9, :cond_0

    .line 524
    aget-wide v10, p5, v4

    double-to-float v10, v10

    .line 525
    aget-wide v12, p6, v4

    .line 529
    aget v12, v1, v4

    packed-switch v12, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    move v8, v10

    goto :goto_1

    :pswitch_1
    move v6, v10

    goto :goto_1

    :pswitch_2
    move v7, v10

    goto :goto_1

    :pswitch_3
    move v5, v10

    :goto_1
    :pswitch_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    mul-float v1, v3, v6

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    sub-float/2addr v5, v1

    mul-float v1, v3, v8

    div-float/2addr v1, v4

    sub-float/2addr v7, v1

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v6, v6, v1

    mul-float v8, v8, v1

    add-float/2addr v6, v5

    add-float/2addr v8, v7

    sub-float v4, v1, p1

    mul-float v5, v5, v4

    mul-float v6, v6, p1

    add-float/2addr v5, v6

    add-float/2addr v5, v3

    .line 580
    aput v5, p3, v2

    sub-float v1, v1, p2

    mul-float v7, v7, v1

    mul-float v8, v8, p2

    add-float/2addr v7, v8

    add-float/2addr v7, v3

    const/4 v0, 0x1

    .line 581
    aput v7, p3, v0

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method setView(Landroid/view/View;[I[D[D[D)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 277
    iget v4, v0, Landroidx/constraintlayout/motion/widget/MotionPaths;->x:F

    .line 278
    iget v5, v0, Landroidx/constraintlayout/motion/widget/MotionPaths;->y:F

    .line 279
    iget v6, v0, Landroidx/constraintlayout/motion/widget/MotionPaths;->width:F

    .line 280
    iget v7, v0, Landroidx/constraintlayout/motion/widget/MotionPaths;->height:F

    .line 292
    array-length v8, v2

    if-eqz v8, :cond_0

    iget-object v8, v0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mTempValue:[D

    array-length v8, v8

    array-length v9, v2

    add-int/lit8 v9, v9, -0x1

    aget v9, v2, v9

    if-gt v8, v9, :cond_0

    .line 293
    array-length v8, v2

    add-int/lit8 v8, v8, -0x1

    aget v8, v2, v8

    add-int/lit8 v8, v8, 0x1

    .line 294
    new-array v9, v8, [D

    iput-object v9, v0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mTempValue:[D

    .line 295
    new-array v8, v8, [D

    iput-object v8, v0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mTempDelta:[D

    .line 297
    :cond_0
    iget-object v8, v0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mTempValue:[D

    const-wide/high16 v9, 0x7ff8000000000000L    # Double.NaN

    invoke-static {v8, v9, v10}, Ljava/util/Arrays;->fill([DD)V

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 298
    :goto_0
    array-length v10, v2

    if-ge v9, v10, :cond_1

    .line 299
    iget-object v10, v0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mTempValue:[D

    aget v11, v2, v9

    aget-wide v13, p3, v9

    aput-wide v13, v10, v11

    .line 300
    iget-object v10, v0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mTempDelta:[D

    aget v11, v2, v9

    aget-wide v14, p4, v9

    aput-wide v14, v10, v11

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_1
    move v11, v4

    move v12, v5

    move v13, v6

    move v14, v7

    const/high16 v4, 0x7fc00000    # Float.NaN

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    .line 303
    :goto_1
    iget-object v15, v0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mTempValue:[D

    array-length v15, v15

    if-ge v8, v15, :cond_6

    .line 304
    iget-object v15, v0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mTempValue:[D

    aget-wide v16, v15, v8

    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->isNaN(D)Z

    move-result v15

    const-wide/16 v16, 0x0

    if-eqz v15, :cond_3

    if-eqz p5, :cond_2

    aget-wide v18, p5, v8

    cmpl-double v15, v18, v16

    if-nez v15, :cond_3

    :cond_2
    move/from16 v20, v10

    goto :goto_4

    :cond_3
    if-eqz p5, :cond_4

    .line 307
    aget-wide v16, p5, v8

    .line 308
    :cond_4
    iget-object v15, v0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mTempValue:[D

    aget-wide v18, v15, v8

    invoke-static/range {v18 .. v19}, Ljava/lang/Double;->isNaN(D)Z

    move-result v15

    if-eqz v15, :cond_5

    :goto_2
    move/from16 v20, v10

    move-wide/from16 v9, v16

    goto :goto_3

    :cond_5
    iget-object v15, v0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mTempValue:[D

    aget-wide v18, v15, v8

    add-double v16, v18, v16

    goto :goto_2

    :goto_3
    double-to-float v9, v9

    .line 309
    iget-object v10, v0, Landroidx/constraintlayout/motion/widget/MotionPaths;->mTempDelta:[D

    aget-wide v2, v10, v8

    double-to-float v2, v2

    packed-switch v8, :pswitch_data_0

    goto :goto_4

    :pswitch_0
    move v4, v9

    goto :goto_4

    :pswitch_1
    move v10, v2

    move v14, v9

    goto :goto_5

    :pswitch_2
    move v6, v2

    move v13, v9

    goto :goto_4

    :pswitch_3
    move v7, v2

    move v12, v9

    goto :goto_4

    :pswitch_4
    move v5, v2

    move v11, v9

    :goto_4
    :pswitch_5
    move/from16 v10, v20

    :goto_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_6
    move/from16 v20, v10

    .line 340
    invoke-static {v4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-eqz v2, :cond_7

    const/high16 v2, 0x7fc00000    # Float.NaN

    .line 341
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-nez v3, :cond_9

    .line 342
    invoke-virtual {v1, v2}, Landroid/view/View;->setRotation(F)V

    goto :goto_6

    :cond_7
    const/high16 v2, 0x7fc00000    # Float.NaN

    .line 345
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-eqz v3, :cond_8

    const/4 v2, 0x0

    :cond_8
    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v6, v3

    add-float/2addr v5, v6

    div-float v10, v20, v3

    add-float/2addr v7, v10

    float-to-double v2, v2

    float-to-double v8, v4

    float-to-double v6, v7

    float-to-double v4, v5

    .line 354
    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v8, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v2, v8

    double-to-float v2, v2

    .line 355
    invoke-virtual {v1, v2}, Landroid/view/View;->setRotation(F)V

    :cond_9
    :goto_6
    float-to-int v2, v11

    float-to-int v3, v12

    float-to-int v4, v13

    float-to-int v5, v14

    add-int v6, v2, v4

    add-int v7, v3, v5

    .line 368
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v8

    if-ne v4, v8, :cond_a

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v8

    if-eq v5, v8, :cond_b

    :cond_a
    const/high16 v8, 0x40000000    # 2.0f

    .line 369
    invoke-static {v4, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 370
    invoke-static {v5, v8}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    .line 371
    invoke-virtual {v1, v4, v5}, Landroid/view/View;->measure(II)V

    .line 373
    :cond_b
    invoke-virtual {v1, v2, v3, v6, v7}, Landroid/view/View;->layout(IIII)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
