.class public Ld7/root/UpdateActivity;
.super Landroid/app/Activity;
.implements Ljava/lang/Runnable;


# instance fields
.field private out:Landroid/widget/TextView;

.field private result:Ljava/lang/String;

.field private url:Ljava/lang/String;

.field private hasUpdate:Z

.field private installing:Z

.field private needInstaller:Z

.field private downloaded:Z


# direct methods
.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V
    return-void
.end method

.method public static current(Landroid/content/Context;)I
    .locals 3
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v0
    iget v0, v0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :e
    return v0
    :e
    move-exception v0
    const/4 v0, 0x0
    return v0
.end method

.method public static verOf(Ljava/lang/String;)I
    .locals 2
    :try_start_0
    const-string v0, "[^0-9]"
    const-string v1, ""
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :e
    return p0
    :e
    move-exception p0
    const/4 p0, 0x0
    return p0
.end method

.method public static showVersion(Landroid/app/Activity;)V
    .locals 4
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    const-string v1, "abuayoubver"
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :done
    instance-of v1, v0, Landroid/widget/TextView;
    if-eqz v1, :done
    check-cast v0, Landroid/widget/TextView;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "V"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-static {p0}, Ld7/root/UpdateActivity;->current(Landroid/content/Context;)I
    move-result v2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :done
    return-void
.end method

