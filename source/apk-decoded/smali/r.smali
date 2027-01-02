.class public final synthetic Lr;
.super Ljava/lang/Object;
.source "r8-map-id-09f479185d9b592d3e04a76f4cd72561bd59ad6ed516a4ebddf218b7d6e8a665"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:B

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;B)V
    .locals 0

    .line 1
    iput-byte p2, p0, Lr;->a:B

    .line 2
    .line 3
    iput-object p1, p0, Lr;->b:Ljava/lang/Object;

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
    .locals 22

    move-object/from16 v0, p0

    iget-byte v1, v0, Lr;->a:B

    const/4 v2, 0x1

    iget-object v0, v0, Lr;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    check-cast v0, Lq;

    sget-object v1, Lq;->c:[Ljava/lang/String;

    .line 1
    invoke-virtual {v0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    invoke-virtual {v0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const-string v1, "su \u063a\u064a\u0631 \u0645\u062a\u0627\u062d - \u064a\u062c\u0628 \u062a\u0641\u0639\u064a\u0644 \u0627\u0644\u0631\u0648\u062a \u0623\u0648\u0644\u0627\u064b"

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 3
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void

    .line 4
    :pswitch_0
    check-cast v0, Ld7/root/SimulatorActivity;

    sget v1, Ld7/root/SimulatorActivity;->e:I

    .line 5
    iget-object v0, v0, Ld7/root/SimulatorActivity;->b:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void

    .line 6
    :pswitch_1
    check-cast v0, Ld7/root/SimulatorActivity;

    sget v1, Ld7/root/SimulatorActivity;->e:I

    .line 7
    iget-object v0, v0, Ld7/root/SimulatorActivity;->c:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/view/View;->setEnabled(Z)V

    return-void

    .line 8
    :pswitch_2
    check-cast v0, Ld7/root/SimulatorActivity;

    .line 9
    const-string v1, "os.version"

    const-string v3, "uname"

    const-string v4, "\u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641"

    sget v5, Ld7/root/SimulatorActivity;->f:I

    sget v6, Ld7/root/SimulatorActivity;->e:I

    sget v7, Ld7/root/SimulatorActivity;->g:I

    const-string v8, "[*] Abu Ayoub - \u0645\u062d\u0627\u0643\u064a \u0641\u062d\u0635 \u062f\u0639\u0645 \u0627\u0644\u0631\u0648\u062a"

    invoke-virtual {v0, v8, v7}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 10
    const-string v8, "================================"

    invoke-virtual {v0, v8, v7}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 11
    const-string v9, ""

    const/4 v10, 0x0

    invoke-virtual {v0, v9, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 12
    const-string v11, "[*] \u0645\u0639\u0644\u0648\u0645\u0627\u062a \u0627\u0644\u062c\u0647\u0627\u0632:"

    invoke-virtual {v0, v11, v7}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 13
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "    \u0627\u0644\u0634\u0631\u0643\u0629: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v12, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 14
    invoke-virtual {v0, v11, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 15
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "    \u0627\u0644\u0645\u0648\u062f\u064a\u0644: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v12, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 16
    invoke-virtual {v0, v11, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 17
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "    \u0627\u0644\u062c\u0647\u0627\u0632: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v12, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 18
    invoke-virtual {v0, v11, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 19
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "    \u0627\u0644\u0644\u0648\u062d\u0629: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v12, Landroid/os/Build;->BOARD:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 20
    invoke-virtual {v0, v11, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 21
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "    \u0627\u0644\u0639\u062a\u0627\u062f: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v12, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 22
    invoke-virtual {v0, v11, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 23
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "    \u0625\u0635\u062f\u0627\u0631 \u0623\u0646\u062f\u0631\u0648\u064a\u062f: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v12, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 24
    invoke-virtual {v0, v11, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 25
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "    \u0645\u0633\u062a\u0648\u0649 SDK: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 26
    invoke-virtual {v0, v11, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 27
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "    \u062a\u062d\u062f\u064a\u062b \u0627\u0644\u0623\u0645\u0627\u0646: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v12, Landroid/os/Build$VERSION;->SECURITY_PATCH:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 28
    invoke-virtual {v0, v11, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 29
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "    \u0631\u0642\u0645 \u0627\u0644\u0628\u0646\u0627\u0621: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v12, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 30
    invoke-virtual {v0, v11, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 31
    invoke-virtual {v0, v9, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 32
    const-string v11, "[*] \u0645\u0639\u0644\u0648\u0645\u0627\u062a \u0627\u0644\u0646\u0648\u0627\u0629:"

    invoke-virtual {v0, v11, v7}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 33
    :try_start_0
    new-instance v11, Ljava/lang/ProcessBuilder;

    const-string v12, "-a"

    filled-new-array {v3, v12}, [Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v11

    .line 34
    new-instance v12, Ljava/io/BufferedReader;

    new-instance v13, Ljava/io/InputStreamReader;

    invoke-virtual {v11}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v14

    invoke-direct {v13, v14}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v12, v13}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 35
    invoke-virtual {v12}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v12

    .line 36
    invoke-virtual {v11}, Ljava/lang/Process;->waitFor()I

    if-eqz v12, :cond_1

    .line 37
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v11
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v11, :cond_1

    goto :goto_1

    .line 38
    :catch_0
    :cond_1
    sget-object v11, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-static {v1, v11}, Lb;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 39
    :goto_1
    :try_start_1
    new-instance v11, Ljava/lang/ProcessBuilder;

    const-string v13, "-r"

    filled-new-array {v3, v13}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v11, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v11}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v3

    .line 40
    new-instance v11, Ljava/io/BufferedReader;

    new-instance v13, Ljava/io/InputStreamReader;

    invoke-virtual {v3}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v14

    invoke-direct {v13, v14}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v11, v13}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 41
    invoke-virtual {v11}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v11

    .line 42
    invoke-virtual {v3}, Ljava/lang/Process;->waitFor()I

    if-eqz v11, :cond_2

    .line 43
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    if-nez v3, :cond_2

    goto :goto_2

    .line 44
    :catch_1
    :cond_2
    const-string v3, "0.0"

    invoke-static {v1, v3}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 45
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "    \u0625\u0635\u062f\u0627\u0631 \u0627\u0644\u0646\u0648\u0627\u0629: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 46
    invoke-virtual {v0, v1, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 47
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "    \u0627\u0644\u0645\u0639\u0645\u0627\u0631\u064a\u0629: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    aget-object v3, v3, v10

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 48
    invoke-virtual {v0, v1, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 49
    invoke-virtual {v0, v9, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 50
    const-string v1, "[*] \u0641\u062d\u0648\u0635\u0627\u062a \u0627\u0644\u0623\u0645\u0627\u0646:"

    invoke-virtual {v0, v1, v7}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 51
    :try_start_2
    new-instance v1, Ljava/lang/ProcessBuilder;

    const-string v3, "getenforce"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1

    .line 52
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v12, Ljava/io/InputStreamReader;

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v13

    invoke-direct {v12, v13}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v12}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 53
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    .line 54
    invoke-virtual {v1}, Ljava/lang/Process;->waitFor()I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    if-eqz v3, :cond_3

    goto :goto_3

    :catch_2
    :cond_3
    move-object v3, v4

    .line 55
    :goto_3
    const-string v1, "    SELinux: "

    invoke-virtual {v1, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 56
    invoke-virtual {v0, v1, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 57
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "    Verified Boot: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "ro.boot.verifiedbootstate"

    .line 58
    invoke-static {v3, v4}, Lb;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 59
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 60
    invoke-virtual {v0, v1, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 61
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "    dm-verity: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "ro.boot.veritymode"

    .line 62
    invoke-static {v3, v4}, Lb;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 63
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 64
    invoke-virtual {v0, v1, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 65
    invoke-virtual {v0, v9, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 66
    const-string v1, "[*] \u0641\u062d\u0635 \u0627\u0644\u062a\u0648\u0627\u0641\u0642:"

    invoke-virtual {v0, v1, v7}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 67
    sget-object v1, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    aget-object v1, v1, v10

    const-string v3, "arm64-v8a"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 68
    const-string v3, "    arm64-v8a: \u0645\u062f\u0639\u0648\u0645"

    invoke-virtual {v0, v3, v6}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    goto :goto_4

    .line 69
    :cond_4
    const-string v3, "    arm64-v8a: \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645"

    invoke-virtual {v0, v3, v5}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 70
    :goto_4
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 71
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v12, "    SDK >= 32: \u0645\u062f\u0639\u0648\u0645 (SDK "

    invoke-direct {v4, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v6}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 72
    :try_start_3
    const-string v3, "android.net.IpSecManager"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_3
    .catch Ljava/lang/ClassNotFoundException; {:try_start_3 .. :try_end_3} :catch_3

    move v3, v2

    goto :goto_5

    :catch_3
    move v3, v10

    :goto_5
    if-eqz v3, :cond_5

    .line 73
    const-string v4, "    IpSecManager: \u0645\u062f\u0639\u0648\u0645"

    invoke-virtual {v0, v4, v6}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    goto :goto_6

    .line 74
    :cond_5
    const-string v4, "    IpSecManager: \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645"

    invoke-virtual {v0, v4, v5}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 75
    :goto_6
    invoke-virtual {v0, v9, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 76
    const-string v4, "[*] \u0641\u062d\u0635 \u062a\u0648\u0627\u0641\u0642 \u0627\u0644\u0646\u0648\u0627\u0629 (KMI):"

    invoke-virtual {v0, v4, v7}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 77
    :try_start_4
    sget-object v4, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 78
    const-string v12, "\\."

    invoke-virtual {v4, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    aget-object v4, v4, v10

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_7

    :catch_4
    move v4, v10

    .line 79
    :goto_7
    :try_start_5
    const-string v12, "[.\\-]"

    invoke-virtual {v11, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    .line 80
    aget-object v12, v11, v10

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    .line 81
    aget-object v11, v11, v2

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    .line 82
    filled-new-array {v12, v11}, [I

    move-result-object v11
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_8

    .line 83
    :catch_5
    filled-new-array {v10, v10}, [I

    move-result-object v11

    .line 84
    :goto_8
    aget v12, v11, v10

    .line 85
    aget v11, v11, v2

    .line 86
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "    \u0623\u0646\u062f\u0631\u0648\u064a\u062f: "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, " | \u0627\u0644\u0646\u0648\u0627\u0629: "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, "."

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 87
    invoke-virtual {v0, v13, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 88
    invoke-virtual {v0, v9, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 89
    const-string v13, "    \u0627\u0644\u0625\u0635\u062f\u0627\u0631\u0627\u062a \u0627\u0644\u0645\u062f\u0639\u0648\u0645\u0629:"

    invoke-virtual {v0, v13, v7}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 90
    sget-object v13, Ld7/root/SimulatorActivity;->h:[[I

    array-length v15, v13

    move/from16 v16, v2

    move v2, v10

    move/from16 v17, v2

    move/from16 v18, v17

    :goto_9
    if-ge v2, v15, :cond_8

    aget-object v19, v13, v2

    move/from16 p0, v10

    .line 91
    new-instance v10, Ljava/lang/StringBuilder;

    move/from16 v20, v1

    const-string v1, "    android"

    invoke-direct {v10, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v1, v19, p0

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v1, v19, v16

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v21, 0x2

    aget v1, v19, v21

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 92
    aget v10, v19, p0

    if-ne v10, v4, :cond_6

    aget v10, v19, v16

    if-ne v10, v12, :cond_6

    aget v10, v19, v21

    if-ne v10, v11, :cond_6

    .line 93
    const-string v10, " \u2190 \u0645\u0637\u0627\u0628\u0642 \u062a\u0645\u0627\u0645\u0627\u064b"

    invoke-virtual {v1, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v6}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    move/from16 v10, p0

    move/from16 v17, v16

    goto :goto_a

    .line 94
    :cond_6
    aget v10, v19, v16

    if-ne v10, v12, :cond_7

    aget v10, v19, v21

    if-ne v10, v11, :cond_7

    .line 95
    const-string v10, " \u2190 \u0646\u0648\u0627\u0629 \u0645\u062a\u0648\u0627\u0641\u0642\u0629"

    invoke-virtual {v1, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v10, -0x100

    invoke-virtual {v0, v1, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    move/from16 v10, p0

    move/from16 v18, v16

    goto :goto_a

    :cond_7
    move/from16 v10, p0

    .line 96
    invoke-virtual {v0, v1, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    :goto_a
    add-int/lit8 v2, v2, 0x1

    move/from16 v1, v20

    goto :goto_9

    :cond_8
    move/from16 v20, v1

    .line 97
    invoke-virtual {v0, v9, v10}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    if-nez v17, :cond_a

    if-eqz v18, :cond_9

    goto :goto_b

    :cond_9
    const/4 v10, 0x0

    goto :goto_c

    :cond_a
    :goto_b
    move/from16 v10, v16

    :goto_c
    if-eqz v17, :cond_b

    .line 98
    const-string v1, "    \u062a\u0648\u0627\u0641\u0642 \u0627\u0644\u0646\u0648\u0627\u0629: \u0645\u062f\u0639\u0648\u0645 (KMI \u0645\u0637\u0627\u0628\u0642)"

    invoke-virtual {v0, v1, v6}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    :goto_d
    const/4 v1, 0x0

    goto :goto_e

    :cond_b
    if-eqz v18, :cond_c

    .line 99
    const-string v1, "    \u062a\u0648\u0627\u0641\u0642 \u0627\u0644\u0646\u0648\u0627\u0629: \u0645\u062f\u0639\u0648\u0645 (KMI \u0645\u062a\u0648\u0627\u0641\u0642 \u062c\u0632\u0626\u064a\u0627\u064b)"

    invoke-virtual {v0, v1, v6}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    goto :goto_d

    .line 100
    :cond_c
    const-string v1, "    \u062a\u0648\u0627\u0641\u0642 \u0627\u0644\u0646\u0648\u0627\u0629: \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645"

    invoke-virtual {v0, v1, v5}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    goto :goto_d

    .line 101
    :goto_e
    invoke-virtual {v0, v9, v1}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 102
    const-string v1, "[*] \u062d\u0627\u0644\u0629 \u0627\u0644\u0631\u0648\u062a:"

    invoke-virtual {v0, v1, v7}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 103
    new-instance v1, Ljava/io/File;

    const-string v2, "/system/bin/su"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    const-string v2, "\u063a\u064a\u0631 \u0645\u0648\u062c\u0648\u062f"

    const-string v4, "\u0645\u0648\u062c\u0648\u062f"

    if-nez v1, :cond_e

    new-instance v1, Ljava/io/File;

    const-string v13, "/system/xbin/su"

    invoke-direct {v1, v13}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_f

    :cond_d
    move-object v1, v2

    goto :goto_10

    :cond_e
    :goto_f
    move-object v1, v4

    .line 104
    :goto_10
    const-string v13, "    \u0645\u0644\u0641 su: "

    invoke-virtual {v13, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v13, 0x0

    .line 105
    invoke-virtual {v0, v1, v13}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 106
    new-instance v1, Ljava/io/File;

    const-string v15, "/dev/d7"

    invoke-direct {v1, v15}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_f

    move-object v2, v4

    .line 107
    :cond_f
    const-string v1, "    /dev/d7: "

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 108
    invoke-virtual {v0, v1, v13}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 109
    invoke-virtual {v0, v9, v13}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 110
    invoke-virtual {v0, v8, v7}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    if-eqz v20, :cond_10

    if-eqz v3, :cond_10

    if-eqz v10, :cond_10

    .line 111
    invoke-virtual {v0, v9, v13}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 112
    const-string v1, "    \u0627\u0644\u0646\u062a\u064a\u062c\u0629: \u0645\u062f\u0639\u0648\u0645"

    invoke-virtual {v0, v1, v6}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 113
    const-string v1, "    Abu Ayoub \u064a\u0645\u0643\u0646\u0647 \u0627\u0644\u0639\u0645\u0644 \u0639\u0644\u0649 \u0647\u0630\u0627 \u0627\u0644\u062c\u0647\u0627\u0632"

    invoke-virtual {v0, v1, v6}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    goto :goto_11

    .line 114
    :cond_10
    invoke-virtual {v0, v9, v13}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 115
    const-string v1, "    \u0627\u0644\u0646\u062a\u064a\u062c\u0629: \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645"

    invoke-virtual {v0, v1, v5}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    if-nez v20, :cond_11

    .line 116
    const-string v1, "    \u0627\u0644\u0633\u0628\u0628: \u0627\u0644\u0645\u0639\u0645\u0627\u0631\u064a\u0629 \u0644\u064a\u0633\u062a arm64-v8a"

    invoke-virtual {v0, v1, v5}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    :cond_11
    if-nez v3, :cond_12

    .line 117
    const-string v1, "    \u0627\u0644\u0633\u0628\u0628: IpSecManager \u063a\u064a\u0631 \u0645\u062a\u0648\u0641\u0631"

    invoke-virtual {v0, v1, v5}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    :cond_12
    if-nez v10, :cond_13

    .line 118
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "    \u0627\u0644\u0633\u0628\u0628: \u0627\u0644\u0646\u0648\u0627\u0629 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645\u0629"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v5}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    .line 119
    :cond_13
    :goto_11
    check-cast v0, Ld7/root/SimulatorActivity;

    invoke-static {v0}, Ld7/root/DeepCheck;->check(Ld7/root/SimulatorActivity;)V

    new-instance v1, Lr;

    move/from16 v2, v16

    invoke-direct {v1, v0, v2}, Lr;-><init>(Ljava/lang/Object;B)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
