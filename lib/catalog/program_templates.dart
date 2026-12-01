class ProgramExercise {
  const ProgramExercise(
    this.name,
    this.sets, {
    this.reps,
    this.repsMax,
    this.sec,
    this.rest,
    this.superset = false,
    this.note = '',
  });

  final String name;
  final int sets;
  final int? reps;
  final int? repsMax;
  final int? sec;
  final int? rest;
  final bool superset;
  final String note;

  bool get hasPlan => reps != null || repsMax != null || sec != null;
}

class ProgramDay {
  const ProgramDay(
    this.name,
    this.exercises, {
    this.weekday,
    this.details = const [],
    this.ladders = const [],
  });

  final String name;
  final List<(String, int)> exercises;
  final int? weekday;
  final List<ProgramExercise> details;
  final List<List<String>> ladders;

  List<ProgramExercise> get entries =>
      details.isNotEmpty ? details : [for (final (n, s) in exercises) ProgramExercise(n, s)];
}

class ProgramTemplate {
  const ProgramTemplate(this.id, this.name, this.days);

  final String id;
  final String name;
  final List<ProgramDay> days;
}

const List<String> _pushLadder = [
  'scapular-push-up',
  'negative-push-up',
  'I4hDWkc',
  'wide-push-up',
  'x6KpKpq',
  'bodyweight-tricep-extension',
  'wigSg76',
  'A9qxk2F',
  'one-arm-push-up',
];

const List<String> _pullLadder = [
  'eZyBC3j',
  'dead-hang-hold',
  'uTBt1HV',
  'incline-row',
  'kiJ4Z2K',
  'negative-pull-up',
  'lBDjFxJ',
];

const List<String> _squatLadder = [
  '6YUfHPL',
  'narrow-stance-squat',
  'deep-squat',
  'bulgarian-split-squat',
  'cossack-squat',
  'single-leg-box-squat',
  'eccentric-pistol-squat',
  'assisted-pistol-squat',
  'pistol-squat',
];

