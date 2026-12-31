.class public final synthetic Lg;
.super Ljava/lang/Object;
.source "r8-map-id-09f479185d9b592d3e04a76f4cd72561bd59ad6ed516a4ebddf218b7d6e8a665"

# interfaces
.implements Ljava/util/Comparator;


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p1, Lk;

    .line 2
    .line 3
    check-cast p2, Lk;

    .line 4
    .line 5
    sget p0, Ld7/root/MainActivity;->k:I

    .line 6
    .line 7
    iget-object p0, p1, Lk;->b:Ljava/lang/CharSequence;

    .line 8
    .line 9
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    iget-object p1, p2, Lk;->b:Ljava/lang/CharSequence;

    .line 14
    .line 15
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    return p0
.end method
