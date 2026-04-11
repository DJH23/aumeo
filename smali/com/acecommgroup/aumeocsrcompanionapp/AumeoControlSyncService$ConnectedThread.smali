.class Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;
.super Ljava/lang/Thread;
.source "AumeoControlSyncService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ConnectedThread"
.end annotation


# instance fields
.field private final mmOutStream:Ljava/io/OutputStream;

.field private final mmSocket:Landroid/bluetooth/BluetoothSocket;

.field private stopThread:Z

.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;


# direct methods
.method public constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;Landroid/bluetooth/BluetoothSocket;Ljava/lang/String;)V
    .locals 3

    .line 381
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 v0, 0x0

    .line 380
    iput-boolean v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->stopThread:Z

    .line 382
    invoke-static {}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "create ConnectedThread: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    iput-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->mmSocket:Landroid/bluetooth/BluetoothSocket;

    .line 389
    :try_start_0
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothSocket;->getInputStream()Ljava/io/InputStream;

    .line 390
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    .line 392
    invoke-static {}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$000()Ljava/lang/String;

    move-result-object p3

    const-string v0, "temp sockets not created"

    invoke-static {p3, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p2, 0x0

    .line 396
    :goto_0
    iput-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->mmOutStream:Ljava/io/OutputStream;

    const/4 p2, 0x2

    .line 397
    invoke-static {p1, p2}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$102(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;I)I

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 3

    const/4 v0, 0x1

    .line 446
    :try_start_0
    iput-boolean v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->stopThread:Z

    .line 447
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->mmSocket:Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 449
    invoke-static {}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$000()Ljava/lang/String;

    move-result-object v1

    const-string v2, "close() of connect socket failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public run()V
    .locals 3

    .line 401
    invoke-static {}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BEGIN mConnectedThread"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 406
    :goto_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 412
    :try_start_0
    iget-boolean v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->stopThread:Z

    if-eqz v0, :cond_0

    .line 413
    invoke-static {}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "disconnected"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 414
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$500(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;)V

    goto :goto_1

    :cond_0
    const-wide/16 v0, 0xfa

    .line 417
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 419
    invoke-static {}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$000()Ljava/lang/String;

    move-result-object v1

    const-string v2, "disconnected"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 421
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$500(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;)V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public write([B)V
    .locals 3

    .line 433
    :try_start_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->mmOutStream:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 434
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->mmOutStream:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 437
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$ConnectedThread;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$600(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x3

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2, v2, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 438
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 440
    invoke-static {}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Exception during write"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method
