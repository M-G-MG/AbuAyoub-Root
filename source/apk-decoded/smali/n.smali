.class public final synthetic Ln;
.super Ljava/lang/Object;
.source "r8-map-id-09f479185d9b592d3e04a76f4cd72561bd59ad6ed516a4ebddf218b7d6e8a665"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceClickListener;


# instance fields
.field public final synthetic a:B

.field public final synthetic b:Lq;


# direct methods
.method public synthetic constructor <init>(Lq;B)V
    .locals 0

    .line 1
    iput-byte p2, p0, Ln;->a:B

    .line 2
    .line 3
    iput-object p1, p0, Ln;->b:Lq;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onPreferenceClick(Landroid/preference/Preference;)Z
    .locals 5

    .line 1
    iget-byte p1, p0, Ln;->a:B

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    iget-object p0, p0, Ln;->b:Lq;

    .line 5
    .line 6
    packed-switch p1, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    sget-object p1, Lq;->c:[Ljava/lang/String;

    .line 10
    .line 11
    iget-object p1, p0, Lq;->b:Ljava/util/concurrent/ExecutorService;

    .line 12
    .line 13
    new-instance v1, Lo;

    .line 14
    .line 15
    const-string v2, "pm enable"

    .line 16
    .line 17
    const-string v3, "\u0641\u0634\u0644 \u0627\u0633\u062a\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u062d\u062f\u064a\u062b\u0627\u062a"

    .line 18
    .line 19
    const-string v4, "\u062a\u0645 \u0627\u0633\u062a\u0639\u0627\u062f\u0629 \u062a\u062d\u062f\u064a\u062b\u0627\u062a \u0627\u0644\u0646\u0638\u0627\u0645"

    .line 20
    .line 21
    invoke-direct {v1, p0, v2, v3, v4}, Lo;-><init>(Lq;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    invoke-interface {p1, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 25
    .line 26
    .line 27
    return v0

    .line 28
    :pswitch_0
    sget-object p1, Lq;->c:[Ljava/lang/String;

    .line 29
    .line 30
    iget-object p1, p0, Lq;->b:Ljava/util/concurrent/ExecutorService;

    .line 31
    .line 32
    new-instance v1, Lo;

    .line 33
    .line 34
    const-string v2, "pm disable"

    .line 35
    .line 36
    const-string v3, "\u0641\u0634\u0644 \u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u062a\u062d\u062f\u064a\u062b\u0627\u062a"

    .line 37
    .line 38
    const-string v4, "\u062a\u0645 \u0625\u064a\u0642\u0627\u0641 \u062a\u062d\u062f\u064a\u062b\u0627\u062a \u0627\u0644\u0646\u0638\u0627\u0645"

    .line 39
    .line 40
    invoke-direct {v1, p0, v2, v3, v4}, Lo;-><init>(Lq;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    invoke-interface {p1, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 44
    .line 45
    .line 46
    return v0

    .line 47
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
