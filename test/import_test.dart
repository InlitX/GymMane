import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/flex_backup.dart';
import 'package:gymmane/services/workout_import.dart';
import 'package:gymmane/state/fit_state.dart';

const _flex = '''
format,recordType,id,exerciseId,workoutId,name,kind,displayUnit,category,image,defaultRestDurationMs,notes,graphMetric,graphPeriod,graphLimit,graphTimeBasedXAxis,archived,timestamp,reps,loadKg,durationMs,distanceMetres,incline,bodyWeightKg,photo,planId,startedAt,endedAt
flex_graphs_v2,exercise,1,,,Push-up,strength,kg,Chest,,,,volume,day,20,false,false,,,,,,,,,,,
flex_graphs_v2,exercise,2,,,Barbell bench press,strength,kg,Chest,,,,bestWeight,day,20,false,false,,,,,,,,,,,
flex_graphs_v2,exercise,3,,,Pull-up,strength,kg,Back,,,,bestWeight,day,20,false,false,,,,,,,,,,,
flex_graphs_v2,exercise,4,,,Run,cardio,km,,,,,bestWeight,day,20,false,false,,,,,,,,,,,
flex_graphs_v2,workout,10,,,,,,,,,,,,,,,,,,,,,,,4,2026-08-04T21:00:00.000,2026-08-04T22:00:00.000
flex_graphs_v2,workout,11,,,,,,,,,,,,,,,,,,,,,,,,2026-08-06T18:00:00.000,
flex_graphs_v2,exerciseSet,1,2,10,,,,,,,,,,,,,2026-08-04T21:05:00.000,8.0,60.0,0,,,68.0,,,,
flex_graphs_v2,exerciseSet,2,1,10,,,,,,,Roja,,,,,,2026-08-04T21:02:00.000,10.0,47.6,0,,,68.0,,,,
flex_graphs_v2,exerciseSet,3,3,10,,,,,,,,,,,,,2026-08-04T21:10:00.000,6.0,78.0,0,,,68.0,,,,
flex_graphs_v2,exerciseSet,4,2,10,,,,,,,,,,,,,2026-08-04T21:12:00.000,0.0,0.0,0,,,68.0,,,,
flex_graphs_v2,exerciseSet,5,4,11,,,,,,,,,,,,,2026-08-06T18:10:00.000,0.0,0.0,1500000,5000.0,,68.0,,,,
flex_graphs_v2,bodyWeight,1,,,,,,,,,,,,,,,2026-08-04T08:00:00.000,,,,,,68.0,,,,
''';

const _flexify = '''
id,name,reps,weight,created,unit,bodyWeight,duration,distance,cardio,hidden,incline
1,Squat,5,225,2024-03-01T10:00:00.000,lb,0,0,0,0,0,
2,Squat,5,225,2024-03-01T10:05:00.000,lb,0,0,0,0,0,
3,Weight,1,80,2024-03-01T08:00:00.000,kg,0,0,0,0,0,
4,Run,0,0,2024-03-02T07:00:00.000,km,0,30,5,1,0,
5,Squat,5,100,2024-03-03T10:00:00.000,kg,0,0,0,0,1,
''';

const _hevy = '''
"title","start_time","end_time","description","exercise_title","superset_id","exercise_notes","set_index","set_type","weight_kg","reps","distance_km","duration_seconds","rpe"
"Morning","12 Jan 2024, 18:30","12 Jan 2024, 19:15","","Bench Press (Barbell)",,"",0,"warmup",20,10,,0,
"Morning","12 Jan 2024, 18:30","12 Jan 2024, 19:15","","Bench Press (Barbell)",,"",1,"normal",60,10,,0,8
"Morning","12 Jan 2024, 18:30","12 Jan 2024, 19:15","","Bench Press (Barbell)",,"",2,"normal",60,8,,0,9
"Morning","12 Jan 2024, 18:30","12 Jan 2024, 19:15","","Squat (Barbell)",,"",0,"normal",100,5,,0,8
''';

const _hevyLb = '''
"title","start_time","end_time","exercise_title","set_index","set_type","weight_kg","weight_lbs","reps"
"Push","12 Jan 2024, 18:30","12 Jan 2024, 19:00","Bench Press (Barbell)",0,"normal",,220,5
''';

const _strongPlain = '''
Date;Workout Name;Duration;Exercise Name;Set Order;Weight;Reps;Distance;Seconds;Notes;Workout Notes;RPE
2024-01-13 10:00:00;Legs;1h 5m;Squat (Barbell);1;100;5;;;;;
2024-01-13 10:00:00;Legs;1h 5m;Squat (Barbell);2;100;5;;;;;
''';

