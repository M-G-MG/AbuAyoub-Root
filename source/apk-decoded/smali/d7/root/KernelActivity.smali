.class public Ld7/root/KernelActivity;
.super Landroid/app/Activity;
.implements Ljava/lang/Runnable;


# instance fields
.field private out:Landroid/widget/TextView;

.field private ready:Z

.field private err:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V
    return-void
.end method

.method private begin()V
    .locals 2
    const v0, 0x01020019
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    const/4 v1, 0x0
    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V
    iget-object v0, p0, Ld7/root/KernelActivity;->out:Landroid/widget/TextView;
    const-string v1, "\u062c\u0627\u0631\u064a \u0627\u0644\u062a\u062d\u0636\u064a\u0631..."
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v0, Ljava/lang/Thread;
    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    return-void
.end method

.method private work()V
    .locals 7
    const/4 v6, 0x0
    iput-boolean v6, p0, Ld7/root/KernelActivity;->ready:Z
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v0
    const-string v1, "kernelsu.apk"
    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object v0
    new-instance v2, Ljava/io/File;
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;
    move-result-object v3
    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v1, Ljava/io/FileOutputStream;
    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    const/16 v2, 0x2000
    new-array v2, v2, [B
    :cp
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I
    move-result v3
    if-ltz v3, :cpdone
    invoke-virtual {v1, v2, v6, v3}, Ljava/io/FileOutputStream;->write([BII)V
    goto :cp
    :cpdone
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    const/4 v0, 0x1
    iput-boolean v0, p0, Ld7/root/KernelActivity;->ready:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :err
    return-void
    :err
    move-exception v0
    const-string v1, "\u062a\u0639\u0630\u0651\u0631 \u062a\u062c\u0647\u064a\u0632 \u0645\u0644\u0641 \u0627\u0644\u062a\u062b\u0628\u064a\u062a."
    iput-object v1, p0, Ld7/root/KernelActivity;->err:Ljava/lang/String;
    return-void
.end method

.method private launchInstaller()V
    .locals 4
    const-string v0, "content://d7.root.apkprovider/kernelsu.apk"
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v0
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.intent.action.VIEW"
    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const-string v2, "application/vnd.android.package-archive"
    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;
    const v2, 0x10000001
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    :try_start_0
    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    iget-object v2, p0, Ld7/root/KernelActivity;->out:Landroid/widget/TextView;
    const-string v3, "\u0627\u0636\u063a\u0637 \"\u062a\u062b\u0628\u064a\u062a\" \u0641\u064a \u0634\u0627\u0634\u0629 \u0627\u0644\u0646\u0638\u0627\u0645 \u0644\u0625\u0643\u0645\u0627\u0644 \u062a\u062b\u0628\u064a\u062a \u0645\u062f\u064a\u0631 KernelSU.\n\u0628\u0639\u062f\u0647\u0627 \u0627\u0641\u062a\u062d \u062a\u0637\u0628\u064a\u0642 KernelSU \u0644\u0625\u0643\u0645\u0627\u0644 \u0627\u0644\u0625\u0639\u062f\u0627\u062f."
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :e
    return-void
    :e
    move-exception v0
    iget-object v1, p0, Ld7/root/KernelActivity;->out:Landroid/widget/TextView;
    const-string v2, "\u062a\u0639\u0630\u0651\u0631 \u0641\u062a\u062d \u0634\u0627\u0634\u0629 \u0627\u0644\u062a\u062b\u0628\u064a\u062a."
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method


# virtual methods
.method public doInstall(Landroid/view/View;)V
    .locals 0
    invoke-direct {p0}, Ld7/root/KernelActivity;->begin()V
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
    const v0, 0x7f040007
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V
    const-string v0, "\u062a\u062b\u0628\u064a\u062a \u0627\u0644\u0643\u064a\u0631\u0646\u0644"
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V
    const v0, 0x01020014
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Ld7/root/KernelActivity;->out:Landroid/widget/TextView;
    const-string v1, "\u0647\u0630\u0627 \u064a\u062b\u0628\u0651\u062a \u0645\u062f\u064a\u0631 KernelSU \u0627\u0644\u0645\u0631\u0641\u0642 \u062f\u0627\u062e\u0644 \u0627\u0644\u062a\u0637\u0628\u064a\u0642 \u0643\u062a\u0637\u0628\u064a\u0642 \u0639\u0627\u062f\u064a (\u0628\u062f\u0648\u0646 \u0631\u0648\u062a).\n\u0627\u0636\u063a\u0637 \"\u062a\u062b\u0628\u064a\u062a \u0627\u0644\u0643\u064a\u0631\u0646\u0644\" \u062b\u0645 \"\u062a\u062b\u0628\u064a\u062a\" \u0641\u064a \u0634\u0627\u0634\u0629 \u0627\u0644\u0646\u0638\u0627\u0645.\n\u0628\u0639\u062f \u0627\u0644\u062a\u062b\u0628\u064a\u062a\u060c \u0627\u0641\u062a\u062d \u062a\u0637\u0628\u064a\u0642 KernelSU \u0644\u0625\u0643\u0645\u0627\u0644 \u0627\u0644\u0625\u0639\u062f\u0627\u062f \u0627\u0644\u0645\u0646\u0627\u0633\u0628 \u0644\u062c\u0647\u0627\u0632\u0643."
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public run()V
    .locals 2
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-virtual {v0}, Landroid/os/Looper;->isCurrentThread()Z
    move-result v0
    if-nez v0, :ui
    invoke-direct {p0}, Ld7/root/KernelActivity;->work()V
    invoke-virtual {p0, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
    :ui
    const v0, 0x01020019
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V
    iget-boolean v0, p0, Ld7/root/KernelActivity;->ready:Z
    if-eqz v0, :fail
    invoke-direct {p0}, Ld7/root/KernelActivity;->launchInstaller()V
    return-void
    :fail
    iget-object v0, p0, Ld7/root/KernelActivity;->out:Landroid/widget/TextView;
    iget-object v1, p0, Ld7/root/KernelActivity;->err:Ljava/lang/String;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method
