.class public Ld7/root/SimulatorActivity;
.super Landroid/app/Activity;
.source "r8-map-id-09f479185d9b592d3e04a76f4cd72561bd59ad6ed516a4ebddf218b7d6e8a665"


# static fields
.field public static final e:I

.field public static final f:I

.field public static final g:I

.field public static final h:[[I


# instance fields
.field public a:Landroid/widget/TextView;

.field public b:Landroid/widget/ScrollView;

.field public c:Landroid/widget/Button;

.field public final d:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 11

    .line 1
    const-string v0, "#4CAF50"

    .line 2
    .line 3
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    sput v0, Ld7/root/SimulatorActivity;->e:I

    .line 8
    .line 9
    const-string v0, "#F44336"

    .line 10
    .line 11
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    sput v0, Ld7/root/SimulatorActivity;->f:I

    .line 16
    .line 17
    const-string v0, "#42A5F5"

    .line 18
    .line 19
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    sput v0, Ld7/root/SimulatorActivity;->g:I

    .line 24
    .line 25
    const/16 v0, 0xc

    .line 26
    .line 27
    const/4 v1, 0x5

    .line 28
    const/16 v2, 0xa

    .line 29
    .line 30
    filled-new-array {v0, v1, v2}, [I

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    const/16 v4, 0xd

    .line 35
    .line 36
    filled-new-array {v4, v1, v2}, [I

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    const/16 v5, 0xf

    .line 41
    .line 42
    filled-new-array {v4, v1, v5}, [I

    .line 43
    .line 44
    .line 45
    move-result-object v4

    .line 46
    const/16 v6, 0xe

    .line 47
    .line 48
    filled-new-array {v6, v1, v5}, [I

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    const/4 v7, 0x1

    .line 53
    const/4 v8, 0x6

    .line 54
    filled-new-array {v6, v8, v7}, [I

    .line 55
    .line 56
    .line 57
    move-result-object v7

    .line 58
    filled-new-array {v5, v8, v8}, [I

    .line 59
    .line 60
    .line 61
    move-result-object v5

    .line 62
    const/16 v6, 0x10

    .line 63
    .line 64
    filled-new-array {v6, v8, v0}, [I

    .line 65
    .line 66
    .line 67
    move-result-object v9

    .line 68
    const/16 v0, 0x11

    .line 69
    .line 70
    const/16 v6, 0x12

    .line 71
    .line 72
    filled-new-array {v0, v8, v6}, [I

    .line 73
    .line 74
    .line 75
    move-result-object v10

    .line 76
    move-object v6, v1

    .line 77
    move-object v8, v5

    .line 78
    move-object v5, v4

    .line 79
    move-object v4, v2

    .line 80
    filled-new-array/range {v3 .. v10}, [[I

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    sput-object v0, Ld7/root/SimulatorActivity;->h:[[I

    .line 85
    .line 86
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iput-object v0, p0, Ld7/root/SimulatorActivity;->d:Ljava/util/concurrent/ExecutorService;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;I)V
    .locals 1

    .line 1
    new-instance v0, Ls;

    .line 2
    .line 3
    invoke-direct {v0, p0, p2, p1}, Ls;-><init>(Ld7/root/SimulatorActivity;ILjava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 7
    .line 8
    .line 9
    const-wide/16 p0, 0x50

    .line 10
    .line 11
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 12
    .line 13
    .line 14
    :catch_0
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    const p1, 0x7f040003

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(I)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    if-eqz p1, :cond_0

    .line 15
    .line 16
    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    const-string v0, "Abu Ayoub - \u0645\u062d\u0627\u0643\u064a \u0627\u0644\u0631\u0648\u062a"

    .line 21
    .line 22
    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    const/4 v0, 0x1

    .line 30
    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 31
    .line 32
    .line 33
    :cond_0
    const p1, 0x7f030012

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    check-cast p1, Landroid/widget/TextView;

    .line 41
    .line 42
    iput-object p1, p0, Ld7/root/SimulatorActivity;->a:Landroid/widget/TextView;

    .line 43
    .line 44
    const p1, 0x7f030011

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    check-cast p1, Landroid/widget/ScrollView;

    .line 52
    .line 53
    iput-object p1, p0, Ld7/root/SimulatorActivity;->b:Landroid/widget/ScrollView;

    .line 54
    .line 55
    const p1, 0x7f030006

    .line 56
    .line 57
    .line 58
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    check-cast p1, Landroid/widget/Button;

    .line 63
    .line 64
    iput-object p1, p0, Ld7/root/SimulatorActivity;->c:Landroid/widget/Button;

    .line 65
    .line 66
    new-instance v0, Lh;

    .line 67
    .line 68
    const/4 v1, 0x3

    .line 69
    invoke-direct {v0, p0, v1}, Lh;-><init>(Landroid/app/Activity;B)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    .line 74
    .line 75
    return-void
.end method

.method public final onNavigateUp()Z
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 2
    .line 3
    .line 4
    const/4 p0, 0x1

    .line 5
    return p0
.end method
