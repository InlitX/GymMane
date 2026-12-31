(function () {
  'use strict';

  var DICT = {
    es: {
      metaDesc: 'Diario de gimnasio y nutrición gratis para Android: sin cuenta, sin anuncios, sin suscripción y sin permiso de internet. Más de 500 ejercicios animados, progresión automática y código abierto.',
      title: 'GymMane: diario de gimnasio gratis, sin cuenta y sin conexión',
      navFeatures: 'Qué hace', navCompare: 'Comparativa', navShots: 'Capturas', navPrivacy: 'Privacidad', navDownload: 'Descargar', navTranslate: 'Traducir',
      skip: 'Saltar al contenido',
      heroL1: 'Levanta.', heroL2: 'Anota.', heroL3: 'Mejora.',
      heroLead: 'El diario de gimnasio que no te pide nada: ni cuenta, ni suscripción, ni internet. Toca los músculos que quieres entrenar, apunta tus series y mira cómo suben tus números.',
      ctaDownload: 'Descargar', ctaGithub: 'Ver en GitHub',
      heroMeta: 'Android 7.0 o superior · Wear OS · Ordenador · iPhone (beta)',
      liveNote: 'Demo interactiva y limitada: la app tiene mucho más',
      featTitle: 'Qué hace',
      f1t: 'Entrenar tocando el cuerpo', f1d: 'Toca los músculos y te sale la sesión. Calentamiento, dropset, al fallo, rest-pause y cluster, con RPE o RIR y discos por lado.',
      f2t: 'Progresión automática', f2d: 'Te sugiere más peso o más reps, avisa si te estancas y programa semanas de descarga.',
      f3t: 'Descanso que sí suena', f3d: 'Con tu sonido, cuenta atrás en la notificación, un descanso propio para el calentamiento y una voz que te guía (beta).',
      f4t: 'Rutinas y circuitos', f4d: 'Plan semanal o rotación, superseries, circuitos con tiempos y los músculos que cubre tu semana.',
      f5t: 'Progreso de verdad', f5d: 'Récords por repeticiones, 1RM estimado, racha que aguanta días libres, rutas de tus salidas e informes en PDF.',
      f6t: 'Cuerpo y fotos', f6d: 'Peso, diez medidas y las tuyas, y fotos con antes y después. Si no quieres fotos, la misma línea de tiempo en un mapa muscular.',
      f7t: 'Comida (beta)', f7d: 'Calorías y macros, más de 500 alimentos con foto, tus platos, agua, suplementos, planes y ayuno. En la misma app.',
      f8t: 'Más de 500 ejercicios', f8d: 'Con animación e instrucciones. Le dices qué material tienes y solo ves lo que puedes hacer. Añade los tuyos con foto, GIF o vídeo.',
      f9t: 'Recuperación y diario', f9d: 'Cómo de descansado está cada músculo, sauna, frío, respiración guiada y sueño. Y un diario con fotos y vídeo.',
      f10t: 'Widgets, NFC y calculadoras', f10d: 'Trece widgets, cada uno con un diseño para cada tamaño. Una pegatina NFC que abre el entreno de hoy y doce calculadoras.',
      f11t: 'Tus datos, tuyos', f11d: 'Importa Hevy, Strong, FitNotes, openGym, Garmin y más, o cualquier CSV. Exporta todo cuando quieras, también a Strava y Health Connect.',
      f12t: '22 idiomas y a tu gusto', f12d: 'Tema oscuro o claro, kg o lb, y un diseño limpio pensado para usarse con las manos sudadas.',
      cmpTitle: 'GymMane frente a otras apps',
      cmpLead: 'Lo que cuenta cuando eliges una app de gimnasio, sin letra pequeña.',
      cmpCol: 'GymMane', cmpColO: 'Apps típicas con cuenta',
      cmp1: 'Precio', cmp1a: 'Gratis, sin anuncios ni versión de pago', cmp1b: 'Gratis limitada y suscripción',
      cmp2: 'Cuenta', cmp2a: 'No existe', cmp2b: 'Obligatoria para sincronizar',
      cmp3: 'Internet', cmp3a: 'Sin permiso: no puede enviar nada', cmp3b: 'Necesario para casi todo',
      cmp4: 'Tus datos', cmp4a: 'Solo en tus aparatos', cmp4b: 'En sus servidores',
      cmp5: 'Código', cmp5a: 'Abierto, y compilado por F-Droid', cmp5b: 'Cerrado',
      cmp6: 'Comida', cmp6a: 'Calorías, macros, agua, suplementos y ayuno', cmp6b: 'Suele ir en otra app',
      cmp7: 'Descanso', cmp7a: 'Por músculo, con sauna, frío y respiración', cmp7b: 'Pocas lo tienen',
      cmp8: 'Dónde', cmp8a: 'Android, reloj, ordenador e iPhone (beta)', cmp8b: 'Móvil, y web con su cuenta',
      heroSup: 'Es gratis y sin anuncios. ¿Me echas una mano?',
      devTitle: 'Móvil, reloj y ordenador',
      devP1: 'La misma app en todas partes, siempre con tus datos en tus aparatos. El reloj funciona sin el móvil cerca, y en el ordenador se abre en el navegador desde tu propio servidor.',
      devSelf: 'Tu propio servidor',
      devSelfSub: 'PC, NAS o Docker',
      devWear: 'Reloj Wear OS (beta)',
      devWearSub: 'Wear OS 3 o superior',
      devAnd: 'Android',
      devAndSub: '7.0 o superior',
      devIos: 'iPhone (beta)',
      devIosSub: 'Camino de la App Store',
      shotsTitle: 'Capturas',
      shotsLead: 'Sacadas de la app en un móvil. Toca una para verla en grande.',
      sHome: 'Inicio', sProgress: 'Progreso', sTrain: 'Entrenar', sSession: 'Sesión',
      sLibrary: 'Ejercicios', sRoutines: 'Rutinas', sProfile: 'Perfil', sSettings: 'Ajustes', sNutrition: 'Nutrición', sMeal: 'Una comida',
      restReady: 'Listo',
      privTitle: 'Tus datos no salen del móvil',
      privP1: 'GymMane no tiene permiso de internet. No es una promesa: Android no la deja conectarse, así que no puede enviar nada a ningún sitio. Sin cuenta, sin anuncios y sin analítica.',
      privP2: 'Los permisos que pide son para el temporizador de descanso, su notificación y los widgets. Tus fotos, vídeos y notas se quedan en el almacenamiento de la app.',
      whyTitle: 'Por qué existe',
      whyP1: 'Quería una app de gimnasio que no me pidiera una cuenta ni una suscripción para ver mis propias series. No la encontré, así que la hice.',
      whyP2: 'Es código abierto con licencia GPL-3.0 y la sigo mejorando con lo que me piden en GitHub. Si le falta algo, abre una incidencia o manda un cambio.',
      dlTitle: 'Descárgala', dlLead: 'Gratis, para Android 7.0 o superior.',
      dlHint: 'En GitHub, si no sabes qué APK elegir, coge el <code>arm64-v8a</code>.',
      footCode: 'Código', footIssues: 'Reportar un fallo', footCoffee: 'Invítame a un café',
      dlCount: 'descargas en GitHub',
      supTitle: 'Apoya el proyecto',
      supP1: 'GymMane es gratis y lo seguirá siendo, sin anuncios ni versión de pago. Si te ayuda a entrenar y quieres echar una mano, puedes invitarme a un café en Ko-fi.',
      supP2: 'Una traducción o un buen reporte de fallo también ayudan mucho.',
      supBtn: 'Invítame a un café', supStar: 'Dale una estrella',
      supCrypto: 'También con cripto', copy: 'Copiar', copied: 'Copiada',
      privNet: 'Sin permiso de internet', privNetSub: 'Míralo en el AndroidManifest.xml',
      privFd: 'Compilada por F-Droid', privFdSub: 'Desde el código, sin rastreadores',
      muscles: {
        chest: 'Pecho', back: 'Espalda', shoulders: 'Hombros', biceps: 'Bíceps', triceps: 'Tríceps',
        forearm: 'Antebrazo', trapezius: 'Trapecio', abdomen: 'Abdomen', obliques: 'Oblicuos',
        quads: 'Cuádriceps', hamstrings: 'Isquios', glutes: 'Glúteos', calves: 'Gemelos'
      }
    },
    en: {
      metaDesc: 'A free gym and nutrition log for Android: no account, no ads, no subscription and no internet permission. 500+ animated exercises, automatic progression and open source.',
      title: 'GymMane: a free gym log with no account and no internet',
      navFeatures: 'What it does', navCompare: 'Compare', navShots: 'Screens', navPrivacy: 'Privacy', navDownload: 'Download', navTranslate: 'Translate',
      skip: 'Skip to content',
      heroL1: 'Lift.', heroL2: 'Log it.', heroL3: 'Grow.',
      heroLead: 'The gym log that asks for nothing: no account, no subscription, no internet. Tap the muscles you want to train, log your sets and watch your numbers go up.',
      ctaDownload: 'Download', ctaGithub: 'View on GitHub',
      heroMeta: 'Android 7.0 or later · Wear OS · Computer · iPhone (beta)',
      liveNote: 'Interactive, limited demo: the app has much more',
      featTitle: 'What it does',
      f1t: 'Train by tapping the body', f1d: 'Tap the muscles and get a session. Warm-up, drop, failure, rest-pause and cluster sets, with RPE or RIR and plates per side.',
      f2t: 'Automatic progression', f2d: 'Suggests more weight or more reps, tells you when you are stuck and schedules deload weeks.',
      f3t: 'A rest timer you can hear', f3d: 'Your own sound, a countdown in the notification, a separate rest for warm-ups and a voice that guides you (beta).',
      f4t: 'Routines and circuits', f4d: 'Weekly plan or rotation, supersets, timed circuits and the muscles your week covers.',
      f5t: 'Progress that is real', f5d: 'Records per rep count, estimated 1RM, a streak that survives days off, routes of your runs and rides, and PDF reports.',
      f6t: 'Body and photos', f6d: 'Weight, ten measurements plus your own, and before and after photos. No photos? The same timeline as a muscle map.',
      f7t: 'Food (beta)', f7d: 'Calories and macros, 500+ foods with photos, your own dishes, water, supplements, meal plans and fasting. In the same app.',
      f8t: '500+ exercises', f8d: 'With animations and instructions. Say what equipment you have and only see what you can do. Add your own with a photo, GIF or video.',
      f9t: 'Recovery and journal', f9d: 'How rested each muscle is, sauna, cold, guided breathing and sleep. Plus a journal with photos and video.',
      f10t: 'Widgets, NFC and calculators', f10d: 'Thirteen widgets, each with a design for every size. An NFC sticker that opens today\'s workout, and twelve calculators.',
      f11t: 'Your data, yours', f11d: 'Import Hevy, Strong, FitNotes, openGym, Garmin and more, or any CSV. Export everything whenever you like, also to Strava and Health Connect.',
      f12t: '22 languages, your way', f12d: 'Dark or light theme, kg or lb, and a clean design made to be used with sweaty hands.',
      cmpTitle: 'GymMane versus other apps',
      cmpLead: 'What matters when you pick a gym app, with no small print.',
      cmpCol: 'GymMane', cmpColO: 'Typical apps with an account',
      cmp1: 'Price', cmp1a: 'Free, no ads and no paid version', cmp1b: 'Limited free tier and a subscription',
      cmp2: 'Account', cmp2a: 'There is none', cmp2b: 'Required to sync',
      cmp3: 'Internet', cmp3a: 'No permission: it cannot send anything', cmp3b: 'Needed for almost everything',
      cmp4: 'Your data', cmp4a: 'Only on your devices', cmp4b: 'On their servers',
      cmp5: 'Code', cmp5a: 'Open, and built by F-Droid', cmp5b: 'Closed',
      cmp6: 'Food', cmp6a: 'Calories, macros, water, supplements and fasting', cmp6b: 'Usually in another app',
      cmp7: 'Recovery', cmp7a: 'Per muscle, with sauna, cold and breathing', cmp7b: 'Few have it',
      cmp8: 'Where', cmp8a: 'Android, watch, computer and iPhone (beta)', cmp8b: 'Phone, and web with their account',
      heroSup: 'Free and with no ads. Want to help out?',
      devTitle: 'Phone, watch and computer',
      devP1: 'The same app everywhere, always with your data on your own devices. The watch works without the phone nearby, and on the computer it opens in the browser from your own server.',
      devSelf: 'Your own server',
      devSelfSub: 'PC, NAS or Docker',
      devWear: 'Wear OS watch (beta)',
      devWearSub: 'Wear OS 3 or later',
      devAnd: 'Android',
      devAndSub: '7.0 or later',
      devIos: 'iPhone (beta)',
      devIosSub: 'On its way to the App Store',
      shotsTitle: 'Screens',
      shotsLead: 'Taken from the app on a phone. Tap one to see it bigger.',
      sHome: 'Home', sProgress: 'Progress', sTrain: 'Train', sSession: 'Session',
      sLibrary: 'Exercises', sRoutines: 'Routines', sProfile: 'Profile', sSettings: 'Settings', sNutrition: 'Nutrition', sMeal: 'A meal',
      restReady: 'Ready',
      privTitle: 'Your data stays on your phone',
      privP1: 'GymMane doesn\'t have the internet permission. That\'s not a promise: Android won\'t let it connect, so it can\'t send anything anywhere. No account, no ads, no analytics.',
      privP2: 'The permissions it asks for are for the rest timer, its notification and the widgets. Your photos, videos and notes stay in the app\'s own storage.',
      whyTitle: 'Why it exists',
      whyP1: 'I wanted a gym app that didn\'t ask for an account or a subscription to look at my own sets. I couldn\'t find one, so I made it.',
      whyP2: 'It\'s open source under GPL-3.0 and I keep improving it with what people ask for on GitHub. If something is missing, open an issue or send a pull request.',
      dlTitle: 'Get it', dlLead: 'Free, for Android 7.0 or later.',
      dlHint: 'On GitHub, take the <code>arm64-v8a</code> APK if you\'re not sure which one you need.',
      footCode: 'Source', footIssues: 'Report a bug', footCoffee: 'Buy me a coffee',
      dlCount: 'downloads on GitHub',
      supTitle: 'Support the project',
      supP1: 'GymMane is free and will stay free, with no ads and no paid version. If it helps you train and you want to chip in, you can buy me a coffee on Ko-fi.',
      supP2: 'A translation or a clear bug report helps a lot too.',
      supBtn: 'Buy me a coffee', supStar: 'Give it a star',
      supCrypto: 'Or with crypto', copy: 'Copy', copied: 'Copied',
      privNet: 'No internet permission', privNetSub: 'Check the AndroidManifest.xml',
      privFd: 'Built by F-Droid', privFdSub: 'From source, no trackers',
      muscles: {
        chest: 'Chest', back: 'Back', shoulders: 'Shoulders', biceps: 'Biceps', triceps: 'Triceps',
        forearm: 'Forearm', trapezius: 'Traps', abdomen: 'Abs', obliques: 'Obliques',
        quads: 'Quads', hamstrings: 'Hamstrings', glutes: 'Glutes', calves: 'Calves'
      }
    }
  };

  var COUNTS = {
    chest: 40, back: 56, shoulders: 41, biceps: 96, triceps: 111, forearm: 86, trapezius: 16,
    abdomen: 37, obliques: 21, quads: 34, hamstrings: 93, glutes: 88, calves: 73
  };

  var lang = localStorage.getItem('gm-lang');
  if (!lang) lang = (navigator.language || 'es').toLowerCase().indexOf('es') === 0 ? 'es' : 'en';

  function t(key) { return (DICT[lang] && DICT[lang][key]) || DICT.es[key] || key; }

  function applyLang() {
    var d = DICT[lang];
    document.documentElement.lang = lang;
    document.title = d.title;
    var meta = document.querySelector('meta[name="description"]');
    if (meta) meta.setAttribute('content', d.metaDesc);

    document.querySelectorAll('[data-i18n]').forEach(function (el) {
      var v = d[el.getAttribute('data-i18n')];
      if (v != null) el.textContent = v;
    });
    document.querySelectorAll('[data-i18n-html]').forEach(function (el) {
      var v = d[el.getAttribute('data-i18n-html')];
      if (v != null) el.innerHTML = v;
    });
    document.querySelectorAll('.lang button').forEach(function (b) {
      b.setAttribute('aria-pressed', String(b.dataset.lang === lang));
    });
    buildShots();
    fmtDlNow();
    aRender();
    document.querySelectorAll('#bodySvg .muscle').forEach(function (g) {
      var id = g.getAttribute('data-muscle');
      g.setAttribute('aria-label', d.muscles[id] || id);
    });
    if (lb.classList.contains('on')) lbCap.textContent = t(SHOTS[lbIdx].k);
  }

  document.querySelectorAll('.lang button').forEach(function (b) {
    b.addEventListener('click', function () {
      lang = b.dataset.lang;
      localStorage.setItem('gm-lang', lang);
      applyLang();
    });
  });


  var SHOTS = [
    { f: 'home', k: 'sHome' }, { f: 'train', k: 'sTrain' }, { f: 'session', k: 'sSession' },
    { f: 'progress', k: 'sProgress' }, { f: 'nutrition', k: 'sNutrition' }, { f: 'meal', k: 'sMeal' }, { f: 'library', k: 'sLibrary' }, { f: 'routines', k: 'sRoutines' },
    { f: 'profile', k: 'sProfile' }, { f: 'settings', k: 'sSettings' }
  ];
  var rail = document.getElementById('shotsRail');
  var track = document.getElementById('shotsTrack');

  function buildShots() {
    function card(s, i, dup) {
      return '<figure class="shot"' + (dup ? ' aria-hidden="true"' : '') + '>' +
        '<div class="phone" role="button" tabindex="' + (dup ? '-1' : '0') + '" data-i="' + i +
        '" aria-label="' + t(s.k) + '"><div class="island"></div>' +
        '<img src="assets/shots/' + lang + '/' + s.f + '.webp" width="630" height="1400" loading="lazy" alt="GymMane — ' +
        t(s.k) + '" /></div><figcaption class="cap">' + t(s.k) + '</figcaption></figure>';
    }
    track.innerHTML = SHOTS.map(function (s, i) { return card(s, i, false); }).join('') +
      SHOTS.map(function (s, i) { return card(s, i, true); }).join('');
  }

  var lb = document.getElementById('lb');
  var lbImg = document.getElementById('lbImg');
  var lbCap = document.getElementById('lbCap');
  var lbIdx = 0, lbOpener = null;

  function openLb(i, opener) {
    lbIdx = (i + SHOTS.length) % SHOTS.length;
    lbImg.src = 'assets/shots/' + lang + '/' + SHOTS[lbIdx].f + '.webp';
    lbImg.alt = 'GymMane — ' + t(SHOTS[lbIdx].k);
    lbCap.textContent = t(SHOTS[lbIdx].k);
    lb.classList.add('on');
    document.body.style.overflow = 'hidden';
    lbOpener = opener || null;
    document.getElementById('lbX').focus();
  }
  function closeLb() {
    lb.classList.remove('on');
    document.body.style.overflow = '';
    if (lbOpener) lbOpener.focus();
  }
  track.addEventListener('click', function (e) {
    var p = e.target.closest('.phone');
    if (p) openLb(parseInt(p.dataset.i, 10), p);
  });
  track.addEventListener('keydown', function (e) {
    if (e.key !== 'Enter' && e.key !== ' ') return;
    var p = e.target.closest('.phone');
    if (p) { e.preventDefault(); openLb(parseInt(p.dataset.i, 10), p); }
  });
  document.getElementById('lbX').addEventListener('click', closeLb);
  document.getElementById('lbPrev').addEventListener('click', function () { openLb(lbIdx - 1, lbOpener); });
  document.getElementById('lbNext').addEventListener('click', function () { openLb(lbIdx + 1, lbOpener); });
  lb.addEventListener('click', function (e) { if (e.target === lb) closeLb(); });
  addEventListener('keydown', function (e) {
    if (!lb.classList.contains('on')) return;
    if (e.key === 'Escape') closeLb();
    else if (e.key === 'ArrowLeft') openLb(lbIdx - 1, lbOpener);
    else if (e.key === 'ArrowRight') openLb(lbIdx + 1, lbOpener);
  });

  var frame = document.getElementById('demoFrame');
  var loading = document.getElementById('demoLoading');
  var frameSrc = '';
  var demoOn = false;
  var failSafe = 0;
  function aRender() {
    if (!frame || !demoOn) return;
    var key = 'app/?lang=' + lang;
    if (frameSrc === key) return;
    frameSrc = key;
    frame.classList.remove('on');
    loading.classList.remove('off');
    var m = document.getElementById('demoMsg');
    m.hidden = true;
    var load = function (v) {
      if (frameSrc !== key) return;
      frame.src = key + '&v=' + v;
      clearTimeout(failSafe);
      failSafe = setTimeout(function () {
        m.innerHTML = (lang === 'es' ? 'No se pudo cargar la demo. ' : 'The demo could not load. ') +
          '<a href="' + key + '&v=' + v + '" target="_blank" rel="noopener">' + (lang === 'es' ? 'Ábrela en otra pestaña' : 'Open it in a new tab') + '</a>';
        m.hidden = false;
      }, 45000);
    };
    fetch('app/demo-v.txt', { cache: 'no-store' })
      .then(function (r) { return r.ok ? r.text() : String(Date.now()); })
      .catch(function () { return String(Date.now()); })
      .then(function (v) { load(v.trim()); });
  }
  if (frame) {
    addEventListener('message', function (e) {
      if (e.data === 'gm-ready' && e.source === frame.contentWindow) {
        clearTimeout(failSafe);
        frame.classList.add('on');
        loading.classList.add('off');
      }
    });
    var startDemo = function () {
      demoOn = true;
      aRender();
    };
    if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', startDemo);
    else startDemo();
    var screenEl = document.querySelector('.device .screen');
    var fitFrame = function () { frame.style.transform = 'scale(' + (screenEl.clientWidth / 390).toFixed(4) + ')'; };
    fitFrame();
    addEventListener('resize', fitFrame);
    if (window.ResizeObserver) new ResizeObserver(fitFrame).observe(screenEl);
    if (window.IntersectionObserver) {
      new IntersectionObserver(function (es) {
        frame.classList.toggle('away', !es[0].isIntersecting);
      }, { rootMargin: '120px' }).observe(document.getElementById('device'));
    }
  }

  var slowMo = matchMedia('(prefers-reduced-motion: reduce)').matches;
  var io = new IntersectionObserver(function (es) {
    es.forEach(function (e) {
      if (!e.isIntersecting) return;
      e.target.classList.add('in');

      io.unobserve(e.target);
    });
  }, { threshold: 0.14 });
  document.querySelectorAll('.reveal').forEach(function (el) { io.observe(el); });

  var spy = [].slice.call(document.querySelectorAll('.lnks a.lnk')).map(function (a) {
    var href = a.getAttribute('href') || '';
    return { a: a, sec: href.charAt(0) === '#' ? document.querySelector(href) : null };
  }).filter(function (s) { return s.sec; });

  addEventListener('scroll', function () {
    var mark = document.documentElement.scrollTop + 140, on = null;
    spy.forEach(function (s) { if (s.sec.offsetTop <= mark) on = s.a; });
    spy.forEach(function (s) { s.a.classList.toggle('on', s.a === on); });
  }, { passive: true });

  var dlNum = document.getElementById('dlNum');
  var dlShown = 0, dlRaf = 0;
  function fmtDl(v) { return Math.round(v).toLocaleString(lang === 'es' ? 'es-ES' : 'en-GB'); }
  function fmtDlNow() { if (dlNum && dlShown) dlNum.textContent = fmtDl(dlShown); }
  function countDl(n) {
    if (!n) return;
    cancelAnimationFrame(dlRaf);
    if (slowMo) { dlShown = n; fmtDlNow(); return; }
    var from = dlShown, t0 = performance.now(), dur = 1800;
    (function step(now) {
      var p = Math.min(1, Math.max(0, (now - t0) / dur));
      dlShown = from + (n - from) * (1 - Math.pow(1 - p, 3));
      dlNum.textContent = fmtDl(dlShown);
      if (p < 1) dlRaf = requestAnimationFrame(step);
    })(t0);
  }
  var dlCache = null;
  try {
    localStorage.removeItem('gm-dl');
    dlCache = JSON.parse(localStorage.getItem('gm-downloads') || 'null');
  } catch (e) {}
  if (!dlCache || !(dlCache.n > 0) || !(dlCache.t > 0)) dlCache = null;
  if (dlCache) countDl(dlCache.n);
  function saveDl(n) {
    if (!n) return;
    try { localStorage.setItem('gm-downloads', JSON.stringify({ n: n, t: Date.now() })); } catch (e) {}
    if (!dlCache || dlCache.n !== n) countDl(n);
  }
  function shieldsDl() {
    return fetch('https://img.shields.io/github/downloads/InlitX/GymMane/total.json')
      .then(function (r) { return r.ok ? r.json() : null; })
      .then(function (j) {
        var m = j && /^([\d.]+)\s*([kM]?)$/.exec(j.value || j.message || '');
        if (m) saveDl(Math.round(parseFloat(m[1]) * (m[2] === 'M' ? 1e6 : m[2] === 'k' ? 1e3 : 1)));
      });
  }
  if (!dlCache || Date.now() - dlCache.t > 36e5) {
    fetch('https://api.github.com/repos/InlitX/GymMane/releases?per_page=100')
      .then(function (r) { if (!r.ok) throw r; return r.json(); })
      .then(function (rs) {
        var n = 0;
        rs.forEach(function (r) { (r.assets || []).forEach(function (a) { n += a.download_count || 0; }); });
        if (!n) throw n;
        saveDl(n);
      })
      .catch(function () { return shieldsDl(); })
      .catch(function () {});
  }

  document.querySelectorAll('.coin button').forEach(function (b) {
    b.addEventListener('click', function () {
      var addr = b.parentNode.querySelector('code').textContent;
      var done = function () {
        b.textContent = t('copied');
        b.classList.add('ok');
        setTimeout(function () { b.textContent = t('copy'); b.classList.remove('ok'); }, 1600);
      };
      if (navigator.clipboard) navigator.clipboard.writeText(addr).then(done, function () {});
    });
  });

  document.getElementById('y').textContent = new Date().getFullYear();
  applyLang();
})();
