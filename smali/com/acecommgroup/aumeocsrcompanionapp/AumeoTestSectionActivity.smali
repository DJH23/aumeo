.class public Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "AumeoTestSectionActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/acecommgroup/aumeoengine/view/KnobView$OnValueChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;
    }
.end annotation


# static fields
.field private static final REQUEST_ENABLE_BT:I = 0x3


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

.field private aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

.field private btAddress:Ljava/lang/String;

.field private confirmBt:Landroid/widget/Button;

.field private directionTv:Landroid/widget/TextView;

.field private hintFramelayout:Landroid/view/View;

.field private hintImageView:Landroid/view/View;

.field private hintTextView:Landroid/view/View;

.field private knobSensitivityPeriodMS:J

.field private knowView:Lcom/acecommgroup/aumeoengine/view/KnobView;

.field private lastKnobTouchSentCommand:[B

.field private lastKnobTouchTS:J

.field private mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private final mHandler:Landroid/os/Handler;

.field private profileLocalId:J

.field private progress:Landroid/app/ProgressDialog;

.field soundId:I

.field private toneTv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 57
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 59
    const-class v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->LOG_TAG:Ljava/lang/String;

    .line 63
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->profileLocalId:J

    .line 223
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;

    invoke-direct {v0, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$AppHandler;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->mHandler:Landroid/os/Handler;

    const-string v0, ""

    .line 225
    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->btAddress:Ljava/lang/String;

    const/4 v0, 0x0

    .line 237
    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    .line 238
    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    const-wide/16 v1, -0x1

    .line 240
    iput-wide v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->lastKnobTouchTS:J

    const-wide/16 v1, 0xc8

    .line 241
    iput-wide v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->knobSensitivityPeriodMS:J

    .line 242
    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->lastKnobTouchSentCommand:[B

    .line 245
    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintImageView:Landroid/view/View;

    .line 246
    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintTextView:Landroid/view/View;

    .line 247
    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintFramelayout:Landroid/view/View;

    const/4 v0, 0x0

    .line 251
    iput v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->soundId:I

    return-void
.end method

.method static synthetic access$000(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Ljava/lang/String;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->LOG_TAG:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->dismissProgress()V

    return-void
.end method

.method static synthetic access$1000(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->writeProfileToDevice()V

    return-void
.end method

.method static synthetic access$1100(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Lcom/acecommgroup/aumeoengine/AumeoTestEngine;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Landroid/os/Handler;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;Ljava/lang/String;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->saveProfile(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->playNullSound()V

    return-void
.end method

.method static synthetic access$400(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;Ljava/lang/String;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->handleReadCommand(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Landroid/view/View;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintImageView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$600(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Landroid/view/View;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintTextView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$700(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Landroid/view/View;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintFramelayout:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$800(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    return-object p0
.end method

.method static synthetic access$900(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->updateUI()V

    return-void
.end method

.method private connectDevice(Ljava/lang/String;)V
    .locals 1

    .line 441
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    .line 443
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-virtual {v0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->connect(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method private dbToFactor(F)F
    .locals 4

    const/high16 v0, 0x41a00000    # 20.0f

    div-float/2addr p1, v0

    float-to-double v0, p1

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    .line 808
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method

.method private dismissProgress()V
    .locals 1

    .line 1021
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->progress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    return-void
.end method

.method private factorToDb(F)F
    .locals 4

    float-to-double v0, p1

    .line 812
    invoke-static {v0, v1}, Ljava/lang/Math;->log10(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4034000000000000L    # 20.0

    mul-double v0, v0, v2

    double-to-float p1, v0

    return p1
.end method

.method private handleReadCommand(Ljava/lang/String;)V
    .locals 2

    const-string v0, "VC "

    .line 450
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 452
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v0, "VC "

    const-string v1, ""

    .line 453
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 456
    :try_start_0
    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    .line 457
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {p1, v0, v1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneRatioByHardwareAdjustedRatio(D)D

    move-result-wide v0

    .line 459
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    double-to-float v0, v0

    invoke-virtual {p1, v0}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->ratioToToneGain(F)F

    move-result p1

    .line 460
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v0, p1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->setCurrentTestToneDbGain(F)V

    .line 463
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintFramelayout:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    .line 464
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintImageView:Landroid/view/View;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 465
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintTextView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 466
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintFramelayout:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 470
    :cond_0
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->updateUI()V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method private initAumeoTestEngine()V
    .locals 4

    .line 940
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x11

    if-lt v0, v2, :cond_0

    const-string v0, "audio"

    .line 941
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    const-string v1, "android.media.property.OUTPUT_SAMPLE_RATE"

    .line 942
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.media.property.OUTPUT_FRAMES_PER_BUFFER"

    .line 943
    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-nez v1, :cond_1

    const-string v1, "44100"

    :cond_1
    if-nez v0, :cond_2

    const-string v0, "512"

    .line 947
    :cond_2
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 948
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 950
    new-instance v2, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    const/16 v3, 0x7d

    invoke-direct {v2, p0, v3, v1, v0}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;-><init>(Landroid/content/Context;III)V

    iput-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    .line 961
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 962
    invoke-static {}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getTestBeginCommand()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 964
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "AumeoTestSectionActivity.init ..... "

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 966
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getPlayTestToneCommand()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 969
    new-instance v1, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$9;

    invoke-direct {v1, p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$9;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;Ljava/util/ArrayList;)V

    .line 1009
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private playNullSound()V
    .locals 0

    .line 220
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->initAumeoTestEngine()V

    return-void
.end method

.method private saveProfile(Ljava/lang/String;)V
    .locals 11

    .line 677
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getAllTestToneResultWithTestResultType(I)Ljava/util/Hashtable;

    move-result-object v0

    .line 680
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd HH:mm:ss"

    sget-object v4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v3, "gmt"

    .line 681
    invoke-static {v3}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 682
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 685
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "hearingTestToSend"

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v5}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 687
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "hearingProfileList"

    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v6}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 690
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 691
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    .line 693
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    .line 694
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 697
    :try_start_0
    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v5, v9

    goto :goto_0

    :catch_0
    move-exception v3

    .line 699
    invoke-virtual {v3}, Lorg/json/JSONException;->printStackTrace()V

    .line 702
    :goto_0
    :try_start_1
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v3

    .line 704
    invoke-virtual {v3}, Lorg/json/JSONException;->printStackTrace()V

    move-object v3, v6

    .line 708
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_0

    move-object p1, v2

    :cond_0
    :try_start_2
    const-string v4, "deviceId"

    .line 718
    invoke-static {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getDeviceId(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v7, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v4, "profileLocalId"

    .line 719
    iget-wide v9, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->profileLocalId:J

    invoke-virtual {v7, v4, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v4, "name"

    .line 720
    invoke-virtual {v7, v4, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "isActive"

    .line 721
    invoke-virtual {v7, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v4, "testdate"

    .line 722
    invoke-virtual {v7, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 726
    invoke-virtual {v0}, Ljava/util/Hashtable;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 727
    invoke-virtual {v0, v6}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v7, v6, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    .line 730
    :cond_1
    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    :catch_2
    move-exception v4

    .line 733
    invoke-virtual {v4}, Lorg/json/JSONException;->printStackTrace()V

    :goto_3
    :try_start_3
    const-string v4, "profileLocalId"

    .line 739
    iget-wide v6, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->profileLocalId:J

    invoke-virtual {v8, v4, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v4, "profileName"

    .line 740
    invoke-virtual {v8, v4, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p1, "testdate"

    .line 741
    invoke-virtual {v8, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 744
    invoke-virtual {v0}, Ljava/util/Hashtable;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 745
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "t_"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v2}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v8, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_4

    .line 748
    :cond_2
    invoke-virtual {v3, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_5

    :catch_3
    move-exception p1

    .line 751
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 757
    :goto_5
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v2, "activeProfileId"

    .line 759
    iget-wide v6, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->profileLocalId:J

    invoke-interface {p1, v2, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v2, "hearingTestToSend"

    .line 760
    invoke-virtual {v5}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "hearingProfileList"

    .line 761
    invoke-virtual {v3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "validProfile"

    .line 762
    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 763
    invoke-virtual {v0}, Ljava/util/Hashtable;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 764
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "t_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-interface {p1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    goto :goto_6

    .line 768
    :cond_3
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 770
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "profileLocalId"

    .line 771
    iget-wide v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->profileLocalId:J

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const/4 v0, -0x1

    .line 772
    invoke-virtual {p0, v0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->setResult(ILandroid/content/Intent;)V

    .line 773
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->finish()V

    return-void
.end method

.method private setupAumeoControlSyncService()V
    .locals 2

    .line 432
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "setupAumeoControlSyncService()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 435
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    return-void
.end method

.method private showConfirmDialog()V
    .locals 3

    .line 646
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f110142

    invoke-direct {v0, p0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const/4 v1, 0x0

    .line 647
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f100030

    .line 648
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f100040

    .line 649
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$7;

    invoke-direct {v1, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$7;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)V

    const v2, 0x7f10003e

    .line 650
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$6;

    invoke-direct {v1, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$6;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)V

    const v2, 0x7f100039

    .line 665
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x1080027

    .line 670
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setIcon(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 671
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private showConnectionFailDialog()V
    .locals 3

    .line 254
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->dismissProgress()V

    .line 255
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f110142

    invoke-direct {v0, p0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const/4 v1, 0x0

    .line 256
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f10002c

    .line 257
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f100045

    .line 258
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$1;

    invoke-direct {v1, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)V

    const v2, 0x7f10007f

    .line 259
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x1080027

    .line 266
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setIcon(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 267
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private showProgress()V
    .locals 3

    const-string v0, ""

    const v1, 0x7f100068

    .line 1016
    invoke-virtual {p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->progress:Landroid/app/ProgressDialog;

    .line 1017
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->progress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method

.method private toggleHint()V
    .locals 2

    .line 1050
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintFramelayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 1051
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintImageView:Landroid/view/View;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1052
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintTextView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1053
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintFramelayout:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 1055
    :cond_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintImageView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1056
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintTextView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1057
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintFramelayout:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private updateDotColor(I)V
    .locals 4

    .line 873
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "testPathwayIndex:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x8

    .line 874
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    .line 885
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getTotalTestToneNum()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    if-lt p1, v1, :cond_0

    .line 886
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getTotalTestToneNum()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr p1, v1

    :cond_0
    const/4 v1, 0x0

    .line 889
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_2

    if-ge p1, v1, :cond_1

    .line 892
    aget v2, v0, v1

    invoke-virtual {p0, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f08006d

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    goto :goto_1

    .line 895
    :cond_1
    aget v2, v0, v1

    invoke-virtual {p0, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f08006e

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void

    nop

    :array_0
    .array-data 4
        0x7f09005e
        0x7f09005f
        0x7f090060
        0x7f090061
        0x7f090062
        0x7f090063
        0x7f090064
        0x7f090065
    .end array-data
.end method

.method private updateUI()V
    .locals 6

    const-string v0, "SeciotnActivity"

    const-string v1, "Update UI "

    .line 779
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "SeciotnActivity"

    const-string v1, "%.6f"

    const/4 v2, 0x1

    .line 780
    new-array v3, v2, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v4}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneDbGain()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 781
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneDbGain()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->toneGainToRatio(F)F

    move-result v0

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v0, v0, v1

    float-to-double v0, v0

    .line 782
    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v3, v0, v1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneHardwareAdjustedRatio(D)D

    move-result-wide v0

    .line 783
    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v3, v0, v1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneRatioByHardwareAdjustedRatio(D)D

    move-result-wide v0

    .line 784
    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->knowView:Lcom/acecommgroup/aumeoengine/view/KnobView;

    invoke-virtual {v3, v0, v1}, Lcom/acecommgroup/aumeoengine/view/KnobView;->setValue(D)V

    .line 785
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneIndex()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->updateDotColor(I)V

    .line 788
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->directionTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneEarDirection()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 789
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->toneTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 791
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneIndex()I

    move-result v0

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getTotalTestToneNum()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    if-ge v0, v1, :cond_0

    .line 792
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->directionTv:Landroid/widget/TextView;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 793
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->toneTv:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_0

    .line 795
    :cond_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->directionTv:Landroid/widget/TextView;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 796
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->toneTv:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 799
    :goto_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneIndex()I

    move-result v0

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getTotalTestToneNum()I

    move-result v1

    sub-int/2addr v1, v2

    if-ne v0, v1, :cond_1

    .line 801
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->confirmBt:Landroid/widget/Button;

    const v1, 0x7f10004c

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    :cond_1
    return-void
.end method

.method private writeProfileToDevice()V
    .locals 6

    const-wide/16 v0, 0x1f4

    .line 576
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 578
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 582
    :goto_0
    new-instance v2, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;

    invoke-direct {v2}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;-><init>()V

    .line 583
    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getAllTestToneResultWithTestResultType(I)Ljava/util/Hashtable;

    move-result-object v3

    .line 584
    invoke-virtual {v2, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/FilterCalculatorV2;->getCommandsFromData(Ljava/util/Hashtable;)Ljava/util/ArrayList;

    move-result-object v2

    .line 587
    invoke-static {}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getAumeoOnCommand()[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    .line 592
    :cond_0
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 594
    iget-object v5, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-virtual {v5, v4}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->writeCommand([B)V

    .line 597
    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v4

    .line 599
    invoke-virtual {v4}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    .line 603
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-lt v3, v4, :cond_0

    .line 608
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xa

    .line 609
    iput v1, v0, Landroid/os/Message;->what:I

    .line 611
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method


# virtual methods
.method public createProfileDialog()Landroid/app/Dialog;
    .locals 4

    .line 901
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 903
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0c0039

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f090071

    .line 905
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    .line 907
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const/4 v3, 0x0

    .line 909
    invoke-virtual {v1, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$8;

    invoke-direct {v3, p0, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$8;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;Landroid/widget/EditText;)V

    const v2, 0x7f10007f

    .line 910
    invoke-virtual {v1, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 931
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    return-object v0
.end method

.method public onBackPressed()V
    .locals 1

    .line 620
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintFramelayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 621
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->toggleHint()V

    goto :goto_0

    .line 624
    :cond_0
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->showConfirmDialog()V

    :goto_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 488
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f090049

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    .line 489
    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 491
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->saveTestToneResult()V

    .line 495
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->advanceTestTone()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 497
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getPlayTestToneCommand()[B

    move-result-object v0

    .line 500
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 501
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 502
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->showProgress()V

    .line 505
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$4;

    invoke-direct {v0, p0, v1, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$4;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;Ljava/util/ArrayList;Landroid/view/View;)V

    .line 541
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 544
    :cond_0
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v2, "AumeoTestSectionActivity.onClick ..... R.id.confirmBt .. NOT AdvanceTestTone"

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 545
    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 548
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->showProgress()V

    .line 551
    new-instance p1, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$5;

    invoke-direct {p1, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$5;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)V

    .line 566
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 272
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c001d

    .line 279
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->setContentView(I)V

    .line 280
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 283
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setHomeButtonEnabled(Z)V

    .line 284
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 285
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const v1, 0x7f100072

    invoke-virtual {p1, v1}, Landroidx/appcompat/app/ActionBar;->setTitle(I)V

    const p1, 0x7f090097

    .line 287
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintImageView:Landroid/view/View;

    const p1, 0x7f09011a

    .line 288
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintTextView:Landroid/view/View;

    const p1, 0x7f090085

    .line 289
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintFramelayout:Landroid/view/View;

    .line 293
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintFramelayout:Landroid/view/View;

    new-instance v1, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$2;

    invoke-direct {v1, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$2;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 304
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->hintFramelayout:Landroid/view/View;

    new-instance v1, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$3;

    invoke-direct {v1, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity$3;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 315
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->toggleHint()V

    .line 316
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->showProgress()V

    .line 319
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 322
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-nez p1, :cond_0

    .line 323
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->dismissProgress()V

    const-string p1, "Bluetooth is not available"

    .line 324
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 325
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->finish()V

    .line 329
    :cond_0
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "btAddress"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->btAddress:Ljava/lang/String;

    const p1, 0x7f09005c

    .line 337
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->directionTv:Landroid/widget/TextView;

    const p1, 0x7f09012c

    .line 338
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->toneTv:Landroid/widget/TextView;

    const p1, 0x7f090049

    .line 339
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->confirmBt:Landroid/widget/Button;

    const p1, 0x7f090086

    .line 342
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    .line 343
    new-instance v0, Lcom/acecommgroup/aumeoengine/view/KnobView;

    invoke-direct {v0, p0}, Lcom/acecommgroup/aumeoengine/view/KnobView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->knowView:Lcom/acecommgroup/aumeoengine/view/KnobView;

    .line 344
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->knowView:Lcom/acecommgroup/aumeoengine/view/KnobView;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 345
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->knowView:Lcom/acecommgroup/aumeoengine/view/KnobView;

    invoke-virtual {p1, p0}, Lcom/acecommgroup/aumeoengine/view/KnobView;->setOnValueChangeListener(Lcom/acecommgroup/aumeoengine/view/KnobView$OnValueChangeListener;)V

    .line 347
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->confirmBt:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 1045
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0d0001

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const/4 p1, 0x1

    return p1
.end method

.method protected onDestroy()V
    .locals 6

    .line 373
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    const-string v0, "audio"

    .line 376
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    const/4 v1, 0x3

    .line 378
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v2

    int-to-double v2, v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    .line 379
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    double-to-int v2, v2

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 391
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    if-eqz v0, :cond_0

    .line 392
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->stop()V

    .line 396
    :cond_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    if-eqz v0, :cond_1

    .line 397
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->destroy()V

    :cond_1
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 1026
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x7f090013

    if-ne v0, v1, :cond_0

    .line 1028
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->toggleHint()V

    goto :goto_0

    .line 1030
    :cond_0
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_1

    .line 1031
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->onBackPressed()V

    const/4 p1, 0x1

    return p1

    .line 1034
    :cond_1
    :goto_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method protected onResume()V
    .locals 1

    .line 405
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 409
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->btAddress:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->connectDevice(Ljava/lang/String;)V

    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 355
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 359
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 360
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.bluetooth.adapter.action.REQUEST_ENABLE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x3

    .line 361
    invoke-virtual {p0, v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 363
    :cond_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    if-nez v0, :cond_1

    .line 364
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->setupAumeoControlSyncService()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onValueChange(DZ)V
    .locals 5

    if-nez p3, :cond_0

    goto/16 :goto_0

    :cond_0
    if-eqz p3, :cond_2

    .line 826
    iget-object p3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    if-eqz p3, :cond_2

    .line 830
    iget-object p3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-virtual {p3}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->getState()I

    move-result p3

    const/4 v0, 0x2

    if-eq p3, v0, :cond_1

    return-void

    .line 842
    :cond_1
    iget-object p3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    const-wide/high16 v0, 0x4059000000000000L    # 100.0

    div-double v0, p1, v0

    double-to-float v0, v0

    invoke-virtual {p3, v0}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->ratioToToneGain(F)F

    move-result p3

    .line 843
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v0, p3}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->setCurrentTestToneDbGain(F)V

    .line 844
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "***  PlayTone - AumeoTestSectionActivity.onValueChange Wheel:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v2, "  ToneDb:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 849
    sget-object v0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceDependentConstants;->hmFrequencySpecificGainAdjustment:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v1}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneFrequency()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    if-nez v0, :cond_nonnull_freq

    const/4 v0, 0x0

    goto :goto_after_freq

    :cond_nonnull_freq
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    :goto_after_freq
    add-float/2addr v0, p3

    invoke-direct {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->dbToFactor(F)F

    move-result v0

    float-to-double v0, v0

    .line 850
    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v2}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneFrequency()I

    move-result v2

    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoTestEngine:Lcom/acecommgroup/aumeoengine/AumeoTestEngine;

    invoke-virtual {v3}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getCurrentTestToneSide()I

    move-result v3

    invoke-static {v2, v3, v0, v1}, Lcom/acecommgroup/aumeoengine/view/ParameterCalculator;->calculateTone(IID)[B

    move-result-object v0

    const v1, 0x7f090139

    .line 853
    invoke-virtual {p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 854
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Wheel:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string p1, "  ToneDb:"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 858
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 859
    iget-wide v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->lastKnobTouchTS:J

    sub-long v1, p1, v1

    iget-wide v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->knobSensitivityPeriodMS:J

    cmp-long p3, v1, v3

    if-ltz p3, :cond_2

    .line 861
    iput-wide p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->lastKnobTouchTS:J

    .line 863
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->lastKnobTouchSentCommand:[B

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 865
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-virtual {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->writeCommand([B)V

    .line 866
    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;->lastKnobTouchSentCommand:[B

    :cond_2
    :goto_0
    return-void
.end method

.method public showTimeOutDialog()V
    .locals 0

    return-void
.end method
