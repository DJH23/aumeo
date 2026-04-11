.class public Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "AumeoDeviceFinderActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field private final LOG_TAG:Ljava/lang/String;

.field private final REQUEST_ENABLE_BT:I

.field private action:Ljava/lang/String;

.field private deviceAddress:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private deviceListAdapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private deviceName:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 31
    const-class v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->LOG_TAG:Ljava/lang/String;

    const/16 v0, 0x3e8

    .line 33
    iput v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->REQUEST_ENABLE_BT:I

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->deviceName:Ljava/util/ArrayList;

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->deviceAddress:Ljava/util/ArrayList;

    const-string v0, ""

    .line 40
    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->action:Ljava/lang/String;

    return-void
.end method

.method private getBoundedDevice()V
    .locals 4

    # --- Guard: on API 31+ check BLUETOOTH_CONNECT before calling getBondedDevices ---
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_perm_ok

    const-string v2, "android.permission.BLUETOOTH_CONNECT"

    invoke-static {p0, v2}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_perm_ok

    # Permission not granted — request it and bail out
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object v2, v3, v1

    const-string v2, "android.permission.BLUETOOTH_SCAN"

    const/4 v1, 0x1

    aput-object v2, v3, v1

    const/16 v1, 0x65

    invoke-static {p0, v3, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void

    :cond_perm_ok
    # --- End permission guard ---

    .line 120
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-nez v0, :cond_0

    .line 121
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 124
    :cond_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_2

    .line 128
    :cond_1
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBondedDevices()Ljava/util/Set;

    move-result-object v0

    .line 130
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->deviceName:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 131
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->deviceAddress:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 133
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothDevice;

    .line 136
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v2

    .line 137
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_3

    .line 138
    :cond_2
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v2

    .line 142
    :cond_3
    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->deviceName:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 143
    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->deviceAddress:Ljava/util/ArrayList;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 146
    :cond_4
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->deviceListAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    .line 149
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->deviceName:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const v1, 0x7f09003c

    if-nez v0, :cond_5

    .line 150
    invoke-virtual {p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    const v1, 0x7f100082

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    goto :goto_1

    .line 152
    :cond_5
    invoke-virtual {p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    const v1, 0x7f100081

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    :goto_1
    return-void

    :cond_6
    :goto_2
    return-void
.end method

.method private initBuletooth()V
    .locals 2

    .line 83
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 85
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-eqz v0, :cond_1

    .line 87
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 88
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "enable BT"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.bluetooth.adapter.action.REQUEST_ENABLE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x3e8

    .line 90
    invoke-virtual {p0, v0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 92
    :cond_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "start BT discovery"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->getBoundedDevice()V

    goto :goto_0

    .line 96
    :cond_1
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->LOG_TAG:Ljava/lang/String;

    const-string v1, "mBluetoothAdapter not found"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private checkAndRequestBtPermissions()V
    .locals 4

    # Check Build.VERSION.SDK_INT
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    # If SDK >= 31 (Android 12), check BLUETOOTH_CONNECT
    const/16 v1, 0x1f

    if-lt v0, v1, :cond_check_location

    const-string v2, "android.permission.BLUETOOTH_CONNECT"

    invoke-static {p0, v2}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_granted

    # Request BLUETOOTH_CONNECT
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object v2, v3, v1

    const-string v2, "android.permission.BLUETOOTH_SCAN"

    const/4 v1, 0x1

    aput-object v2, v3, v1

    const/16 v1, 0x65

    invoke-static {p0, v3, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void

    :cond_check_location
    # If SDK >= 23 (Android 6), check ACCESS_FINE_LOCATION
    const/16 v1, 0x17

    if-lt v0, v1, :cond_granted

    const-string v2, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {p0, v2}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_granted

    # Request ACCESS_FINE_LOCATION
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object v2, v3, v1

    const/16 v1, 0x65

    invoke-static {p0, v3, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void

    :cond_granted
    # All permissions OK, proceed with Bluetooth init
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->initBuletooth()V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 102
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 p3, 0x3e8

    if-ne p1, p3, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    const p1, 0x7f100033

    const/4 p2, 0x0

    .line 105
    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 106
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->getBoundedDevice()V

    :cond_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 v0, 0x65

    if-ne p1, v0, :cond_done

    # Check if any grants were given (array length > 0 and first result == 0)
    array-length v0, p3

    if-lez v0, :cond_done

    const/4 v0, 0x0

    aget v0, p3, v0

    if-nez v0, :cond_done

    # Permission granted, init Bluetooth
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->initBuletooth()V

    :cond_done
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 45
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 47
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "action"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->action:Ljava/lang/String;

    const p1, 0x7f0c001e

    .line 50
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->setContentView(I)V

    .line 51
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 52
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    const v0, 0x7f100051

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setTitle(I)V

    const p1, 0x7f09003c

    .line 56
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity$1;

    invoke-direct {v0, p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity$1;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900ac

    .line 64
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    .line 65
    new-instance v0, Landroid/widget/ArrayAdapter;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->deviceName:Ljava/util/ArrayList;

    const v2, 0x1090003

    invoke-direct {v0, p0, v2, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->deviceListAdapter:Landroid/widget/ArrayAdapter;

    const v0, 0x7f090118

    .line 66
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setEmptyView(Landroid/view/View;)V

    .line 67
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->deviceListAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 68
    invoke-virtual {p1, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 70
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->checkAndRequestBtPermissions()V

    .line 74
    :try_start_0
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "v"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const v0, 0x7f090125

    .line 76
    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 78
    invoke-virtual {p1}, Landroid/content/pm/PackageManager$NameNotFoundException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 209
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const/high16 v1, 0x7f0d0000

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const-string p1, "Home"

    .line 159
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->action:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 160
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/acecommgroup/aumeocsrcompanionapp/HomeActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "btAddress"

    .line 161
    iget-object p4, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->deviceAddress:Ljava/util/ArrayList;

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "deviceName"

    .line 162
    iget-object p4, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->deviceName:Ljava/util/ArrayList;

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 163
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->startActivity(Landroid/content/Intent;)V

    .line 164
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->finish()V

    goto :goto_0

    :cond_0
    const-string p1, "AumeoTest"

    .line 166
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->action:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 167
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoTestActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "btAddress"

    .line 168
    iget-object p4, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->deviceAddress:Ljava/util/ArrayList;

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "deviceName"

    .line 169
    iget-object p4, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->deviceName:Ljava/util/ArrayList;

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 170
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->startActivity(Landroid/content/Intent;)V

    .line 171
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->finish()V

    goto :goto_0

    :cond_1
    const-string p1, "Dialog"

    .line 172
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->action:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 173
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string p2, "btAddress"

    .line 174
    iget-object p4, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->deviceAddress:Ljava/util/ArrayList;

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p2, "deviceName"

    .line 175
    iget-object p4, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->deviceName:Ljava/util/ArrayList;

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p2, -0x1

    .line 176
    invoke-virtual {p0, p2, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->setResult(ILandroid/content/Intent;)V

    .line 177
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->finish()V

    :cond_2
    :goto_0
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 2

    .line 184
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x102002c

    if-ne v0, v1, :cond_0

    .line 185
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->finish()V

    const/4 p1, 0x1

    return p1

    .line 204
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method protected onResume()V
    .locals 0

    .line 113
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 114
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoDeviceFinderActivity;->getBoundedDevice()V

    return-void
.end method
