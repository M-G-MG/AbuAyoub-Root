.class public Ld7/root/DeepCheck;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static u16([BI)I
    .locals 2
    aget-byte v0, p0, p1
    and-int/lit16 v0, v0, 0xff
    add-int/lit8 p1, p1, 0x1
    aget-byte v1, p0, p1
    and-int/lit16 v1, v1, 0xff
    shl-int/lit8 v1, v1, 0x8
    or-int v0, v0, v1
    return v0
.end method

.method private static u32([BI)I
    .locals 2
    aget-byte v0, p0, p1
    and-int/lit16 v0, v0, 0xff
    add-int/lit8 v1, p1, 0x1
    aget-byte v1, p0, v1
    and-int/lit16 v1, v1, 0xff
    shl-int/lit8 v1, v1, 0x8
    or-int v0, v0, v1
    add-int/lit8 v1, p1, 0x2
    aget-byte v1, p0, v1
    and-int/lit16 v1, v1, 0xff
    shl-int/lit8 v1, v1, 0x10
    or-int v0, v0, v1
    add-int/lit8 v1, p1, 0x3
    aget-byte v1, p0, v1
    and-int/lit16 v1, v1, 0xff
    shl-int/lit8 v1, v1, 0x18
    or-int v0, v0, v1
    return v0
.end method

.method private static cave([BII)I
    .locals 3
    const/4 v0, 0x0
    const/4 v1, 0x0
    :loop
    if-ge p1, p2, :done
    aget-byte v2, p0, p1
    if-nez v2, :nz
    add-int/lit8 v1, v1, 0x1
    if-le v1, v0, :inc
    move v0, v1
    goto :inc
    :nz
    const/4 v1, 0x0
    :inc
    add-int/lit8 p1, p1, 0x1
    goto :loop
    :done
    return v0
.end method

.method public static check(Ld7/root/SimulatorActivity;)V
    .locals 15
    sget v14, Ld7/root/SimulatorActivity;->g:I
    const-string v1, ""
    invoke-virtual {p0, v1, v14}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V
    const-string v1, "[*] \u0627\u0644\u0641\u062d\u0635 \u0627\u0644\u0639\u0645\u064a\u0642 (\u0647\u0644 \u064a\u0646\u062c\u062d \u062d\u0642\u0646 \u0627\u0644\u0634\u0650\u0644-\u0643\u0648\u062f\u061f):"
    invoke-virtual {p0, v1, v14}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    :try_start_0
    new-instance v1, Ljava/io/File;
    const-string v2, "/system/lib64/libc++.so"
    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    new-instance v2, Ljava/io/RandomAccessFile;
    const-string v3, "r"
    invoke-direct {v2, v1, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J
    move-result-wide v3
    long-to-int v3, v3
    new-array v0, v3, [B
    invoke-virtual {v2, v0}, Ljava/io/RandomAccessFile;->readFully([B)V
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    const/16 v1, 0x20
    invoke-static {v0, v1}, Ld7/root/DeepCheck;->u32([BI)I
    move-result v1
    const/16 v2, 0x36
    invoke-static {v0, v2}, Ld7/root/DeepCheck;->u16([BI)I
    move-result v2
    const/16 v3, 0x38
    invoke-static {v0, v3}, Ld7/root/DeepCheck;->u16([BI)I
    move-result v3

    const/4 v4, 0x0
    const/4 v5, 0x0
    :loop
    if-ge v4, v3, :loopend
    mul-int v6, v4, v2
    add-int v6, v6, v1
    invoke-static {v0, v6}, Ld7/root/DeepCheck;->u32([BI)I
    move-result v7
    const/4 v8, 0x1
    if-ne v7, v8, :next
    add-int/lit8 v7, v6, 0x4
    invoke-static {v0, v7}, Ld7/root/DeepCheck;->u32([BI)I
    move-result v7
    and-int/lit8 v7, v7, 0x1
    if-eqz v7, :next
    add-int/lit8 v7, v6, 0x8
    invoke-static {v0, v7}, Ld7/root/DeepCheck;->u32([BI)I
    move-result v7
    add-int/lit8 v8, v6, 0x20
    invoke-static {v0, v8}, Ld7/root/DeepCheck;->u32([BI)I
    move-result v8
    add-int v8, v7, v8
    and-int/lit16 v9, v8, 0xfff
    const/16 v12, 0x1000
    sub-int v9, v12, v9
    and-int/lit16 v9, v9, 0xfff
    invoke-static {v0, v7, v8}, Ld7/root/DeepCheck;->cave([BII)I
    move-result v10
    if-lt v9, v10, :usecave
    move v11, v9
    goto :haveavail
    :usecave
    move v11, v10
    :haveavail
    if-le v11, v5, :next
    move v5, v11
    :next
    add-int/lit8 v4, v4, 0x1
    goto :loop
    :loopend

    const-string v1, "\u0627\u0644\u0645\u0644\u0641: /system/lib64/libc++.so (\u0627\u0644\u0642\u0637\u0627\u0639 \u0627\u0644\u062a\u0646\u0641\u064a\u0630\u064a)"
    invoke-virtual {p0, v1, v14}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V
    const-string v1, "\u0627\u0644\u0645\u0637\u0644\u0648\u0628 \u0644\u0644\u062d\u0642\u0646 \u2248 464 \u0628\u0627\u064a\u062a"
    invoke-virtual {p0, v1, v14}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "\u0623\u0643\u0628\u0631 \u0641\u0631\u0627\u063a \u0645\u062a\u0627\u062d \u0641\u0639\u0644\u064a\u064b\u0627: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v2, " \u0628\u0627\u064a\u062a"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {p0, v1, v14}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V

    const/16 v2, 0x1d0
    if-lt v5, v2, :fail
    sget v2, Ld7/root/SimulatorActivity;->e:I
    const-string v1, "[\u2713] \u0627\u0644\u062d\u0642\u0646 \u0645\u062f\u0639\u0648\u0645 \u2014 \u0627\u0644\u0631\u0648\u062a \u0642\u0627\u0628\u0644 \u0644\u0644\u0639\u0645\u0644 \u0639\u0644\u0649 \u0647\u0630\u0627 \u0627\u0644\u0641\u0650\u0631\u0645\u0648\u064a\u0631"
    invoke-virtual {p0, v1, v2}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V
    goto :done
    :fail
    sget v2, Ld7/root/SimulatorActivity;->f:I
    const-string v1, "[x] \u0627\u0644\u062d\u0642\u0646 \u063a\u064a\u0631 \u0645\u062f\u0639\u0648\u0645 \u2014 \u0627\u0644\u0641\u0631\u0627\u063a \u063a\u064a\u0631 \u0643\u0627\u0641\u064d\u060c \u0627\u0644\u0631\u0648\u062a \u0633\u064a\u0641\u0634\u0644 \u0631\u063a\u0645 \u062a\u0648\u0627\u0641\u0642 \u0627\u0644\u0646\u0648\u0627\u0629"
    invoke-virtual {p0, v1, v2}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V
    :done
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :err
    return-void
    :err
    move-exception v1
    sget v2, Ld7/root/SimulatorActivity;->f:I
    const-string v1, "\u062a\u0639\u0630\u0651\u0631 \u0625\u0643\u0645\u0627\u0644 \u0627\u0644\u0641\u062d\u0635 \u0627\u0644\u0639\u0645\u064a\u0642 (\u0642\u062f \u0644\u0627 \u064a\u0643\u0648\u0646 \u0627\u0644\u0645\u0644\u0641 \u0645\u0642\u0631\u0648\u0621\u064b\u0627)"
    invoke-virtual {p0, v1, v2}, Ld7/root/SimulatorActivity;->a(Ljava/lang/String;I)V
    return-void
.end method
