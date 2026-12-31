.class public final synthetic La;
.super Ljava/lang/Object;
.source "r8-map-id-09f479185d9b592d3e04a76f4cd72561bd59ad6ed516a4ebddf218b7d6e8a665"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ld7/root/BootReceiver;

.field public final synthetic b:Landroid/content/Context;

.field public final synthetic c:Landroid/os/PowerManager$WakeLock;


# direct methods
.method public synthetic constructor <init>(Ld7/root/BootReceiver;Landroid/content/Context;Landroid/os/PowerManager$WakeLock;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, La;->a:Ld7/root/BootReceiver;

    .line 5
    .line 6
    iput-object p2, p0, La;->b:Landroid/content/Context;

    .line 7
    .line 8
    iput-object p3, p0, La;->c:Landroid/os/PowerManager$WakeLock;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget-object v0, p0, La;->a:Ld7/root/BootReceiver;

    .line 2
    .line 3
    iget-object v1, p0, La;->b:Landroid/content/Context;

    .line 4
    .line 5
    iget-object p0, p0, La;->c:Landroid/os/PowerManager$WakeLock;

    .line 6
    .line 7
    sget v2, Ld7/root/BootReceiver;->a:I

    .line 8
    .line 9
    const-string v2, "d7root"

    .line 10
    .line 11
    const-string v3, "boot: exploit rc="

    .line 12
    .line 13
    :try_start_0
    invoke-static {v1, v0}, Lb;->e(Landroid/content/Context;Ld7/root/IReporter;)I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    new-instance v1, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :catchall_0
    move-exception v0

    .line 37
    goto :goto_0

    .line 38
    :catch_0
    move-exception v0

    .line 39
    :try_start_1
    const-string v1, "boot: exploit exception"

    .line 40
    .line 41
    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 42
    .line 43
    .line 44
    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 45
    .line 46
    .line 47
    return-void

    .line 48
    :goto_0
    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 49
    .line 50
    .line 51
    throw v0
.end method
