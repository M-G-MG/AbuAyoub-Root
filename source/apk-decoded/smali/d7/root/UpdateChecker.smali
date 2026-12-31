.class public Ld7/root/UpdateChecker;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;


# instance fields
.field private a:Landroid/app/Activity;

.field private newer:Z


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Ld7/root/UpdateChecker;->a:Landroid/app/Activity;
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-virtual {v0}, Landroid/os/Looper;->isCurrentThread()Z
    move-result v0
    if-nez v0, :ui
    invoke-static {}, Ld7/root/UpdateActivity;->latest()[Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :post
    const/4 v1, 0x0
    aget-object v0, v0, v1
    iget-object v1, p0, Ld7/root/UpdateChecker;->a:Landroid/app/Activity;
    invoke-static {v1}, Ld7/root/UpdateActivity;->current(Landroid/content/Context;)I
    move-result v1
    invoke-static {v0}, Ld7/root/UpdateActivity;->verOf(Ljava/lang/String;)I
    move-result v0
    if-le v0, v1, :post
    const/4 v0, 0x1
    iput-boolean v0, p0, Ld7/root/UpdateChecker;->newer:Z
    :post
    iget-object v0, p0, Ld7/root/UpdateChecker;->a:Landroid/app/Activity;
    invoke-virtual {v0, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
    :ui
    iget-boolean v0, p0, Ld7/root/UpdateChecker;->newer:Z
    if-nez v0, :go
    return-void
    :go
    new-instance v0, Landroid/content/Intent;
    iget-object v1, p0, Ld7/root/UpdateChecker;->a:Landroid/app/Activity;
    const-class v2, Ld7/root/UpdateActivity;
    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    iget-object v1, p0, Ld7/root/UpdateChecker;->a:Landroid/app/Activity;
    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method
