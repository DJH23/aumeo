.class Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;
.super Ljava/lang/Thread;
.source "AumeoControlSyncService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FeedingThread"
.end annotation


# instance fields
.field private commandList:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mmOutStream:Ljava/io/OutputStream;

.field private final mmSocket:Landroid/bluetooth/BluetoothSocket;

.field final synthetic this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;


# direct methods
.method public constructor <init>(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;Landroid/bluetooth/BluetoothSocket;)V
    .locals 1

    .line 459
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 460
    invoke-static {}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "create Feeding Thread"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 461
    iput-object p2, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;->mmSocket:Landroid/bluetooth/BluetoothSocket;

    .line 466
    :try_start_0
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 468
    invoke-static {}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$000()Ljava/lang/String;

    move-result-object p2

    const-string v0, "temp sockets not created"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    .line 471
    :goto_0
    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;->mmOutStream:Ljava/io/OutputStream;

    .line 473
    new-instance p1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {p1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object p1, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;->commandList:Ljava/util/concurrent/BlockingQueue;

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 3

    .line 527
    :try_start_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;->mmSocket:Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 529
    invoke-static {}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$000()Ljava/lang/String;

    move-result-object v1

    const-string v2, "close() of connect socket failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public feed(Ljava/lang/String;)V
    .locals 1

    .line 501
    :try_start_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;->commandList:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0, p1}, Ljava/util/concurrent/BlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 503
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public run()V
    .locals 4

    .line 477
    invoke-static {}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BEGIN mConnectedThread"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x400

    .line 478
    new-array v0, v0, [B

    .line 482
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$100(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 486
    :goto_1
    :try_start_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;->commandList:Ljava/util/concurrent/BlockingQueue;

    invoke-interface {v0}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 487
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;->write([B)V

    const-wide/16 v1, 0x1f4

    .line 488
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 489
    invoke-static {}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$000()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Just flush: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 493
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public write([B)V
    .locals 3

    .line 514
    :try_start_0
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;->mmOutStream:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 515
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;->mmOutStream:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 518
    iget-object v0, p0, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService$FeedingThread;->this$0:Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;

    invoke-static {v0}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$600(Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x3

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2, v2, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 519
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 521
    invoke-static {}, Lcom/acecommgroup/aumeocsrcompanionapp/AumeoControlSyncService;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Exception during write"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method
