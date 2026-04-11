.class public Lcom/acecommgroup/aumeoengine/AumeoTestEngine;
.super Ljava/lang/Object;
.source "AumeoTestEngine.java"


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private context:Landroid/content/Context;

.field private currentTestPathwayIndex:I

.field private currentTestToneDbGain:F

.field private final directionResIds:[I

.field private final resName:[Ljava/lang/String;

.field private testPathway:[I

.field private toneDbGain:[F

.field private final toneFreqs:[I

.field private final toneResIds:[I


# direct methods
.method public constructor <init>(Landroid/content/Context;III)V
    .locals 6

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const-class p3, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->LOG_TAG:Ljava/lang/String;

    const/16 p3, 0x14

    .line 31
    new-array p4, p3, [Ljava/lang/String;

    const-string v0, "l50"

    const/4 v1, 0x0

    aput-object v0, p4, v1

    const-string v0, "l125"

    const/4 v2, 0x1

    aput-object v0, p4, v2

    const-string v0, "l250"

    const/4 v2, 0x2

    aput-object v0, p4, v2

    const-string v0, "l500"

    const/4 v2, 0x3

    aput-object v0, p4, v2

    const-string v0, "l1000"

    const/4 v2, 0x4

    aput-object v0, p4, v2

    const-string v0, "l2000"

    const/4 v2, 0x5

    aput-object v0, p4, v2

    const-string v0, "l4000"

    const/4 v2, 0x6

    aput-object v0, p4, v2

    const-string v0, "l8000"

    const/4 v2, 0x7

    aput-object v0, p4, v2

    const-string v0, "l12500"

    const/16 v2, 0x8

    aput-object v0, p4, v2

    const-string v0, "l16000"

    const/16 v2, 0x9

    aput-object v0, p4, v2

    const-string v0, "r50"

    const/16 v2, 0xa

    aput-object v0, p4, v2

    const-string v0, "r125"

    const/16 v3, 0xb

    aput-object v0, p4, v3

    const-string v0, "r250"

    const/16 v3, 0xc

    aput-object v0, p4, v3

    const-string v0, "r500"

    const/16 v4, 0xd

    aput-object v0, p4, v4

    const-string v0, "r1000"

    const/16 v4, 0xe

    aput-object v0, p4, v4

    const-string v0, "r2000"

    const/16 v4, 0xf

    aput-object v0, p4, v4

    const-string v0, "r4000"

    const/16 v4, 0x10

    aput-object v0, p4, v4

    const-string v0, "r8000"

    const/16 v5, 0x11

    aput-object v0, p4, v5

    const-string v0, "r12500"

    const/16 v5, 0x12

    aput-object v0, p4, v5

    const-string v0, "r16000"

    const/16 v5, 0x13

    aput-object v0, p4, v5

    iput-object p4, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->resName:[Ljava/lang/String;

    .line 36
    new-array p4, p3, [I

    fill-array-data p4, :array_0

    iput-object p4, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->directionResIds:[I

    .line 41
    new-array p4, p3, [I

    fill-array-data p4, :array_1

    iput-object p4, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->toneResIds:[I

    .line 46
    new-array p4, p3, [I

    fill-array-data p4, :array_2

    iput-object p4, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->toneFreqs:[I

    .line 52
    new-array p3, p3, [F

    fill-array-data p3, :array_3

    iput-object p3, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->toneDbGain:[F

    const/4 p3, 0x0

    .line 58
    iput-object p3, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->testPathway:[I

    .line 61
    iput v1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestPathwayIndex:I

    const/high16 p3, -0x3ee00000    # -10.0f

    .line 64
    iput p3, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestToneDbGain:F

    .line 70
    iput-object p1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->context:Landroid/content/Context;

    .line 72
    new-array p1, v2, [F

    fill-array-data p1, :array_4

    .line 73
    new-array p3, v2, [F

    fill-array-data p3, :array_5

    .line 86
    array-length p4, p3

    new-array p4, p4, [F

    const/4 v0, 0x0

    .line 87
    :goto_0
    array-length v2, p3

    if-ge v0, v2, :cond_0

    const/high16 v2, -0x40800000    # -1.0f

    .line 88
    aget v5, p3, v0

    mul-float v5, v5, v2

    aget v2, p1, v0

    add-float/2addr v5, v2

    aput v5, p4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 93
    :cond_0
    iput v1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestPathwayIndex:I

    const/16 p1, 0x7d

    if-ne p2, p1, :cond_1

    .line 96
    const/16 v4, 0x14

    new-array p1, v4, [I

    fill-array-data p1, :array_6

    iput-object p1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->testPathway:[I

    goto :goto_1

    .line 101
    :cond_1
    new-array p1, v3, [I

    fill-array-data p1, :array_7

    iput-object p1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->testPathway:[I

    :goto_1
    return-void

    nop

    :array_0
    .array-data 4
        0x7f100067
        0x7f100067
        0x7f100067
        0x7f100067
        0x7f100067
        0x7f100067
        0x7f100067
        0x7f100067
        0x7f100067
        0x7f100067
        0x7f100098
        0x7f100098
        0x7f100098
        0x7f100098
        0x7f100098
        0x7f100098
        0x7f100098
        0x7f100098
        0x7f100098
        0x7f100098
    .end array-data

    :array_1
    .array-data 4
        0x7f1000a9
        0x7f1000ad
        0x7f1000af
        0x7f1000b1
        0x7f1000b3
        0x7f1000b5
        0x7f1000b7
        0x7f1000b9
        0x7f1000bb
        0x7f1000aa
        0x7f1000a9
        0x7f1000ad
        0x7f1000af
        0x7f1000b1
        0x7f1000b3
        0x7f1000b5
        0x7f1000b7
        0x7f1000b9
        0x7f1000bb
        0x7f1000aa
    .end array-data

    :array_2
    .array-data 4
        0x32
        0x7d
        0xfa
        0x1f4
        0x3e8
        0x7d0
        0xfa0
        0x1f40
        0x30d4
        0x3e80
        0x32
        0x7d
        0xfa
        0x1f4
        0x3e8
        0x7d0
        0xfa0
        0x1f40
        0x30d4
        0x3e80
    .end array-data

    :array_3
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_4
    .array-data 4
        0x42af0000    # 87.5f
        0x42af0000    # 87.5f
        0x42a00000    # 80.0f
        0x42a70000    # 83.5f
        0x42a50000    # 82.5f
        0x42b0999a    # 88.3f
        0x429a6666    # 77.2f
        0x42bf0000    # 95.5f
        0x42c33333    # 97.6f
        0x42d80000    # 108.0f
    .end array-data

    :array_5
    .array-data 4
        0x42ab0889
        0x42ab0889
        0x42bb67f0
        0x42b670c2
        0x42b941c2
        0x42bde3e4
        0x42d34ccd    # 105.65f
        0x42bbc620
        0x429e0889
        0x429e0889
    .end array-data

    :array_6
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x9
        0xa
        0xb
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
        0x12
        0x13
    .end array-data

    :array_7
    .array-data 4
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0xc
        0xd
        0xe
        0xf
        0x10
        0x11
    .end array-data
.end method

.method private dbToFactor(F)F
    .locals 4

    const/high16 v0, 0x41a00000    # 20.0f

    div-float/2addr p1, v0

    float-to-double v0, p1

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    .line 285
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method

.method private factorToDb(F)F
    .locals 4

    float-to-double v0, p1

    .line 289
    invoke-static {v0, v1}, Ljava/lang/Math;->log10(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4034000000000000L    # 20.0

    mul-double v0, v0, v2

    double-to-float p1, v0

    return p1
.end method

.method public static getAumeoOffCommand()[B
    .locals 1

    const/16 v0, 0xa

    .line 176
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    return-object v0

    :array_0
    .array-data 1
        -0xdt
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public static getAumeoOnCommand()[B
    .locals 1

    const/16 v0, 0xa

    .line 172
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    return-object v0

    :array_0
    .array-data 1
        -0xet
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public static getAumeoSetPostgainCommand(I)[B
    .locals 4

    .line 180
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "L:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    rem-int/lit16 v2, p0, 0x100

    int-to-byte v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 181
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "H:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    div-int/lit16 p0, p0, 0x100

    int-to-byte p0, p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/16 v0, 0xa

    .line 183
    new-array v0, v0, [B

    const/4 v1, 0x0

    const/16 v3, -0xa

    aput-byte v3, v0, v1

    const/4 v3, 0x1

    aput-byte v2, v0, v3

    const/4 v2, 0x2

    aput-byte p0, v0, v2

    const/4 p0, 0x3

    aput-byte v1, v0, p0

    const/4 p0, 0x4

    aput-byte v1, v0, p0

    const/4 p0, 0x5

    aput-byte v1, v0, p0

    const/4 p0, 0x6

    aput-byte v1, v0, p0

    const/4 p0, 0x7

    aput-byte v1, v0, p0

    const/16 p0, 0x8

    aput-byte v1, v0, p0

    const/16 p0, 0x9

    aput-byte v1, v0, p0

    return-object v0
.end method

.method public static getSaveFilterCommand()[B
    .locals 1

    const/16 v0, 0xa

    .line 187
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    return-object v0

    :array_0
    .array-data 1
        0x40t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public static getTestBeginCommand()[B
    .locals 1

    const/16 v0, 0xa

    .line 164
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    return-object v0

    :array_0
    .array-data 1
        -0x10t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public static getTestEndCommand()[B
    .locals 1

    const/16 v0, 0xa

    .line 168
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    return-object v0

    :array_0
    .array-data 1
        -0xft
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method


# virtual methods
.method public advanceTestTone()Z
    .locals 3

    .line 198
    iget v0, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestPathwayIndex:I

    iget-object v1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->testPathway:[I

    array-length v1, v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    .line 203
    :cond_0
    iget v0, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestPathwayIndex:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestPathwayIndex:I

    return v2
.end method

.method public destroy()V
    .locals 0

    return-void
.end method

.method public getAllTestToneResultWithTestResultType(I)Ljava/util/Hashtable;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 218
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    const/4 v1, 0x0

    .line 219
    :goto_0
    iget-object v2, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->resName:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 220
    iget-object v2, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->toneDbGain:[F

    aget v2, v2, v1

    const/4 v3, 0x1

    if-ne p1, v3, :cond_0

    const/high16 v3, 0x42aa0000    # 85.0f

    add-float/2addr v2, v3

    .line 225
    :cond_0
    iget-object v3, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->resName:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getCurrentTestToneDbGain()F
    .locals 1

    .line 256
    iget v0, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestToneDbGain:F

    return v0
.end method

.method public getCurrentTestToneEarDirection()Ljava/lang/String;
    .locals 3

    .line 231
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->testPathway:[I

    iget v1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestPathwayIndex:I

    aget v0, v0, v1

    .line 232
    iget-object v1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->directionResIds:[I

    aget v0, v2, v0

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentTestToneFrequency()I
    .locals 2

    .line 241
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->testPathway:[I

    iget v1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestPathwayIndex:I

    aget v0, v0, v1

    .line 242
    iget-object v1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->toneFreqs:[I

    aget v0, v1, v0

    return v0
.end method

.method public getCurrentTestToneHardwareAdjustedRatio(D)D
    .locals 2

    const-wide v0, 0x3fe4cccccccccccdL    # 0.65

    mul-double p1, p1, v0

    return-wide p1
.end method

.method public getCurrentTestToneIndex()I
    .locals 1

    .line 210
    iget v0, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestPathwayIndex:I

    return v0
.end method

.method public getCurrentTestToneLabel()Ljava/lang/String;
    .locals 3

    .line 236
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->testPathway:[I

    iget v1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestPathwayIndex:I

    aget v0, v0, v1

    .line 237
    iget-object v1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->toneResIds:[I

    aget v0, v2, v0

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentTestToneRatioByHardwareAdjustedRatio(D)D
    .locals 4

    const-wide/16 v0, 0x0

    .line 153
    invoke-virtual {p0, v0, v1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneHardwareAdjustedRatio(D)D

    move-result-wide v2

    sub-double/2addr p1, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-virtual {p0, v2, v3}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneHardwareAdjustedRatio(D)D

    move-result-wide v2

    invoke-virtual {p0, v0, v1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneHardwareAdjustedRatio(D)D

    move-result-wide v0

    sub-double/2addr v2, v0

    div-double/2addr p1, v2

    return-wide p1
.end method

.method public getCurrentTestToneSide()I
    .locals 2

    .line 246
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->testPathway:[I

    iget v1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestPathwayIndex:I

    aget v0, v0, v1

    .line 247
    iget-object v1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->testPathway:[I

    array-length v1, v1

    div-int/lit8 v1, v1, 0x2

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getPlayTestToneCommand()[B
    .locals 5

    .line 129
    iget v0, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestPathwayIndex:I

    iget-object v1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->testPathway:[I

    array-length v1, v1

    div-int/lit8 v1, v1, 0x2

    if-ne v0, v1, :cond_0

    const/high16 v0, -0x3df40000    # -35.0f

    .line 131
    iput v0, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestToneDbGain:F

    goto :goto_0

    .line 132
    :cond_0
    iget v0, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestToneDbGain:F

    const/high16 v1, 0x41200000    # 10.0f

    add-float/2addr v0, v1

    const/high16 v2, -0x3ee00000    # -10.0f

    cmpg-float v0, v0, v2

    if-gtz v0, :cond_1

    .line 133
    iget v0, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestToneDbGain:F

    add-float/2addr v0, v1

    iput v0, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestToneDbGain:F

    goto :goto_0

    .line 135
    :cond_1
    iput v2, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestToneDbGain:F

    .line 139
    :goto_0
    iget v0, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestToneDbGain:F

    sget-object v1, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceDependentConstants;->hmFrequencySpecificGainAdjustment:Ljava/util/HashMap;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneFrequency()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    if-nez v1, :cond_nonnull_freq

    const/4 v1, 0x0

    goto :goto_after_freq

    :cond_nonnull_freq
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    :goto_after_freq
    add-float/2addr v0, v1

    invoke-direct {p0, v0}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->dbToFactor(F)F

    move-result v0

    float-to-double v0, v0

    .line 140
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "*** PlayTone - AumeoTestEngine: ToneDb:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestToneDbGain:F

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 141
    invoke-virtual {p0}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneFrequency()I

    move-result v2

    invoke-virtual {p0}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneSide()I

    move-result v3

    invoke-static {v2, v3, v0, v1}, Lcom/acecommgroup/aumeoengine/view/ParameterCalculator;->calculateTone(IID)[B

    move-result-object v0

    return-object v0
.end method

.method public getStopTestToneCommand()[B
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getTotalTestToneNum()I
    .locals 1

    .line 214
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->testPathway:[I

    array-length v0, v0

    return v0
.end method

.method public ratioToToneGain(F)F
    .locals 3

    const/high16 v0, 0x42820000    # 65.0f

    mul-float p1, p1, v0

    const/high16 v0, -0x3d6a0000    # -75.0f

    add-float/2addr p1, v0

    .line 266
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AumeoTestEngine.ratioToToneGain: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return p1
.end method

.method public saveTestToneResult()V
    .locals 3

    .line 191
    iget-object v0, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->testPathway:[I

    iget v1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestPathwayIndex:I

    aget v0, v0, v1

    .line 192
    iget-object v1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->toneDbGain:[F

    iget v2, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestToneDbGain:F

    aput v2, v1, v0

    return-void
.end method

.method public setCurrentTestToneDbGain(F)V
    .locals 3

    const/high16 v0, -0x3ee00000    # -10.0f

    const/high16 v1, -0x3d6a0000    # -75.0f

    cmpg-float v2, p1, v1

    if-gez v2, :cond_0

    const/high16 p1, -0x3d6a0000    # -75.0f

    goto :goto_0

    :cond_0
    cmpl-float v1, p1, v0

    if-lez v1, :cond_1

    const/high16 p1, -0x3ee00000    # -10.0f

    .line 278
    :cond_1
    :goto_0
    iput p1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestToneDbGain:F

    .line 280
    iget-object p1, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->testPathway:[I

    iget v0, p0, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->currentTestPathwayIndex:I

    aget p1, p1, v0

    return-void
.end method

.method public toneGainToRatio(F)F
    .locals 1

    const/high16 v0, -0x3d6a0000    # -75.0f

    sub-float/2addr p1, v0

    const/high16 v0, 0x42820000    # 65.0f

    div-float/2addr p1, v0

    return p1
.end method
