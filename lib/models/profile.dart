const String kDefaultName = 'InlitX';
const String kDefaultHandle = 'inlitx';

class Profile {
  Profile({
    this.name = kDefaultName,
    this.sex = 'male',
    int age = 28,
    int? born,
    this.birthday,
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
  })  : born = birthday?.year ?? born ?? DateTime.now().year - age,
        medals = medals ?? [];

  String name;
  String sex;
  int born;
  DateTime? birthday;

  int get age {
    final now = DateTime.now();
    final b = birthday;
    if (b == null) return now.year - born;
    final before = now.month < b.month || (now.month == b.month && now.day < b.day);
    return now.year - b.year - (before ? 1 : 0);
  }

  set age(int value) {
    final b = birthday;
    if (b == null) {
      born = DateTime.now().year - value;
      return;
    }
    final year = b.year + age - value;
    final last = DateTime(year, b.month + 1, 0).day;
    setBirthday(DateTime(year, b.month, b.day > last ? last : b.day));
  }

  void setBirthday(DateTime day) {
    birthday = DateTime(day.year, day.month, day.day);
    born = day.year;
  }

  DateTime get birthdayOrGuess {
    final b = birthday;
    if (b != null) return b;
    final now = DateTime.now();
    return DateTime(born, now.month, now.day > 28 && now.month == 2 ? 28 : now.day);
  }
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
        if (birthday != null) 'bday': birthday!.toIso8601String().substring(0, 10),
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
        birthday: DateTime.tryParse((j['bday'] as String?) ?? ''),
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
