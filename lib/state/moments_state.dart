part of 'fit_state.dart';

class Moment {
  const Moment(this.date, this.file, {this.note = ''});

  final DateTime date;
  final String file;
  final String note;

  Map<String, dynamic> toJson() =>
      {'d': date.toIso8601String(), 'f': file, if (note.isNotEmpty) 'n': note};

  factory Moment.fromJson(Map<String, dynamic> j) => Moment(
        DateTime.tryParse((j['d'] as String?) ?? '') ?? DateTime.now(),
        (j['f'] as String?) ?? '',
        note: (j['n'] as String?) ?? '',
      );
}

mixin MomentsState on FitCore {
  final List<Moment> moments = [];
  final Set<String> momentPicks = {};

  List<Moment> get momentsNewest {
    final out = [...moments]..sort((a, b) => b.date.compareTo(a.date));
    return out;
  }

  int get momentCount => moments.length;

  Future<bool> addMoment(String srcPath, {String note = '', DateTime? date}) async {
    final saved = await MediaStore.importFor('moment', srcPath);
    if (saved == null) return false;
    moments.add(Moment(date ?? DateTime.now(), saved, note: note));
    _persist();
    notifyListeners();
    return true;
  }

  List<Moment> momentsOf(LoggedSession s) => [for (final m in moments) if (m.date.isAtSameMomentAs(s.date)) m];

  void _moveMoments(DateTime from, DateTime to) {
    if (from.isAtSameMomentAs(to)) return;
    for (var i = 0; i < moments.length; i++) {
      final m = moments[i];
      if (m.date.isAtSameMomentAs(from)) moments[i] = Moment(to, m.file, note: m.note);
    }
  }

  String noteOf(String file) {
    for (final m in moments) {
      if (m.file == file) return m.note;
    }
    return '';
  }

  void setMomentNote(String file, String note) {
    final i = moments.indexWhere((m) => m.file == file);
    if (i < 0) return;
    final clean = note.trim();
    if (moments[i].note == clean) return;
    moments[i] = Moment(moments[i].date, file, note: clean);
    _persist();
    notifyListeners();
  }

  void deleteMoment(Moment moment) {
    moments.removeWhere((m) => m.file == moment.file);
    MediaStore.delete(moment.file);
    _persist();
    notifyListeners();
  }

  void deleteMoments(Iterable<String> files) {
    final gone = files.toSet();
    moments.removeWhere((m) => gone.contains(m.file));
    gone.forEach(MediaStore.delete);
    momentPicks.removeAll(gone);
    _persist();
    notifyListeners();
  }

  void toggleMomentPick(String file) {
    if (!momentPicks.remove(file)) momentPicks.add(file);
    notifyListeners();
  }

  void clearMomentPicks() {
    if (momentPicks.isEmpty) return;
    momentPicks.clear();
    notifyListeners();
  }

  void goMoments() {
    momentPicks.clear();
    pushRoute('moments');
  }

  void backFromMoments() {
    if (momentPicks.isNotEmpty) return clearMomentPicks();
    popRoute(fallback: 'settings');
  }
}
