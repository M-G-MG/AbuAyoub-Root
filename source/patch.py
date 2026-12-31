import re,pathlib
r=pathlib.Path('apk')
def sub(f,a,b):
    p=r/f; t=p.read_text(encoding='utf-8'); assert t.count(a)==1,(f,t.count(a)); p.write_bytes(t.replace(a,b).encode())
ids=[int(x,16) for x in re.findall(r'type="layout" name="\w+" id="(0x\w+)"',(r/'res/values/public.xml').read_text(encoding='utf-8'))]
assert max(ids)==0x7f040005,hex(max(ids))
sub('res/values/public.xml','</resources>','    <public type="layout" name="activity_debloat" id="0x7f040006" />\n</resources>')
sub('AndroidManifest.xml','        <receiver ','        <activity android:name="d7.root.DebloatActivity" android:exported="false" android:configChanges="orientation|screenSize|smallestScreenSize|screenLayout|keyboardHidden|uiMode" android:parentActivityName="d7.root.MainActivity"/>\n        <receiver ')
sub('res/layout/activity_main.xml','    <TextView android:textSize="11.0sp" android:textColor="#f44336"','''    <LinearLayout android:gravity="center" android:orientation="horizontal" android:layout_width="match_parent" android:layout_height="wrap_content" android:weightSum="5.0">
        <Button android:onClick="openDebloat" android:layout_width="0.0dp" android:layout_height="wrap_content" android:text="مسح التطبيقات" android:layout_weight="4.0" />
    </LinearLayout>
    <TextView android:textSize="11.0sp" android:textColor="#f44336"''')
