.class public Landroidx/constraintlayout/solver/widgets/LinearGroup;
.super Landroidx/constraintlayout/solver/widgets/ConstraintWidgetContainer;
.source "LinearGroup.java"

# interfaces
.implements Landroidx/constraintlayout/solver/widgets/Helper;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/constraintlayout/solver/widgets/LinearGroup$ContentAlignment;
    }
.end annotation


# instance fields
.field private mAlignment:Landroidx/constraintlayout/solver/widgets/LinearGroup$ContentAlignment;

.field private mConstraintsBuilt:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 49
    invoke-direct {p0}, Landroidx/constraintlayout/solver/widgets/ConstraintWidgetContainer;-><init>()V

    const/4 v0, 0x0

    .line 25
    iput-boolean v0, p0, Landroidx/constraintlayout/solver/widgets/LinearGroup;->mConstraintsBuilt:Z

    .line 44
    sget-object v0, Landroidx/constraintlayout/solver/widgets/LinearGroup$ContentAlignment;->MIDDLE:Landroidx/constraintlayout/solver/widgets/LinearGroup$ContentAlignment;

    iput-object v0, p0, Landroidx/constraintlayout/solver/widgets/LinearGroup;->mAlignment:Landroidx/constraintlayout/solver/widgets/LinearGroup$ContentAlignment;

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 68
    invoke-direct {p0, p1, p2}, Landroidx/constraintlayout/solver/widgets/ConstraintWidgetContainer;-><init>(II)V

    const/4 p1, 0x0

    .line 25
    iput-boolean p1, p0, Landroidx/constraintlayout/solver/widgets/LinearGroup;->mConstraintsBuilt:Z

    .line 44
    sget-object p1, Landroidx/constraintlayout/solver/widgets/LinearGroup$ContentAlignment;->MIDDLE:Landroidx/constraintlayout/solver/widgets/LinearGroup$ContentAlignment;

    iput-object p1, p0, Landroidx/constraintlayout/solver/widgets/LinearGroup;->mAlignment:Landroidx/constraintlayout/solver/widgets/LinearGroup$ContentAlignment;

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 0

    .line 59
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/constraintlayout/solver/widgets/ConstraintWidgetContainer;-><init>(IIII)V

    const/4 p1, 0x0

    .line 25
    iput-boolean p1, p0, Landroidx/constraintlayout/solver/widgets/LinearGroup;->mConstraintsBuilt:Z

    .line 44
    sget-object p1, Landroidx/constraintlayout/solver/widgets/LinearGroup$ContentAlignment;->MIDDLE:Landroidx/constraintlayout/solver/widgets/LinearGroup$ContentAlignment;

    iput-object p1, p0, Landroidx/constraintlayout/solver/widgets/LinearGroup;->mAlignment:Landroidx/constraintlayout/solver/widgets/LinearGroup$ContentAlignment;

    return-void
.end method


# virtual methods
.method public add(Landroidx/constraintlayout/solver/widgets/ConstraintWidget;)V
    .locals 0

    .line 35
    invoke-super {p0, p1}, Landroidx/constraintlayout/solver/widgets/ConstraintWidgetContainer;->add(Landroidx/constraintlayout/solver/widgets/ConstraintWidget;)V

    const/4 p1, 0x0

    .line 36
    iput-boolean p1, p0, Landroidx/constraintlayout/solver/widgets/LinearGroup;->mConstraintsBuilt:Z

    return-void
.end method

.method public buildConstraints()V
    .locals 7

    .line 72
    iget-boolean v0, p0, Landroidx/constraintlayout/solver/widgets/LinearGroup;->mConstraintsBuilt:Z

    if-eqz v0, :cond_0

    return-void

    .line 75
    :cond_0
    iget-object v0, p0, Landroidx/constraintlayout/solver/widgets/LinearGroup;->mChildren:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_3

    .line 77
    iget-object v0, p0, Landroidx/constraintlayout/solver/widgets/LinearGroup;->mChildren:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    move-object v3, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 78
    iget-object v4, p0, Landroidx/constraintlayout/solver/widgets/LinearGroup;->mChildren:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/constraintlayout/solver/widgets/ConstraintWidget;

    if-eq v3, p0, :cond_1

    .line 80
    sget-object v5, Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;->LEFT:Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;

    sget-object v6, Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;->RIGHT:Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;

    invoke-virtual {v4, v5, v3, v6}, Landroidx/constraintlayout/solver/widgets/ConstraintWidget;->connect(Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;Landroidx/constraintlayout/solver/widgets/ConstraintWidget;Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;)V

    .line 81
    sget-object v5, Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;->RIGHT:Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;

    sget-object v6, Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;->LEFT:Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;

    invoke-virtual {v3, v5, v4, v6}, Landroidx/constraintlayout/solver/widgets/ConstraintWidget;->connect(Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;Landroidx/constraintlayout/solver/widgets/ConstraintWidget;Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;)V

    goto :goto_1

    .line 83
    :cond_1
    sget-object v5, Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;->LEFT:Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;

    sget-object v6, Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;->LEFT:Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;

    invoke-virtual {v4, v5, v3, v6, v1}, Landroidx/constraintlayout/solver/widgets/ConstraintWidget;->connect(Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;Landroidx/constraintlayout/solver/widgets/ConstraintWidget;Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;I)V

    .line 86
    :goto_1
    sget-object v3, Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;->TOP:Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;

    sget-object v5, Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;->TOP:Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;

    invoke-virtual {v4, v3, p0, v5}, Landroidx/constraintlayout/solver/widgets/ConstraintWidget;->connect(Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;Landroidx/constraintlayout/solver/widgets/ConstraintWidget;Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;)V

    .line 87
    sget-object v3, Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;->BOTTOM:Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;

    sget-object v5, Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;->BOTTOM:Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;

    invoke-virtual {v4, v3, p0, v5}, Landroidx/constraintlayout/solver/widgets/ConstraintWidget;->connect(Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;Landroidx/constraintlayout/solver/widgets/ConstraintWidget;Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;)V

    add-int/lit8 v2, v2, 0x1

    move-object v3, v4

    goto :goto_0

    :cond_2
    if-eq v3, p0, :cond_3

    .line 91
    sget-object v0, Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;->RIGHT:Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;

    sget-object v2, Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;->RIGHT:Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;

    invoke-virtual {v3, v0, p0, v2, v1}, Landroidx/constraintlayout/solver/widgets/ConstraintWidget;->connect(Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;Landroidx/constraintlayout/solver/widgets/ConstraintWidget;Landroidx/constraintlayout/solver/widgets/ConstraintAnchor$Type;I)V

    :cond_3
    const/4 v0, 0x1

    .line 95
    iput-boolean v0, p0, Landroidx/constraintlayout/solver/widgets/LinearGroup;->mConstraintsBuilt:Z

    return-void
.end method

.method public layout()V
    .locals 0

    .line 101
    invoke-virtual {p0}, Landroidx/constraintlayout/solver/widgets/LinearGroup;->buildConstraints()V

    .line 102
    invoke-super {p0}, Landroidx/constraintlayout/solver/widgets/ConstraintWidgetContainer;->layout()V

    return-void
.end method

.method public removeAllIds()V
    .locals 1

    .line 29
    invoke-virtual {p0}, Landroidx/constraintlayout/solver/widgets/LinearGroup;->removeAllChildren()V

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Landroidx/constraintlayout/solver/widgets/LinearGroup;->mConstraintsBuilt:Z

    return-void
.end method