const _strongLb = '''
Date,Workout Name,Duration,Exercise Name,Set Order,Weight,Reps,Distance,Seconds,Notes,Workout Notes,RPE
2024-01-14 09:00:00,Push,30m,Bench Press (Barbell),1,220,5,,,,,
''';

const _fitnotesPlain = '''
Date,Exercise,Category,Weight,Reps,Distance,Distance Unit,Time,Comment
2024-01-15,Barbell Bench Press,Chest,60,10,,,,
2024-01-15,Barbell Squat,Legs,100,5,,,,
''';

const _fitnotesUnits = '''
Date,Exercise,Category,Weight (kg),Weight (lbs),Reps,Distance,Distance Unit,Time,Notes,Kind
2024-01-15,Bench Press,Chest,100.00,220.46,10,,,00:03:45,Good form,wr
''';

const _gymmane = '''
date,exercise,muscle,set,reps,weight_kg,volume_kg,est_1rm_kg
2024-01-16,Barbell Bench Press,chest,1,10,60,600,80
''';

const _generic = '''
Date,Exercise,Reps,Weight,RiR
2024-02-01,Bench Press,10,60,2
2024-02-01,Bench Press,8,62.5,1
2024-02-01,Squat,5,100,
''';

const _genericDe = '''
Datum;Übung;Wiederholungen;Gewicht
2024-02-02;Kniebeuge;5;100
''';

const _openGym = '''
{
  "unit": "kg",
  "routines": [],
  "customEx": [{"id": "im1", "n": "Sled Drag", "custom": true}],
  "bodyweight": [{"d": "2024-01-20", "w": 81.4, "t": 1705750000000}],
  "workouts": [
    {
      "id": "w1",
      "d": "2024-01-20",
      "start": 1705750000000,
      "end": 1705753600000,
      "name": "Push",
      "entries": [
        {"id": "0025", "sets": [
          {"w": 20, "r": 10, "done": true, "phase": "warmup"},
          {"w": 60, "r": 8, "done": true},
          {"w": 60, "r": 7, "done": true},
          {"w": 60, "r": 6, "done": false}
        ]},
        {"id": "0294", "sets": [{"w": 12, "r": 12, "done": true}]},
        {"id": "im1", "sets": [{"w": 40, "r": 20, "done": true}]},
        {"id": "9999", "sets": [{"w": 30, "r": 10, "done": true}]}
      ]
    }
  ]
}
''';

const _openGymLb = '''
{
  "unit": "lb",
  "routines": [],
  "workouts": [
    {"id": "w1", "d": "2024-01-21", "start": 1705836000000, "end": 1705836000000,
     "entries": [{"id": "0043", "sets": [{"w": 220, "r": 5, "done": true}]}]}
  ],
  "bodyweight": [{"d": "2024-01-21", "w": 180}]
}
''';

