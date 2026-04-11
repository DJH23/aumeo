.class public Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;
.super Ljava/lang/Object;
.source "AumeoControlSyncService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;,
        Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;,
        Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "com.acecommgroup.aumeocsrcompanionapp.AumeoControlSyncService"

.field public static final MY_UUID_SECURE:Ljava/util/UUID;

.field private static final NAME_SECURE:Ljava/lang/String; = "AumeoCSRBTSecure"

.field public static final STATE_CONNECTED:I = 0x2

.field public static final STATE_CONNECTING:I = 0x1

.field public static final STATE_NONE:I


# instance fields
.field private final mAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private mConnectThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

.field private mConnectedThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;

.field private mFeedingThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;

.field private final mHandler:Landroid/os/Handler;

.field private mNewState:I

.field private mState:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "00001101-0000-1000-8000-00805F9B34FB"

    .line 28
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->MY_UUID_SECURE:Ljava/util/UUID;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    const/4 p1, 0x0

    .line 52
    iput p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mState:I

    .line 53
    iget p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mState:I

    iput p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mNewState:I

    .line 54
    iput-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 20
    sget-object v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;)I
    .locals 0

    .line 20
    iget p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mState:I

    return p0
.end method

.method static synthetic access$102(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;I)I
    .locals 0

    .line 20
    iput p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mState:I

    return p1
.end method

.method static synthetic access$200(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;)Landroid/bluetooth/BluetoothAdapter;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    return-object p0
.end method