.method public static latest()[Ljava/lang/String;
    .locals 9
    :try_start_0
    new-instance v0, Ljava/net/URL;
    const-string v1, "https://api.github.com/repos/M-G-MG/AbuAyoub-Root/releases/latest"
    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v0
    check-cast v0, Ljava/net/HttpURLConnection;
    const-string v1, "User-Agent"
    const-string v2, "AbuAyoub-Updater"
    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    const-string v1, "Accept"
    const-string v2, "application/vnd.github+json"
    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    const/16 v1, 0x3a98
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v1
    new-instance v2, Ljava/io/BufferedReader;
    new-instance v3, Ljava/io/InputStreamReader;
    invoke-direct {v3, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    :rl
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v4
    if-eqz v4, :rld
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :rl
    :rld
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    new-instance v0, Lorg/json/JSONObject;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v1, "tag_name"
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "assets"
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v0
    const/4 v2, 0x0
    const/4 v3, 0x0
    :aloop
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I
    move-result v4
    if-ge v3, v4, :adone
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v4
    const-string v5, "name"
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    const-string v6, ".apk"
    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :anext
    const-string v5, "browser_download_url"
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    goto :adone
    :anext
    add-int/lit8 v3, v3, 0x1
    goto :aloop
    :adone
    if-nez v2, :ok
    const/4 v0, 0x0
    return-object v0
    :ok
    const/4 v0, 0x2
    new-array v0, v0, [Ljava/lang/String;
    const/4 v3, 0x0
    aput-object v1, v0, v3
    const/4 v1, 0x1
    aput-object v2, v0, v1
    return-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :err
    :err
    move-exception v0
    const/4 v0, 0x0
    return-object v0
.end method

.method private checkTask()V
    .locals 5
    invoke-static {}, Ld7/root/UpdateActivity;->latest()[Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0x0
    if-nez v0, :got
    const-string v0, "\u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u062a\u062d\u062f\u064a\u062b\u0627\u062a. \u062a\u0623\u0643\u062f \u0645\u0646 \u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a."
    iput-object v0, p0, Ld7/root/UpdateActivity;->result:Ljava/lang/String;
    iput-boolean v1, p0, Ld7/root/UpdateActivity;->hasUpdate:Z
    return-void
    :got
    aget-object v2, v0, v1
    const/4 v3, 0x1
    aget-object v0, v0, v3
    iput-object v0, p0, Ld7/root/UpdateActivity;->url:Ljava/lang/String;
    invoke-static {p0}, Ld7/root/UpdateActivity;->current(Landroid/content/Context;)I
    move-result v0
    invoke-static {v2}, Ld7/root/UpdateActivity;->verOf(Ljava/lang/String;)I
    move-result v4
    if-le v4, v0, :uptodate
    iput-boolean v3, p0, Ld7/root/UpdateActivity;->hasUpdate:Z
    return-void
    :uptodate
    iput-boolean v1, p0, Ld7/root/UpdateActivity;->hasUpdate:Z
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "\u0623\u0646\u062a \u0639\u0644\u0649 \u0622\u062e\u0631 \u0625\u0635\u062f\u0627\u0631 ("
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v0, ")."
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Ld7/root/UpdateActivity;->result:Ljava/lang/String;
    return-void
.end method

.method private installTask()V
    .locals 10
    const/4 v9, 0x0
    iput-boolean v9, p0, Ld7/root/UpdateActivity;->needInstaller:Z
    iput-boolean v9, p0, Ld7/root/UpdateActivity;->downloaded:Z
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    :try_start_0
    new-instance v1, Ljava/net/URL;
    iget-object v2, p0, Ld7/root/UpdateActivity;->url:Ljava/lang/String;
    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v1
    check-cast v1, Ljava/net/HttpURLConnection;
    const-string v2, "User-Agent"
    const-string v3, "AbuAyoub-Updater"
    invoke-virtual {v1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V
    const/16 v2, 0x7530
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v2
    new-instance v3, Ljava/io/File;
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;
    move-result-object v4
    const-string v5, "update.apk"
    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    new-instance v4, Ljava/io/FileOutputStream;
    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    const/16 v5, 0x4000
    new-array v5, v5, [B
    :dl
    invoke-virtual {v2, v5}, Ljava/io/InputStream;->read([B)I
    move-result v6
    if-ltz v6, :dldone
    const/4 v7, 0x0
    invoke-virtual {v4, v5, v7, v6}, Ljava/io/FileOutputStream;->write([BII)V
    goto :dl
    :dldone
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->flush()V
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    const/4 v1, 0x1
    iput-boolean v1, p0, Ld7/root/UpdateActivity;->downloaded:Z
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "cp '"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, "' /data/local/tmp/upd_abuayoub.apk && chmod 644 /data/local/tmp/upd_abuayoub.apk && pm install -r -d /data/local/tmp/upd_abuayoub.apk 2>&1; rm -f /data/local/tmp/upd_abuayoub.apk"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const-string v2, "su"
    const-string v3, "-c"
    filled-new-array {v2, v3, v1}, [Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/ProcessBuilder;
    invoke-direct {v2, v1}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V
    const/4 v1, 0x1
    invoke-virtual {v2, v1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;
    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;
    move-result-object v2
    new-instance v3, Ljava/io/BufferedReader;
    new-instance v4, Ljava/io/InputStreamReader;
    invoke-direct {v4, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :pl
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object v4
    if-eqz v4, :pld
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :pl
    :pld
    invoke-virtual {v1}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :err
    goto :fin
    :err
    move-exception v1
    :fin
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "Success"
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :fail
    const-string v0, "[\u2713] \u062a\u0645 \u0627\u0644\u062a\u062d\u062f\u064a\u062b \u0628\u0646\u062c\u0627\u062d. \u0623\u0639\u062f \u0641\u062a\u062d \u0627\u0644\u062a\u0637\u0628\u064a\u0642."
    iput-object v0, p0, Ld7/root/UpdateActivity;->result:Ljava/lang/String;
    iput-boolean v9, p0, Ld7/root/UpdateActivity;->needInstaller:Z
    return-void
    :fail
    iget-boolean v0, p0, Ld7/root/UpdateActivity;->downloaded:Z
    if-eqz v0, :dlfail
    const/4 v0, 0x1
    iput-boolean v0, p0, Ld7/root/UpdateActivity;->needInstaller:Z
    return-void
    :dlfail
    const-string v0, "\u062a\u0639\u0630\u0651\u0631 \u062a\u0646\u0632\u064a\u0644 \u0627\u0644\u062a\u062d\u062f\u064a\u062b. \u062a\u0623\u0643\u062f \u0645\u0646 \u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a."
    iput-object v0, p0, Ld7/root/UpdateActivity;->result:Ljava/lang/String;
    iput-boolean v9, p0, Ld7/root/UpdateActivity;->needInstaller:Z
    return-void
.end method

.method private launchInstaller()V
    .locals 4
    const-string v0, "content://d7.root.apkprovider/update.apk"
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
    iget-object v2, p0, Ld7/root/UpdateActivity;->out:Landroid/widget/TextView;
    const-string v3, "\u062a\u0645 \u062a\u0646\u0632\u064a\u0644 \u0627\u0644\u062a\u062d\u062f\u064a\u062b. \u0627\u0636\u063a\u0637 \"\u062a\u062b\u0628\u064a\u062a\" \u0644\u0625\u0643\u0645\u0627\u0644 \u0627\u0644\u062a\u062d\u062f\u064a\u062b."
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :e
    return-void
    :e
    move-exception v0
    iget-object v1, p0, Ld7/root/UpdateActivity;->out:Landroid/widget/TextView;
    const-string v2, "\u062a\u0639\u0630\u0651\u0631 \u0641\u062a\u062d \u0634\u0627\u0634\u0629 \u0627\u0644\u062a\u062b\u0628\u064a\u062a."
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 2
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
    const v0, 0x7f040008
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V
    const-string v0, "\u062a\u062d\u062f\u064a\u062b \u0627\u0644\u062a\u0637\u0628\u064a\u0642"
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V
    const v0, 0x01020014
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Ld7/root/UpdateActivity;->out:Landroid/widget/TextView;
    const-string v1, "\u062c\u0627\u0631\u064a \u0627\u0644\u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u062a\u062d\u062f\u064a\u062b\u0627\u062a..."
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v1, 0x0
    iput-boolean v1, p0, Ld7/root/UpdateActivity;->installing:Z
    new-instance v0, Ljava/lang/Thread;
    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    return-void
.end method

.method public run()V
    .locals 2
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-virtual {v0}, Landroid/os/Looper;->isCurrentThread()Z
    move-result v0
    if-nez v0, :ui
    iget-boolean v0, p0, Ld7/root/UpdateActivity;->installing:Z
    if-eqz v0, :chk
    invoke-direct {p0}, Ld7/root/UpdateActivity;->installTask()V
    goto :post
    :chk
    invoke-direct {p0}, Ld7/root/UpdateActivity;->checkTask()V
    :post
    invoke-virtual {p0, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
    :ui
    iget-boolean v0, p0, Ld7/root/UpdateActivity;->installing:Z
    if-eqz v0, :checked
    iget-boolean v0, p0, Ld7/root/UpdateActivity;->needInstaller:Z
    if-eqz v0, :showres
    invoke-direct {p0}, Ld7/root/UpdateActivity;->launchInstaller()V
    goto :reset
    :showres
    iget-object v0, p0, Ld7/root/UpdateActivity;->out:Landroid/widget/TextView;
    iget-object v1, p0, Ld7/root/UpdateActivity;->result:Ljava/lang/String;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :reset
    const/4 v0, 0x0
    iput-boolean v0, p0, Ld7/root/UpdateActivity;->installing:Z
    iput-boolean v0, p0, Ld7/root/UpdateActivity;->needInstaller:Z
    return-void
    :checked
    iget-boolean v0, p0, Ld7/root/UpdateActivity;->hasUpdate:Z
    if-nez v0, :auto
    iget-object v0, p0, Ld7/root/UpdateActivity;->out:Landroid/widget/TextView;
    iget-object v1, p0, Ld7/root/UpdateActivity;->result:Ljava/lang/String;
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
    :auto
    const/4 v0, 0x1
    iput-boolean v0, p0, Ld7/root/UpdateActivity;->installing:Z
    iget-object v0, p0, Ld7/root/UpdateActivity;->out:Landroid/widget/TextView;
    const-string v1, "\u062c\u0627\u0631\u064a \u0627\u0644\u062a\u0646\u0632\u064a\u0644 \u0648\u0627\u0644\u062a\u062b\u0628\u064a\u062a..."
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v0, Ljava/lang/Thread;
    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    return-void
.end method