void main() {
  _rareCsv();

  group('detección de formato', () {
    test('reconoce cada app', () {
      expect(detectFormat(_hevy), ImportFormat.hevy);
      expect(detectFormat(_strongPlain), ImportFormat.strong);
      expect(detectFormat(_fitnotesPlain), ImportFormat.fitnotes);
      expect(detectFormat(_fitnotesUnits), ImportFormat.fitnotes);
      expect(detectFormat(_gymmane), ImportFormat.gymmane);
      expect(detectFormat('a,b,c\n1,2,3'), ImportFormat.unknown);
      expect(detectFormat(_generic), ImportFormat.generic);
      expect(detectFormat(_genericDe), ImportFormat.generic);
      expect(detectFormat(''), ImportFormat.unknown);
    });

    test('solo se pregunta la unidad cuando el archivo no la dice', () {
      expect(needsUnitChoice(_strongPlain), isTrue);
      expect(needsUnitChoice(_fitnotesPlain), isTrue);
      expect(needsUnitChoice(_fitnotesUnits), isFalse);
      expect(needsUnitChoice(_hevy), isFalse);
      expect(needsUnitChoice(_gymmane), isFalse);
    });
  });

  group('CSV genérico de cualquier app', () {
    test('agrupa por día y respeta las columnas en inglés', () {
      final r = parseImport(_generic);
      expect(r.format, ImportFormat.generic);
      expect(r.sessions.length, 1);
      final s = r.sessions.first;
      expect(s.exercises.length, 2);
      expect(s.exercises.first.name, 'Bench Press');
      expect(s.exercises.first.sets.length, 2);
      expect(s.exercises.first.sets.first.weightKg, 60);
      expect(s.exercises.last.sets.single.reps, 5);
    });

    test('lee cabeceras en otro idioma y con punto y coma', () {
      final r = parseImport(_genericDe);
      expect(r.sessions.single.exercises.single.name, 'Kniebeuge');
      expect(r.sessions.single.exercises.single.sets.single.weightKg, 100);
    });

    test('pregunta la unidad porque la columna no la dice', () {
      expect(needsUnitChoice(_generic), isTrue);
    });
  });

  group('parseo', () {
    test('Hevy agrupa la sesión y saca la duración de start/end', () {
      final r = parseImport(_hevy);
      expect(r.sessions.length, 1);
      final s = r.sessions.first;
      expect(s.durationSec, 45 * 60);
      expect(s.exercises.length, 2);
      expect(s.exercises.first.sets.length, 2, reason: 'la serie de calentamiento no cuenta');
      expect(s.exercises.first.sets.first.weightKg, 60);
      expect(s.exercises.first.sets.first.reps, 10);
      expect(s.exercises[1].sets.single.weightKg, 100);
    });

    test('Hevy sin weight_kg cae a weight_lbs', () {
      final r = parseImport(_hevyLb);
      expect(r.sessions.single.exercises.single.sets.single.weightKg, closeTo(99.79, 0.05));
      expect(r.sessions.single.durationSec, 1800);
    });

    test('Strong con ; y kg', () {
      final r = parseImport(_strongPlain);
      expect(r.sessions.length, 1);
      final s = r.sessions.first;
      expect(s.durationSec, 3900);
      expect(s.exercises.single.sets.length, 2);
      expect(s.exercises.single.sets.first.weightKg, 100);
    });

    test('Strong en lb convierte a kg', () {
      final r = parseImport(_strongLb, isLb: true);
      final w = r.sessions.single.exercises.single.sets.single.weightKg;
      expect(w, closeTo(99.79, 0.05));
      expect(r.sessions.single.durationSec, 1800);
    });

    test('FitNotes agrupa por día y trae la categoría', () {
      final r = parseImport(_fitnotesPlain);
      expect(r.sessions.length, 1);
      expect(r.sessions.single.exercises.length, 2);
      expect(r.sessions.single.exercises.first.muscle, 'Chest');
    });

    test('FitNotes moderno usa la columna en kg y ignora la de lb', () {
      final r = parseImport(_fitnotesUnits, isLb: true);
      expect(r.sessions.single.exercises.single.sets.single.weightKg, 100);
    });

    test('GymMane propio', () {
      final r = parseImport(_gymmane);
      expect(r.sessions.single.exercises.single.sets.single.weightKg, 60);
    });

    test('un archivo sin filas útiles no rompe nada', () {
      expect(parseImport(_hevy.split('\n').first).sessions, isEmpty);
      expect(parseImport('cualquier cosa').sessions, isEmpty);
    });
  });

  group('StrongLifts', () {
    const csv = 'Date (yyyy/mm/dd),Workout,Workout Name,Exercise,Start Time (h:mm),End Time (h:mm),Notes,'
        'Set 1 (Reps),Set 1 (KG),Set 2 (Reps),Set 2 (KG),Set 3 (Reps),Set 3 (KG)\n'
        '2024/03/05,1,Workout A,Squat,6:30 PM,7:15 PM,felt strong,5,100,5,100,3,100\n'
        '2024/03/05,1,Workout A,Bench Press,6:30 PM,7:15 PM,,5,60,5,60,0,60\n'
        '2024/03/07,1,Workout B,Deadlift,7:00 AM,,,5,140,,,,\n';

    test('una fila por ejercicio con sus series en columnas', () {
      expect(detectFormat(csv), ImportFormat.stronglifts);
      expect(needsUnitChoice(csv), isFalse);
      final r = parseImport(csv);
      expect(r.sessions.length, 2);
      final a = r.sessions.first;
      expect(a.date, DateTime(2024, 3, 5, 18, 30));
      expect(a.durationSec, 45 * 60);
      expect(a.exercises.first.name, 'Squat');
      expect(a.exercises.first.sets.length, 3);
      expect(a.exercises.first.sets.first.note, 'felt strong');
      expect(a.exercises[1].sets.length, 2, reason: 'la serie con 0 reps no se hizo');
      expect(r.sessions.last.date, DateTime(2024, 3, 7, 7));
      expect(r.sessions.last.exercises.single.sets.single.weightKg, 140);
    });

    test('pasa a kg las columnas en libras', () {
      const lb = 'Date (yyyy/mm/dd),Workout,Exercise,Set 1 (Reps),Set 1 (LB)\n2024/03/05,1,Squat,5,225\n';
      expect(parseImport(lb).sessions.single.exercises.single.sets.single.weightKg, closeTo(102.06, 0.05));
    });
  });

  group('JEFIT', () {
    const text = '### WORKOUT SESSIONS ###\n'
        '_id,starttime,total_time\n'
        '7,1709661600,3600\n'
        '\n'
        '### EXERCISE LOGS ###\n'
        '_id,belongsession,ename,mydate,logs\n'
        '1,7,Barbell Bench Press,2024-03-05,"60x10,65x8,65x6"\n'
        '2,7,Pull Up,2024-03-05,"0x12,0x10"\n'
        '3,,Barbell Squat,2024-03-07,"100x5"\n';

    test('lee las secciones y las series peso x reps', () {
      expect(detectFormat(text), ImportFormat.jefit);
      expect(needsUnitChoice(text), isTrue, reason: 'JEFIT no dice la unidad');
      final r = parseImport(text);
      expect(r.sessions.length, 2);
      final s = r.sessions.first;
      expect(s.date, DateTime.fromMillisecondsSinceEpoch(1709661600 * 1000));
      expect(s.durationSec, 3600);
      expect(s.exercises.first.sets.map((e) => e.reps), [10, 8, 6]);
      expect(s.exercises.first.sets.last.weightKg, 65);
      expect(s.exercises.last.sets.first.weightKg, 0);
      expect(r.sessions.last.date, DateTime(2024, 3, 7));
    });

    test('convierte a kg si el usuario dice que eran libras', () {
      final r = parseImport(text, isLb: true);
      expect(r.sessions.first.exercises.first.sets.first.weightKg, closeTo(27.22, 0.05));
    });

    test('recognises section headings with decorative hashes', () {
      const csv = '''
    ### WORKOUT SESSIONS #################################
    _id,starttime,total_time
    7,1709661600,3600

    ### EXERCISE LOGS ####################################
    _id,belongsession,ename,mydate,logs
    1,7,Barbell Bench Press,2024-03-05,"60x10,65x8"
    ''';

      expect(detectFormat(csv), ImportFormat.jefit);

      final result = parseImport(csv);

      expect(result.sessions, hasLength(1));
      expect(result.sessions.first.exercises, hasLength(1));
      expect(result.sessions.first.exercises.first.name, 'Barbell Bench Press');
      expect(result.sessions.first.exercises.first.sets, hasLength(2));
    });
  });

  group('openGym', () {
    test('reconoce el backup y lo parsea', () {
      expect(detectFormat(_openGym), ImportFormat.openGym);
      expect(needsUnitChoice(_openGym), isFalse);
      final r = parseImport(_openGym);
      final s = r.sessions.single;
      expect(s.date, DateTime.fromMillisecondsSinceEpoch(1705750000000));
      expect(s.durationSec, 3600);
      expect(s.exercises.length, 3, reason: 'el ejercicio que no está en el catálogo se cae');
      expect(s.exercises.first.id, 'EIeI8Vf');
      expect(s.exercises.first.sets.length, 2,
          reason: 'fuera el calentamiento y la serie sin marcar');
      expect(s.exercises.first.sets.first.weightKg, 60);
      expect(s.exercises[1].id, 'NbVPDMW');
      expect(s.exercises.last.name, 'Sled Drag');
      expect(r.weights.single.kg, 81.4);
    });

    test('convierte a kg cuando el backup está en libras', () {
      final r = parseImport(_openGymLb);
      expect(r.sessions.single.exercises.single.sets.single.weightKg, closeTo(99.79, 0.05));
      expect(r.sessions.single.durationSec, 0);
      expect(r.weights.single.kg, closeTo(81.65, 0.05));
    });

    test('saca el backup del zip con fotos y vídeos de openGym', () {
      final data = utf8.encode(_openGym);
      final zip = ZipEncoder().encode(Archive()
        ..addFile(ArchiveFile('README.txt', 4, utf8.encode('hola')))
        ..addFile(ArchiveFile('media/abc.jpg', 3, [1, 2, 3]))
        ..addFile(ArchiveFile('opengym-backup.json', data.length, data)));
      final raw = openGymBackupFromZip(zip)!;
      expect(detectFormat(raw), ImportFormat.openGym);
      expect(parseImport(raw).sessions.single.exercises.length, 3);
      expect(openGymBackupFromZip(ZipEncoder().encode(Archive()..addFile(ArchiveFile('weight.csv', 3, [1, 2, 3])))), isNull);
    });

    test('no confunde un backup de GymMane con uno de openGym', () {
      expect(detectFormat('{"sessions": [], "routines": []}'), ImportFormat.unknown);
    });
  });

  group('fusión en el estado', () {
    setUp(() => fit.sessions.clear());

    test('#542 OpenScale trae el peso y la grasa corporal', () {
      const csv = 'DATE,TIME,BCM,BMI,BODY_FAT,BONE,LBM,MUSCLE,VISCERAL_FAT,WATER,WEIGHT\n'
          '2026-12-01,08:47:32,,22.43,14.900001,2.71,52.6,42.8,,57.98,61.809998\n'
          '2026-12-02,08:40:00,,22.40,,2.71,52.6,42.8,,57.98,61.7\n';
      expect(detectFormat(csv), ImportFormat.weights);
      final r = parseImport(csv);
      expect(r.weights.length, 2);
      expect(r.weights.first.kg, closeTo(61.81, 0.01));
      expect(r.weights.first.fat, closeTo(14.9, 0.01));
      expect(r.weights.last.fat, isNull);
      fit.bodyweight.clear();
      fit.measures.removeWhere((m) => m.key == 'bodyfat');
      expect(fit.importParsedWeights(r.weights), 2);
      final fats = fit.measures.where((m) => m.key == 'bodyfat').toList();
      expect(fats.single.value, 14.9);
      expect(fit.importParsedWeights(r.weights), 0);
      expect(fit.measures.where((m) => m.key == 'bodyfat').length, 1);
    });

    test('empareja con el catálogo, salta duplicados y marca los no encontrados', () {
      final known = fit.allExercises.first;
      final ps = ParsedSession(DateTime(2024, 1, 1), 0)
        ..exercises.add(ParsedExercise(known.name, null)..sets.add(ParsedSet(5, 100)));

      expect(fit.importParsedSessions([ps]), 1);
      expect(fit.sessions.last.exercises.first.id, known.id);
      expect(fit.importParsedSessions([ps]), 0);

      final ps2 = ParsedSession(DateTime(2024, 1, 2), 0)
        ..exercises.add(ParsedExercise('Zzz Nonexistent Lift 9000', null)..sets.add(ParsedSet(5, 50)));
      expect(fit.importParsedSessions([ps2]), 1);
      expect(fit.sessions.last.exercises.first.id, startsWith('imp:'));
    });

    test('importar un CSV real deja el historial listo para las estadísticas', () {
      final r = parseImport(_hevy);
      expect(fit.importParsedSessions(r.sessions), 1);
      final logged = fit.sessions.single;
      expect(logged.setCount, 3);
      expect(logged.volume, 60 * 10 + 60 * 8 + 100 * 5);
      expect(logged.durationSec, 45 * 60);
    });
  });

  group('Fitbod', () {
    const csv = 'Date,Exercise,Reps,Weight(kg),Duration(s),Distance(m),Incline,Resistance,isWarmup,Note,multiplier\n'
        '2024-03-04 18:02:11 +0000,Barbell Bench Press,10,40.0,0.0,0.0,0.0,0.0,true,,1.0\n'
        '2024-03-04 18:02:11 +0000,Barbell Bench Press,8,60.0,0.0,0.0,0.0,0.0,false,,1.0\n'
        '2024-03-04 18:02:11 +0000,Barbell Bench Press,8,62.5,0.0,0.0,0.0,0.0,false,,1.0\n'
        '2024-03-06 18:10:00 +0000,Barbell Squat,5,100.0,0.0,0.0,0.0,0.0,false,,1.0\n';

    test('detects the export and skips warm-ups', () {
      expect(detectFormat(csv), ImportFormat.fitbod);
      expect(needsUnitChoice(csv), isFalse);
      final r = parseImport(csv);
      expect(r.sessions.length, 2);
      final bench = r.sessions.first.exercises.single;
      expect(bench.sets.map((s) => s.weightKg), [60.0, 62.5]);
    });
  });

  group('deportes y cardio', () {
    const hevySports = '''
"title","start_time","end_time","description","exercise_title","superset_id","exercise_notes","set_index","set_type","weight_kg","reps","distance_km","duration_seconds","rpe"
"Club","10 Feb 2024, 18:00","10 Feb 2024, 19:30","","Badminton",,"",0,"normal",,,,3600,
"Domingo","11 Feb 2024, 10:00","11 Feb 2024, 11:40","","Soccer",,"",0,"normal",,,6.2,5400,
"Domingo","11 Feb 2024, 10:00","11 Feb 2024, 11:40","","Juggling Drill",,"",0,"normal",,,,600,
''';

    test('una fila solo con tiempo o distancia ya no se pierde', () {
      final r = parseImport(hevySports);
      expect(r.sessions, hasLength(2));
      final club = r.sessions.firstWhere((s) => s.exercises.first.name == 'Badminton');
      expect(club.exercises.single.sets.single.sec, 3600);
      expect(club.exercises.single.sets.single.reps, 0);
      final soccer = r.sessions.firstWhere((s) => s.exercises.first.name == 'Soccer');
      expect(soccer.exercises.first.sets.single.km, closeTo(6.2, 0.001));
    });

    test('los deportes caen en el catálogo y lo desconocido se guarda igual', () {
      fit.sessions.clear();
      expect(fit.importParsedSessions(parseImport(hevySports).sessions), 2);
      final ids = [for (final s in fit.sessions) for (final e in s.exercises) e.id];
      expect(ids, containsAll(['badminton', 'football']));
      expect(ids.where((id) => id.startsWith('imp:')), hasLength(1));
      final soccer = fit.sessions.expand((s) => s.exercises).firstWhere((e) => e.id == 'football');
      expect(soccer.sets.single.sec, 5400);
    });
  });

  group('#483 pegar un entreno de Hevy', () {
    const text = '''🍗 DAY "THU": LEG ROASTER & THE S-CORE
Thursday, Nov 19, 2026 at 8:08 PM

Warm Up
Set 1: 4min 48s

Goblet Squat
Set 1: 6 kg x 20 @ 8 rpe
Set 2: 6 kg x 20 @ 8.5 rpe

Bulgarian Split Squat (Dumbbell)
Set 1: 6 kg x 15 @ 8.5 rpe
Set 2: 6 kg x 15 @ 9.5 rpe

Sissy Squat (Weighted)
Set 1: 0 kg x 25

Bench Press (Barbell)
Set 1: 135 lbs x 8

Reverse Crunch
Set 1: 20 reps @ 9 rpe
Set 2: 20 reps @ 9.5 rpe

Running
Set 1: 1.5 km - 9min 30s

@hevyapp
https://hevy.com/workout/abc''';

    test('lee nombre, fecha y todas las series', () {
      final s = parseHevyText(text)!;
      expect(s.name, '🍗 DAY "THU": LEG ROASTER & THE S-CORE');
      expect(s.date, DateTime(2026, 11, 19, 20, 8));
      expect(s.exercises.map((e) => e.name), [
        'Warm Up',
        'Goblet Squat',
        'Bulgarian Split Squat (Dumbbell)',
        'Sissy Squat (Weighted)',
        'Bench Press (Barbell)',
        'Reverse Crunch',
        'Running',
      ]);
      expect(s.exercises[0].sets.single.sec, 288);
      final goblet = s.exercises[1].sets;
      expect([for (final x in goblet) (x.weightKg, x.reps, x.rpe)], [(6.0, 20, 8.0), (6.0, 20, 8.5)]);
      expect(s.exercises[3].sets.single.reps, 25);
      expect(s.exercises[4].sets.single.weightKg, closeTo(61.2, 0.1));
      expect(s.exercises[5].sets.map((x) => x.reps), [20, 20]);
      final run = s.exercises[6].sets.single;
      expect(run.km, 1.5);
      expect(run.sec, 570);
    });

    test('sin series no hay entreno y sin fecha usa la de respaldo', () {
      expect(parseHevyText('Hola\nqué tal'), isNull);
      final day = DateTime(2026, 11, 2, 18);
      final s = parseHevyText('Push\n\nBench Press\nSet 1: 60 kg x 8', fallbackDate: day)!;
      expect(s.date, day);
      expect(s.name, 'Push');
      expect(s.exercises.single.sets.single.weightKg, 60);
    });
  });

  group('#507 Flex y Flexify', () {
    test('el CSV de Flex agrupa por entreno, con duración, notas y cardio', () {
      expect(detectFormat(_flex), ImportFormat.flex);
      expect(needsUnitChoice(_flex), false);
      final r = parseImport(_flex);
      expect(r.format, ImportFormat.flex);
      expect(r.sessions.length, 2);
      final first = r.sessions.first;
      expect(first.date, DateTime(2026, 8, 4, 21));
      expect(first.durationSec, 3600);
      expect(first.exercises.map((e) => e.name), ['Push-up', 'Barbell bench press', 'Pull-up']);
      expect(first.exercises.first.sets.single.note, 'Roja');
      expect(first.exercises[1].sets.single.weightKg, 60, reason: 'la serie vacía no entra');
      expect(first.exercises.first.muscle, 'chest');
      final run = r.sessions.last.exercises.single.sets.single;
      expect(run.km, 5);
      expect(run.sec, 1500);
      expect(r.sessions.last.durationSec, 0);
      expect(r.weights.single.kg, 68);
    });

    test('el peso corporal que Flex mete en la carga no cuenta como lastre', () {
      fit.sessions.clear();
      fit.importParsedSessions(parseImport(_flex).sessions);
      final exs = fit.sessions.firstWhere((s) => s.day == DateTime(2026, 8, 4, 21)).exercises;
      expect(exs[0].sets.single.weight, 0, reason: 'flexiones: 47,6 kg era el 70 % del cuerpo');
      expect(exs[1].sets.single.weight, 60, reason: 'el press banca no se toca');
      expect(exs[2].sets.single.weight, closeTo(10, 0.01), reason: 'dominadas: 78 kg con 68 de cuerpo son 10 de lastre');
      fit.sessions.clear();
    });

    test('el CSV antiguo de Flexify: lb a kg, pesajes, cardio y ocultas fuera', () {
      expect(detectFormat(_flexify), ImportFormat.flex);
      final r = parseImport(_flexify);
      expect(r.sessions.length, 2);
      final squat = r.sessions.first.exercises.single;
      expect(squat.name, 'Squat');
      expect(squat.sets.length, 2);
      expect(squat.sets.first.weightKg, closeTo(102.06, 0.01));
      final run = r.sessions.last.exercises.single.sets.single;
      expect(run.km, 5);
      expect(run.sec, 1800);
      expect(r.weights.single.kg, 80);
    });

    test('un fichero que no es de Flex no se lee como Flex', () {
      expect(parseFlex([1, 2, 3]), isNull);
      expect(parseFlexZip([0x50, 0x4B, 1, 2]), isNull);
    });
  });
}

