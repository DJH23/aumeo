.class public Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "ProfileSenderSyncActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$AppHandler;
    }
.end annotation


# static fields
.field private static final REQUEST_ENABLE_BT:I = 0x3


# instance fields
.field public final LOG_TAG:Ljava/lang/String;

.field private aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

.field private btAddress:Ljava/lang/String;

.field private mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private final mHandler:Landroid/os/Handler;

.field private progress:Landroid/app/ProgressDialog;

.field private responses:Ljava/util/Hashtable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Hashtable<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private selectedProfile:Lorg/json/JSONObject;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 31
    const-class v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 36
    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    const-string v0, ""

    .line 39
    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->btAddress:Ljava/lang/String;

    .line 41
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->selectedProfile:Lorg/json/JSONObject;

    .line 44
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->responses:Ljava/util/Hashtable;

    .line 117
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$AppHandler;

    invoke-direct {v0, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$AppHandler;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->doAfterBTConnect()V

    return-void
.end method

.method static synthetic access$100(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;)Lorg/json/JSONObject;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->selectedProfile:Lorg/json/JSONObject;

    return-object p0
.end method

.method static synthetic access$200(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;)Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    return-object p0
.end method

.method static synthetic access$300(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->dismissProgress()V

    return-void
.end method

.method private connectDevice(Ljava/lang/String;)V
    .locals 1

    .line 193
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    .line 195
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-virtual {v0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->connect(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method private dismissProgress()V
    .locals 1

    .line 264
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->progress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    return-void
.end method

.method private doAfterBTConnect()V
    .locals 2

    .line 123
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->dismissProgress()V

    const v0, 0x7f09003f

    .line 124
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method private setupAumeoControlSyncService()V
    .locals 2

    .line 199
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "setupAumeoControlService()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "setupAumeoControlSyncService()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    return-void
.end method

.method private showConnectionFailDialog()V
    .locals 3

    .line 242
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->dismissProgress()V

    .line 243
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    const v1, 0x7f110142

    invoke-direct {v0, p0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const/4 v1, 0x0

    .line 244
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f10002c

    .line 245
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f100045

    .line 246
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$1;

    invoke-direct {v1, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;)V

    const v2, 0x7f10007f

    .line 247
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x1080027

    .line 254
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setIcon(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 255
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method private showProgress()V
    .locals 4

    const-string v0, ""

    const v1, 0x7f10009b

    .line 259
    invoke-virtual {p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {p0, v0, v1, v2, v3}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->progress:Landroid/app/ProgressDialog;

    .line 260
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->progress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method

.method private writeProfileToDevice()V
    .locals 1

    .line 287
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2;

    invoke-direct {v0, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$2;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;)V

    .line 365
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 0

    .line 237
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 278
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f09003f

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    .line 279
    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 281
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->showProgress()V

    .line 282
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->writeProfileToDevice()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 130
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0022

    .line 132
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->setContentView(I)V

    .line 133
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f10009a

    .line 135
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->setTitle(I)V

    .line 136
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setDisplayShowHomeEnabled(Z)V

    .line 137
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 139
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->showProgress()V

    .line 142
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 145
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-nez p1, :cond_0

    .line 146
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->dismissProgress()V

    const-string p1, "Bluetooth is not available"

    .line 147
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 148
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->finish()V

    .line 152
    :cond_0
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "btAddress"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->btAddress:Ljava/lang/String;

    .line 155
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->btAddress:Ljava/lang/String;

    if-nez p1, :cond_1

    .line 156
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->finish()V

    .line 160
    :cond_1
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "selectedProfile"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->selectedProfile:Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 162
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 163
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->finish()V

    :goto_0
    const p1, 0x7f09003f

    .line 166
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 209
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 211
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    if-eqz v0, :cond_0

    .line 212
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->stop()V

    :cond_0
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 269
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 270
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->finish()V

    const/4 p1, 0x1

    return p1

    .line 273
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method protected onResume()V
    .locals 1

    .line 220
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 222
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    if-nez v0, :cond_0

    .line 225
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->setupAumeoControlSyncService()V

    .line 228
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->btAddress:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 229
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->btAddress:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->connectDevice(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 171
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 175
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 176
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.bluetooth.adapter.action.REQUEST_ENABLE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x3

    .line 177
    invoke-virtual {p0, v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 179
    :cond_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    if-nez v0, :cond_1

    .line 182
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->setupAumeoControlSyncService()V

    .line 185
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->btAddress:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 186
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->btAddress:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->connectDevice(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public showTimeOutDialog()V
    .locals 2

    const v0, 0x7f1000a7

    const/4 v1, 0x0

    .line 390
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public showTimeOutNotRecoverableDialog()V
    .locals 3

    const v0, 0x7f100091

    .line 371
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 373
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f110142

    invoke-direct {v1, p0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x7f10002c

    .line 376
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 377
    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$3;

    invoke-direct {v1, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity$3;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/ProfileSenderSyncActivity;)V

    const v2, 0x7f10007f

    .line 378
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x108009b

    .line 385
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setIcon(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 386
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method
