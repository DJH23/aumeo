.class Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$4;
.super Ljava/lang/Object;
.source "FilterCalculatorV2.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->calculate()Ljava/util/ArrayList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "[D>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;


# direct methods
.method constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;)V
    .locals 0

    .line 784
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$4;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 784
    check-cast p1, [D

    check-cast p2, [D

    invoke-virtual {p0, p1, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2$4;->compare([D[D)I

    move-result p1

    return p1
.end method

.method public compare([D[D)I
    .locals 6

    const/4 v0, 0x2

    .line 788
    aget-wide v1, p1, v0

    aget-wide v3, p2, v0

    sub-double/2addr v1, v3

    const-wide/16 v3, 0x0

    cmpl-double v5, v1, v3

    if-lez v5, :cond_0

    const/4 p1, 0x1

    return p1

    .line 790
    :cond_0
    aget-wide v1, p1, v0

    aget-wide p1, p2, v0

    sub-double/2addr v1, p1

    cmpg-double p1, v1, v3

    if-gez p1, :cond_1

    const/4 p1, -0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method
