.class public Lq;
.super Landroid/preference/PreferenceFragment;
.source "r8-map-id-09f479185d9b592d3e04a76f4cd72561bd59ad6ed516a4ebddf218b7d6e8a665"


# static fields
.field public static final c:[Ljava/lang/String;


# instance fields
.field public final a:Landroid/os/Handler;

.field public final b:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    const-string v0, "com.google.android.gms/.update.SystemUpdateGcmTaskService"

    .line 2
    .line 3
    const-string v1, "com.google.android.gms/.update.SystemUpdatePersistentListenerService"

    .line 4
    .line 5
    const-string v2, "com.google.android.gms/com.google.android.gms.update.SystemUpdateActivity"

    .line 6
    .line 7
    const-string v3, "com.google.android.gms/.update.SystemUpdateService"

    .line 8
    .line 9
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    sput-object v0, Lq;->c:[Ljava/lang/String;

    .line 14
    .line 15
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Landroid/preference/PreferenceFragment;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/os/Handler;

    .line 5
    .line 6
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lq;->a:Landroid/os/Handler;

    .line 14
    .line 15
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    iput-object v0, p0, Lq;->b:Ljava/util/concurrent/ExecutorService;

    .line 20
    .line 21
    return-void
.end method


# virtual methods
.method public final onCreate(Landroid/os/Bundle;)V
    .locals 11

    .line 1
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    const/high16 p1, 0x7f080000

    .line 5
    .line 6
    invoke-virtual {p0, p1}, Landroid/preference/PreferenceFragment;->addPreferencesFromResource(I)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {p1}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    const-string v0, "d7root"

    .line 18
    .line 19
    const/4 v1, 0x0

    .line 20
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    const-string v0, "boot_start"

    .line 25
    .line 26
    invoke-virtual {p0, v0}, Landroid/preference/PreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    check-cast v0, Landroid/preference/SwitchPreference;

    .line 31
    .line 32
    const-string v2, "soft_reboot"

    .line 33
    .line 34
    invoke-virtual {p0, v2}, Landroid/preference/PreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    check-cast v3, Landroid/preference/SwitchPreference;

    .line 39
    .line 40
    const-string v4, "disable_modules"

    .line 41
    .line 42
    invoke-virtual {p0, v4}, Landroid/preference/PreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    .line 43
    .line 44
    .line 45
    move-result-object v5

    .line 46
    check-cast v5, Landroid/preference/SwitchPreference;

    .line 47
    .line 48
    const-string v6, "enable_log"

    .line 49
    .line 50
    invoke-virtual {p0, v6}, Landroid/preference/PreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    .line 51
    .line 52
    .line 53
    move-result-object v7

    .line 54
    check-cast v7, Landroid/preference/SwitchPreference;

    .line 55
    .line 56
    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setPersistent(Z)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {v3, v1}, Landroid/preference/Preference;->setPersistent(Z)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v5, v1}, Landroid/preference/Preference;->setPersistent(Z)V

    .line 63
    .line 64
    .line 65
    invoke-virtual {v7, v1}, Landroid/preference/Preference;->setPersistent(Z)V

    .line 66
    .line 67
    .line 68
    new-instance v8, Landroid/content/ComponentName;

    .line 69
    .line 70
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    .line 71
    .line 72
    .line 73
    move-result-object v9

    .line 74
    const-class v10, Ld7/root/BootReceiver;

    .line 75
    .line 76
    invoke-direct {v8, v9, v10}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    .line 80
    .line 81
    .line 82
    move-result-object v9

    .line 83
    invoke-virtual {v9}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 84
    .line 85
    .line 86
    move-result-object v9

    .line 87
    invoke-virtual {v9, v8}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    .line 88
    .line 89
    .line 90
    move-result v9

    .line 91
    const/4 v10, 0x1

    .line 92
    if-ne v9, v10, :cond_0

    .line 93
    .line 94
    move v9, v10

    .line 95
    goto :goto_0

    .line 96
    :cond_0
    move v9, v1

    .line 97
    :goto_0
    invoke-virtual {v0, v9}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 98
    .line 99
    .line 100
    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 101
    .line 102
    .line 103
    move-result v2

    .line 104
    invoke-virtual {v3, v2}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 105
    .line 106
    .line 107
    invoke-interface {p1, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 108
    .line 109
    .line 110
    move-result v2

    .line 111
    invoke-virtual {v5, v2}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 112
    .line 113
    .line 114
    invoke-interface {p1, v6, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 115
    .line 116
    .line 117
    move-result v2

    .line 118
    invoke-virtual {v7, v2}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 119
    .line 120
    .line 121
    new-instance v2, Ll;

    .line 122
    .line 123
    invoke-direct {v2, p0, v8}, Ll;-><init>(Lq;Landroid/content/ComponentName;)V

    .line 124
    .line 125
    .line 126
    invoke-virtual {v0, v2}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 127
    .line 128
    .line 129
    new-instance v0, Lm;

    .line 130
    .line 131
    invoke-direct {v0, p1, v1}, Lm;-><init>(Landroid/content/SharedPreferences;B)V

    .line 132
    .line 133
    .line 134
    invoke-virtual {v3, v0}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 135
    .line 136
    .line 137
    new-instance v0, Lm;

    .line 138
    .line 139
    invoke-direct {v0, p1, v10}, Lm;-><init>(Landroid/content/SharedPreferences;B)V

    .line 140
    .line 141
    .line 142
    invoke-virtual {v5, v0}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 143
    .line 144
    .line 145
    new-instance v0, Lm;

    .line 146
    .line 147
    const/4 v2, 0x2

    .line 148
    invoke-direct {v0, p1, v2}, Lm;-><init>(Landroid/content/SharedPreferences;B)V

    .line 149
    .line 150
    .line 151
    invoke-virtual {v7, v0}, Landroid/preference/Preference;->setOnPreferenceChangeListener(Landroid/preference/Preference$OnPreferenceChangeListener;)V

    .line 152
    .line 153
    .line 154
    const-string p1, "disable_updates"

    .line 155
    .line 156
    invoke-virtual {p0, p1}, Landroid/preference/PreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    .line 157
    .line 158
    .line 159
    move-result-object p1

    .line 160
    const-string v0, "enable_updates"

    .line 161
    .line 162
    invoke-virtual {p0, v0}, Landroid/preference/PreferenceFragment;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    .line 163
    .line 164
    .line 165
    move-result-object v0

    .line 166
    new-instance v2, Ln;

    .line 167
    .line 168
    invoke-direct {v2, p0, v1}, Ln;-><init>(Lq;B)V

    .line 169
    .line 170
    .line 171
    invoke-virtual {p1, v2}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 172
    .line 173
    .line 174
    new-instance p1, Ln;

    .line 175
    .line 176
    invoke-direct {p1, p0, v10}, Ln;-><init>(Lq;B)V

    .line 177
    .line 178
    .line 179
    invoke-virtual {v0, p1}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    .line 180
    .line 181
    .line 182
    return-void
.end method
