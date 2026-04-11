.class public Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;
.super Ljava/lang/Object;
.source "FilterCalculatorV2.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;
    }
.end annotation


# static fields
.field static LOG_TAG:Ljava/lang/String; = "FilterCalculatorV2"


# instance fields
.field private desiredResponse:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field

.field private desiredResponseCharacteristic:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private filters:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;",
            ">;"
        }
    .end annotation
.end field

.field private frequencies:[D

.field private hpDesired:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field

.field private maxFilterGain:F

.field private numberOfPoints:I

.field private samplingRate:I

.field private suppressRatio:[F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>()V
    .locals 3

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x41400000    # 12.0f

    .line 26
    iput v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->maxFilterGain:F

    const/16 v0, 0x8

    .line 28
    new-array v1, v0, [F

    iput-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->suppressRatio:[F

    .line 103
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->desiredResponse:Ljava/util/ArrayList;

    .line 104
    new-array v0, v0, [D

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->frequencies:[D

    const/16 v0, 0xc9

    .line 105
    iput v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->numberOfPoints:I

    const v0, 0xac44

    .line 106
    iput v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->samplingRate:I

    .line 107
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    .line 108
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->desiredResponseCharacteristic:Ljava/util/Hashtable;

    .line 111
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->init()V

    .line 112
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->suppressRatio:[F

    const/high16 v1, 0x40400000    # 3.0f

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 113
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->suppressRatio:[F

    const/4 v2, 0x1

    aput v1, v0, v2

    .line 114
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->suppressRatio:[F

    const/4 v2, 0x2

    aput v1, v0, v2

    .line 115
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->suppressRatio:[F

    const/4 v2, 0x3

    aput v1, v0, v2

    .line 116
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->suppressRatio:[F

    const/4 v2, 0x4

    aput v1, v0, v2

    .line 117
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->suppressRatio:[F

    const/4 v2, 0x5

    aput v1, v0, v2

    .line 118
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->suppressRatio:[F

    const/4 v2, 0x6

    aput v1, v0, v2

    .line 119
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->suppressRatio:[F

    const/4 v2, 0x7

    aput v1, v0, v2

    .line 120
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    return-void

    nop

    :array_0
    .array-data 8
        0x405f400000000000L    # 125.0
        0x406f400000000000L    # 250.0
        0x407f400000000000L    # 500.0
        0x408f400000000000L    # 1000.0
        0x409f400000000000L    # 2000.0
        0x40af400000000000L    # 4000.0
        0x40bf400000000000L    # 8000.0
        0x40c86a0000000000L    # 12500.0
    .end array-data
.end method

.method private calculate()Ljava/util/ArrayList;
    .locals 37
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;",
            ">;"
        }
    .end annotation

    move-object/from16 v12, p0

    .line 733
    invoke-direct/range {p0 .. p0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->getDesiredResponse()V

    .line 736
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    .line 738
    invoke-direct/range {p0 .. p0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->findSuitableFilterByTrial()V

    .line 743
    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    rsub-int/lit8 v13, v0, 0xa

    const/4 v15, 0x0

    :goto_0
    if-ge v15, v13, :cond_5

    .line 746
    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-direct {v12, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->calculateResponsesForCurrentFilterSet(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v0

    .line 748
    invoke-direct {v12, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->findMajorDiffPoints(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v10

    const/16 v0, 0x9

    .line 752
    new-array v11, v0, [D

    fill-array-data v11, :array_0

    const/4 v0, 0x6

    .line 753
    new-array v9, v0, [D

    fill-array-data v9, :array_1

    .line 755
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 757
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_4

    .line 759
    array-length v8, v9

    const/4 v6, 0x0

    :goto_1
    const/16 v16, 0x3

    const/16 v17, 0x4

    if-ge v6, v8, :cond_3

    aget-wide v18, v9, v6

    .line 760
    array-length v4, v11

    const/4 v5, 0x0

    :goto_2
    if-ge v5, v4, :cond_2

    aget-wide v20, v11, v5

    .line 762
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    .line 763
    :goto_3
    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v3, v0, :cond_0

    .line 766
    new-instance v1, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v22

    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v24

    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$400(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)Ljava/lang/String;

    move-result-object v26

    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v27

    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$500(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)Ljava/lang/String;

    move-result-object v29

    const-wide/16 v30, 0x0

    move-object v0, v1

    move-object v14, v1

    move-object/from16 v1, p0

    move-object/from16 v32, v2

    move/from16 v33, v3

    move-wide/from16 v2, v22

    move/from16 v22, v4

    move/from16 v23, v5

    move-wide/from16 v4, v24

    move/from16 v24, v6

    move-object/from16 v6, v26

    move-object/from16 v34, v7

    move/from16 v25, v8

    move-wide/from16 v7, v27

    move-object/from16 v26, v9

    move-object/from16 v9, v29

    move-object/from16 v27, v11

    move/from16 v35, v13

    move-object v13, v10

    move-wide/from16 v10, v30

    invoke-direct/range {v0 .. v11}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;DDLjava/lang/String;DLjava/lang/String;D)V

    move-object/from16 v10, v32

    .line 767
    invoke-virtual {v10, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v33, 0x1

    move-object v2, v10

    move-object v10, v13

    move/from16 v4, v22

    move/from16 v5, v23

    move/from16 v6, v24

    move/from16 v8, v25

    move-object/from16 v9, v26

    move-object/from16 v11, v27

    move-object/from16 v7, v34

    move/from16 v13, v35

    goto/16 :goto_3

    :cond_0
    move/from16 v22, v4

    move/from16 v23, v5

    move/from16 v24, v6

    move-object/from16 v34, v7

    move/from16 v25, v8

    move-object/from16 v26, v9

    move-object/from16 v27, v11

    move/from16 v35, v13

    const/4 v0, 0x0

    move-object v13, v10

    move-object v10, v2

    .line 769
    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [D

    const/4 v14, 0x1

    aget-wide v0, v1, v14

    mul-double v0, v0, v20

    .line 770
    iget v2, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->maxFilterGain:F

    float-to-double v2, v2

    cmpl-double v4, v0, v2

    if-lez v4, :cond_1

    .line 771
    iget v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->maxFilterGain:F

    float-to-double v0, v0

    :cond_1
    move-wide/from16 v28, v0

    .line 773
    new-instance v11, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    const/4 v0, 0x0

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [D

    const/16 v30, 0x2

    aget-wide v2, v1, v30

    const-string v6, "p"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "filter"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-wide/16 v32, 0x0

    move-object v0, v11

    move-object/from16 v1, p0

    move-wide/from16 v4, v28

    move-wide/from16 v7, v18

    move-object v14, v10

    move/from16 v36, v15

    move-object v15, v11

    move-wide/from16 v10, v32

    invoke-direct/range {v0 .. v11}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;DDLjava/lang/String;DLjava/lang/String;D)V

    .line 774
    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 776
    invoke-direct {v12, v14}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->calculateResponsesForCurrentFilterSet(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v0

    .line 777
    invoke-direct {v12, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->calculateScoreResponseVsDesired(Ljava/util/ArrayList;)D

    move-result-wide v0

    const/4 v2, 0x5

    .line 779
    new-array v2, v2, [D

    const/4 v3, 0x0

    aput-wide v18, v2, v3

    const/4 v4, 0x1

    aput-wide v20, v2, v4

    aput-wide v0, v2, v30

    aput-wide v28, v2, v16

    invoke-virtual {v13, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [D

    aget-wide v3, v0, v30

    aput-wide v3, v2, v17

    move-object/from16 v0, v34

    .line 780
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v23, 0x1

    move-object v7, v0

    move-object v10, v13

    move/from16 v4, v22

    move/from16 v6, v24

    move/from16 v8, v25

    move-object/from16 v9, v26

    move-object/from16 v11, v27

    move/from16 v13, v35

    move/from16 v15, v36

    goto/16 :goto_2

    :cond_2
    move/from16 v24, v6

    move-object v0, v7

    move/from16 v25, v8

    move-object/from16 v26, v9

    move-object/from16 v27, v11

    move/from16 v35, v13

    move/from16 v36, v15

    move-object v13, v10

    add-int/lit8 v6, v24, 0x1

    move/from16 v13, v35

    goto/16 :goto_1

    :cond_3
    move-object v0, v7

    move/from16 v35, v13

    move/from16 v36, v15

    .line 784
    new-instance v1, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$4;

    invoke-direct {v1, v12}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$4;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 800
    new-instance v13, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    const/4 v14, 0x0

    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [D

    aget-wide v2, v1, v17

    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [D

    aget-wide v4, v1, v16

    const-string v6, "p"

    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [D

    aget-wide v7, v0, v14

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "filter"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-wide/16 v10, 0x0

    move-object v0, v13

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v11}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;DDLjava/lang/String;DLjava/lang/String;D)V

    .line 801
    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_4
    move/from16 v35, v13

    const/4 v14, 0x0

    .line 804
    new-instance v13, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    const-wide v2, 0x406f400000000000L    # 250.0

    const-wide/16 v4, 0x0

    const-string v6, "p"

    const-wide v7, 0x3ff68f5c28f5c28fL    # 1.41

    const-string v9, "filterEmpty"

    const-wide/16 v10, 0x0

    move-object v0, v13

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v11}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;DDLjava/lang/String;DLjava/lang/String;D)V

    .line 805
    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_4
    add-int/lit8 v15, v15, 0x1

    move/from16 v13, v35

    goto/16 :goto_0

    .line 809
    :cond_5
    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    return-object v0

    :array_0
    .array-data 8
        0x3fe0000000000000L    # 0.5
        0x3fe3333333333333L    # 0.6
        0x3fe6666666666666L    # 0.7
        0x3fe999999999999aL    # 0.8
        0x3feccccccccccccdL    # 0.9
        0x3ff0000000000000L    # 1.0
        0x3ff199999999999aL    # 1.1
        0x3ff3333333333333L    # 1.2
        0x3ff4cccccccccccdL    # 1.3
    .end array-data

    :array_1
    .array-data 8
        0x3fe999999999999aL    # 0.8
        0x3ff0000000000000L    # 1.0
        0x3ff8000000000000L    # 1.5
        0x4000000000000000L    # 2.0
        0x4008000000000000L    # 3.0
        0x4010000000000000L    # 4.0
    .end array-data
.end method

.method private calculateDiffResponseVsDesired(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Double;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 128
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 129
    :goto_0
    iget v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->numberOfPoints:I

    if-ge v1, v2, :cond_0

    .line 131
    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->desiredResponse:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Double;

    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    sub-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private calculateFrequencyResponse(Ljava/util/Hashtable;I)Ljava/util/ArrayList;
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;I)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p1

    move/from16 v1, p2

    .line 491
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const-string v3, "b0"

    .line 493
    invoke-virtual {v0, v3}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    const-string v5, "b1"

    .line 494
    invoke-virtual {v0, v5}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Double;

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    const-string v7, "b2"

    .line 495
    invoke-virtual {v0, v7}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Double;

    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    const-string v9, "a1"

    .line 496
    invoke-virtual {v0, v9}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Double;

    invoke-virtual {v9}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    const-string v11, "a2"

    .line 497
    invoke-virtual {v0, v11}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v11

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v1, :cond_0

    int-to-double v13, v0

    const-wide v15, 0x400921fb54442d18L    # Math.PI

    move-wide/from16 v17, v11

    int-to-double v11, v1

    .line 500
    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v15, v11

    invoke-static {v13, v14}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v13, v13, v15

    .line 501
    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    mul-double v11, v11, v5

    add-double/2addr v11, v3

    const-wide/high16 v15, 0x4000000000000000L    # 2.0

    mul-double v15, v15, v13

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v19

    mul-double v19, v19, v7

    add-double v11, v11, v19

    .line 502
    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v19

    mul-double v19, v19, v5

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->sin(D)D

    move-result-wide v21

    mul-double v21, v21, v7

    add-double v19, v19, v21

    const-wide/high16 v21, 0x3ff0000000000000L    # 1.0

    .line 503
    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v23

    mul-double v23, v23, v9

    add-double v23, v23, v21

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->cos(D)D

    move-result-wide v21

    mul-double v21, v21, v17

    add-double v23, v23, v21

    .line 504
    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    mul-double v13, v13, v9

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->sin(D)D

    move-result-wide v15

    mul-double v15, v15, v17

    add-double/2addr v13, v15

    mul-double v11, v11, v11

    mul-double v19, v19, v19

    add-double v11, v11, v19

    mul-double v23, v23, v23

    mul-double v13, v13, v13

    add-double v23, v23, v13

    div-double v11, v11, v23

    .line 505
    invoke-static {v11, v12}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v11

    move-object/from16 v13, p0

    .line 506
    invoke-direct {v13, v11, v12}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->linearToDb(D)D

    move-result-wide v11

    .line 507
    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    move-wide/from16 v11, v17

    goto :goto_0

    :cond_0
    move-object/from16 v13, p0

    return-object v2
.end method

.method private calculateResponsesForCurrentFilterSet(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    .line 594
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    const/4 v14, 0x0

    const/4 v0, 0x0

    .line 595
    :goto_0
    iget v1, v11, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->numberOfPoints:I

    if-ge v0, v1, :cond_0

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    .line 596
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v15, 0x0

    .line 601
    :goto_1
    invoke-virtual/range {p1 .. p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v15, v0, :cond_4

    .line 604
    invoke-virtual {v12, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$400(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "l"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 605
    invoke-virtual {v12, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v1

    const-wide/16 v3, 0x0

    invoke-virtual {v12, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v5

    iget v0, v11, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->samplingRate:I

    int-to-double v7, v0

    invoke-virtual {v12, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v9

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v10}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->getLowShelfFilterParameters(DDDDD)Ljava/util/Hashtable;

    move-result-object v0

    goto :goto_2

    .line 606
    :cond_1
    invoke-virtual {v12, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$400(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "h"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 607
    invoke-virtual {v12, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v1

    const-wide/16 v3, 0x0

    invoke-virtual {v12, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v5

    iget v0, v11, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->samplingRate:I

    int-to-double v7, v0

    invoke-virtual {v12, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v9

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v10}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->getHighShelfFilterParameters(DDDDD)Ljava/util/Hashtable;

    move-result-object v0

    goto :goto_2

    .line 609
    :cond_2
    invoke-virtual {v12, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v1

    const-wide/16 v3, 0x0

    invoke-virtual {v12, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v5

    iget v0, v11, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->samplingRate:I

    int-to-double v7, v0

    invoke-virtual {v12, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v9

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v10}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->getPeakingParameters(DDDDD)Ljava/util/Hashtable;

    move-result-object v0

    .line 612
    :goto_2
    iget v1, v11, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->numberOfPoints:I

    invoke-direct {v11, v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->calculateFrequencyResponse(Ljava/util/Hashtable;I)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x0

    .line 615
    :goto_3
    iget v2, v11, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->numberOfPoints:I

    if-ge v1, v2, :cond_3

    .line 616
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-direct {v11, v2, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->dBToLinear(D)D

    move-result-wide v2

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Double;

    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    mul-double v2, v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v13, v1, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_3
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_1

    .line 621
    :cond_4
    :goto_4
    iget v0, v11, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->numberOfPoints:I

    if-ge v14, v0, :cond_5

    .line 622
    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-direct {v11, v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->linearToDb(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {v13, v14, v0}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    :cond_5
    return-object v13
.end method

.method private calculateScoreResponseVsDesired(Ljava/util/ArrayList;)D
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Double;",
            ">;)D"
        }
    .end annotation

    .line 151
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->desiredResponse:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-direct {p0, v1, v0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->calculateScoreResponseVsDesiredWithRange(IILjava/util/ArrayList;)D

    move-result-wide v0

    return-wide v0
.end method

.method private calculateScoreResponseVsDesiredWithRange(IILjava/util/ArrayList;)D
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Double;",
            ">;)D"
        }
    .end annotation

    const-wide/16 v0, 0x0

    :goto_0
    if-gt p1, p2, :cond_0

    .line 143
    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->desiredResponse:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Double;

    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    sub-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    add-double/2addr v0, v2

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method private dBToLinear(D)D
    .locals 2

    const-wide/high16 v0, 0x4034000000000000L    # 20.0

    div-double/2addr p1, v0

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    .line 535
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p1

    return-wide p1
.end method

.method private findMajorDiffPoints(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Double;",
            ">;)",
            "Ljava/util/ArrayList<",
            "[D>;"
        }
    .end annotation

    .line 540
    invoke-direct {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->calculateDiffResponseVsDesired(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p1

    const/4 v0, 0x0

    .line 545
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    .line 550
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 553
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v4, 0x0

    move-wide v6, v4

    move-wide v4, v1

    const/4 v1, 0x0

    .line 557
    :goto_0
    iget v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->numberOfPoints:I

    if-ge v1, v2, :cond_3

    .line 559
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v8

    const/4 v2, 0x1

    cmpl-double v10, v8, v4

    if-lez v10, :cond_0

    const/4 v8, 0x1

    goto :goto_1

    :cond_0
    const/4 v8, 0x0

    .line 562
    :goto_1
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Double;

    invoke-virtual {v9}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    cmpg-double v11, v9, v4

    if-gez v11, :cond_1

    const/4 v8, -0x1

    :cond_1
    if-le v1, v2, :cond_2

    int-to-double v4, v8

    cmpl-double v9, v4, v6

    if-eqz v9, :cond_2

    const/4 v4, 0x3

    .line 566
    new-array v4, v4, [D

    int-to-double v5, v1

    aput-wide v5, v4, v0

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Double;

    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    aput-wide v9, v4, v2

    const/4 v2, 0x2

    iget v7, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->numberOfPoints:I

    int-to-double v9, v7

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v5, v9

    iget v7, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->samplingRate:I

    int-to-double v9, v7

    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v9, v11

    mul-double v5, v5, v9

    aput-wide v5, v4, v2

    .line 567
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    int-to-double v6, v8

    .line 571
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 574
    :cond_3
    new-instance p1, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$3;

    invoke-direct {p1, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$3;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;)V

    invoke-static {v3, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v3
.end method

.method private findSuitableFilterByTrial()V
    .locals 32

    move-object/from16 v12, p0

    .line 627
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    const/4 v15, 0x0

    .line 628
    :goto_0
    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v15, v0, :cond_0

    .line 629
    new-instance v10, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v2

    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v4

    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$400(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)Ljava/lang/String;

    move-result-object v6

    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v7

    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$500(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)Ljava/lang/String;

    move-result-object v9

    const-wide/16 v16, 0x0

    move-object v0, v10

    move-object/from16 v1, p0

    move-object v14, v10

    move-wide/from16 v10, v16

    invoke-direct/range {v0 .. v11}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;DDLjava/lang/String;DLjava/lang/String;D)V

    .line 630
    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    :cond_0
    const-wide v0, 0x412e847e00000000L    # 999999.0

    const/16 v2, 0x8

    .line 636
    new-array v14, v2, [D

    fill-array-data v14, :array_0

    const/4 v2, 0x7

    .line 637
    new-array v2, v2, [D

    fill-array-data v2, :array_1

    .line 638
    iget-object v2, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    const/4 v15, 0x0

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v16

    .line 639
    iget-object v2, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    iget-object v3, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/16 v18, 0x1

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v19

    const/4 v2, 0x0

    move-wide v3, v0

    move-object v0, v2

    const/4 v10, 0x0

    .line 640
    :goto_1
    array-length v1, v14

    if-ge v10, v1, :cond_5

    const/4 v11, 0x0

    .line 642
    :goto_2
    array-length v1, v14

    if-ge v11, v1, :cond_4

    const/4 v9, 0x1

    .line 644
    :goto_3
    iget-object v1, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->frequencies:[D

    array-length v1, v1

    if-ge v9, v1, :cond_3

    move-object/from16 v23, v0

    move-object/from16 v24, v2

    move-wide/from16 v21, v3

    move v7, v9

    .line 646
    :goto_4
    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->frequencies:[D

    array-length v0, v0

    if-ge v7, v0, :cond_2

    .line 648
    new-instance v8, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->frequencies:[D

    aget-wide v2, v0, v9

    const-string v6, "l"

    aget-wide v25, v14, v10

    const-string v27, "low"

    const-wide/16 v28, 0x0

    move-object v0, v8

    move-object/from16 v1, p0

    move-wide/from16 v4, v16

    move/from16 v30, v7

    move-object v15, v8

    move-wide/from16 v7, v25

    move/from16 v25, v9

    move-object/from16 v9, v27

    move/from16 v26, v10

    move/from16 v27, v11

    move-wide/from16 v10, v28

    invoke-direct/range {v0 .. v11}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;DDLjava/lang/String;DLjava/lang/String;D)V

    .line 649
    new-instance v10, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->frequencies:[D

    aget-wide v2, v0, v30

    const-string v6, "h"

    aget-wide v7, v14, v27

    const-string v9, "high"

    move-object v0, v10

    move-wide/from16 v4, v19

    move-object/from16 v31, v14

    move-object v14, v10

    move-wide/from16 v10, v28

    invoke-direct/range {v0 .. v11}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;DDLjava/lang/String;DLjava/lang/String;D)V

    .line 650
    invoke-virtual {v13, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 651
    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 652
    invoke-direct {v12, v13}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->calculateResponsesForCurrentFilterSet(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v0

    .line 653
    invoke-direct {v12, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->calculateScoreResponseVsDesired(Ljava/util/ArrayList;)D

    move-result-wide v0

    cmpg-double v2, v0, v21

    if-gez v2, :cond_1

    move-wide/from16 v21, v0

    move-object/from16 v24, v14

    move-object/from16 v23, v15

    .line 659
    :cond_1
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 660
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v7, v30, 0x1

    move/from16 v9, v25

    move/from16 v10, v26

    move/from16 v11, v27

    move-object/from16 v14, v31

    const/4 v15, 0x0

    goto :goto_4

    :cond_2
    move/from16 v25, v9

    move/from16 v26, v10

    move/from16 v27, v11

    move-object/from16 v31, v14

    add-int/lit8 v9, v25, 0x1

    move-wide/from16 v3, v21

    move-object/from16 v0, v23

    move-object/from16 v2, v24

    const/4 v15, 0x0

    goto/16 :goto_3

    :cond_3
    move/from16 v26, v10

    move/from16 v27, v11

    move-object/from16 v31, v14

    add-int/lit8 v11, v27, 0x1

    const/4 v15, 0x0

    goto/16 :goto_2

    :cond_4
    move/from16 v26, v10

    move-object/from16 v31, v14

    add-int/lit8 v10, v26, 0x1

    const/4 v15, 0x0

    goto/16 :goto_1

    .line 665
    :cond_5
    iget-object v1, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 666
    iget-object v1, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    nop

    :array_0
    .array-data 8
        0x3fd999999999999aL    # 0.4
        0x3fe0000000000000L    # 0.5
        0x3fe4cccccccccccdL    # 0.65
        0x3fe999999999999aL    # 0.8
        0x3ff0000000000000L    # 1.0
        0x3ff3333333333333L    # 1.2
        0x3ff6666666666666L    # 1.4
        0x3ffccccccccccccdL    # 1.8
    .end array-data

    :array_1
    .array-data 8
        -0x4000000000000000L    # -2.0
        -0x4010000000000000L    # -1.0
        -0x4020000000000000L    # -0.5
        0x0
        0x3fe0000000000000L    # 0.5
        0x3ff0000000000000L    # 1.0
        0x4000000000000000L    # 2.0
    .end array-data
.end method

.method private findSuitableFilterByTrial(Ljava/lang/String;)V
    .locals 36

    move-object/from16 v12, p0

    move-object/from16 v13, p1

    .line 669
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    const/4 v10, 0x0

    .line 671
    :goto_0
    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v10, v0, :cond_0

    .line 672
    new-instance v11, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v2

    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v4

    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$400(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)Ljava/lang/String;

    move-result-object v6

    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v7

    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$500(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)Ljava/lang/String;

    move-result-object v9

    const-wide/16 v16, 0x0

    move-object v0, v11

    move-object/from16 v1, p0

    move/from16 v18, v10

    move-object v15, v11

    move-wide/from16 v10, v16

    invoke-direct/range {v0 .. v11}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;DDLjava/lang/String;DLjava/lang/String;D)V

    .line 673
    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v18, 0x1

    goto :goto_0

    :cond_0
    const-wide v0, 0x412e847e00000000L    # 999999.0

    .line 676
    new-instance v2, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-direct {v2, v12}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;)V

    const/16 v3, 0x9

    .line 679
    new-array v15, v3, [D

    fill-array-data v15, :array_0

    const-wide/16 v3, 0x0

    const-string v5, ""

    const-string v6, "h"

    .line 685
    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 686
    iget-object v3, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    iget-object v4, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    .line 687
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "high boost-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 688
    iget-object v6, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->desiredResponseCharacteristic:Ljava/util/Hashtable;

    const-string v7, "highTurningPoint"

    invoke-virtual {v6, v7}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 689
    iget-object v7, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->desiredResponse:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    move-object/from16 v16, v5

    move v9, v6

    move v11, v7

    const/4 v10, 0x0

    goto :goto_1

    :cond_1
    const-string v6, "l"

    .line 690
    invoke-virtual {v13, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 691
    iget-object v3, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    const/4 v10, 0x0

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    .line 692
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "low boost-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 694
    iget-object v6, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->desiredResponseCharacteristic:Ljava/util/Hashtable;

    const-string v7, "lowTurningPoint"

    invoke-virtual {v6, v7}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    move-object/from16 v16, v5

    move v11, v6

    const/4 v9, 0x0

    goto :goto_1

    :cond_2
    const/4 v10, 0x0

    move-object/from16 v16, v5

    const/4 v9, 0x0

    const/4 v11, 0x0

    .line 696
    :goto_1
    iget-object v7, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->frequencies:[D

    array-length v8, v7

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v8, :cond_6

    aget-wide v17, v7, v6

    .line 697
    array-length v5, v15

    move-wide/from16 v20, v0

    move-object/from16 v19, v2

    move-wide v0, v3

    const/4 v4, 0x0

    :goto_3
    if-ge v4, v5, :cond_5

    aget-wide v22, v15, v4

    .line 698
    iget v2, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->maxFilterGain:F

    float-to-double v2, v2

    cmpl-double v24, v0, v2

    if-lez v24, :cond_3

    .line 699
    iget v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->maxFilterGain:F

    float-to-double v0, v0

    :cond_3
    move-wide/from16 v24, v0

    .line 701
    new-instance v2, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    const-wide/16 v26, 0x0

    move-object v0, v2

    move-object/from16 v1, p0

    move-object/from16 v28, v2

    move-wide/from16 v2, v17

    move/from16 v30, v4

    move/from16 v29, v5

    move-wide/from16 v4, v24

    move/from16 v31, v6

    move-object/from16 v6, p1

    move-object/from16 v32, v7

    move/from16 v33, v8

    move-wide/from16 v7, v22

    move-object/from16 v34, v15

    move v15, v9

    move-object/from16 v9, v16

    move v13, v11

    const/16 v35, 0x0

    move-wide/from16 v10, v26

    invoke-direct/range {v0 .. v11}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;DDLjava/lang/String;DLjava/lang/String;D)V

    move-object/from16 v0, v28

    .line 702
    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 704
    invoke-direct {v12, v14}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->calculateResponsesForCurrentFilterSet(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v0

    .line 705
    invoke-direct {v12, v15, v13, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->calculateScoreResponseVsDesiredWithRange(IILjava/util/ArrayList;)D

    move-result-wide v26

    cmpg-double v0, v26, v20

    if-gez v0, :cond_4

    .line 709
    new-instance v19, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    const-wide/16 v10, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, p0

    move-wide/from16 v2, v17

    move-wide/from16 v4, v24

    move-object/from16 v6, p1

    move-wide/from16 v7, v22

    move-object/from16 v9, v16

    invoke-direct/range {v0 .. v11}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;DDLjava/lang/String;DLjava/lang/String;D)V

    move-wide/from16 v20, v26

    .line 712
    :cond_4
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v14, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v4, v30, 0x1

    move v11, v13

    move v9, v15

    move-wide/from16 v0, v24

    move/from16 v5, v29

    move/from16 v6, v31

    move-object/from16 v7, v32

    move/from16 v8, v33

    move-object/from16 v15, v34

    const/4 v10, 0x0

    move-object/from16 v13, p1

    goto :goto_3

    :cond_5
    move/from16 v31, v6

    move-object/from16 v32, v7

    move/from16 v33, v8

    move v13, v11

    move-object/from16 v34, v15

    const/16 v35, 0x0

    move v15, v9

    add-int/lit8 v6, v31, 0x1

    move-wide v3, v0

    move-object/from16 v2, v19

    move-wide/from16 v0, v20

    move-object/from16 v15, v34

    const/4 v10, 0x0

    move-object/from16 v13, p1

    goto/16 :goto_2

    .line 716
    :cond_6
    sget-object v3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v5, p1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " best score:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, " boost:"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v0

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, " f0:"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v0

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v0, " q:"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v0

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 718
    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    cmpl-double v6, v0, v3

    if-lez v6, :cond_9

    .line 719
    iget-object v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->filters:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 720
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    const-string v1, "h"

    .line 721
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 722
    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v3

    const-wide/16 v5, 0x0

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v7

    iget v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->samplingRate:I

    int-to-double v9, v0

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v13

    move-object/from16 v0, p0

    move-wide v1, v3

    move-wide v3, v5

    move-wide v5, v7

    move-wide v7, v9

    move-wide v9, v13

    invoke-direct/range {v0 .. v10}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->getHighShelfFilterParameters(DDDDD)Ljava/util/Hashtable;

    move-result-object v0

    goto :goto_4

    :cond_7
    const-string v1, "l"

    .line 723
    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 724
    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v3

    const-wide/16 v5, 0x0

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v7

    iget v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->samplingRate:I

    int-to-double v9, v0

    invoke-static {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v13

    move-object/from16 v0, p0

    move-wide v1, v3

    move-wide v3, v5

    move-wide v5, v7

    move-wide v7, v9

    move-wide v9, v13

    invoke-direct/range {v0 .. v10}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->getLowShelfFilterParameters(DDDDD)Ljava/util/Hashtable;

    move-result-object v0

    .line 726
    :cond_8
    :goto_4
    iget v1, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->numberOfPoints:I

    invoke-direct {v12, v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->calculateFrequencyResponse(Ljava/util/Hashtable;I)Ljava/util/ArrayList;

    :cond_9
    return-void

    nop

    :array_0
    .array-data 8
        0x3fc999999999999aL    # 0.2
        0x3fd3333333333333L    # 0.3
        0x3fd999999999999aL    # 0.4
        0x3fe0000000000000L    # 0.5
        0x3fe4cccccccccccdL    # 0.65
        0x3fe999999999999aL    # 0.8
        0x3ff0000000000000L    # 1.0
        0x3ff3333333333333L    # 1.2
        0x3ff6666666666666L    # 1.4
    .end array-data
.end method

.method private getCommandBytes(DDDDDLjava/lang/String;II)[[B
    .locals 27

    move-object/from16 v0, p11

    const-string v1, "l"

    .line 299
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 301
    invoke-direct/range {p0 .. p10}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->getLowShelfFilterParameters(DDDDD)Ljava/util/Hashtable;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v1, "h"

    .line 302
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 304
    invoke-direct/range {p0 .. p10}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->getHighShelfFilterParameters(DDDDD)Ljava/util/Hashtable;

    move-result-object v0

    goto :goto_0

    .line 307
    :cond_1
    invoke-direct/range {p0 .. p10}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->getPeakingParameters(DDDDD)Ljava/util/Hashtable;

    move-result-object v0

    :goto_0
    const-string v1, "b0"

    .line 310
    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Double;

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    const-string v3, "b1"

    .line 311
    invoke-virtual {v0, v3}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    const-string v5, "b2"

    .line 312
    invoke-virtual {v0, v5}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Double;

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    const-string v7, "a1"

    .line 313
    invoke-virtual {v0, v7}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Double;

    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    const-string v9, "a2"

    .line 314
    invoke-virtual {v0, v9}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    .line 316
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "B0:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v12, "\tB1:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v12, "\tB2:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v12, "\tA1:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v12, "\tA2:"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const-wide/high16 v11, 0x4010000000000000L    # 4.0

    div-double/2addr v1, v11

    div-double/2addr v3, v11

    div-double/2addr v5, v11

    div-double/2addr v7, v11

    div-double/2addr v9, v11

    const-wide/high16 v11, 0x4160000000000000L    # 8388608.0

    mul-double v1, v1, v11

    .line 323
    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    mul-double v3, v3, v11

    .line 324
    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    mul-double v5, v5, v11

    .line 325
    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    mul-double v7, v7, v11

    .line 326
    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    mul-double v9, v9, v11

    .line 327
    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    const-wide/16 v10, 0xff

    and-long v12, v0, v10

    long-to-int v12, v12

    int-to-byte v12, v12

    const/16 v13, 0x8

    shr-long v14, v0, v13

    and-long/2addr v14, v10

    long-to-int v14, v14

    int-to-byte v14, v14

    const/16 v15, 0x10

    shr-long/2addr v0, v15

    and-long/2addr v0, v10

    long-to-int v0, v0

    int-to-byte v0, v0

    move/from16 v16, v14

    and-long v13, v2, v10

    long-to-int v1, v13

    int-to-byte v1, v1

    const/16 v13, 0x8

    shr-long v17, v2, v13

    and-long v13, v17, v10

    long-to-int v13, v13

    int-to-byte v13, v13

    shr-long/2addr v2, v15

    and-long/2addr v2, v10

    long-to-int v2, v2

    int-to-byte v2, v2

    move/from16 v19, v2

    and-long v2, v4, v10

    long-to-int v2, v2

    int-to-byte v2, v2

    const/16 v3, 0x8

    shr-long v17, v4, v3

    move-wide/from16 v20, v4

    and-long v3, v17, v10

    long-to-int v3, v3

    int-to-byte v3, v3

    shr-long v4, v20, v15

    and-long/2addr v4, v10

    long-to-int v4, v4

    int-to-byte v4, v4

    move/from16 v22, v4

    and-long v4, v6, v10

    long-to-int v4, v4

    int-to-byte v4, v4

    const/16 v5, 0x8

    shr-long v17, v6, v5

    move-wide/from16 v23, v6

    and-long v5, v17, v10

    long-to-int v5, v5

    int-to-byte v5, v5

    shr-long v6, v23, v15

    and-long/2addr v6, v10

    long-to-int v6, v6

    int-to-byte v6, v6

    move/from16 v25, v6

    and-long v6, v8, v10

    long-to-int v6, v6

    int-to-byte v6, v6

    const/16 v7, 0x8

    shr-long v17, v8, v7

    move/from16 v26, v6

    and-long v6, v17, v10

    long-to-int v6, v6

    int-to-byte v6, v6

    shr-long v7, v8, v15

    and-long/2addr v7, v10

    long-to-int v7, v7

    int-to-byte v7, v7

    move/from16 v8, p12

    and-int/lit16 v8, v8, 0xff

    int-to-byte v8, v8

    move/from16 v9, p13

    and-int/lit16 v9, v9, 0xff

    int-to-byte v9, v9

    const/4 v10, 0x2

    .line 356
    new-array v11, v10, [[B

    const/16 v14, 0xa

    .line 358
    new-array v15, v14, [B

    const/16 v17, 0x1

    const/16 v18, 0x0

    aput-byte v17, v15, v18

    aput-byte v12, v15, v17

    aput-byte v16, v15, v10

    const/4 v12, 0x3

    aput-byte v0, v15, v12

    const/4 v0, 0x4

    aput-byte v1, v15, v0

    const/4 v1, 0x5

    aput-byte v13, v15, v1

    const/4 v13, 0x6

    aput-byte v19, v15, v13

    const/16 v16, 0x7

    aput-byte v2, v15, v16

    const/16 v2, 0x8

    aput-byte v3, v15, v2

    const/16 v2, 0x9

    aput-byte v22, v15, v2

    aput-object v15, v11, v18

    .line 359
    new-array v2, v14, [B

    aput-byte v10, v2, v18

    aput-byte v8, v2, v17

    aput-byte v9, v2, v10

    aput-byte v18, v2, v12

    aput-byte v4, v2, v0

    aput-byte v5, v2, v1

    aput-byte v25, v2, v13

    aput-byte v26, v2, v16

    const/16 v0, 0x8

    aput-byte v6, v2, v0

    const/16 v0, 0x9

    aput-byte v7, v2, v0

    aput-object v2, v11, v17

    return-object v11
.end method

.method private getDesiredResponse()V
    .locals 20

    move-object/from16 v0, p0

    .line 814
    iget v1, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->samplingRate:I

    int-to-double v1, v1

    iget v3, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->numberOfPoints:I

    int-to-double v3, v3

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v3

    .line 816
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->desiredResponse:Ljava/util/ArrayList;

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 818
    :goto_0
    iget v5, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->numberOfPoints:I

    const/4 v6, 0x1

    if-ge v4, v5, :cond_4

    int-to-double v7, v4

    .line 819
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v1

    .line 822
    iget-object v5, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->frequencies:[D

    aget-wide v9, v5, v3

    cmpg-double v5, v7, v9

    if-gtz v5, :cond_0

    .line 823
    iget-object v5, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Double;

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    .line 824
    iget-object v7, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->desiredResponse:Ljava/util/ArrayList;

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    .line 826
    :cond_0
    iget-object v5, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->frequencies:[D

    iget-object v9, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->frequencies:[D

    array-length v9, v9

    sub-int/2addr v9, v6

    aget-wide v9, v5, v9

    cmpl-double v5, v7, v9

    if-lez v5, :cond_1

    .line 827
    iget-object v5, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    iget-object v7, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    sub-int/2addr v7, v6

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Double;

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v5

    .line 828
    iget-object v7, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->desiredResponse:Ljava/util/ArrayList;

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 831
    :cond_1
    :goto_1
    iget-object v5, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->frequencies:[D

    array-length v5, v5

    if-ge v6, v5, :cond_3

    .line 832
    iget-object v5, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->frequencies:[D

    add-int/lit8 v9, v6, -0x1

    aget-wide v10, v5, v9

    cmpl-double v5, v7, v10

    if-lez v5, :cond_2

    iget-object v5, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->frequencies:[D

    aget-wide v10, v5, v6

    cmpg-double v5, v7, v10

    if-gtz v5, :cond_2

    .line 834
    iget-object v5, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->frequencies:[D

    aget-wide v10, v5, v9

    .line 835
    iget-object v5, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->frequencies:[D

    aget-wide v12, v5, v6

    .line 836
    iget-object v5, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Double;

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v14

    .line 837
    iget-object v5, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Double;

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v16

    sub-double/2addr v12, v10

    sub-double v16, v16, v14

    sub-double v9, v7, v10

    const-wide/high16 v18, 0x3ff0000000000000L    # 1.0

    add-double v12, v12, v18

    div-double/2addr v9, v12

    mul-double v9, v9, v16

    add-double/2addr v14, v9

    .line 842
    iget-object v5, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->desiredResponse:Ljava/util/ArrayList;

    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 846
    :cond_4
    iget-object v4, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    move-wide v4, v3

    const/4 v3, 0x1

    .line 847
    :goto_3
    iget-object v7, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v3, v7, :cond_5

    .line 848
    iget-object v7, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Double;

    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    cmpl-double v9, v7, v4

    if-ltz v9, :cond_5

    .line 853
    iget-object v4, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->desiredResponseCharacteristic:Ljava/util/Hashtable;

    const-string v5, "lowTurningPoint"

    iget-object v9, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->frequencies:[D

    aget-wide v10, v9, v3

    div-double/2addr v10, v1

    invoke-static {v10, v11}, Ljava/lang/Math;->floor(D)D

    move-result-wide v9

    double-to-int v9, v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v4, v5, v9}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    move-wide v4, v7

    goto :goto_3

    .line 858
    :cond_5
    iget-object v3, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    iget-object v4, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    sub-int/2addr v4, v6

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    .line 860
    iget-object v5, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x2

    :goto_4
    if-lez v5, :cond_6

    .line 861
    iget-object v6, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Double;

    invoke-virtual {v6}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    cmpl-double v8, v6, v3

    if-ltz v8, :cond_6

    .line 863
    iget-object v3, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    .line 864
    iget-object v6, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->desiredResponseCharacteristic:Ljava/util/Hashtable;

    const-string v7, "highTurningPoint"

    iget-object v8, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->frequencies:[D

    aget-wide v9, v8, v5

    div-double/2addr v9, v1

    invoke-static {v9, v10}, Ljava/lang/Math;->floor(D)D

    move-result-wide v8

    double-to-int v8, v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v5, v5, -0x1

    goto :goto_4

    .line 869
    :cond_6
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "desired low:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->desiredResponseCharacteristic:Ljava/util/Hashtable;

    const-string v4, "lowTurningPoint"

    invoke-virtual {v3, v4}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " desired high:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->desiredResponseCharacteristic:Ljava/util/Hashtable;

    const-string v4, "highTurningPoint"

    invoke-virtual {v3, v4}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method private getHighShelfFilterParameters(DDDDD)Ljava/util/Hashtable;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(DDDDD)",
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    const-wide/high16 v0, 0x4034000000000000L    # 20.0

    div-double v2, p1, v0

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    .line 420
    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    const-wide v6, 0x401921fb54442d18L    # 6.283185307179586

    mul-double v6, v6, p5

    div-double v6, v6, p7

    .line 422
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    .line 423
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    mul-double v12, p9, v10

    div-double/2addr v8, v12

    div-double v0, p3, v0

    .line 425
    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    add-double v12, v2, v4

    sub-double v4, v2, v4

    mul-double v14, v4, v6

    sub-double v16, v12, v14

    .line 427
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v18

    mul-double v18, v18, v10

    mul-double v18, v18, v8

    add-double v18, v16, v18

    add-double/2addr v14, v12

    .line 428
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v20

    mul-double v20, v20, v10

    mul-double v20, v20, v8

    add-double v20, v14, v20

    mul-double v20, v20, v2

    div-double v20, v20, v18

    const-wide/high16 v22, -0x4000000000000000L    # -2.0

    mul-double v22, v22, v2

    mul-double v12, v12, v6

    add-double v6, v4, v12

    mul-double v22, v22, v6

    div-double v22, v22, v18

    .line 430
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    mul-double v6, v6, v10

    mul-double v6, v6, v8

    sub-double/2addr v14, v6

    mul-double v14, v14, v2

    div-double v14, v14, v18

    sub-double/2addr v4, v12

    mul-double v4, v4, v10

    div-double v4, v4, v18

    .line 433
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    mul-double v2, v2, v10

    mul-double v2, v2, v8

    sub-double v16, v16, v2

    div-double v16, v16, v18

    mul-double v20, v20, v0

    mul-double v22, v22, v0

    mul-double v14, v14, v0

    .line 439
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    const-string v1, "b0"

    .line 440
    invoke-static/range {v20 .. v21}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "b1"

    .line 441
    invoke-static/range {v22 .. v23}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "b2"

    .line 442
    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "a1"

    .line 443
    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "a2"

    .line 444
    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private getLowShelfFilterParameters(DDDDD)Ljava/util/Hashtable;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(DDDDD)",
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    const-wide/high16 v0, 0x4034000000000000L    # 20.0

    div-double v2, p1, v0

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    .line 462
    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    const-wide v6, 0x401921fb54442d18L    # 6.283185307179586

    mul-double v6, v6, p5

    div-double v6, v6, p7

    .line 464
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    .line 465
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    mul-double v12, p9, v10

    div-double/2addr v8, v12

    div-double v0, p3, v0

    .line 467
    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    add-double v12, v2, v4

    sub-double v4, v2, v4

    mul-double v14, v4, v6

    add-double v16, v12, v14

    .line 468
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v18

    mul-double v18, v18, v10

    mul-double v18, v18, v8

    add-double v18, v16, v18

    sub-double v14, v12, v14

    .line 470
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v20

    mul-double v20, v20, v10

    mul-double v20, v20, v8

    add-double v20, v14, v20

    mul-double v20, v20, v2

    div-double v20, v20, v18

    mul-double v22, v2, v10

    mul-double v12, v12, v6

    sub-double v6, v4, v12

    mul-double v22, v22, v6

    div-double v22, v22, v18

    .line 472
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    mul-double v6, v6, v10

    mul-double v6, v6, v8

    sub-double/2addr v14, v6

    mul-double v14, v14, v2

    div-double v14, v14, v18

    add-double/2addr v4, v12

    const-wide/high16 v6, -0x4000000000000000L    # -2.0

    mul-double v4, v4, v6

    div-double v4, v4, v18

    .line 474
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    mul-double v2, v2, v10

    mul-double v2, v2, v8

    sub-double v16, v16, v2

    div-double v16, v16, v18

    mul-double v20, v20, v0

    mul-double v22, v22, v0

    mul-double v14, v14, v0

    .line 480
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    const-string v1, "b0"

    .line 481
    invoke-static/range {v20 .. v21}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "b1"

    .line 482
    invoke-static/range {v22 .. v23}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "b2"

    .line 483
    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "a1"

    .line 484
    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "a2"

    .line 485
    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private getPeakingParameters(DDDDD)Ljava/util/Hashtable;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(DDDDD)",
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    const-wide/high16 v0, 0x4034000000000000L    # 20.0

    div-double v2, p1, v0

    const-wide/high16 v4, 0x4024000000000000L    # 10.0

    .line 377
    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    const-wide v6, 0x401921fb54442d18L    # 6.283185307179586

    mul-double v6, v6, p5

    div-double v6, v6, p7

    .line 379
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    .line 380
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    const-wide/high16 v10, 0x4000000000000000L    # 2.0

    mul-double v12, p9, v10

    div-double/2addr v8, v12

    div-double v12, v8, v2

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    add-double v16, v12, v14

    div-double v0, p3, v0

    .line 384
    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    mul-double v8, v8, v2

    add-double v2, v8, v14

    div-double v2, v2, v16

    mul-double v6, v6, v10

    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    mul-double v6, v6, v4

    div-double v6, v6, v16

    sub-double v4, v14, v8

    div-double v4, v4, v16

    sub-double/2addr v14, v12

    div-double v14, v14, v16

    mul-double v2, v2, v0

    mul-double v8, v6, v0

    mul-double v4, v4, v0

    .line 396
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    const-string v1, "b0"

    .line 397
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "b1"

    .line 398
    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "b2"

    .line 399
    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "a1"

    .line 400
    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "a2"

    .line 401
    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private init()V
    .locals 4

    .line 123
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->desiredResponseCharacteristic:Ljava/util/Hashtable;

    const-string v1, "lowTurningPoint"

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->desiredResponseCharacteristic:Ljava/util/Hashtable;

    const-string v1, "highTurningPoint"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private linearToDb(D)D
    .locals 2

    .line 530
    invoke-static {p1, p2}, Ljava/lang/Math;->log(D)D

    move-result-wide p1

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    div-double/2addr p1, v0

    const-wide/high16 v0, 0x4034000000000000L    # 20.0

    mul-double p1, p1, v0

    return-wide p1
.end method

.method public static main([Ljava/lang/String;)V
    .locals 8

    .line 31
    new-instance p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;

    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;-><init>()V

    .line 34
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    const-string v1, "l125"

    const/4 v2, 0x0

    .line 35
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "l250"

    .line 36
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "l500"

    .line 37
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "l1000"

    .line 38
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "l2000"

    .line 39
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "l4000"

    .line 40
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "l8000"

    .line 41
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "l12500"

    .line 42
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "r125"

    const/high16 v2, 0x425c0000    # 55.0f

    .line 45
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "r250"

    const/high16 v3, 0x42200000    # 40.0f

    .line 46
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "r500"

    const/high16 v4, 0x41b00000    # 22.0f

    .line 47
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v0, v1, v5}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "r1000"

    const/high16 v5, 0x41700000    # 15.0f

    .line 48
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v0, v1, v5}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "r2000"

    const/high16 v5, 0x41900000    # 18.0f

    .line 49
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v0, v1, v5}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "r4000"

    .line 50
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "r8000"

    .line 51
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "r12500"

    .line 52
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->getCommandsFromData(Ljava/util/Hashtable;)Ljava/util/ArrayList;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 66
    :goto_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 68
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    const-string v3, ""

    move-object v4, v3

    const/4 v3, 0x0

    .line 71
    :goto_1
    array-length v5, v2

    if-ge v3, v5, :cond_0

    .line 73
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " 0x%02x"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    aget-byte v7, v2, v3

    invoke-static {v7}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v7

    aput-object v7, v6, v0

    invoke-static {v4, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 75
    :cond_0
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, " ["

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public getCommandsFromData(Ljava/util/Hashtable;)Ljava/util/ArrayList;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;)",
            "Ljava/util/ArrayList<",
            "[B>;"
        }
    .end annotation

    move-object/from16 v14, p0

    move-object/from16 v0, p1

    .line 155
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    const/16 v1, 0x8

    .line 157
    new-array v2, v1, [F

    .line 158
    new-array v3, v1, [F

    .line 165
    new-array v1, v1, [Ljava/lang/String;

    const-string v4, "125"

    const/16 v16, 0x0

    aput-object v4, v1, v16

    const-string v4, "250"

    const/16 v17, 0x1

    aput-object v4, v1, v17

    const-string v4, "500"

    const/4 v5, 0x2

    aput-object v4, v1, v5

    const-string v4, "1000"

    const/4 v6, 0x3

    aput-object v4, v1, v6

    const-string v4, "2000"

    const/4 v6, 0x4

    aput-object v4, v1, v6

    const-string v4, "4000"

    const/4 v6, 0x5

    aput-object v4, v1, v6

    const-string v4, "8000"

    const/4 v6, 0x6

    aput-object v4, v1, v6

    const-string v4, "12500"

    const/4 v6, 0x7

    aput-object v4, v1, v6

    const v4, 0x4479c000    # 999.0f

    const v6, -0x3b864000    # -999.0f

    const/4 v4, 0x0

    const v6, 0x4479c000    # 999.0f

    const v7, -0x3b864000    # -999.0f

    .line 168
    :goto_0
    array-length v8, v1

    if-ge v4, v8, :cond_4

    .line 171
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "l"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v9, v1, v4

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Float;

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v8

    cmpg-float v9, v8, v6

    if-gez v9, :cond_0

    move v6, v8

    :cond_0
    cmpl-float v9, v8, v7

    if-lez v9, :cond_1

    move v7, v8

    .line 175
    :cond_1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "r"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v9, v1, v4

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Float;

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v8

    cmpg-float v9, v8, v6

    if-gez v9, :cond_2

    move v6, v8

    :cond_2
    cmpl-float v9, v8, v7

    if-lez v9, :cond_3

    move v7, v8

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 179
    :cond_4
    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v7, "FilterCalculatorV2. Calculating the filters using the following data. "

    invoke-virtual {v4, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v4, 0x0

    .line 182
    :goto_1
    array-length v7, v1

    if-ge v4, v7, :cond_5

    .line 184
    sget-object v7, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "L:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "l"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v10, v1, v4

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, "  R:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "r"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v10, v1, v4

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_5
    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 187
    :goto_2
    array-length v9, v1

    if-ge v7, v9, :cond_8

    .line 188
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "l"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v10, v1, v7

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Float;

    invoke-virtual {v9}, Ljava/lang/Float;->floatValue()F

    move-result v9

    sub-float/2addr v9, v6

    iget-object v10, v14, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->suppressRatio:[F

    aget v10, v10, v7

    div-float/2addr v9, v10

    aput v9, v2, v7

    .line 189
    aget v9, v2, v7

    cmpl-float v9, v9, v8

    if-lez v9, :cond_6

    .line 190
    aget v8, v2, v7

    .line 192
    :cond_6
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "r"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v10, v1, v7

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Float;

    invoke-virtual {v9}, Ljava/lang/Float;->floatValue()F

    move-result v9

    sub-float/2addr v9, v6

    iget-object v10, v14, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->suppressRatio:[F

    aget v10, v10, v7

    div-float/2addr v9, v10

    aput v9, v3, v7

    .line 193
    aget v9, v3, v7

    cmpl-float v9, v9, v8

    if-lez v9, :cond_7

    .line 194
    aget v8, v3, v7

    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 197
    :cond_8
    iget v0, v14, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->maxFilterGain:F

    cmpl-float v0, v8, v0

    if-lez v0, :cond_9

    iget v0, v14, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->maxFilterGain:F

    goto :goto_3

    :cond_9
    move v0, v8

    :goto_3
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    .line 203
    :goto_4
    array-length v10, v1

    if-ge v6, v10, :cond_c

    .line 204
    aget v10, v2, v6

    sub-float/2addr v10, v8

    add-float/2addr v10, v0

    aput v10, v2, v6

    .line 205
    aget v10, v3, v6

    sub-float/2addr v10, v8

    add-float/2addr v10, v0

    aput v10, v3, v6

    .line 207
    aget v10, v2, v6

    const/high16 v11, 0x3f000000    # 0.5f

    cmpg-float v10, v10, v4

    if-gez v10, :cond_a

    aget v10, v2, v6

    mul-float v10, v10, v11

    aput v10, v2, v6

    .line 208
    :cond_a
    aget v10, v3, v6

    cmpg-float v10, v10, v4

    if-gez v10, :cond_b

    aget v10, v3, v6

    mul-float v10, v10, v11

    aput v10, v3, v6

    .line 211
    :cond_b
    aget v10, v2, v6

    add-float/2addr v7, v10

    .line 212
    aget v10, v3, v6

    add-float/2addr v9, v10

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 215
    :cond_c
    array-length v0, v2

    int-to-float v0, v0

    div-float/2addr v7, v0

    .line 216
    array-length v0, v3

    int-to-float v0, v0

    div-float/2addr v9, v0

    const/4 v0, 0x0

    .line 218
    :goto_5
    array-length v4, v1

    if-ge v0, v4, :cond_d

    .line 220
    aget v4, v2, v0

    sub-float/2addr v4, v7

    aput v4, v2, v0

    .line 221
    aget v4, v3, v0

    sub-float/2addr v4, v9

    aput v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 224
    :cond_d
    invoke-virtual {v14, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->setHearingProfile([F)V

    .line 225
    invoke-direct/range {p0 .. p0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->calculate()Ljava/util/ArrayList;

    move-result-object v13

    .line 226
    invoke-virtual {v14, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->setHearingProfile([F)V

    .line 227
    invoke-direct/range {p0 .. p0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->calculate()Ljava/util/ArrayList;

    move-result-object v12

    const/4 v0, 0x0

    .line 233
    :goto_6
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_e

    .line 235
    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    float-to-double v2, v7

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v4

    int-to-double v10, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v10

    invoke-static {v1, v2, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$002(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;D)D

    .line 236
    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    float-to-double v2, v9

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v4

    int-to-double v10, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v10

    invoke-static {v1, v2, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$002(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;D)D

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 238
    :cond_e
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Average L:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " Average R:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 241
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$1;

    invoke-direct {v0, v14}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;)V

    invoke-static {v13, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 252
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$2;

    invoke-direct {v0, v14}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$2;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;)V

    invoke-static {v12, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 263
    new-instance v0, Ljava/text/DecimalFormat;

    invoke-direct {v0}, Ljava/text/DecimalFormat;-><init>()V

    .line 264
    invoke-virtual {v0, v5}, Ljava/text/DecimalFormat;->setMaximumFractionDigits(I)V

    .line 266
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "LEFT-----------------"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 267
    :goto_7
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_f

    .line 268
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "FILTER "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " f0:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v4}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \t\tbo:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v4}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\t q:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v4}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v4, " \tt:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v4}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$400(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \tgain:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v4}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_7

    .line 270
    :cond_f
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "RIGHT---------------"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 271
    :goto_8
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_10

    .line 272
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "FILTER "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " f0:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v4}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \t\tbo:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v4}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\t q:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v4}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v4, " \tt:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v4}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$400(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \tgain:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v4}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_8

    :cond_10
    const/4 v11, 0x0

    .line 274
    :goto_9
    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v11, v0, :cond_11

    .line 276
    invoke-virtual {v13, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v1

    invoke-virtual {v13, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v3

    invoke-virtual {v13, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v5

    iget v0, v14, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->samplingRate:I

    int-to-double v7, v0

    invoke-virtual {v13, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v9

    invoke-virtual {v13, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$400(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)Ljava/lang/String;

    move-result-object v18

    const/16 v19, 0x0

    move-object/from16 v0, p0

    move/from16 v20, v11

    move-object/from16 v11, v18

    move-object/from16 v21, v12

    move/from16 v12, v20

    move-object v14, v13

    move/from16 v13, v19

    invoke-direct/range {v0 .. v13}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->getCommandBytes(DDDDDLjava/lang/String;II)[[B

    move-result-object v0

    .line 277
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "(L)Setting Filters FOR: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v3, v20

    invoke-virtual {v14, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v4}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v4, "Hz Boost: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v4}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v4, " Q:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v4}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v4, " LG:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v4}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 278
    aget-object v1, v0, v16

    invoke-virtual {v15, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 279
    aget-object v0, v0, v17

    invoke-virtual {v15, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v3, 0x1

    move-object v13, v14

    move-object/from16 v12, v21

    move-object/from16 v14, p0

    goto/16 :goto_9

    :cond_11
    move-object/from16 v21, v12

    const/4 v14, 0x0

    .line 281
    :goto_a
    invoke-virtual/range {v21 .. v21}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v14, v0, :cond_12

    move-object/from16 v13, v21

    .line 283
    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v1

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v3

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v5

    move-object/from16 v12, p0

    iget v0, v12, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->samplingRate:I

    int-to-double v7, v0

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v9

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$400(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)Ljava/lang/String;

    move-result-object v11

    const/16 v18, 0x1

    move-object/from16 v0, p0

    move v12, v14

    move-object/from16 v22, v15

    move-object v15, v13

    move/from16 v13, v18

    invoke-direct/range {v0 .. v13}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->getCommandBytes(DDDDDLjava/lang/String;II)[[B

    move-result-object v0

    .line 284
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "(R)Setting Filters FOR: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v3}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v3, "Hz Boost: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v3}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v3, " Q:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v3}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v3, " LG:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-static {v3}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 285
    aget-object v1, v0, v16

    move-object/from16 v2, v22

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 286
    aget-object v0, v0, v17

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v21, v15

    move-object v15, v2

    goto/16 :goto_a

    :cond_12
    move-object v2, v15

    .line 293
    invoke-static {}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getSaveFilterCommand()[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v2
.end method

.method public setHearingProfile([F)V
    .locals 3

    .line 514
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 515
    aget v1, p1, v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    .line 516
    aget v1, p1, v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x2

    .line 517
    aget v1, p1, v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x3

    .line 518
    aget v1, p1, v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x4

    .line 519
    aget v1, p1, v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x5

    .line 520
    aget v1, p1, v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x6

    .line 521
    aget v1, p1, v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x7

    .line 522
    aget p1, p1, v1

    float-to-double v1, p1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 524
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 525
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->hpDesired:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
