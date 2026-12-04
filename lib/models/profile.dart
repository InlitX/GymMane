const String kDefaultName = 'InlitX';
const String kDefaultHandle = 'inlitx';

class Profile {
  Profile({
    this.name = kDefaultName,
    this.sex = 'male',
    int age = 28,
    int? born,
    this.heightCm = 175,
    this.weightKg = 75,
    this.activity = 1.55,
    this.weeklyGoal = 4,
    this.photo = '',
    this.handle = '',
    this.badge = 'blue',
    this.banner = '',
    this.since,
    List<String>? medals,
  })  : born = born ?? DateTime.now().year - age,
        medals = medals ?? [];

  String name;
  String sex;
  int born;
  int get age => DateTime.now().year - born;
  set age(int value) => born = DateTime.now().year - value;
  double heightCm;
  double weightKg;
  double activity;
  int weeklyGoal;
  String photo;
  String handle;
  String badge;
  String banner;
  DateTime? since;
  List<String> medals;

  Map<String, dynamic> toJson() => {
        'name': name,
        'sex': sex,
        'age': age,
        'born': born,
        'h': heightCm,
        'w': weightKg,
        'act': activity,
        'goal': weeklyGoal,
        if (photo.isNotEmpty) 'photo': photo,
        if (handle.isNotEmpty) 'handle': handle,
        'badge': badge,
        if (banner.isNotEmpty) 'banner': banner,
        if (since != null) 'since': since!.toIso8601String(),
        if (medals.isNotEmpty) 'medals': medals,
      };
  factory Profile.fromJson(Map<String, dynamic> j) => Profile(
        name: (j['name'] as String?) ?? kDefaultName,
        sex: (j['sex'] as String?) ?? 'male',
        age: (j['age'] as num?)?.toInt() ?? 28,
        born: (j['born'] as num?)?.toInt(),
        heightCm: (j['h'] as num?)?.toDouble() ?? 175,
        weightKg: (j['w'] as num?)?.toDouble() ?? 75,
        activity: (j['act'] as num?)?.toDouble() ?? 1.55,
        weeklyGoal: (j['goal'] as num?)?.toInt() ?? 4,
        photo: (j['photo'] as String?) ?? '',
        handle: (j['handle'] as String?) ?? '',
        badge: (j['badge'] as String?) ?? 'blue',
        banner: (j['banner'] as String?) ?? '',
        since: DateTime.tryParse((j['since'] as String?) ?? ''),
        medals: [for (final m in (j['medals'] as List?) ?? const []) '$m'],
      );
}