sub('smali/d7/root/MainActivity.smali','# virtual methods\n','''# virtual methods
.method public openDebloat(Landroid/view/View;)V
    .locals 2
    new-instance v0, Landroid/content/Intent;
    const-class v1, Ld7/root/DebloatActivity;
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

''')
S='Ljava/lang/String;'; SB='Ljava/lang/StringBuilder;'; A='Ld7/root/DebloatActivity;'; CS='Ljava/lang/CharSequence;'
def app(reg,x): return f'    invoke-virtual {{{reg}, {x}}}, {SB}->append({S}){SB}\n'
code=f'''.class public {A}
.super Landroid/app/Activity;
.implements Ljava/lang/Runnable;
.implements Landroid/content/DialogInterface$OnClickListener;

.field private list:Landroid/widget/ListView;
.field private out:Landroid/widget/TextView;
.field private pkgs:Ljava/util/ArrayList;
.field private cmd:{S}
.field private result:{S}
.field private restore:Z

.method public constructor <init>()V
    .locals 0
    invoke-direct {{p0}}, Landroid/app/Activity;-><init>()V
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2
    invoke-super {{p0, p1}}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
    const v0, 0x7f040006
    invoke-virtual {{p0, v0}}, Landroid/app/Activity;->setContentView(I)V
    const-string v0, "مسح التطبيقات"
    invoke-virtual {{p0, v0}}, Landroid/app/Activity;->setTitle({CS})V
    const v0, 0x0102000a
    invoke-virtual {{p0, v0}}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ListView;
    iput-object v0, p0, {A}->list:Landroid/widget/ListView;
    const v0, 0x01020014
    invoke-virtual {{p0, v0}}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, {A}->out:Landroid/widget/TextView;
    invoke-direct {{p0}}, {A}->load()V
    iget-object v0, p0, {A}->out:Landroid/widget/TextView;
    const-string v1, "المعروض هو الموجود في جهازك من القائمة. أزل علامة أي تطبيق تريد إبقاءه."
    invoke-virtual {{v0, v1}}, Landroid/widget/TextView;->setText({CS})V
    return-void
.end method

.method private load()V
    .locals 11
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {{v0}}, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, {A}->pkgs:Ljava/util/ArrayList;
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {{v1}}, Ljava/util/ArrayList;-><init>()V
    invoke-virtual {{p0}}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v2
    const/4 v9, 0x0
    const/4 v10, 0x1
    :try_start_0
    invoke-virtual {{p0}}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v3
    const-string v4, "debloat.txt"
    invoke-virtual {{v3, v4}}, Landroid/content/res/AssetManager;->open({S})Ljava/io/InputStream;
    move-result-object v3
    new-instance v4, Ljava/io/InputStreamReader;
    const-string v5, "UTF-8"
    invoke-direct {{v4, v3, v5}}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;{S})V
    new-instance v3, Ljava/io/BufferedReader;
    invoke-direct {{v3, v4}}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :next
    invoke-virtual {{v3}}, Ljava/io/BufferedReader;->readLine(){S}
    move-result-object v4
    if-eqz v4, :eof
    const-string v5, "\\\\|"
    invoke-virtual {{v4, v5}}, {S}->split({S})[{S}
    move-result-object v4
    array-length v5, v4
    const/4 v6, 0x2
    if-lt v5, v6, :next
    aget-object v5, v4, v9
    aget-object v6, v4, v10
    :try_start_1
    invoke-virtual {{v2, v5, v9}}, Landroid/content/pm/PackageManager;->getApplicationInfo({S}I)Landroid/content/pm/ApplicationInfo;
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {{:try_start_1 .. :try_end_1}} :missing
    invoke-virtual {{v0, v5}}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    new-instance v7, {SB}
    invoke-direct {{v7}}, {SB}-><init>()V
{app('v7','v6')}    const-string v8, "\\n"
{app('v7','v8')}{app('v7','v5')}    invoke-virtual {{v7}}, {SB}->toString(){S}
    move-result-object v7
    invoke-virtual {{v1, v7}}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :next
    :missing
    move-exception v7
    goto :next
    :eof
    invoke-virtual {{v3}}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {{:try_start_0 .. :try_end_0}} :io
    goto :show
    :io
    move-exception v3
    :show
    iget-object v3, p0, {A}->list:Landroid/widget/ListView;
    new-instance v4, Landroid/widget/ArrayAdapter;
    const v5, 0x01090010
    invoke-direct {{v4, p0, v5, v1}}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V
    invoke-virtual {{v3, v4}}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V
    invoke-virtual {{v0}}, Ljava/util/ArrayList;->size()I
    move-result v4
    const/4 v5, 0x0
    :check
    if-ge v5, v4, :done
    invoke-virtual {{v3, v5, v10}}, Landroid/widget/AbsListView;->setItemChecked(IZ)V
    add-int/lit8 v5, v5, 0x1
    goto :check
    :done
    return-void
.end method

.method public doRemove(Landroid/view/View;)V
    .locals 8
    iget-object v0, p0, {A}->pkgs:Ljava/util/ArrayList;
    iget-object v1, p0, {A}->list:Landroid/widget/ListView;
    new-instance v2, {SB}
    const-string v3, "for p in"
    invoke-direct {{v2, v3}}, {SB}-><init>({S})V
    invoke-virtual {{v0}}, Ljava/util/ArrayList;->size()I
    move-result v3
    const/4 v4, 0x0
    const/4 v5, 0x0
    :loop
    if-ge v4, v3, :end
    invoke-virtual {{v1, v4}}, Landroid/widget/AbsListView;->isItemChecked(I)Z
    move-result v6
    if-eqz v6, :skip
    const-string v6, " "
{app('v2','v6')}    invoke-virtual {{v0, v4}}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, {S}
{app('v2','v6')}    add-int/lit8 v5, v5, 0x1
    :skip
    add-int/lit8 v4, v4, 0x1
    goto :loop
    :end
    if-nez v5, :some
    iget-object v0, p0, {A}->out:Landroid/widget/TextView;
    const-string v1, "لم تحدد أي تطبيق."
    invoke-virtual {{v0, v1}}, Landroid/widget/TextView;->setText({CS})V
    return-void
    :some
    const-string v6, "; do r=$(pm uninstall -k --user 0 $p 2>&1 </dev/null); case \\"$r\\" in *Success*) echo \\"OK $p\\";; *) echo \\"FAIL $p: $r\\";; esac; done"
{app('v2','v6')}    invoke-virtual {{v2}}, {SB}->toString(){S}
    move-result-object v2
    iput-object v2, p0, {A}->cmd:{S}
    const/4 v2, 0x0
    iput-boolean v2, p0, {A}->restore:Z
    new-instance v0, {SB}
    const-string v1, "عدد التطبيقات المحددة للحذف: "
    invoke-direct {{v0, v1}}, {SB}-><init>({S})V
    invoke-virtual {{v0, v5}}, {SB}->append(I){SB}
    const-string v1, "\\n\\nتطبيقات النظام يمكن استرجاعها من زر استرجاع. التطبيقات العادية تحتاج تنزيلها من المتجر."
{app('v0','v1')}    invoke-virtual {{v0}}, {SB}->toString(){S}
    move-result-object v0
    new-instance v1, Landroid/app/AlertDialog$Builder;
    invoke-direct {{v1, p0}}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    const-string v2, "تأكيد الحذف"
    invoke-virtual {{v1, v2}}, Landroid/app/AlertDialog$Builder;->setTitle({CS})Landroid/app/AlertDialog$Builder;
    invoke-virtual {{v1, v0}}, Landroid/app/AlertDialog$Builder;->setMessage({CS})Landroid/app/AlertDialog$Builder;
    const-string v2, "حذف"
    invoke-virtual {{v1, v2, p0}}, Landroid/app/AlertDialog$Builder;->setPositiveButton({CS}Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    const-string v2, "إلغاء"
    const/4 v3, 0x0
    invoke-virtual {{v1, v2, v3}}, Landroid/app/AlertDialog$Builder;->setNegativeButton({CS}Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {{v1}}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0
    invoke-direct {{p0}}, {A}->begin()V
    return-void
.end method

.method private removed()Ljava/util/HashSet;
    .locals 3
    const-string v0, "debloat"
    const/4 v1, 0x0
    invoke-virtual {{p0, v0, v1}}, Landroid/content/Context;->getSharedPreferences({S}I)Landroid/content/SharedPreferences;
    move-result-object v0
    new-instance v1, Ljava/util/HashSet;
    invoke-direct {{v1}}, Ljava/util/HashSet;-><init>()V
    const-string v2, "removed"
    invoke-interface {{v0, v2, v1}}, Landroid/content/SharedPreferences;->getStringSet({S}Ljava/util/Set;)Ljava/util/Set;
    move-result-object v0
    new-instance v1, Ljava/util/HashSet;
    invoke-direct {{v1, v0}}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V
    return-object v1
.end method

.method public doRestore(Landroid/view/View;)V
    .locals 4
    invoke-direct {{p0}}, {A}->removed()Ljava/util/HashSet;
    move-result-object v0
    invoke-virtual {{v0}}, Ljava/util/HashSet;->isEmpty()Z
    move-result v1
    if-eqz v1, :some
    iget-object v0, p0, {A}->out:Landroid/widget/TextView;
    const-string v1, "لا يوجد تطبيقات محذوفة من هذه الشاشة."
    invoke-virtual {{v0, v1}}, Landroid/widget/TextView;->setText({CS})V
    return-void
    :some
    new-instance v1, {SB}
    const-string v2, "for p in "
    invoke-direct {{v1, v2}}, {SB}-><init>({S})V
    const-string v2, " "
    invoke-static {{v2, v0}}, Landroid/text/TextUtils;->join({CS}Ljava/lang/Iterable;){S}
    move-result-object v2
{app('v1','v2')}    const-string v2, "; do r=$(cmd package install-existing --user 0 $p 2>&1 </dev/null); case \\"$r\\" in *\\"installed for user\\"*) echo \\"OK $p\\";; *) echo \\"FAIL $p: $r\\";; esac; done"
{app('v1','v2')}    invoke-virtual {{v1}}, {SB}->toString(){S}
    move-result-object v1
    iput-object v1, p0, {A}->cmd:{S}
    const/4 v1, 0x1
    iput-boolean v1, p0, {A}->restore:Z
    invoke-direct {{p0}}, {A}->begin()V
    return-void
.end method

.method private buttons(Z)V
    .locals 1
    const v0, 0x01020019
    invoke-virtual {{p0, v0}}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual {{v0, p1}}, Landroid/view/View;->setEnabled(Z)V
    const v0, 0x0102001a
    invoke-virtual {{p0, v0}}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    invoke-virtual {{v0, p1}}, Landroid/view/View;->setEnabled(Z)V
    return-void
.end method

.method private begin()V
    .locals 2
    const/4 v0, 0x0
    invoke-direct {{p0, v0}}, {A}->buttons(Z)V
    iget-object v0, p0, {A}->out:Landroid/widget/TextView;
    const-string v1, "جاري التنفيذ..."
    invoke-virtual {{v0, v1}}, Landroid/widget/TextView;->setText({CS})V
    new-instance v0, Ljava/lang/Thread;
    invoke-direct {{v0, p0}}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V
    invoke-virtual {{v0}}, Ljava/lang/Thread;->start()V
    return-void
.end method

.method public run()V
    .locals 2
    invoke-static {{}}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-virtual {{v0}}, Landroid/os/Looper;->isCurrentThread()Z
    move-result v0
    if-nez v0, :ui
    invoke-direct {{p0}}, {A}->work()V
    invoke-virtual {{p0, p0}}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
    :ui
    invoke-direct {{p0}}, {A}->load()V
    iget-object v0, p0, {A}->out:Landroid/widget/TextView;
    iget-object v1, p0, {A}->result:{S}
    invoke-virtual {{v0, v1}}, Landroid/widget/TextView;->setText({CS})V
    const/4 v0, 0x1
    invoke-direct {{p0, v0}}, {A}->buttons(Z)V
    return-void
.end method

.method private work()V
    .locals 9
    new-instance v0, {SB}
    invoke-direct {{v0}}, {SB}-><init>()V
    invoke-direct {{p0}}, {A}->removed()Ljava/util/HashSet;
    move-result-object v1
    const/4 v2, 0x0
    const/4 v3, 0x0
    :try_start_0
    const-string v4, "su"
    const-string v5, "-c"
    iget-object v6, p0, {A}->cmd:{S}
    filled-new-array {{v4, v5, v6}}, [{S}
    move-result-object v4
    new-instance v5, Ljava/lang/ProcessBuilder;
    invoke-direct {{v5, v4}}, Ljava/lang/ProcessBuilder;-><init>([{S})V
    const/4 v4, 0x1
    invoke-virtual {{v5, v4}}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;
    invoke-virtual {{v5}}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;
    move-result-object v4
    invoke-virtual {{v4}}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;
    move-result-object v5
    new-instance v6, Ljava/io/InputStreamReader;
    invoke-direct {{v6, v5}}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    new-instance v5, Ljava/io/BufferedReader;
    invoke-direct {{v5, v6}}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :next
    invoke-virtual {{v5}}, Ljava/io/BufferedReader;->readLine(){S}
    move-result-object v6
    if-eqz v6, :eof
    const-string v7, "OK "
    invoke-virtual {{v6, v7}}, {S}->startsWith({S})Z
    move-result v7
    if-eqz v7, :notok
    const/4 v7, 0x3
    invoke-virtual {{v6, v7}}, {S}->substring(I){S}
    move-result-object v6
    add-int/lit8 v2, v2, 0x1
    iget-boolean v7, p0, {A}->restore:Z
    if-eqz v7, :added
    invoke-virtual {{v1, v6}}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z
    goto :mark
    :added
    invoke-virtual {{v1, v6}}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :mark
    const-string v7, "[✓] "
{app('v0','v7')}    goto :line
    :notok
    const-string v7, "FAIL "
    invoke-virtual {{v6, v7}}, {S}->startsWith({S})Z
    move-result v7
    if-eqz v7, :line
    const/4 v7, 0x5
    invoke-virtual {{v6, v7}}, {S}->substring(I){S}
    move-result-object v6
    add-int/lit8 v3, v3, 0x1
    const-string v7, "[x] "
{app('v0','v7')}    :line
{app('v0','v6')}    const-string v7, "\\n"
{app('v0','v7')}    goto :next
    :eof
    invoke-virtual {{v4}}, Ljava/lang/Process;->waitFor()I
    :try_end_0
    .catch Ljava/lang/Exception; {{:try_start_0 .. :try_end_0}} :err
    goto :save
    :err
    move-exception v4
    invoke-virtual {{v4}}, Ljava/lang/Throwable;->getMessage(){S}
    move-result-object v4
{app('v0','v4')}    const-string v4, "\\n"
{app('v0','v4')}    :save
    const-string v4, "debloat"
    const/4 v5, 0x0
    invoke-virtual {{p0, v4, v5}}, Landroid/content/Context;->getSharedPreferences({S}I)Landroid/content/SharedPreferences;
    move-result-object v4
    invoke-interface {{v4}}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v4
    const-string v5, "removed"
    invoke-interface {{v4, v5, v1}}, Landroid/content/SharedPreferences$Editor;->putStringSet({S}Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {{v4}}, Landroid/content/SharedPreferences$Editor;->commit()Z
    add-int v4, v2, v3
    if-nez v4, :summary
    const-string v4, "لم ينفذ شيء. فعّل الروت أولاً، ثم اسمح للتطبيق بصلاحية الروت من مدير الروت."
{app('v0','v4')}    goto :finish
    :summary
    const-string v4, "\\nنجح: "
{app('v0','v4')}    invoke-virtual {{v0, v2}}, {SB}->append(I){SB}
    const-string v4, " | فشل: "
{app('v0','v4')}    invoke-virtual {{v0, v3}}, {SB}->append(I){SB}
    :finish
    invoke-virtual {{v0}}, {SB}->toString(){S}
    move-result-object v4
    iput-object v4, p0, {A}->result:{S}
    return-void
.end method
'''
(r/'smali/d7/root/DebloatActivity.smali').write_bytes(code.encode())
