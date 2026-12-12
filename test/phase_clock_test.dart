import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/phase_clock.dart';

void main() {
  final t0 = DateTime(2026, 3, 1, 10);
  DateTime at(int sec) => t0.add(Duration(seconds: sec));
  const plan = [('heat', 600), ('rest', 120), ('heat', 600)];

  group('#565 reloj de fases', () {
    test('cuenta desde el inicio y se queda en el final del plan', () {
      final c = PhaseClock(plan: plan, startedAt: t0);
      expect(c.total, 1320);
      expect(c.elapsedAt(at(0)), 0);
      expect(c.elapsedAt(at(650)), 650);
      expect(c.phase(at(650)), (index: 1, left: 70, into: 50));
      expect(c.elapsedAt(at(5000)), 1320);
      expect(c.endedAt(at(1319)), isFalse);
      expect(c.endedAt(at(1320)), isTrue);
      expect(c.elapsedAt(t0.subtract(const Duration(minutes: 1))), 0);
    });

    test('sin final sigue contando pasada la meta', () {
      final c = PhaseClock(plan: const [('cold', 120)], startedAt: t0, openEnd: true);
      expect(c.elapsedAt(at(300)), 300);
      expect(c.endedAt(at(300)), isFalse);
      expect(c.phase(at(300)), (index: 1, left: 0, into: 180));
      expect(c.end, at(120));
    });

    test('la pausa congela el tiempo y lo descuenta al seguir', () {
      final paused = PhaseClock(plan: plan, startedAt: t0).pause(at(100));
      expect(paused.paused, isTrue);
      expect(paused.elapsedAt(at(400)), 100);
      expect(paused.end, isNull);
      expect(paused.countFrom, isNull);
      expect(paused.endsAt(at(400)), isEmpty);
      expect(paused.pause(at(200)).elapsedAt(at(400)), 100);
      final going = paused.resume(at(400));
      expect(going.paused, isFalse);
      expect(going.elapsedAt(at(450)), 150);
      expect(going.end, at(1320 + 300));
      expect(going.countFrom, at(300));
      expect(going.resume(at(500)).elapsedAt(at(500)), 200);
    });

    test('saltar lleva al inicio de la fase siguiente', () {
      final c = PhaseClock(plan: plan, startedAt: t0).skip(at(100));
      expect(c.phase(at(100)), (index: 1, left: 120, into: 0));
      expect(c.end, at(820));
      expect(c.countFrom, at(-500));
      final last = c.skip(at(100)).skip(at(100));
      expect(last.endedAt(at(100)), isTrue);
      expect(last.skip(at(100)).skipSec, last.skipSec);
    });

    test('da la hora exacta de cada final de fase que queda', () {
      final c = PhaseClock(plan: plan, startedAt: t0);
      expect(c.endsAt(at(0)), [(at: at(600), index: 0), (at: at(720), index: 1), (at: at(1320), index: 2)]);
      expect(c.endsAt(at(650)), [(at: at(720), index: 1), (at: at(1320), index: 2)]);
      expect(c.endsAt(at(2000)), isEmpty);
      final moved = c.pause(at(100)).resume(at(160)).skip(at(160));
      expect(moved.endsAt(at(160)), [(at: at(160 + 120), index: 1), (at: at(160 + 720), index: 2)]);
    });

    test('se guarda y se recupera igual, e ignora lo que no conoce', () {
      final c = PhaseClock(
        plan: plan,
        startedAt: t0,
        openEnd: true,
      ).pause(at(90)).resume(at(95)).skip(at(100));
      final back = PhaseClock.fromJson({...c.toJson(), 'futuro': 1})!;
      expect(back.plan, plan);
      expect(back.startedAt, t0);
      expect(back.openEnd, isTrue);
      expect(back.pausedMs, 5000);
      expect(back.skipSec, c.skipSec);
      expect(back.elapsedAt(at(700)), c.elapsedAt(at(700)));
      final held = PhaseClock.fromJson(c.pause(at(300)).toJson())!;
      expect(held.pausedAt, at(300));
    });

    test('un guardado roto no se carga', () {
      expect(PhaseClock.fromJson({}), isNull);
      expect(
        PhaseClock.fromJson({
          's': 'no',
          'p': [
            ['heat', 60],
          ],
        }),
        isNull,
      );
      expect(
        PhaseClock.fromJson({
          's': t0.toIso8601String(),
          'p': [
            ['heat', 0],
            'x',
          ],
        }),
        isNull,
      );
      final tolerant = PhaseClock.fromJson({
        's': t0.toIso8601String(),
        'p': [
          ['heat', 60],
        ],
        'pm': -5,
        'pa': 3,
      })!;
      expect(tolerant.pausedMs, 0);
      expect(tolerant.paused, isFalse);
    });
  });
}
