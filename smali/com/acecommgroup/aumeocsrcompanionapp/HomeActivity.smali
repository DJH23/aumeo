.class public Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "HomeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$AppHandler;
    }
.end annotation


# static fields
.field private static final REQUEST_CHANGE_PROFILE:I = 0x6

.field private static final REQUEST_CREATE_PROFILE:I = 0x5

.field private static final REQUEST_ENABLE_BT:I = 0x3

.field private static final REQUEST_PICK_AUMEO_DEVICE:I = 0x4

.field private static final REQUEST_TEST_INSTRUCTION:I = 0x7


# instance fields
.field public final LOG_TAG:Ljava/lang/String;

.field private activeProfileId:J

.field private aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

.field private btAddress:Ljava/lang/String;

.field private deviceName:Ljava/lang/String;

.field private drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

.field private mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private final mHandler:Landroid/os/Handler;

.field private navigationView:Lcom/google/android/material/navigation/NavigationView;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 37
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 39
    const-class v0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, ""

    .line 51
    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->btAddress:Ljava/lang/String;

    const-string v0, ""

    .line 52
    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->deviceName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 53
    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    .line 54
    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    const-wide/16 v0, -0x1

    .line 55
    iput-wide v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->activeProfileId:J

    .line 114
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$AppHandler;

    invoke-direct {v0, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$AppHandler;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->doAfterBTConnectionSuccess()V

    return-void
.end method

.method static synthetic access$100(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;Ljava/lang/String;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->handleReceivedBTMessage(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)Landroidx/drawerlayout/widget/DrawerLayout;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    return-object p0
.end method

.method static synthetic access$300(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)Ljava/lang/String;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->btAddress:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)Ljava/lang/String;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->deviceName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)J
    .locals 2

    .line 37
    iget-wide v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->activeProfileId:J

    return-wide v0
.end method

