.class public Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;
.super Ljava/lang/Object;
.source "FilterCalculatorV2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Filter"
.end annotation


# instance fields
.field private boost:D

.field private f0:D

.field private filterName:Ljava/lang/String;

.field private linearGain:D

.field private q:D

.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;

.field private type:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;DDLjava/lang/String;DLjava/lang/String;D)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    iput-wide p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->f0:D

    .line 84
    iput-wide p4, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->boost:D

    .line 85
    iput-object p6, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->type:Ljava/lang/String;

    .line 86
    iput-wide p7, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->q:D

    .line 87
    iput-object p9, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->filterName:Ljava/lang/String;

    .line 88
    iput-wide p10, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->linearGain:D

    return-void
.end method

.method static synthetic access$000(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D
    .locals 2

    .line 80
    iget-wide v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->linearGain:D

    return-wide v0
.end method

.method static synthetic access$002(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;D)D
    .locals 0

    .line 80
    iput-wide p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->linearGain:D

    return-wide p1
.end method

.method static synthetic access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D
    .locals 2

    .line 80
    iget-wide v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->boost:D

    return-wide v0
.end method

.method static synthetic access$200(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D
    .locals 2

    .line 80
    iget-wide v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->f0:D

    return-wide v0
.end method

.method static synthetic access$300(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D
    .locals 2

    .line 80
    iget-wide v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->q:D

    return-wide v0
.end method

.method static synthetic access$400(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)Ljava/lang/String;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->type:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)Ljava/lang/String;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->filterName:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 3

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "f0:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->f0:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, " ,boost:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->boost:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, " ,type:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ,q:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->q:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, " ,filterName:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->filterName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " linearGain:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->linearGain:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
