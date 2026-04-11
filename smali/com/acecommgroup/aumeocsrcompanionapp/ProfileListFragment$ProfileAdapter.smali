.class public Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;
.super Landroid/widget/ArrayAdapter;
.source "ProfileListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ProfileAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# instance fields
.field private dataset:Lorg/json/JSONArray;

.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;


# direct methods
.method public constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;Landroid/content/Context;Lorg/json/JSONArray;)V
    .locals 0

    .line 407
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    const p1, 0x1090004

    .line 408
    invoke-direct {p0, p2, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    .line 409
    iput-object p3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;->dataset:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 414
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;->dataset:Lorg/json/JSONArray;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 404
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;->getItem(I)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1
.end method

.method public getItem(I)Lorg/json/JSONObject;
    .locals 1

    .line 425
    :try_start_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;->dataset:Lorg/json/JSONArray;

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 427
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 429
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 419
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;->dataset:Lorg/json/JSONArray;

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "profileLocalId"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 6

    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 438
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    invoke-virtual {p2}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p2

    const v1, 0x7f0c003e

    invoke-virtual {p2, v1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 439
    new-instance p3, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter$ViewHolder;

    invoke-direct {p3, p0, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter$ViewHolder;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;Landroid/view/View;)V

    .line 440
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 442
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter$ViewHolder;

    .line 446
    :goto_0
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;->getItem(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "profileLocalId"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 450
    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;

    invoke-static {v3}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;->access$500(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment;)J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-nez v5, :cond_1

    const v0, -0xb45a20

    .line 455
    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    goto :goto_1

    .line 461
    :cond_1
    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 465
    :goto_1
    iget-object v0, p3, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter$ViewHolder;->nameTextView:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;->getItem(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "profileName"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 467
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;->getItem(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "testdate"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 468
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyy-MM-dd HH:mm:ss"

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v2, "gmt"

    .line 469
    invoke-static {v2}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 471
    :try_start_0
    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v0

    .line 473
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 474
    invoke-virtual {v1, v0}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 475
    iget-object v1, p3, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter$ViewHolder;->dateTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 479
    :catch_0
    iget-object v0, p3, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter$ViewHolder;->dateTextView:Landroid/widget/TextView;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 485
    :goto_2
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter;->getItem(I)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "synced"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_2

    .line 487
    iget-object p1, p3, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter$ViewHolder;->syncTextView:Landroid/widget/TextView;

    const p3, 0x7f10007d

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(I)V

    goto :goto_3

    .line 489
    :cond_2
    iget-object p1, p3, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileListFragment$ProfileAdapter$ViewHolder;->syncTextView:Landroid/widget/TextView;

    const p3, 0x7f1000a4

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(I)V

    :goto_3
    return-object p2
.end method