.method static synthetic access$600(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->showLogoutDialog()V

    return-void
.end method

.method static synthetic access$700(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)Lcom/google/android/material/navigation/NavigationView;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->navigationView:Lcom/google/android/material/navigation/NavigationView;

    return-object p0
.end method

.method static synthetic access$800(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;Ljava/lang/String;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->connectDevice(Ljava/lang/String;)V

    return-void
.end method

.method private connectDevice(Ljava/lang/String;)V
    .locals 1

    .line 502
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    .line 504
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-virtual {v0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->connect(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method private doAfterBTConnectionFail()V
    .locals 3

    const v0, 0x7f100045

    .line 555
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->updateMainUI(Ljava/lang/String;ZZ)V

    return-void
.end method

.method private doAfterBTConnectionSuccess()V
    .locals 3

    const/4 v0, 0x0

    .line 517
    invoke-static {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->setShouldShowDeviceConnectionTutorial(Landroid/content/Context;Z)V

    .line 520
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-static {}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getAumeoOnCommand()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->writeCommand([B)V

    const v1, 0x7f100043

    .line 541
    invoke-virtual {p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {p0, v1, v0, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->updateMainUI(Ljava/lang/String;ZZ)V

    const v0, 0x7f09002d

    .line 548
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setEnabled(Z)V

    const v0, 0x7f09002e

    .line 549
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setEnabled(Z)V

    const v0, 0x7f09002c

    .line 550
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method private handleReceivedBTMessage(Ljava/lang/String;)V
    .locals 2

    .line 445
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->stop()V

    const p1, 0x7f100043

    .line 446
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->updateMainUI(Ljava/lang/String;ZZ)V

    return-void
.end method

.method private setupAumeoControlSyncService()V
    .locals 2

    .line 508
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "setupAumeoControlSyncService()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 511
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    return-void
.end method

.method private showLogoutDialog()V
    .locals 3

    .line 410
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f110142

    invoke-direct {v0, p0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const/4 v1, 0x0

    .line 411
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f10002c

    .line 412
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f10003f

    .line 413
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$5;

    invoke-direct {v1, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$5;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)V

    const v2, 0x7f10003e

    .line 414
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$4;

    invoke-direct {v1, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$4;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)V

    const v2, 0x7f100039

    .line 433
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x1080027

    .line 438
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setIcon(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 439
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private updateBatteryUI(Ljava/lang/String;)V
    .locals 3

    const v0, 0x7f100031

    .line 455
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f090114

    .line 456
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateMainUI(Ljava/lang/String;ZZ)V
    .locals 5

    .line 465
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateMainUI: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const v0, 0x7f09011b

    .line 468
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p1, 0x8

    const v0, 0x7f090038

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p2, :cond_0

    .line 471
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/view/View;->setVisibility(I)V

    .line 472
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_0

    .line 474
    :cond_0
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/View;->setVisibility(I)V

    .line 475
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/view/View;->setEnabled(Z)V

    :goto_0
    const p2, 0x7f09002c

    const v0, 0x7f09002d

    const v3, 0x7f09002e

    const v4, 0x7f09003d

    if-eqz p3, :cond_1

    .line 480
    invoke-virtual {p0, v4}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 481
    invoke-virtual {p0, v4}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 486
    invoke-virtual {p0, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 487
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 488
    invoke-virtual {p0, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_1

    .line 490
    :cond_1
    invoke-virtual {p0, v4}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3, p1}, Landroid/view/View;->setVisibility(I)V

    .line 491
    invoke-virtual {p0, v4}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 493
    invoke-virtual {p0, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 494
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 495
    invoke-virtual {p0, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setEnabled(Z)V

    :goto_1
    return-void
.end method

.method private updateSnUI(Ljava/lang/String;)V
    .locals 3

    const v0, 0x7f10009e

    .line 460
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f090122

    .line 461
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateVerUI(Ljava/lang/String;)V
    .locals 3

    const v0, 0x7f1000d0

    .line 450
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f090126

    .line 451
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 5

    .line 594
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, 0x5

    const/4 v1, -0x1

    const/4 v2, 0x7

    if-ne p1, v2, :cond_0

    if-ne p2, v1, :cond_3

    .line 598
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestSectionActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "btAddress"

    .line 599
    iget-object p3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->btAddress:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 600
    invoke-virtual {p0, p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto/16 :goto_0

    :cond_0
    const-wide/16 v2, -0x1

    const/4 v4, 0x0

    if-ne p1, v0, :cond_1

    .line 603
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "onActivityResult() - REQUEST_CREATE_PROFILE()"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-ne p2, v1, :cond_3

    const-string p1, "profileLocalId"

    .line 607
    invoke-virtual {p3, p1, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide p1

    .line 608
    iput-wide p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->activeProfileId:J

    .line 611
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "activeProfileId"

    iget-wide v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->activeProfileId:J

    invoke-interface {p1, p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 612
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "write activeProfileId: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->activeProfileId:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 615
    invoke-static {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getShouldShowDeviceUsageTutorial(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 617
    invoke-static {p0, v4}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->setShouldShowDeviceUsageTutorial(Landroid/content/Context;Z)V

    .line 620
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "showSimpleInstructionOnly"

    const/4 p3, 0x1

    .line 621
    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 622
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x6

    if-ne p1, v0, :cond_2

    if-ne p2, v1, :cond_3

    const-string p1, "profileLocalId"

    .line 631
    invoke-virtual {p3, p1, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide p1

    .line 632
    iput-wide p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->activeProfileId:J

    .line 635
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "activeProfileId"

    iget-wide v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->activeProfileId:J

    invoke-interface {p1, p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 636
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->LOG_TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "write activeProfileId: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->activeProfileId:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    if-ne p2, v1, :cond_3

    const-string p1, "btAddress"

    .line 642
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->btAddress:Ljava/lang/String;

    const-string p1, "deviceName"

    .line 643
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->deviceName:Ljava/lang/String;

    const p1, 0x7f100044

    .line 646
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v4, v4}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->updateMainUI(Ljava/lang/String;ZZ)V

    .line 649
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->btAddress:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->connectDevice(Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 401
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->navigationView:Lcom/google/android/material/navigation/NavigationView;

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->isDrawerOpen(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 402
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-virtual {v0}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawers()V

    return-void

    .line 405
    :cond_0
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    return-void
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    const/4 p1, 0x0

    if-eqz p2, :cond_0

    .line 695
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    if-eqz p2, :cond_1

    .line 696
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-static {}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getAumeoOnCommand()[B

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->writeCommand([B)V

    const p2, 0x7f10002f

    .line 698
    invoke-static {p0, p2, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 701
    :cond_0
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    if-eqz p2, :cond_1

    .line 702
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-static {}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getAumeoOffCommand()[B

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->writeCommand([B)V

    const p2, 0x7f10002e

    .line 704
    invoke-static {p0, p2, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 560
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f090095

    if-ne v0, v1, :cond_0

    .line 561
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    if-eqz p1, :cond_4

    .line 562
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const v0, 0x800003

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->openDrawer(I)V

    goto :goto_0

    .line 564
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f090038

    if-ne v0, v1, :cond_1

    .line 566
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "action"

    const-string v1, "Dialog"

    .line 567
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v0, 0x4

    .line 568
    invoke-virtual {p0, p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 570
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f09003d

    if-ne v0, v1, :cond_2

    .line 574
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->btAddress:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->connectDevice(Ljava/lang/String;)V

    goto :goto_0

    .line 575
    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f09002e

    const/4 v2, 0x0

    if-ne v0, v1, :cond_3

    .line 576
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    if-eqz p1, :cond_4

    .line 577
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-static {}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getAumeoOnCommand()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->writeCommand([B)V

    const p1, 0x7f10002f

    .line 579
    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 582
    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09002d

    if-ne p1, v0, :cond_4

    .line 583
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    if-eqz p1, :cond_4

    .line 584
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-static {}, Lcom/acecommgroup/aumeoengine/AumeoTestEngine;->getAumeoOffCommand()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->writeCommand([B)V

    const p1, 0x7f10002e

    .line 586
    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_4
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 118
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 122
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "btAddress"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->btAddress:Ljava/lang/String;

    .line 123
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "deviceName"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->deviceName:Ljava/lang/String;

    .line 126
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "activeProfileId"

    const-wide/16 v1, -0x1

    invoke-interface {p1, v0, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->activeProfileId:J

    .line 127
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "get activeProfileId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->activeProfileId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 133
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result p1

    if-nez p1, :cond_0

    .line 137
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->enable()Z

    :cond_0
    const p1, 0x7f0c0023

    .line 141
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->setContentView(I)V

    const p1, 0x7f090038

    .line 144
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09003d

    .line 145
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090095

    .line 146
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09002e

    .line 147
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09002d

    .line 148
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09002c

    .line 149
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {p1, p0}, Landroidx/appcompat/widget/SwitchCompat;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 151
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->btAddress:Ljava/lang/String;

    const/4 v0, 0x0

    if-nez p1, :cond_1

    const p1, 0x7f10008e

    .line 153
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    invoke-direct {p0, p1, v1, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->updateMainUI(Ljava/lang/String;ZZ)V

    goto :goto_0

    :cond_1
    const p1, 0x7f100044

    .line 155
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->updateMainUI(Ljava/lang/String;ZZ)V

    :goto_0
    const p1, 0x7f0900b7

    .line 159
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/navigation/NavigationView;

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->navigationView:Lcom/google/android/material/navigation/NavigationView;

    .line 162
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->navigationView:Lcom/google/android/material/navigation/NavigationView;

    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;

    invoke-direct {v0, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)V

    invoke-virtual {p1, v0}, Lcom/google/android/material/navigation/NavigationView;->setNavigationItemSelectedListener(Lcom/google/android/material/navigation/NavigationView$OnNavigationItemSelectedListener;)V

    const p1, 0x7f09006a

    .line 220
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/drawerlayout/widget/DrawerLayout;

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const p1, 0x7f09012d

    .line 222
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Landroidx/appcompat/widget/Toolbar;

    .line 223
    new-instance p1, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$2;

    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const v5, 0x7f10002c

    const v6, 0x7f10002c

    move-object v0, p1

    move-object v1, p0

    move-object v2, p0

    invoke-direct/range {v0 .. v6}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$2;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;Landroid/app/Activity;Landroidx/drawerlayout/widget/DrawerLayout;Landroidx/appcompat/widget/Toolbar;II)V

    .line 257
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->drawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-virtual {v0, p1}, Landroidx/drawerlayout/widget/DrawerLayout;->addDrawerListener(Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;)V

    .line 261
    invoke-virtual {p1}, Landroidx/appcompat/app/ActionBarDrawerToggle;->syncState()V

    .line 266
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "com.acecommgroup.aumeoplayerpro.app.ACTION_RELOAD_DESTROY"

    .line 267
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 268
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 661
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0d0002

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const/4 p1, 0x1

    return p1
.end method

.method protected onDestroy()V
    .locals 2

    .line 316
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 317
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "onDestroy()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 319
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    if-eqz v0, :cond_0

    .line 320
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->stop()V

    :cond_0
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 3

    .line 667
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v1, 0x1

    const v2, 0x7f090014

    if-ne v0, v2, :cond_0

    .line 668
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceConnectTutorialActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 669
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return v1

    .line 672
    :cond_0
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v2, 0x7f090015

    if-ne v0, v2, :cond_1

    .line 673
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "mode"

    const/4 v2, 0x2

    .line 674
    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 675
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return v1

    .line 678
    :cond_1
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v2, 0x7f090016

    if-ne v0, v2, :cond_2

    .line 679
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/acecommgroup/aumeocsrcompanionapp/DeviceUsageTutorialActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "mode"

    const/4 v2, 0x3

    .line 680
    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 681
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return v1

    .line 686
    :cond_2
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method protected onPause()V
    .locals 1

    .line 327
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 328
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    if-eqz v0, :cond_0

    .line 329
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->stop()V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 7

    .line 335
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 338
    invoke-static {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/Utility;->getShouldShowCreateProfileHint(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x2

    const v2, 0x7f090096

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 339
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v0, v4, v5}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    const-wide/16 v4, 0x15e

    .line 340
    invoke-virtual {v0, v4, v5}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 341
    new-instance v4, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v4}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v4}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    const/4 v4, -0x1

    .line 342
    invoke-virtual {v0, v4}, Landroid/view/animation/Animation;->setRepeatCount(I)V

    .line 343
    invoke-virtual {v0, v1}, Landroid/view/animation/Animation;->setRepeatMode(I)V

    .line 344
    invoke-virtual {p0, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/View;->setVisibility(I)V

    .line 345
    invoke-virtual {p0, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    goto :goto_0

    .line 347
    :cond_0
    invoke-virtual {p0, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 348
    invoke-virtual {p0, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setAnimation(Landroid/view/animation/Animation;)V

    .line 352
    :goto_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    const v2, 0x7f09002e

    const v4, 0x7f09002d

    if-nez v0, :cond_1

    .line 355
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->setupAumeoControlSyncService()V

    .line 358
    invoke-virtual {p0, v4}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 359
    invoke-virtual {p0, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 361
    :cond_1
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "resume: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-virtual {v6}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->getState()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 364
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->getState()I

    move-result v0

    if-eq v0, v1, :cond_2

    .line 365
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "btAddress: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->btAddress:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    invoke-virtual {p0, v4}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 369
    invoke-virtual {p0, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 371
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->btAddress:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 373
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$3;

    invoke-direct {v1, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity$3;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 287
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 292
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 294
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.bluetooth.adapter.action.REQUEST_ENABLE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x3

    .line 295
    invoke-virtual {p0, v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_0
    return-void
.end method

.method public showTimeOutDialog()V
    .locals 2

    const v0, 0x7f1000a7

    const/4 v1, 0x0

    .line 655
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
