.class public final synthetic Le;
.super Ljava/lang/Object;
.source "r8-map-id-09f479185d9b592d3e04a76f4cd72561bd59ad6ed516a4ebddf218b7d6e8a665"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:B

.field public final synthetic b:Ld7/root/MainActivity;


# direct methods
.method public synthetic constructor <init>(Ld7/root/MainActivity;B)V
    .locals 0

    .line 1
    iput-byte p2, p0, Le;->a:B

    .line 2
    .line 3
    iput-object p1, p0, Le;->b:Ld7/root/MainActivity;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    iget-byte v0, p0, Le;->a:B

    const/4 v1, 0x2

    iget-object p0, p0, Le;->b:Ld7/root/MainActivity;

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_0

    sget v0, Ld7/root/MainActivity;->k:I

    .line 1
    iget-object v0, p0, Ld7/root/MainActivity;->f:Landroid/os/Handler;

    const-string v3, "\nexception: "

    const-string v4, "=== Abu Ayoub log "

    iget-object v5, p0, Ld7/root/MainActivity;->e:Landroid/content/Context;

    const-string v6, "d7root"

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 2
    const-string v8, "enable_log"

    invoke-interface {v5, v8, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    .line 3
    const-string v8, "\n"

    if-eqz v5, :cond_0

    .line 4
    :try_start_0
    new-instance v5, Ljava/io/File;

    iget-object v9, p0, Ld7/root/MainActivity;->e:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v9

    const-string v10, "d7root.log"

    invoke-direct {v5, v9, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 5
    new-instance v9, Ljava/io/FileOutputStream;

    invoke-direct {v9, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    iput-object v9, p0, Ld7/root/MainActivity;->j:Ljava/io/FileOutputStream;

    .line 6
    new-instance v5, Ljava/io/PrintWriter;

    new-instance v9, Ljava/io/OutputStreamWriter;

    iget-object v10, p0, Ld7/root/MainActivity;->j:Ljava/io/FileOutputStream;

    invoke-direct {v9, v10}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v5, v9}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    iput-object v5, p0, Ld7/root/MainActivity;->i:Ljava/io/PrintWriter;

    .line 7
    new-instance v5, Ljava/text/SimpleDateFormat;

    const-string v9, "yyyy-MM-dd HH:mm:ss"

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v5, v9, v10}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v9, Ljava/util/Date;

    invoke-direct {v9}, Ljava/util/Date;-><init>()V

    invoke-virtual {v5, v9}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    .line 8
    iget-object v9, p0, Ld7/root/MainActivity;->i:Ljava/io/PrintWriter;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ===\n"

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 9
    iget-object v4, p0, Ld7/root/MainActivity;->i:Ljava/io/PrintWriter;

    invoke-virtual {v4}, Ljava/io/PrintWriter;->flush()V

    .line 10
    iget-object v4, p0, Ld7/root/MainActivity;->j:Ljava/io/FileOutputStream;

    invoke-virtual {v4}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/FileDescriptor;->sync()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v4

    .line 11
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v9, "log open failed: "

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Ld7/root/MainActivity;->report(Ljava/lang/String;)V

    :cond_0
    :goto_0
    const/4 v4, 0x0

    .line 12
    :try_start_1
    iget-object v5, p0, Ld7/root/MainActivity;->e:Landroid/content/Context;

    invoke-static {v5, p0}, Lb;->e(Landroid/content/Context;Ld7/root/IReporter;)I

    move-result v5

    if-nez v5, :cond_1

    .line 13
    invoke-static {p0}, Lb;->a(Ld7/root/IReporter;)V

    goto :goto_1

    :catchall_0
    move-exception v1

    goto/16 :goto_6

    :catch_1
    move-exception v1

    goto :goto_4

    :cond_1
    :goto_1
    if-nez v5, :cond_2

    .line 14
    const-string v1, "Abu Ayoub: SUCCESS"

    goto :goto_2

    :cond_2
    if-ne v5, v2, :cond_3

    .line 15
    const-string v1, "Abu Ayoub: Error - ksud nonzero exit"

    goto :goto_2

    :cond_3
    if-ne v5, v1, :cond_4

    .line 16
    const-string v1, "Abu Ayoub: Error - check logcat & dmesg"

    goto :goto_2

    .line 17
    :cond_4
    const-string v1, "Abu Ayoub: Error - failed to patch files"

    .line 18
    :goto_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Ld7/root/MainActivity;->report(Ljava/lang/String;)V

    .line 19
    new-instance v5, Ld;

    invoke-direct {v5, p0, v1, v2}, Ld;-><init>(Ld7/root/MainActivity;Ljava/lang/String;B)V

    invoke-virtual {v0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 20
    iget-object v1, p0, Ld7/root/MainActivity;->i:Ljava/io/PrintWriter;

    if-eqz v1, :cond_5

    .line 21
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V

    .line 22
    iput-object v4, p0, Ld7/root/MainActivity;->i:Ljava/io/PrintWriter;

    .line 23
    :try_start_2
    iget-object v1, p0, Ld7/root/MainActivity;->j:Ljava/io/FileOutputStream;

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/FileDescriptor;->sync()V

    iget-object v1, p0, Ld7/root/MainActivity;->j:Ljava/io/FileOutputStream;

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 24
    :catch_2
    iput-object v4, p0, Ld7/root/MainActivity;->j:Ljava/io/FileOutputStream;

    .line 25
    new-instance v1, Le;

    invoke-direct {v1, p0, v7}, Le;-><init>(Ld7/root/MainActivity;B)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 26
    :cond_5
    new-instance v1, Le;

    invoke-direct {v1, p0, v2}, Le;-><init>(Ld7/root/MainActivity;B)V

    :goto_3
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_5

    .line 27
    :goto_4
    :try_start_3
    const-string v5, "exploit exception"

    invoke-static {v6, v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 28
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ld7/root/MainActivity;->report(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 29
    iget-object v1, p0, Ld7/root/MainActivity;->i:Ljava/io/PrintWriter;

    if-eqz v1, :cond_6

    .line 30
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V

    .line 31
    iput-object v4, p0, Ld7/root/MainActivity;->i:Ljava/io/PrintWriter;

    .line 32
    :try_start_4
    iget-object v1, p0, Ld7/root/MainActivity;->j:Ljava/io/FileOutputStream;

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/FileDescriptor;->sync()V

    iget-object v1, p0, Ld7/root/MainActivity;->j:Ljava/io/FileOutputStream;

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    .line 33
    :catch_3
    iput-object v4, p0, Ld7/root/MainActivity;->j:Ljava/io/FileOutputStream;

    .line 34
    new-instance v1, Le;

    invoke-direct {v1, p0, v7}, Le;-><init>(Ld7/root/MainActivity;B)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 35
    :cond_6
    new-instance v1, Le;

    invoke-direct {v1, p0, v2}, Le;-><init>(Ld7/root/MainActivity;B)V

    goto :goto_3

    :goto_5
    return-void

    .line 36
    :goto_6
    iget-object v3, p0, Ld7/root/MainActivity;->i:Ljava/io/PrintWriter;

    if-eqz v3, :cond_7

    .line 37
    invoke-virtual {v3}, Ljava/io/PrintWriter;->close()V

    .line 38
    iput-object v4, p0, Ld7/root/MainActivity;->i:Ljava/io/PrintWriter;

    .line 39
    :try_start_5
    iget-object v3, p0, Ld7/root/MainActivity;->j:Ljava/io/FileOutputStream;

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/FileDescriptor;->sync()V

    iget-object v3, p0, Ld7/root/MainActivity;->j:Ljava/io/FileOutputStream;

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    .line 40
    :catch_4
    iput-object v4, p0, Ld7/root/MainActivity;->j:Ljava/io/FileOutputStream;

    .line 41
    new-instance v3, Le;

    invoke-direct {v3, p0, v7}, Le;-><init>(Ld7/root/MainActivity;B)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 42
    :cond_7
    new-instance v3, Le;

    invoke-direct {v3, p0, v2}, Le;-><init>(Ld7/root/MainActivity;B)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 43
    throw v1

    .line 44
    :pswitch_0
    sget v0, Ld7/root/MainActivity;->k:I

    .line 45
    iget-object p0, p0, Ld7/root/MainActivity;->b:Landroid/widget/ScrollView;

    const/16 v0, 0x82

    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void

    .line 46
    :pswitch_1
    sget v0, Ld7/root/MainActivity;->k:I

    .line 47
    iget-object v0, p0, Ld7/root/MainActivity;->f:Landroid/os/Handler;

    const-string v3, "-c"

    const-string v4, "su"

    :try_start_6
    new-instance v5, Ljava/lang/ProcessBuilder;

    const-string v6, "/data/adb/ksud soft-reboot"

    filled-new-array {v4, v3, v6}, [Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 48
    invoke-virtual {v5, v2}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Process;->waitFor()I

    move-result v5

    if-eqz v5, :cond_8

    .line 49
    new-instance v6, Ljava/io/File;

    iget-object v7, p0, Ld7/root/MainActivity;->e:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v7

    const-string v8, "ksud"

    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 50
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_8

    .line 51
    new-instance v5, Ljava/lang/ProcessBuilder;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " soft-reboot"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v4, v3, v6}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v5, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 52
    invoke-virtual {v5, v2}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Process;->waitFor()I

    move-result v5

    :cond_8
    if-eqz v5, :cond_9

    .line 53
    new-instance v2, Le;

    invoke-direct {v2, p0, v1}, Le;-><init>(Ld7/root/MainActivity;B)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_5

    goto :goto_7

    .line 54
    :catch_5
    new-instance v1, Le;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v2}, Le;-><init>(Ld7/root/MainActivity;B)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_9
    :goto_7
    return-void

    .line 55
    :pswitch_2
    sget v0, Ld7/root/MainActivity;->k:I

    .line 56
    const-string v0, "su \u063a\u064a\u0631 \u0645\u062a\u0627\u062d - \u064a\u062c\u0628 \u062a\u0641\u0639\u064a\u0644 \u0627\u0644\u0631\u0648\u062a \u0623\u0648\u0644\u0627\u064b"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 57
    :pswitch_3
    sget v0, Ld7/root/MainActivity;->k:I

    .line 58
    const-string v0, "\u0641\u0634\u0644 \u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0646\u0627\u0639\u0645\u0629"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 59
    :pswitch_4
    sget v0, Ld7/root/MainActivity;->k:I

    invoke-virtual {p0}, Ld7/root/MainActivity;->a()V

    return-void

    :pswitch_5
    sget v0, Ld7/root/MainActivity;->k:I

    .line 60
    const-string v0, "\u062a\u0645 \u062d\u0641\u0638 \u0627\u0644\u0633\u062c\u0644"

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 61
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
