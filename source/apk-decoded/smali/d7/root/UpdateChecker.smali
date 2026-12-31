.class public Ld7/root/UpdateChecker;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private a:Landroid/app/Activity;

.field private newer:Z

.field private tag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Ld7/root/UpdateChecker;->a:Landroid/app/Activity;
    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3
    new-instance v0, Landroid/content/Intent;
    iget-object v1, p0, Ld7/root/UpdateChecker;->a:Landroid/app/Activity;
    const-class v2, Ld7/root/UpdateActivity;
    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    iget-object v1, p0, Ld7/root/UpdateChecker;->a:Landroid/app/Activity;
    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public run()V
    .locals 5
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-virtual {v0}, Landroid/os/Looper;->isCurrentThread()Z
    move-result v0
    if-nez v0, :ui
    invoke-static {}, Ld7/root/UpdateActivity;->latest()[Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :post
    const/4 v1, 0x0
    aget-object v1, v0, v1
    iget-object v2, p0, Ld7/root/UpdateChecker;->a:Landroid/app/Activity;
    invoke-static {v2}, Ld7/root/UpdateActivity;->current(Landroid/content/Context;)I
    move-result v2
    invoke-static {v1}, Ld7/root/UpdateActivity;->verOf(Ljava/lang/String;)I
    move-result v3
    if-le v3, v2, :post
    const/4 v2, 0x1
    iput-boolean v2, p0, Ld7/root/UpdateChecker;->newer:Z
    iput-object v1, p0, Ld7/root/UpdateChecker;->tag:Ljava/lang/String;
    :post
    iget-object v0, p0, Ld7/root/UpdateChecker;->a:Landroid/app/Activity;
    invoke-virtual {v0, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
    :ui
    iget-boolean v0, p0, Ld7/root/UpdateChecker;->newer:Z
    if-nez v0, :show
    return-void
    :show
    new-instance v0, Landroid/app/AlertDialog$Builder;
    iget-object v1, p0, Ld7/root/UpdateChecker;->a:Landroid/app/Activity;
    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v1, "\u064a\u062a\u0648\u0641\u0631 \u062a\u062d\u062f\u064a\u062b"
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "\u0627\u0644\u0625\u0635\u062f\u0627\u0631 "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-object v2, p0, Ld7/root/UpdateChecker;->tag:Ljava/lang/String;
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, " \u0645\u062a\u0627\u062d. \u062a\u062d\u062f\u064a\u062b \u0627\u0644\u0622\u0646\u061f"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "\u062a\u062d\u062f\u064a\u062b \u0627\u0644\u0622\u0646"
    invoke-virtual {v0, v1, p0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    const-string v1, "\u0644\u0627\u062d\u0642\u0627\u064b"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    move-result-object v0
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    return-void
.end method