void _rareCsv() {
  group('ficheros raros', () {
    setUp(() {
      fit.sessions.clear();
      fit.bodyweight.clear();
      fit.measures.clear();
    });

    List<DateTime> datesOf(String csv, {bool isLb = false}) =>
        [for (final s in parseImport(csv, isLb: isLb).sessions) s.date];

    test('una fecha en UTC se guarda en la hora local', () {
      final out = datesOf('Date,Exercise,Reps,Weight\n2024-03-04T23:30:00Z,Squat,5,100\n');
      expect(out.single.isUtc, isFalse);
      expect(out.single, DateTime.utc(2024, 3, 4, 23, 30).toLocal());
    });

    test('un entreno que ya se guardó en UTC no se duplica al volver a importar', () {
      final squat = fit.allExercises.first;
      fit.sessions.add(LoggedSession(DateTime.utc(2024, 3, 4, 12), 0, [
        LoggedExercise(squat.id, squat.name, squat.primary, [LoggedSet(5, 100)]),
      ]));
      final again = parseImport('Date,Exercise,Reps,Weight\n2024-03-04T12:00:00Z,${squat.name},5,100\n');
      expect(fit.importParsedSessions(again.sessions), 0);
    });

    test('fechas con día delante, con puntos y con barras', () {
      expect(datesOf('Fecha;Ejercicio;Repeticiones;Peso\n05/02/2024;Sentadilla;5;100\n').single, DateTime(2024, 2, 5));
      expect(datesOf('Datum;Übung;Wiederholungen;Gewicht\n05.02.2024;Kniebeuge;5;100\n').single, DateTime(2024, 2, 5));
      expect(datesOf('Date,Exercise,Reps,Weight\n2024/02/05,Squat,5,100\n').single, DateTime(2024, 2, 5));
      expect(datesOf('Date,Exercise,Reps,Weight\n05/02/2024 18:30,Squat,5,100\n').single, DateTime(2024, 2, 5, 18, 30));
    });

    test('el orden de día y mes se decide mirando el fichero entero', () {
      expect(datesOf('Date,Exercise,Reps,Weight\n02/05/2024,Squat,5,100\n02/25/2024,Squat,5,100\n'),
          [DateTime(2024, 2, 5), DateTime(2024, 2, 25)]);
      expect(datesOf('Date,Exercise,Reps,Weight (lbs)\n02/05/2024,Squat,5,100\n').single, DateTime(2024, 2, 5));
      expect(datesOf('Date,Exercise,Reps,Weight\n31/02/2024,Squat,5,100\n'), isEmpty);
    });

    test('meses en otros idiomas y hora con AM y PM', () {
      const head = '"title","start_time","end_time","exercise_title","set_type","weight_kg","reps"\n';
      expect(datesOf('$head"A","12 ene 2024, 18:30","","Squat","normal",60,5\n').single, DateTime(2024, 1, 12, 18, 30));
      expect(datesOf('$head"A","3 juil. 2024, 18:30","","Squat","normal",60,5\n').single, DateTime(2024, 7, 3, 18, 30));
      expect(datesOf('$head"A","12 Jan 2024, 6:30 PM","","Squat","normal",60,5\n').single, DateTime(2024, 1, 12, 18, 30));
      expect(datesOf('$head"A","Jan 12, 2024, 6:30 PM","","Squat","normal",60,5\n').single, DateTime(2024, 1, 12, 18, 30));
    });

    test('los pesajes también leen la fecha con el día delante', () {
      final w = parseWeights('Fecha;Peso\n05/02/2024;80,5\n25/02/2024;80\n');
      expect(w.map((e) => e.date), [DateTime(2024, 2, 5), DateTime(2024, 2, 25)]);
      expect(w.first.kg, 80.5);
    });

    test('FitNotes con Weight (kgs) y distancia con su unidad', () {
      const csv = 'Date,Exercise,Category,Weight (kgs),Reps,Distance,Distance Unit,Time\n'
          '2024-01-15,Bench Press,Chest,60,10,,,\n'
          '2024-01-15,Running,Cardio,,,3,mi,0:30:00\n'
          '2024-01-15,Rowing,Cardio,,,500,m,0:02:00\n';
      expect(detectFormat(csv), ImportFormat.fitnotes);
      expect(needsUnitChoice(csv), isFalse);
      final exs = parseImport(csv).sessions.single.exercises;
      expect(exs[0].sets.single.weightKg, 60);
      expect(exs[1].sets.single.km, closeTo(4.828, 0.001));
      expect(exs[2].sets.single.km, closeTo(0.5, 0.001));
    });

    test('nombres en otros alfabetos no caen todos en el mismo ejercicio', () {
      const csv = 'Date,Exercise,Reps,Weight\n2024-02-01,Жим гантелей в наклоне,10,20\n2024-02-01,Тяга к поясу сидя,10,40\n2024-02-01,グッドモーニング改,5,30\n';
      expect(fit.importParsedSessions(parseImport(csv).sessions), 1);
      final ids = {for (final e in fit.sessions.single.exercises) e.id};
      expect(ids, hasLength(3));
      expect(fit.importParsedSessions(parseImport(csv).sessions), 0);
    });

    test('un historial con los identificadores de antes no se duplica', () {
      const name = 'Жим гантелей в наклоне';
      fit.sessions.add(LoggedSession(DateTime(2024, 2, 1), 0, [
        LoggedExercise('imp:', name, 'other', [LoggedSet(10, 20)]),
      ]));
      expect(fit.importParsedSessions(parseImport('Date,Exercise,Reps,Weight\n2024-02-01,$name,10,20\n').sessions), 0);
    });

    test('el CSV de la propia app no duplica lo que ya está', () {
      final a = fit.allExercises[0], b = fit.allExercises[1];
      fit.sessions.addAll([
        LoggedSession(DateTime(2024, 2, 1, 10), 1800, [
          LoggedExercise(a.id, a.name, a.primary, [LoggedSet(5, 20, kind: SetKind.warmup), LoggedSet(5, 100.126)]),
        ]),
        LoggedSession(DateTime(2024, 2, 1, 19), 1800, [
          LoggedExercise(b.id, b.name, b.primary, [LoggedSet(8, 40)]),
        ]),
      ]);
      final parsed = parseImport(fit.exportCsv());
      expect(fit.importParsedSessions(parsed.sessions), 0);
      fit.sessions.removeLast();
      expect(fit.importParsedSessions(parsed.sessions), 1);
    });

    test('un fichero que no es UTF-8 conserva los acentos', () {
      const text = 'Fecha;Ejercicio;Repeticiones;Peso\n2024-02-05;Extensión de tríceps;5;100\n';
      expect(decodeImportText(latin1.encode(text)), text);
      expect(decodeImportText(utf8.encode(text)), text);
      expect(decodeImportText([0xEF, 0xBB, 0xBF, ...utf8.encode(text)]), text);
      expect(decodeImportText([0xFF, 0xFE, for (final c in text.codeUnits) ...[c & 255, c >> 8]]), text);
      expect(decodeImportText([...utf8.encode('Übung '), 0xFF]), 'Übung \u{FFFD}');
    });

    test('el weight.csv de un zip con marca de orden se lee', () {
      final bytes = [0xEF, 0xBB, 0xBF, ...utf8.encode('date,weight\n2024-02-05,80\n')];
      final zip = ZipEncoder().encodeBytes(Archive()..addFile(ArchiveFile('weight.csv', bytes.length, bytes)));
      expect(parseWeights(weightCsvFromZip(zip)!), hasLength(1));
    });

    test('si solo entra la grasa corporal también se cuenta', () {
      final day = DateTime(2024, 2, 5);
      expect(fit.importParsedWeights([ParsedWeight(day, 80)]), 1);
      expect(fit.importParsedWeights([ParsedWeight(day, 80, fat: 15)]), 1);
      expect(fit.importParsedWeights([ParsedWeight(day, 80, fat: 15)]), 0);
    });

    test('un CSV separado por tabuladores se reconoce', () {
      expect(parseImport('Date\tExercise\tReps\tWeight\n2024-02-05\tSquat\t5\t100,5\n').sessions.single.exercises.single.sets.single.weightKg, 100.5);
    });
  });
}