.method static synthetic access$300(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->connectionFailed()V

    return-void
.end method

.method static synthetic access$402(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;)Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

    return-object p1
.end method

.method static synthetic access$500(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->connectionLost()V

    return-void
.end method

.method static synthetic access$600(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;)Landroid/os/Handler;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private connectionFailed()V
    .locals 4

    .line 267
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 268
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "toast"

    const-string v3, "Unable to connect device"

    .line 269
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 271
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    const/4 v0, 0x0

    .line 273
    iput v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mState:I

    .line 275
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->updateUserInterfaceTitle()V

    .line 278
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->start()V

    return-void
.end method

.method private connectionLost()V
    .locals 4

    .line 286
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    .line 287
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "toast"

    const-string v3, "Device connection was lost"

    .line 288
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    invoke-virtual {v0, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 290
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    const/4 v0, 0x0

    .line 292
    iput v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mState:I

    .line 294
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->updateUserInterfaceTitle()V

    .line 297
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->start()V

    return-void
.end method

.method private declared-synchronized updateUserInterfaceTitle()V
    .locals 4

    monitor-enter p0

    .line 61
    :try_start_0
    invoke-virtual {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->getState()I

    move-result v0

    iput v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mState:I

    .line 62
    sget-object v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateUserInterfaceTitle() "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mNewState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " -> "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mState:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    iget v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mState:I

    iput v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mNewState:I

    .line 66
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    iget v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mNewState:I

    const/4 v3, -0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 60
    monitor-exit p0

    throw v0
.end method

.method public static writeLog(Ljava/lang/String;Z)V
    .locals 0

    return-void
.end method


# virtual methods
.method public declared-synchronized connect(Landroid/bluetooth/BluetoothDevice;)V
    .locals 3

    monitor-enter p0

    .line 111
    :try_start_0
    sget-object v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "connect to: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    iget v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mState:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 115
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

    if-eqz v0, :cond_0

    .line 116
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->cancel()V

    .line 117
    iput-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

    .line 122
    :cond_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectedThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;

    if-eqz v0, :cond_1

    .line 123
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectedThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->cancel()V

    .line 124
    iput-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectedThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;

    .line 127
    :cond_1
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mFeedingThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;

    if-eqz v0, :cond_2

    .line 128
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mFeedingThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;->cancel()V

    .line 129
    iput-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mFeedingThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;

    .line 133
    :cond_2
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

    invoke-direct {v0, p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;Landroid/bluetooth/BluetoothDevice;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

    .line 134
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->start()V

    .line 136
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->updateUserInterfaceTitle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 137
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 110
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized connected(Landroid/bluetooth/BluetoothSocket;Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V
    .locals 3

    monitor-enter p0

    .line 147
    :try_start_0
    sget-object v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "connected, Socket Type:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 151
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->cancel()V

    .line 152
    iput-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

    .line 156
    :cond_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectedThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;

    if-eqz v0, :cond_1

    .line 157
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectedThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->cancel()V

    .line 158
    iput-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectedThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;

    .line 161
    :cond_1
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mFeedingThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;

    if-eqz v0, :cond_2

    .line 162
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mFeedingThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;->cancel()V

    .line 163
    iput-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mFeedingThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;

    .line 167
    :cond_2
    new-instance v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;

    invoke-direct {v0, p0, p1, p3}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;Landroid/bluetooth/BluetoothSocket;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectedThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;

    .line 168
    iget-object p3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectedThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;

    invoke-virtual {p3}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->start()V

    .line 170
    new-instance p3, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;

    invoke-direct {p3, p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;-><init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;Landroid/bluetooth/BluetoothSocket;)V

    iput-object p3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mFeedingThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;

    .line 171
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mFeedingThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;

    invoke-virtual {p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;->start()V

    .line 174
    iget-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mHandler:Landroid/os/Handler;

    const/4 p3, 0x4

    invoke-virtual {p1, p3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    .line 175
    new-instance p3, Landroid/os/Bundle;

    invoke-direct {p3}, Landroid/os/Bundle;-><init>()V

    const-string v0, "device_name"

    .line 176
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, v0, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    invoke-virtual {p1, p3}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 178
    iget-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mHandler:Landroid/os/Handler;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 180
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->updateUserInterfaceTitle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 181
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 146
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized getState()I
    .locals 1

    monitor-enter p0

    .line 73
    :try_start_0
    iget v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mState:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized start()V
    .locals 2

    monitor-enter p0

    .line 81
    :try_start_0
    sget-object v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "start"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 85
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->cancel()V

    .line 86
    iput-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

    .line 90
    :cond_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectedThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;

    if-eqz v0, :cond_1

    .line 91
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectedThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->cancel()V

    .line 92
    iput-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectedThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;

    .line 96
    :cond_1
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mFeedingThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;

    if-eqz v0, :cond_2

    .line 97
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mFeedingThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;->cancel()V

    .line 98
    iput-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mFeedingThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;

    .line 102
    :cond_2
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->updateUserInterfaceTitle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 103
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 80
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized stop()V
    .locals 2

    monitor-enter p0

    .line 187
    :try_start_0
    sget-object v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->LOG_TAG:Ljava/lang/String;

    const-string v1, "stop"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 190
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->cancel()V

    .line 191
    iput-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

    .line 194
    :cond_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectedThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;

    if-eqz v0, :cond_1

    .line 195
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectedThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->cancel()V

    .line 196
    iput-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectedThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;

    .line 199
    :cond_1
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mFeedingThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;

    if-eqz v0, :cond_2

    .line 200
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mFeedingThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;

    invoke-virtual {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;->cancel()V

    .line 201
    iput-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mFeedingThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;

    :cond_2
    const/4 v0, 0x0

    .line 204
    iput v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mState:I

    .line 206
    invoke-direct {p0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->updateUserInterfaceTitle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 207
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    .line 186
    monitor-exit p0

    throw v0
.end method

.method public write([B)V
    .locals 2

    .line 219
    monitor-enter p0

    .line 220
    :try_start_0
    iget v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    # Log that write was dropped due to wrong state
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "write() DROPPED - mState="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mState:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " (need 2=CONNECTED)"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v0, "AumeoDBG"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit p0

    return-void

    .line 221
    :cond_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mConnectedThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;

    .line 222
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 224
    invoke-virtual {v0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->write([B)V

    return-void

    :catchall_0
    move-exception p1

    .line 222
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public writeCommand(Ljava/lang/String;)V
    .locals 3

    .line 241
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->writeCommand([B)V

    .line 243
    sget-object v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "writeCommandFromString: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public writeCommand([B)V
    .locals 6

    .line 248
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->write([B)V

    # --- v4 PATCH: Play tone locally for any 0xF5 command ---
    :try_start_tone
    const/16 v0, 0x384

    invoke-static {p1, v0}, Lcom/acecommgroup/aumeoengine/LocalTonePlayer;->playFromCommand([BI)V
    :try_end_tone
    .catch Ljava/lang/Throwable; {:try_start_tone .. :try_end_tone} :catch_tone

    goto :goto_after_tone

    :catch_tone
    move-exception v0

    :goto_after_tone
    # --- end v4 patch ---

    const-string v0, ""

    const/4 v1, 0x0

    move-object v2, v0

    const/4 v0, 0x0

    .line 250
    :goto_0
    array-length v3, p1

    if-ge v0, v3, :cond_0

    .line 252
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " 0x%02x"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aget-byte v5, p1, v0

    invoke-static {v5}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v5

    aput-object v5, v4, v1

    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 254
    :cond_0
    sget-object p1, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "writeCommandInBytes: ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public writeCommandSlowly(Ljava/lang/String;)V
    .locals 0

    .line 259
    invoke-virtual {p0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->writeSlowly(Ljava/lang/String;)V

    return-void
.end method

.method public writeSlowly(Ljava/lang/String;)V
    .locals 2

    .line 231
    monitor-enter p0

    .line 232
    :try_start_0
    iget v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    monitor-exit p0

    return-void

    .line 233
    :cond_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->mFeedingThread:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;

    .line 234
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 236
    invoke-virtual {v0, p1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;->feed(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p1

    .line 234
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
