enum PassFormat { qr, code128, ean13, ean8, upca, code39, itf, dataMatrix, pdf417, aztec, photo }

PassFormat passFormatFrom(Object? raw) =>
    PassFormat.values.firstWhere((f) => f.name == raw, orElse: () => PassFormat.qr);

class GymPass {
  const GymPass({
    required this.id,
    required this.name,
    required this.code,
    this.format = PassFormat.qr,
    this.hue = 0,
    this.member = '',
    this.spot = 0,
  });

  final String id;
  final String name;
  final String code;
  final PassFormat format;
  final int hue;
  final String member;
  final double spot;

  bool get photo => format == PassFormat.photo;

  bool get square => const {PassFormat.qr, PassFormat.dataMatrix, PassFormat.aztec}.contains(format);

  GymPass copyWith({String? name, String? code, PassFormat? format, int? hue, String? member, double? spot}) => GymPass(
        id: id,
        name: name ?? this.name,
        code: code ?? this.code,
        format: format ?? this.format,
        hue: hue ?? this.hue,
        member: member ?? this.member,
        spot: spot ?? this.spot,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'n': name,
        'c': code,
        if (format != PassFormat.qr) 'f': format.name,
        if (hue != 0) 'h': hue,
        if (member.isNotEmpty) 'm': member,
        if (spot != 0) 's': spot,
      };

  factory GymPass.fromJson(Map<String, dynamic> j) => GymPass(
        id: (j['id'] ?? '') as String,
        name: (j['n'] ?? '') as String,
        code: (j['c'] ?? '') as String,
        format: passFormatFrom(j['f']),
        hue: (j['h'] as num?)?.toInt() ?? 0,
        member: (j['m'] ?? '') as String,
        spot: ((j['s'] as num?)?.toDouble() ?? 0).clamp(-1.0, 1.0),
      );
}
