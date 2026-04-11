.class Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$1;
.super Ljava/lang/Object;
.source "FilterCalculatorV2.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->getCommandsFromData(Ljava/util/Hashtable;)Ljava/util/ArrayList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;)V
    .locals 0

    .line 241
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$1;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)I
    .locals 5

    .line 244
    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$000(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-lez v4, :cond_0

    const/4 p1, 0x1

    return p1

    .line 248
    :cond_0
    invoke-static {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide v0

    invoke-static {p2}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)D

    move-result-wide p1

    sub-double/2addr v0, p1

    const-wide/high16 p1, 0x4059000000000000L    # 100.0

    mul-double v0, v0, p1

    double-to-int p1, v0

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 241
    check-cast p1, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    check-cast p2, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;

    invoke-virtual {p0, p1, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$1;->compare(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$Filter;)I

    move-result p1

    return p1
.end method
