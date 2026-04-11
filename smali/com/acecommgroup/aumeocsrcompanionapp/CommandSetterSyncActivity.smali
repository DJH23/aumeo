.class public Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "CommandSetterSyncActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$AppHandler;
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


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 28
    const-class v0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 34
    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    const-string v0, ""

    .line 37
    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->btAddress:Ljava/lang/String;

    .line 42
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->responses:Ljava/util/Hashtable;

    .line 115
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$AppHandler;

    invoke-direct {v0, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$AppHandler;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->doAfterBTConnect()V

    return-void
.end method

.method static synthetic access$100(Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;)Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;
    .locals 0

    .line 27
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    return-object p0
.end method

.method static synthetic access$200(Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->dismissProgress()V

    return-void
.end method

.method private connectDevice(Ljava/lang/String;)V
    .locals 1

    .line 193
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothAdapter;->getRemoteDevice(Ljava/lang/String;)Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    .line 195
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-virtual {v0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->connect(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method private dismissProgress()V
    .locals 1

    .line 264
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->progress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    return-void
.end method

.method private doAfterBTConnect()V
    .locals 2

    .line 121
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->dismissProgress()V

    const v0, 0x7f09003f

    .line 122
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method private setupAumeoControlSyncService()V
    .locals 2

    .line 199
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "setupAumeoControlService()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "setupAumeoControlSyncService()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 203
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    return-void
.end method

.method private showConnectionFailDialog()V
    .locals 3

    .line 242
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->dismissProgress()V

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

    new-instance v1, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$1;

    invoke-direct {v1, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;)V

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

    const v1, 0x7f100068

    .line 259
    invoke-virtual {p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {p0, v0, v1, v2, v3}, Landroid/app/ProgressDialog;->show(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZZ)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->progress:Landroid/app/ProgressDialog;

    .line 260
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->progress:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    return-void
.end method

.method private writeProfileToDevice()V
    .locals 1

    .line 292
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2;

    invoke-direct {v0, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$2;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;)V

    .line 375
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

    const v0, 0x7f090089

    .line 281
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    const v0, 0x7f09013a

    .line 282
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v0, 0x0

    .line 285
    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 286
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->showProgress()V

    .line 287
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->writeProfileToDevice()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 128
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c001f

    .line 130
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->setContentView(I)V

    .line 131
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    const p1, 0x7f10009a

    .line 133
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->setTitle(I)V

    .line 134
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setDisplayShowHomeEnabled(Z)V

    .line 135
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 137
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->showProgress()V

    .line 140
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 143
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-nez p1, :cond_0

    .line 144
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->dismissProgress()V

    const-string p1, "Bluetooth is not available"

    .line 145
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 146
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->finish()V

    .line 150
    :cond_0
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "btAddress"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->btAddress:Ljava/lang/String;

    .line 153
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->btAddress:Ljava/lang/String;

    if-nez p1, :cond_1

    .line 154
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->finish()V

    :cond_1
    const p1, 0x7f09003f

    .line 166
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 209
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 211
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    if-eqz v0, :cond_0

    .line 212
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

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
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->finish()V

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
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    if-nez v0, :cond_0

    .line 225
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->setupAumeoControlSyncService()V

    .line 228
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->btAddress:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 229
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->btAddress:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->connectDevice(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 171
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 175
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 176
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.bluetooth.adapter.action.REQUEST_ENABLE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x3

    .line 177
    invoke-virtual {p0, v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 179
    :cond_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->aumeoControlService:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    if-nez v0, :cond_1

    .line 182
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->setupAumeoControlSyncService()V

    .line 185
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->btAddress:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 186
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->btAddress:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->connectDevice(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public showTimeOutDialog()V
    .locals 2

    const v0, 0x7f1000a7

    const/4 v1, 0x0

    .line 400
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public showTimeOutNotRecoverableDialog()V
    .locals 3

    const v0, 0x7f100091

    .line 381
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 383
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    const v2, 0x7f110142

    invoke-direct {v1, p0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x7f10002c

    .line 386
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 387
    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$3;

    invoke-direct {v1, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity$3;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/CommandSetterSyncActivity;)V

    const v2, 0x7f10007f

    .line 388
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x108009b

    .line 395
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setIcon(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 396
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method
