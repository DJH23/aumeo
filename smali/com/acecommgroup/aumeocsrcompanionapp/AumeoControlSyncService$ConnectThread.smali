.class Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;
.super Ljava/lang/Thread;
.source "AumeoControlSyncService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ConnectThread"
.end annotation


# instance fields
.field private mSocketType:Ljava/lang/String;

.field private final mmDevice:Landroid/bluetooth/BluetoothDevice;

.field private final mmSocket:Landroid/bluetooth/BluetoothSocket;

.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;


# direct methods
.method public constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;Landroid/bluetooth/BluetoothDevice;)V
    .locals 3

    .line 314
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 315
    iput-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->mmDevice:Landroid/bluetooth/BluetoothDevice;

    const-string v0, "Secure"

    .line 317
    iput-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->mSocketType:Ljava/lang/String;

    .line 322
    :try_start_0
    sget-object v0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->MY_UUID_SECURE:Ljava/util/UUID;

    invoke-virtual {p2, v0}, Landroid/bluetooth/BluetoothDevice;->createRfcommSocketToServiceRecord(Ljava/util/UUID;)Landroid/bluetooth/BluetoothSocket;

    move-result-object p2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 324
    invoke-static {}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Socket Type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->mSocketType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "create() failed"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p2, 0x0

    .line 326
    :goto_0
    iput-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->mmSocket:Landroid/bluetooth/BluetoothSocket;

    const/4 p2, 0x1

    .line 327
    invoke-static {p1, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$102(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;I)I

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 4

    .line 365
    :try_start_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->mmSocket:Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 367
    invoke-static {}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$000()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "close() of connect "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->mSocketType:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " socket failed"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public run()V
    .locals 6

    .line 331
    invoke-static {}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BEGIN mConnectThread SocketType:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->mSocketType:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 332
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ConnectThread"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->mSocketType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->setName(Ljava/lang/String;)V

    .line 335
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$200(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;)Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->cancelDiscovery()Z

    .line 341
    :try_start_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->mmSocket:Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->connect()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 355
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    monitor-enter v0

    .line 356
    :try_start_1
    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$402(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;)Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

    .line 357
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 360
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->mmSocket:Landroid/bluetooth/BluetoothSocket;

    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->mmDevice:Landroid/bluetooth/BluetoothDevice;

    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->mSocketType:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->connected(Landroid/bluetooth/BluetoothSocket;Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v1

    .line 357
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1

    .line 345
    :catch_0
    :try_start_3
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->mmSocket:Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    .line 347
    invoke-static {}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$000()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unable to close() "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->mSocketType:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " socket during connection failure"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 350
    :goto_0
    # FALLBACK: try reflection-based createRfcommSocket(1)
    const-string v0, "AumeoDBG"

    const-string v1, "Secure connect failed, trying fallback createRfcommSocket(1)"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_fb
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->mmDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "createRfcommSocket"

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v5, v4, v3

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->connect()V
    :try_end_fb
    .catch Ljava/lang/Exception; {:try_start_fb .. :try_end_fb} :catch_fb

    # Fallback succeeded!
    const-string v1, "AumeoDBG"

    const-string v2, "Fallback createRfcommSocket(1) SUCCEEDED"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    monitor-enter v1

    :try_start_sync_fb
    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$402(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;)Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;

    monitor-exit v1
    :try_end_sync_fb
    .catchall {:try_start_sync_fb .. :try_end_sync_fb} :catchall_fb

    iget-object v1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    iget-object v2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->mmDevice:Landroid/bluetooth/BluetoothDevice;

    iget-object v3, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->mSocketType:Ljava/lang/String;

    invoke-virtual {v1, v0, v2, v3}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->connected(Landroid/bluetooth/BluetoothSocket;Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V

    return-void

    :catchall_fb
    move-exception v2

    :try_start_sync_fb2
    monitor-exit v1
    :try_end_sync_fb2
    .catchall {:try_start_sync_fb2 .. :try_end_sync_fb2} :catchall_fb

    throw v2

    :catch_fb
    move-exception v0

    const-string v1, "AumeoDBG"

    const-string v2, "Fallback also failed, giving up"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectThread;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$300(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;)V

    return-void
.end method
