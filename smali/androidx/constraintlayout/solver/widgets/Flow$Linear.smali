.class Landroidx/constraintlayout/solver/widgets/Flow$Linear;
.super Ljava/lang/Object;
.source "Flow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/constraintlayout/solver/widgets/Flow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Linear"
.end annotation


# instance fields
.field mOwner:Landroidx/constraintlayout/solver/widgets/ConstraintWidget;

.field mWidgets:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/constraintlayout/solver/widgets/ConstraintWidget;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Landroidx/constraintlayout/solver/widgets/Flow;


# direct methods
.method constructor <init>(Landroidx/constraintlayout/solver/widgets/Flow;)V
    .locals 0

    .line 39
    iput-object p1, p0, Landroidx/constraintlayout/solver/widgets/Flow$Linear;->this$0:Landroidx/constraintlayout/solver/widgets/Flow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/constraintlayout/solver/widgets/Flow$Linear;->mWidgets:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public apply()V
    .locals 0

    return-void
.end method
