.class public Lcom/acecommgroup/aumeoengine/view/ParameterCalculator;
.super Ljava/lang/Object;
.source "ParameterCalculator.java"


# static fields
.field private static final LEFT:I = 0x0

.field private static final RIGHT:I = 0x1

.field public static final SAMPLING_RATE:D = 44100.0

.field private static final halfByte:I = 0xf

.field private static final hexDigits:[C

.field private static final numberOfBitsInAHalfByte:I = 0x4

.field private static final sizeOfIntInHalfBytes:I = 0x8


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x10

    .line 14
    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lcom/acecommgroup/aumeoengine/view/ParameterCalculator;->hexDigits:[C

    return-void

    :array_0
    .array-data 2
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static calculateTone(IID)[B
    .locals 11

    .line 48
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Parameter Calculator:Amplitude "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 66
    invoke-static {p2, p3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p2

    const-wide/high16 v0, 0x40c0000000000000L    # 8192.0

    mul-double v0, v0, p2

    .line 67
    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    .line 70
    invoke-static {p0}, Lcom/acecommgroup/aumeoengine/view/ParameterCalculator;->decToHex(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    const/16 v4, 0x8

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 71
    invoke-static {p1}, Lcom/acecommgroup/aumeoengine/view/ParameterCalculator;->decToHex(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x6

    invoke-virtual {v5, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    long-to-int v7, v0

    .line 72
    invoke-static {v7}, Lcom/acecommgroup/aumeoengine/view/ParameterCalculator;->decToHex(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 75
    sget-object v8, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "FREQ:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " SIDE:"

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " AMP:"

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    shr-int/lit8 v2, p0, 0x0

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    shr-int/2addr p0, v4

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    const/4 v5, 0x0

    shr-int/2addr p1, v5

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    shr-long v7, v0, v5

    const-wide/16 v9, 0xff

    and-long/2addr v7, v9

    long-to-int v7, v7

    int-to-byte v7, v7

    shr-long/2addr v0, v4

    and-long/2addr v0, v9

    long-to-int v0, v0

    int-to-byte v0, v0

    const-wide v8, 0x40dfffc000000000L    # 32767.0

    mul-double p2, p2, v8

    .line 86
    invoke-static {p2, p3}, Ljava/lang/Math;->round(D)J

    move-result-wide p2

    long-to-int p2, p2

    shr-int/lit8 p3, p2, 0x0

    and-int/lit16 p3, p3, 0xff

    int-to-byte p3, p3

    shr-int/2addr p2, v4

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    const/16 v1, 0xa

    .line 92
    new-array v1, v1, [B

    const/16 v8, -0xb

    aput-byte v8, v1, v5

    const/4 v8, 0x1

    aput-byte v2, v1, v8

    const/4 v2, 0x2

    aput-byte p0, v1, v2

    const/4 p0, 0x3

    aput-byte p1, v1, p0

    aput-byte v7, v1, v3

    const/4 p0, 0x5

    aput-byte v0, v1, p0

    aput-byte p3, v1, v6

    const/4 p0, 0x7

    aput-byte p2, v1, p0

    aput-byte v5, v1, v4

    const/16 p0, 0x9

    aput-byte v5, v1, p0

    return-object v1
.end method

.method public static decToHex(I)Ljava/lang/String;
    .locals 4

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 113
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    const/4 v1, 0x7

    :goto_0
    if-ltz v1, :cond_0

    and-int/lit8 v2, p0, 0xf

    .line 116
    sget-object v3, Lcom/acecommgroup/aumeoengine/view/ParameterCalculator;->hexDigits:[C

    aget-char v2, v3, v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    shr-int/lit8 p0, p0, 0x4

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 119
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 2

    .line 20
    sget-object p0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "Hello "

    invoke-virtual {p0, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 22
    new-instance p0, Lcom/acecommgroup/aumeoengine/view/ParameterCalculator;

    invoke-direct {p0}, Lcom/acecommgroup/aumeoengine/view/ParameterCalculator;-><init>()V

    const/high16 p0, 0x41a00000    # 20.0f

    const/high16 v0, 0x41a00000    # 20.0f

    :goto_0
    const v1, 0x469c4000    # 20000.0f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_0

    add-float/2addr v0, p0

    goto :goto_0

    :cond_0
    return-void
.end method
