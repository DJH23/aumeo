.class public Lcom/acecommgroup/aumeocsrcompanionapp/MainApplication;
.super Landroid/app/Application;
.source "MainApplication.java"


# instance fields
.field private mRequestQueue:Lcom/android/volley/RequestQueue;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method


# virtual methods
.method public getRequestQueue(Landroid/content/Context;)Lcom/android/volley/RequestQueue;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainApplication;->mRequestQueue:Lcom/android/volley/RequestQueue;

    if-nez v0, :cond_0

    .line 28
    invoke-static {p1}, Lcom/android/volley/toolbox/Volley;->newRequestQueue(Landroid/content/Context;)Lcom/android/volley/RequestQueue;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainApplication;->mRequestQueue:Lcom/android/volley/RequestQueue;

    .line 30
    :cond_0
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/MainApplication;->mRequestQueue:Lcom/android/volley/RequestQueue;

    return-object p1
.end method

.method public onCreate()V
    .locals 0

    .line 17
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    return-void
.end method