const List<ProgramTemplate> kProgramTemplates = [
  ProgramTemplate('fullbody', 'Full Body', [
    ProgramDay('Full Body', [
      ('Barbell Squat', 3),
      ('Barbell Bench Press', 3),
      ('Barbell Row', 3),
      ('Overhead Press', 3),
      ('Romanian Deadlift', 3),
      ('Plank', 3),
    ], weekday: 1),
    ProgramDay('Full Body', [
      ('Barbell Squat', 3),
      ('Barbell Bench Press', 3),
      ('Barbell Row', 3),
      ('Overhead Press', 3),
      ('Romanian Deadlift', 3),
      ('Plank', 3),
    ], weekday: 3),
    ProgramDay('Full Body', [
      ('Barbell Squat', 3),
      ('Barbell Bench Press', 3),
      ('Barbell Row', 3),
      ('Overhead Press', 3),
      ('Romanian Deadlift', 3),
      ('Plank', 3),
    ], weekday: 5),
  ]),
  ProgramTemplate('ppl', 'Push Pull Legs', [
    ProgramDay('Push', [
      ('Barbell Bench Press', 4),
      ('Incline Dumbbell Press', 3),
      ('Overhead Press', 3),
      ('Lateral Raise', 3),
      ('Triceps Pushdown', 3),
    ], weekday: 1),
    ProgramDay('Pull', [
      ('Pull Up', 4),
      ('Barbell Row', 4),
      ('Lat Pulldown', 3),
      ('Face Pull', 3),
      ('Barbell Curl', 3),
    ], weekday: 3),
    ProgramDay('Legs', [
      ('Barbell Squat', 4),
      ('Romanian Deadlift', 3),
      ('Leg Press', 3),
      ('Leg Curl', 3),
      ('Standing Calf Raise', 4),
    ], weekday: 5),
  ]),
  ProgramTemplate('arnold', 'Arnold Split', [
    ProgramDay('Chest & Back', [
      ('Barbell Bench Press', 4),
      ('Incline Dumbbell Press', 3),
      ('Cable Fly', 3),
      ('Pull Up', 4),
      ('Barbell Row', 4),
      ('Seated Cable Row', 3),
    ], weekday: 1),
    ProgramDay('Shoulders & Arms', [
      ('Overhead Press', 4),
      ('Lateral Raise', 4),
      ('Face Pull', 3),
      ('Barbell Curl', 3),
      ('Hammer Curl', 3),
      ('Skull Crushers', 3),
      ('Triceps Pushdown', 3),
    ], weekday: 2),
    ProgramDay('Legs', [
      ('Barbell Squat', 4),
      ('Romanian Deadlift', 3),
      ('Leg Press', 3),
      ('Leg Extension', 3),
      ('Leg Curl', 3),
      ('Standing Calf Raise', 4),
    ], weekday: 3),
    ProgramDay('Chest & Back', [
      ('Barbell Bench Press', 4),
      ('Incline Dumbbell Press', 3),
      ('Cable Fly', 3),
      ('Pull Up', 4),
      ('Barbell Row', 4),
      ('Seated Cable Row', 3),
    ], weekday: 4),
    ProgramDay('Shoulders & Arms', [
      ('Overhead Press', 4),
      ('Lateral Raise', 4),
      ('Face Pull', 3),
      ('Barbell Curl', 3),
      ('Hammer Curl', 3),
      ('Skull Crushers', 3),
      ('Triceps Pushdown', 3),
    ], weekday: 5),
    ProgramDay('Legs', [
      ('Barbell Squat', 4),
      ('Romanian Deadlift', 3),
      ('Leg Press', 3),
      ('Leg Extension', 3),
      ('Leg Curl', 3),
      ('Standing Calf Raise', 4),
    ], weekday: 6),
  ]),
  ProgramTemplate('upperlower', 'Upper Lower', [
    ProgramDay('Upper', [
      ('Barbell Bench Press', 4),
      ('Barbell Row', 4),
      ('Overhead Press', 3),
      ('Lat Pulldown', 3),
      ('Barbell Curl', 3),
      ('Triceps Pushdown', 3),
    ], weekday: 1),
    ProgramDay('Lower', [
      ('Barbell Squat', 4),
      ('Romanian Deadlift', 3),
      ('Leg Press', 3),
      ('Leg Curl', 3),
      ('Standing Calf Raise', 4),
    ], weekday: 2),
    ProgramDay('Upper', [
      ('Incline Dumbbell Press', 4),
      ('Pull Up', 4),
      ('Dumbbell Standing Overhead Press', 3),
      ('Seated Cable Row', 3),
      ('Hammer Curl', 3),
      ('Triceps Dip', 3),
    ], weekday: 4),
    ProgramDay('Lower', [
      ('Deadlift', 3),
      ('Front Squat', 3),
      ('Leg Extension', 3),
      ('Leg Curl', 3),
      ('Standing Calf Raise', 4),
    ], weekday: 5),
  ]),
  ProgramTemplate('abcd', 'ABCD Split', [
    ProgramDay('A · Chest & Triceps', [
      ('Barbell Bench Press', 4),
      ('Incline Dumbbell Press', 3),
      ('Cable Fly', 3),
      ('Triceps Pushdown', 3),
      ('Skull Crushers', 3),
    ], weekday: 1),
    ProgramDay('B · Back & Biceps', [
      ('Pull Up', 4),
      ('Barbell Row', 4),
      ('Lat Pulldown', 3),
      ('Barbell Curl', 3),
      ('Hammer Curl', 3),
    ], weekday: 2),
    ProgramDay('C · Legs', [
      ('Barbell Squat', 4),
      ('Romanian Deadlift', 3),
      ('Leg Press', 3),
      ('Leg Curl', 3),
      ('Standing Calf Raise', 4),
    ], weekday: 4),
    ProgramDay('D · Shoulders & Abs', [
      ('Overhead Press', 4),
      ('Lateral Raise', 3),
      ('Face Pull', 3),
      ('Hanging Leg Raise', 3),
      ('Plank', 3),
    ], weekday: 5),
  ]),
  ProgramTemplate('abcde', 'ABCDE Split', [
    ProgramDay('A · Chest', [
      ('Barbell Bench Press', 4),
      ('Incline Dumbbell Press', 4),
      ('Cable Fly', 3),
      ('Triceps Dip', 3),
    ], weekday: 1),
    ProgramDay('B · Back', [
      ('Deadlift', 3),
      ('Pull Up', 4),
      ('Barbell Row', 4),
      ('Seated Cable Row', 3),
    ], weekday: 2),
    ProgramDay('C · Legs', [
      ('Barbell Squat', 4),
      ('Leg Press', 4),
      ('Leg Extension', 3),
      ('Leg Curl', 3),
      ('Standing Calf Raise', 4),
    ], weekday: 3),
    ProgramDay('D · Shoulders', [
      ('Overhead Press', 4),
      ('Dumbbell Standing Overhead Press', 3),
      ('Lateral Raise', 4),
      ('Face Pull', 3),
    ], weekday: 4),
    ProgramDay('E · Arms', [
      ('Barbell Curl', 4),
      ('Skull Crushers', 4),
      ('Hammer Curl', 3),
      ('Triceps Pushdown', 3),
    ], weekday: 5),
  ]),
  ProgramTemplate('stronglifts', 'StrongLifts 5×5', [
    ProgramDay('Workout A', [
      ('Barbell Squat', 5),
      ('Barbell Bench Press', 5),
      ('Barbell Row', 5),
    ], weekday: 1),
    ProgramDay('Workout B', [('Barbell Squat', 5), ('Overhead Press', 5), ('Deadlift', 1)], weekday: 3),
  ]),
  ProgramTemplate('startingstrength', 'Starting Strength', [
    ProgramDay('Workout A', [('Barbell Squat', 3), ('Barbell Bench Press', 3), ('Deadlift', 1)], weekday: 1),
    ProgramDay('Workout B', [('Barbell Squat', 3), ('Overhead Press', 3), ('Barbell Row', 3)], weekday: 3),
  ]),
  ProgramTemplate('rr', 'Recommended Routine', [
    ProgramDay('Recommended Routine', [
      ('Negative Pull-up', 3),
      ('Bodyweight Squat', 3),
      ('Negative Dip', 3),
      ('Bodyweight Romanian Deadlift', 3),
      ('Incline Row', 3),
      ('Incline Push-up', 3),
      ('Plank', 3),
      ('Banded Pallof Press', 3),
      ('Reverse Hyperextension', 3),
    ], weekday: 1),
    ProgramDay('Recommended Routine', [
      ('Negative Pull-up', 3),
      ('Bodyweight Squat', 3),
      ('Negative Dip', 3),
      ('Bodyweight Romanian Deadlift', 3),
      ('Incline Row', 3),
      ('Incline Push-up', 3),
      ('Plank', 3),
      ('Banded Pallof Press', 3),
      ('Reverse Hyperextension', 3),
    ], weekday: 3),
    ProgramDay('Recommended Routine', [
      ('Negative Pull-up', 3),
      ('Bodyweight Squat', 3),
      ('Negative Dip', 3),
      ('Bodyweight Romanian Deadlift', 3),
      ('Incline Row', 3),
      ('Incline Push-up', 3),
      ('Plank', 3),
      ('Banded Pallof Press', 3),
      ('Reverse Hyperextension', 3),
    ], weekday: 5),
  ]),
  ProgramTemplate('home', 'No Kit', [
    ProgramDay('Home A', [('Push Up', 3), ('Pull Up', 3), ('Bodyweight Squat', 3), ('Plank', 3)], weekday: 2),
    ProgramDay('Home B', [
      ('Triceps Dip', 3),
      ('Chin Up', 3),
      ('Lunge', 3),
      ('Hanging Leg Raise', 3),
    ], weekday: 5),
  ]),
  ProgramTemplate('calis-push', 'One-Arm Push-up Progression', [
    ProgramDay(
      'Push-ups · Level 1',
      [],
      details: [
        ProgramExercise(
          'Negative Push-Ups',
          3,
          reps: 6,
          repsMax: 8,
          rest: 120,
          note: '4s slow lowering · Advance at 3×8 clean reps',
        ),
        ProgramExercise(
          'Scapula Push-Ups',
          4,
          reps: 8,
          rest: 120,
          note: 'Keep elbows locked, full protraction',
        ),
        ProgramExercise('Plank Hold', 4, sec: 60, rest: 120, note: 'Hollow body tension, squeeze glutes'),
      ],
      ladders: [_pushLadder],
    ),
    ProgramDay(
      'Push-ups · Level 2',
      [],
      details: [
        ProgramExercise(
          'Normal Push-ups',
          3,
          reps: 8,
          repsMax: 12,
          rest: 120,
          note: 'Controlled descent · Advance at 3×12 clean reps',
        ),
        ProgramExercise('Negative Push-Ups', 3, reps: 6, repsMax: 8, rest: 120, note: '4s slow lowering'),
        ProgramExercise('Scapula Push-Ups', 4, reps: 8, superset: true, note: 'Full shoulder blade range'),
        ProgramExercise('Plank Hold', 4, sec: 60, rest: 180, note: 'Straight body line from head to heels'),
      ],
      ladders: [_pushLadder],
    ),
    ProgramDay(
      'Push-ups · Level 3',
      [],
      details: [
        ProgramExercise(
          'Tricep Extensions',
          3,
          reps: 8,
          rest: 120,
          note: 'Warm up wrists well before starting',
        ),
        ProgramExercise(
          'Diamond Push-Ups',
          3,
          reps: 12,
          repsMax: 15,
          rest: 120,
          note: 'Keep elbows tracking close',
        ),
        ProgramExercise('Wide Push-Ups', 3, reps: 6, rest: 90, note: 'Chest down with steady control'),
        ProgramExercise('Normal Push-ups', 3, reps: 8, superset: true, note: 'Full lockout on every rep'),
        ProgramExercise('Negative Push-Ups', 3, reps: 4, rest: 180, note: '4s slow lowering'),
      ],
      ladders: [_pushLadder],
    ),
    ProgramDay(
      'Push-ups · Level 4',
      [],
      details: [
        ProgramExercise(
          'Archer Push-Ups',
          5,
          reps: 2,
          rest: 120,
          note: 'Each arm · Keep assisting arm straight',
        ),
        ProgramExercise('Explosive Push-Ups', 3, reps: 6, rest: 120, note: 'Drive powerfully off the floor'),
        ProgramExercise('Diamond Push-Ups', 3, reps: 10, rest: 120, note: 'Controlled tempo, tight core'),
        ProgramExercise('Normal Push-ups', 5, reps: 10, superset: true, note: 'Steady cadence'),
        ProgramExercise('Plank Hold', 5, sec: 60, rest: 180, note: 'Solid 60s holds to unlock Level 5'),
      ],
      ladders: [_pushLadder],
    ),
    ProgramDay(
      'Push-ups · Level 5',
      [],
      details: [
        ProgramExercise(
          'One-Arm Push-Ups',
          3,
          reps: 1,
          rest: 120,
          note: 'Each arm · Wide stance, keep hips level',
        ),
        ProgramExercise('Archer Push-Ups', 5, reps: 4, superset: true, note: 'Each arm · Controlled shift'),
        ProgramExercise('Normal Push-ups', 5, reps: 6, rest: 120, note: 'Crisp full-range reps'),
        ProgramExercise('Diamond Push-Ups', 4, reps: 5, superset: true, note: 'Elbows tucked'),
        ProgramExercise('Wide Push-Ups', 4, reps: 5, rest: 180, note: 'Controlled bottom pause'),
      ],
      ladders: [_pushLadder],
    ),
  ]),
  ProgramTemplate('calis-pull', 'Pull-up Progression', [
    ProgramDay(
      'Pull-ups · Warm-up',
      [],
      details: [
        ProgramExercise(
          'Banded Overhead Pull-Aparts',
          2,
          reps: 12,
          repsMax: 15,
          rest: 60,
          note: 'Straight arms, shoulders kept down',
        ),
        ProgramExercise(
          'Banded Horizontal Pull-Aparts',
          2,
          reps: 12,
          repsMax: 15,
          rest: 60,
          note: 'Squeeze shoulder blades together',
        ),
        ProgramExercise(
          'Banded Pull-Downs',
          2,
          reps: 12,
          repsMax: 15,
          rest: 60,
          note: 'Engage lats before working sets',
        ),
      ],
    ),
    ProgramDay(
      'Pull-ups · Level 1',
      [],
      details: [
        ProgramExercise(
          'Bent Over Barbell Rows',
          3,
          reps: 12,
          repsMax: 15,
          superset: true,
          note: 'Build to 30–40 kg alongside 60s hangs for Level 2',
        ),
        ProgramExercise(
          'Passive Hang',
          3,
          sec: 60,
          rest: 180,
          note: 'Relaxed grip endurance, build toward 60s',
        ),
      ],
      ladders: [_pullLadder],
    ),
    ProgramDay(
      'Pull-ups · Level 2',
      [],
      details: [
        ProgramExercise(
          'Australian Pull-Ups',
          3,
          reps: 10,
          repsMax: 12,
          superset: true,
          note: 'Lower bar closer to horizontal before Level 3',
        ),
        ProgramExercise(
          'Scapula Pull-Ups',
          3,
          reps: 10,
          repsMax: 12,
          rest: 180,
          note: 'Straight arms, depress shoulders',
        ),
      ],
      ladders: [_pullLadder],
    ),
    ProgramDay(
      'Pull-ups · Level 3',
      [],
      details: [
        ProgramExercise(
          'Band Assisted Pull-Ups',
          3,
          reps: 4,
          repsMax: 6,
          rest: 180,
          note: 'Work down to a light band before Level 4',
        ),
        ProgramExercise(
          'Australian Pull-Ups',
          4,
          reps: 10,
          repsMax: 12,
          superset: true,
          note: 'Chest to bar',
        ),
        ProgramExercise(
          'Scapula Pull-Ups',
          4,
          reps: 10,
          repsMax: 12,
          rest: 180,
          note: 'Pause briefly at top',
        ),
      ],
      ladders: [_pullLadder],
    ),
    ProgramDay(
      'Pull-ups · Level 4',
      [],
      details: [
        ProgramExercise(
          'Negative Pull-Ups',
          5,
          reps: 1,
          rest: 60,
          note: '5–10s slow lowering · Aim for 5×1×10s for Level 5',
        ),
        ProgramExercise(
          'Band Assisted Pull-Ups',
          3,
          reps: 4,
          repsMax: 6,
          rest: 180,
          note: 'Full range of motion',
        ),
        ProgramExercise(
          'Australian Pull-Ups',
          3,
          reps: 8,
          repsMax: 10,
          superset: true,
          note: 'Body straight',
        ),
        ProgramExercise('Passive Hang', 3, sec: 30, superset: true, note: 'Grip conditioning'),
        ProgramExercise('Scapula Pull-Ups', 3, reps: 8, repsMax: 10, rest: 180, note: 'Locked elbows'),
      ],
      ladders: [_pullLadder],
    ),
    ProgramDay(
      'Pull-ups · Level 5',
      [],
      details: [
        ProgramExercise('Pull-Ups', 5, reps: 2, rest: 180, note: 'Strict chin over bar · Build toward 5×3+'),
        ProgramExercise(
          'Band Assisted Pull-Ups',
          3,
          reps: 8,
          repsMax: 10,
          rest: 180,
          note: 'Smooth controlled reps',
        ),
        ProgramExercise(
          'Australian Pull-Ups',
          3,
          reps: 8,
          repsMax: 10,
          superset: true,
          note: 'Squeeze upper back',
        ),
        ProgramExercise(
          'Scapula Pull-Ups',
          3,
          reps: 8,
          repsMax: 10,
          superset: true,
          note: 'Keep arms straight',
        ),
        ProgramExercise('Passive Hang', 3, sec: 45, rest: 180, note: 'Hold 30–45s per set'),
      ],
      ladders: [_pullLadder],
    ),
  ]),
  ProgramTemplate('calis-squat', 'Pistol Squat Progression', [
    ProgramDay(
      'Pistol Squats · Warm-up',
      [],
      details: [
        ProgramExercise('Bodyweight Squats', 2, reps: 10, rest: 60, note: 'Loosen knees and hips'),
        ProgramExercise(
          'Deep Squats',
          2,
          reps: 8,
          rest: 60,
          note: 'Sink comfortably into ankle and hip depth',
        ),
        ProgramExercise(
          'Cossack Squats',
          2,
          reps: 5,
          rest: 60,
          note: 'Each leg · Open adductors and hamstrings',
        ),
      ],
    ),
    ProgramDay(
      'Pistol Squats · Level 1',
      [],
      details: [
        ProgramExercise(
          'Deep Squats',
          3,
          reps: 10,
          repsMax: 12,
          rest: 120,
          note: 'Full depth with heels flat on the floor',
        ),
        ProgramExercise(
          'Narrow Stance Squats',
          3,
          reps: 10,
          repsMax: 12,
          rest: 120,
          note: 'Keep knees tracking forward',
        ),
        ProgramExercise(
          'Bodyweight Squats',
          3,
          reps: 12,
          repsMax: 15,
          rest: 120,
          note: 'Smooth steady cadence',
        ),
      ],
      ladders: [_squatLadder],
    ),
    ProgramDay(
      'Pistol Squats · Level 2',
      [],
      details: [
        ProgramExercise(
          'Bulgarian Split Squats',
          3,
          reps: 4,
          repsMax: 6,
          rest: 180,
          note: 'Each leg · Slow 3s descent, advance at 3×6',
        ),
        ProgramExercise(
          'Narrow Stance Squats',
          3,
          reps: 8,
          repsMax: 10,
          superset: true,
          note: 'Upright torso',
        ),
        ProgramExercise('Deep Squats', 3, reps: 8, repsMax: 10, rest: 180, note: 'Controlled 3s lowering'),
      ],
      ladders: [_squatLadder],
    ),
    ProgramDay(
      'Pistol Squats · Level 3',
      [],
      details: [
        ProgramExercise(
          'Cossack Squats',
          3,
          reps: 4,
          repsMax: 6,
          rest: 120,
          note: 'Each leg · Keep straight leg heel planted, advance at 3×6',
        ),
        ProgramExercise(
          'Bulgarian Split Squats',
          3,
          reps: 6,
          repsMax: 8,
          rest: 120,
          note: 'Each leg · Full depth',
        ),
        ProgramExercise(
          'Narrow Stance Squats',
          3,
          reps: 6,
          repsMax: 8,
          superset: true,
          note: 'Controlled tempo',
        ),
        ProgramExercise('Deep Squats', 3, reps: 6, repsMax: 8, rest: 180, note: 'Slow 3s lowering'),
      ],
      ladders: [_squatLadder],
    ),
    ProgramDay(
      'Pistol Squats · Level 4',
      [],
      details: [
        ProgramExercise(
          'Box Pistol Squats',
          3,
          reps: 6,
          repsMax: 10,
          rest: 120,
          note: 'Each leg (or Eccentric / Assisted Pistol) · Advance at 3×10',
        ),
        ProgramExercise(
          'Cossack Squats',
          3,
          reps: 6,
          repsMax: 8,
          rest: 120,
          note: 'Each leg · Smooth lateral shift',
        ),
        ProgramExercise(
          'Bulgarian Split Squats',
          3,
          reps: 8,
          repsMax: 10,
          rest: 120,
          note: 'Each leg · Drive through front heel',
        ),
        ProgramExercise('Deep Squats', 3, reps: 10, repsMax: 12, rest: 120, note: 'Controlled 3s lowering'),
      ],
      ladders: [_squatLadder],
    ),
    ProgramDay(
      'Pistol Squats · Level 5',
      [],
      details: [
        ProgramExercise(
          'Pistol Squats',
          5,
          reps: 2,
          rest: 120,
          note: 'Each leg · Controlled bottom pause, build toward 8 reps',
        ),
        ProgramExercise(
          'Box Pistol Squats',
          3,
          reps: 4,
          repsMax: 6,
          rest: 120,
          note: 'Each leg (or Eccentric / Assisted Pistol)',
        ),
        ProgramExercise('Cossack Squats', 3, reps: 6, repsMax: 8, rest: 120, note: 'Each leg · Full range'),
        ProgramExercise('Bulgarian Split Squats', 3, reps: 8, repsMax: 10, superset: true, note: 'Each leg'),
        ProgramExercise('Deep Squats', 3, reps: 8, repsMax: 10, rest: 180, note: 'Slow 3s lowering'),
      ],
      ladders: [_squatLadder],
    ),
  ]),
];
