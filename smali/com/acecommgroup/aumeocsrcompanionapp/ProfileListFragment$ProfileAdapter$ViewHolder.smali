.class public Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "ProfileListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ViewHolder"
.end annotation


# instance fields
.field dateTextView:Landroid/widget/TextView;

.field nameTextView:Landroid/widget/TextView;

.field syncTextView:Landroid/widget/TextView;

.field final synthetic this$1:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;


# direct methods
.method public constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;Landroid/view/View;)V
    .locals 0

    .line 501
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter$ViewHolder;->this$1:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const p1, 0x7f09011e

    .line 502
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter$ViewHolder;->nameTextView:Landroid/widget/TextView;

    const p1, 0x7f090115

    .line 503
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter$ViewHolder;->dateTextView:Landroid/widget/TextView;

    const p1, 0x7f090123

    .line 504
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter$ViewHolder;->syncTextView:Landroid/widget/TextView;

    return-void
.end method
