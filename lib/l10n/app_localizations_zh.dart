// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get languageName => '简体中文';

  @override
  String vsLastMonthLabel(String pct) {
    return '较上月 $pct%';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return '等级 $level · $streak';
  }

  @override
  String get save => '保存';

  @override
  String get cancel => '取消';

  @override
  String get cancelCaps => '取消';

  @override
  String get deleteCaps => '删除';

  @override
  String get done => '完成';

  @override
  String get set => '设置';

  @override
  String get home => '首页';

  @override
  String get progress => '进度';

  @override
  String get exercises => '动作库';

  @override
  String get settings => '设置';

  @override
  String get today => '今天';

  @override
  String get thisWeek => '本周';

  @override
  String get recommended => '推荐';

  @override
  String get goal => '目标';

  @override
  String get volume => '容量';

  @override
  String get setsToday => '今日组数';

  @override
  String get prs => '个人纪录';

  @override
  String get todaysFocus => '今日重点';

  @override
  String get todaysRoutine => '今日计划';

  @override
  String get startWorkout => '开始训练';

  @override
  String get routines => '训练计划';

  @override
  String get tools => '实用工具';

  @override
  String get firstSessionHint => '选择想要训练的肌群，记录你的第一次训练';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 项动作',
      one: '$n 项动作',
    );
    return '$_temp0';
  }

  @override
  String get pushDay => '推力日';

  @override
  String get pullDay => '拉力日';

  @override
  String get legDay => '腿部日';

  @override
  String get pushFocus => '胸部 · 肩部 · 肱三头肌';

  @override
  String get pullFocus => '背部 · 肱二头肌 · 斜方肌';

  @override
  String get legFocus => '股四头肌 · 腘绳肌 · 臀肌';

  @override
  String get train => '训练';

  @override
  String get step1 => '第 1 步 / 共 2 步';

  @override
  String get step2 => '第 2 步 / 共 2 步';

  @override
  String get chooseFocus => '选择训练重点';

  @override
  String get buildSession => '定制本次训练';

  @override
  String get tapMuscles => '点击你想训练的肌肉部位，正面与背面。';

  @override
  String get continueBtn => '继续';

  @override
  String get nothingForFocus => '该重点部位暂无可用动作';

  @override
  String get goBackPick => '请返回并选择动作库中已有动作的肌肉部位。';

  @override
  String pickedHint(int n) {
    return '已为你推荐一组动作，点击可添加或删减这 $n 项动作。';
  }

  @override
  String get pickAnExercise => '选择动作';

  @override
  String get searchAllExercises => '搜索全部动作…';

  @override
  String get noExercisesMatch => '没有匹配的动作';

  @override
  String get createItInstead => '添加为自定义动作';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 项动作',
      one: '$n 项动作',
    );
    return '开始 · $_temp0';
  }

  @override
  String get inProgress => '进行中';

  @override
  String get paused => '已暂停';

  @override
  String get last => '上次';

  @override
  String get rest => '休息';

  @override
  String get skip => '跳过';

  @override
  String get addSet => '+ 添加组';

  @override
  String get finishSession => '完成训练';

  @override
  String get setDone => '完成一组';

  @override
  String get nextExercise => '下一个动作';

  @override
  String get dropExerciseAction => '移除动作';

  @override
  String get restOff => '关闭';

  @override
  String get miniRest => '休息暂停与簇组休息';

  @override
  String get miniRestHint => '休息暂停或簇组之前';

  @override
  String get gymPass => '健身房通行证';

  @override
  String get gymPassEmpty => '把健身房的码存在这里，进门不用掏卡';

  @override
  String get gymPassAdd => '添加通行证';

  @override
  String get gymPassScan => '拍下这个码';

  @override
  String get gymPassScanHint => '用手机相机';

  @override
  String get gymPassPhoto => '从照片或截图';

  @override
  String get gymPassPhotoHint => '比如健身房 App 里的截图';

  @override
  String get gymPassType => '输入号码';

  @override
  String get gymPassTypeHint => '条形码：输入下方印着的号码';

  @override
  String get gymPassNotFound => '这张图里没有二维码。换一张更清晰的，或者直接输入号码。';

  @override
  String get gymPassName => '健身房名称';

  @override
  String get gymPassDefaultName => '我的健身房';

  @override
  String get gymPassCode => '号码';

  @override
  String get gymPassFormat => '码的类型';

  @override
  String get gymPassInvalid => '这个号码不符合这种码的格式';

  @override
  String get gymPassShowHint => '对准扫码器即可，亮度会自动调高。';

  @override
  String get gymPassMoveHint => 'Drag it up or down if you need to.';

  @override
  String get gymPassDeleted => '通行证已删除';

  @override
  String get gymPassEdit => '编辑通行证';

  @override
  String get gymPassShow => '进门时出示';

  @override
  String get gymPassPrivate => '只保存在你的手机上，不会上传任何内容。';

  @override
  String get gymPassColor => '颜色';

  @override
  String get gymPassRescan => '重新识别';

  @override
  String get gymPassReading => '正在识别…';

  @override
  String get gymPassSettingHint => '个人资料里的健身房会员卡';

  @override
  String get gymPassMember => '会员';

  @override
  String get widgetHintActivity => '你的训练日分布图';

  @override
  String get widgetHintStats => '本周连续天数、训练量和次数';

  @override
  String get widgetHintBody => '你练过的肌肉';

  @override
  String get widgetHintToday => '一眼看清：今天练了吗？';

  @override
  String get widgetHintWeek => '本周计划，按天显示';

  @override
  String get supportHintBug => '在 GitHub 上告诉我哪里出了问题';

  @override
  String get supportHintFeature => '为应用提个想法';

  @override
  String get supportHintStar => '让更多人找到它';

  @override
  String get supportHintCoffee => '支持开发。免费且无广告';

  @override
  String get bodyweightNoteHint => '添加备注：感觉如何、在尝试什么…（可选）';

  @override
  String exerciseUnitSwitch(String unit) {
    return '此动作使用 $unit';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => '次数';

  @override
  String weightCol(String unit) {
    return '重量 ($unit)';
  }

  @override
  String get repsTitle => '次数';

  @override
  String weightTitle(String unit) {
    return '重量 ($unit)';
  }

  @override
  String get sessionComplete => '训练已记录';

  @override
  String get finishHeadlinePr => '突破个人纪录！';

  @override
  String get finishHeadlineGoal => '达成每周目标！';

  @override
  String get finishHeadlineStreak => '打卡连胜中！';

  @override
  String get finishHeadlineDefault => '又完成了一次训练！';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs 项动作',
      one: '1 项动作',
    );
    return '你在 $_temp0 中突破了个人最佳纪录，已记入历史成绩。';
  }

  @override
  String get finishBodyGoal => '你已完成了本周设定的全部训练目标。';

  @override
  String finishBodyStreak(int streak) {
    return '已连续坚持 $streak 天。最难的是坚持，而你做到了。';
  }

  @override
  String get finishBodyDefault => '训练已妥善记录。持之以恒，终见成效。';

  @override
  String get vsLastTime => '对比上次';

  @override
  String get firstTime => '首次记录';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 项新纪录',
      one: '$n 项新纪录',
    );
    return '$_temp0';
  }

  @override
  String get duration => '时长';

  @override
  String get setsCaps => '组数';

  @override
  String exerciseXofY(int i, int n) {
    return '动作 $i / $n';
  }

  @override
  String get decrease => '减少';

  @override
  String get increase => '增加';

  @override
  String markSet(int n) {
    return '标记第 $n 组完成';
  }

  @override
  String get pauseWorkout => '暂停训练';

  @override
  String get resumeWorkout => '继续训练';

  @override
  String get discardTitle => '放弃本次训练？';

  @override
  String get discardBody => '本次训练已记录的组数都将丢失。';

  @override
  String get keepTraining => '继续训练';

  @override
  String get discard => '放弃';

  @override
  String get notifRestChannel => '组间休息计时器';

  @override
  String get notifRestChannelWhy => '在组间休息结束时提醒你';

  @override
  String get notifAlertChannel => '组间休息提示（警报）';

  @override
  String get notifAlertChannelWhy => '休息结束时弹出即时横幅提示';

  @override
  String get restOverTitle => '休息结束';

  @override
  String get restOverBody => '准备就绪，该开始下一组了！';

  @override
  String get allTimeSessions => '总训练次数';

  @override
  String get allTimeTime => '总训练时长';

  @override
  String get allTimeSets => '累计总组数';

  @override
  String get consistency => '出勤与坚持';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已记录 $n 次训练',
      one: '已记录 $n 次训练',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    return '连续坚持 $n 天';
  }

  @override
  String get bodyweight => '体重';

  @override
  String get logBodyweight => '记录体重';

  @override
  String get trackWeight => '追踪长期体重变化';

  @override
  String get muscleMap => '肌肉受训热力图';

  @override
  String get bodyMap => '身体图';

  @override
  String get days7 => '7天';

  @override
  String get days30 => '30天';

  @override
  String get days90 => '90天';

  @override
  String get days365 => '1年';

  @override
  String get daysAll => '全部';

  @override
  String get weeklyAvgTitle => '每周平均';

  @override
  String weekOfDate(String date) {
    return '$date 那周';
  }

  @override
  String weightChangeRange(String change) {
    return '这段时间 $change';
  }

  @override
  String get heatLow => '未练';

  @override
  String get heatHigh => '高容量';

  @override
  String get muscleMapEmpty => '记录训练后，受训肌群便会在此高亮亮起。';

  @override
  String get muscleSeeExercises => 'Exercises';

  @override
  String get muscleMapHint => '点击肌肉部位查看受训详情。';

  @override
  String muscleMapBehind(String names) {
    return '训练偏少部位：$names';
  }

  @override
  String ofTarget(int pct) {
    return '达标率 $pct%';
  }

  @override
  String get muscleSplit => '各部位容量占比';

  @override
  String get personalRecords => '个人纪录';

  @override
  String get strength1rm => '力量表现 · 估算 1RM';

  @override
  String get strengthEmpty => '记录同一动作 2 次以上，即可生成力量增长曲线。';

  @override
  String oneRmEst(String w) {
    return '估算 1RM：$w';
  }

  @override
  String get restDayShort => '休息日';

  @override
  String get restDay => '休息日，未记录训练。';

  @override
  String get delete => '删除';

  @override
  String get deleteEntry => '删除此条记录？';

  @override
  String deleteEntryBody(String name) {
    return '“$name” 将从该日移除，并同步从历史纪录与图表中删除。';
  }

  @override
  String get bodyweightHistory => '历史记录';

  @override
  String get exercisesCaps => '动作';

  @override
  String get timeCaps => '时间';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '动作库共有 $n 项动作',
      one: '动作库共有 $n 项动作',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => '搜索动作';

  @override
  String get muscleFilter => '肌群';

  @override
  String get levelFilter => '难度';

  @override
  String get kindLabel => '类型';

  @override
  String get kindStrength => '力量';

  @override
  String get kindCalisthenics => '自重训练';

  @override
  String get kindCardio => '有氧';

  @override
  String get kindStretch => '拉伸';

  @override
  String get newExercise => '新建动作';

  @override
  String get exerciseName => '动作名称';

  @override
  String get equipmentLabel => '器械';

  @override
  String get addExercise => '添加动作';

  @override
  String get advanced => '进阶选项';

  @override
  String get demoMedia => '演示媒体';

  @override
  String get addMedia => '添加演示';

  @override
  String get mediaHint => '图片、GIF 或视频';

  @override
  String get changeMedia => '更换';

  @override
  String get videoSelected => '已选择视频';

  @override
  String get favouritesOnly => '我的收藏';

  @override
  String get noFavouritesYet => '暂无收藏';

  @override
  String get noFavouritesHint => '在动作卡片上点亮星标，即可将其收藏于此。';

  @override
  String get clearFilters => '清除筛选';

  @override
  String get quickAddAmount => '吃了多少';

  @override
  String get homeCardsTitle => '首页卡片';

  @override
  String get homeCardsHint => '开启的内容会显示在首页';

  @override
  String get homeCardFocus => '今天';

  @override
  String get homeCardSteps => '步数';

  @override
  String get homeCardWeek => '本周';

  @override
  String get homeCardRoutines => '训练计划';

  @override
  String get homeCardRecommended => '推荐';

  @override
  String get textSizeSetting => '文字大小';

  @override
  String get textSizeSmall => '小';

  @override
  String get textSizeNormal => '标准';

  @override
  String get textSizeLarge => '大';

  @override
  String get textSizeHint => '在手机文字大小的基础上调整';

  @override
  String get calmMotionSetting => '减少动画';

  @override
  String get calmMotionHint => '页面出现时不再滑入';

  @override
  String get dishArchive => '归档';

  @override
  String get dishUnarchive => '恢复';

  @override
  String get dishArchivedToast => '菜品已归档';

  @override
  String get filterShowLabel => '显示';

  @override
  String get noExercisesFound => '未找到匹配动作';

  @override
  String get noExercisesHint => '请尝试搜索其他关键词或清除筛选条件。';

  @override
  String get personalRecord => '个人纪录';

  @override
  String get history => '历史记录';

  @override
  String get noHistory => '暂无记录。开始练习此动作即可建立历史。';

  @override
  String get notes => '笔记';

  @override
  String get notePlaceholder => '发力感、器械调试、动作细节、心得…';

  @override
  String notHere(String gear, String place) {
    return '$place 暂无 $gear';
  }

  @override
  String get notHereWhy => '替换为当前场地现有的器械进行训练。';

  @override
  String get altHere => '当前场地可用动作';

  @override
  String get places => '我的训练场地';

  @override
  String get placesHint => '标记各个场地的可用器械，动作库将智能仅展示该场地支持的动作。';

  @override
  String get placeAll => '所有场地';

  @override
  String get placeNew => '新建场地';

  @override
  String get placeNamePlaceholder => '家庭、健身房、公园……';

  @override
  String get placeGearLabel => '场地现有器械';

  @override
  String placeExercises(int n) {
    return '支持 $n 个动作';
  }

  @override
  String get placeEmptyTitle => '随时随地，想练就练';

  @override
  String get placeEmptyBody => '场地即器械配置清单。挑选一个预设或创建新场地，后续可随时调整。';

  @override
  String get placeDeleteTitle => '删除场地';

  @override
  String get placeDeleteBody => '仅删除该场地配置，你的所有动作与训练记录均完整保留。';

  @override
  String get placeGym => '健身房';

  @override
  String get placeHome => '居家';

  @override
  String get placeOutdoors => '户外公园';

  @override
  String get placeFilterLabel => '场地筛选';

  @override
  String get noGearOnly => '仅自重';

  @override
  String placeActive(String name) {
    return '当前在 $name 训练';
  }

  @override
  String get journal => '备忘日志';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 条备忘',
      one: '1 条备忘',
      zero: '暂无备忘',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => '笔记';

  @override
  String get noteKindPlan => '计划';

  @override
  String get noteKindDone => '突破';

  @override
  String get noteKindPain => '酸痛';

  @override
  String get noteFilterAll => '全部';

  @override
  String get newNote => '新建备忘';

  @override
  String get editNote => '编辑备忘';

  @override
  String get addNote => '添加备忘';

  @override
  String get noteEmptyTitle => '暂无备忘内容';

  @override
  String get noteEmptyBody => '随手记录要领心得、下次训练计划或体感状态，支持附带照片与视频。';

  @override
  String get noteNoneForExercise => '该动作暂无备忘记录。';

  @override
  String get noteKindLabel => '类别';

  @override
  String get noteTextLabel => '内容';

  @override
  String get noteDateLabel => '日期';

  @override
  String get noteExerciseLabel => '关联动作';

  @override
  String get noteMediaLabel => '照片与视频';

  @override
  String get noteGeneral => '通用备忘（无关特定动作）';

  @override
  String get noteAttach => '添加附件';

  @override
  String get noteRemoveMedia => '移除附件';

  @override
  String get deleteNoteTitle => '删除备忘';

  @override
  String get deleteNoteBody => '该条备忘及其关联附件将被永久删除。';

  @override
  String get noteToday => '今天';

  @override
  String get noteYesterday => '昨天';

  @override
  String get noteAllNotes => '全部备忘';

  @override
  String get noteCalendar => '日历视图';

  @override
  String get noteNoneOnDay => '当日暂无备忘';

  @override
  String get noteAddOnDay => '在此日期添加备忘';

  @override
  String get notePrevMonth => '上个月';

  @override
  String get noteNextMonth => '下个月';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '本月 $n 条备忘',
      one: '本月 1 条备忘',
      zero: '本月暂无备忘',
    );
    return '$_temp0';
  }

  @override
  String get measures => '身体围度';

  @override
  String get measuresHint => '从颈围到小腿围，见证肉眼可见的身材蜕变，不仅关注杠铃重量。';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 次记录',
      one: '1 次记录',
      zero: '暂无记录',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => '暂无记录';

  @override
  String get measureHistory => '历史趋势';

  @override
  String get measureNeck => '颈围';

  @override
  String get measureShoulders => '肩宽';

  @override
  String get measureChest => '胸围';

  @override
  String get measureArm => '臂围';

  @override
  String get measureForearm => '前臂围';

  @override
  String get measureWaist => '腰围';

  @override
  String get measureHips => '臀围';

  @override
  String get measureThigh => '大腿围';

  @override
  String get measureCalf => '小腿围';

  @override
  String get measureBodyfat => '体脂率';

  @override
  String get timeline => '身材相册';

  @override
  String get hidePhotos => '隐藏照片';

  @override
  String get showPhotos => '显示照片';

  @override
  String get timelineHint => '同姿态、同机位、同光线。坚持一年，震撼由心而生。';

  @override
  String get timelineEmptyTitle => '拍下第一张身材照，开启蜕变之旅';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 张照片',
      one: '1 张照片',
      zero: '暂无照片',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => '正面';

  @override
  String get poseSide => '侧面';

  @override
  String get poseBack => '背面';

  @override
  String get photoEvery => '拍照提醒';

  @override
  String photoEveryDays(int n) {
    return '每 $n 天提醒';
  }

  @override
  String get photoEveryOff => '从不提醒';

  @override
  String get timelineEvery => '分组间隔';

  @override
  String get custom => '自定';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 天后拍摄身材照',
      one: '明天该拍照啦',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => '今天到了拍照打卡日，拍一张吧';

  @override
  String get addTodayPhotos => '记录今日身材照';

  @override
  String posePhoto(String pose) {
    return '$pose身材照';
  }

  @override
  String get compare => '身材对比';

  @override
  String get compareNeedTwo => '在不同日期拍摄同一姿态的照片，即可在此左右同屏对比。';

  @override
  String dayNumber(int n) {
    return '第 $n 天';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '间隔 $n 天',
      one: '间隔 1 天',
      zero: '同一天',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => '删除该日记录';

  @override
  String get deleteDayBody => '当日拍摄的所有身材照都将被永久删除。';

  @override
  String get timelinePhotos => '身材照片';

  @override
  String get timelineBody => '肌群热力图';

  @override
  String get timelineBodyEmpty => '记录训练后，肌群热力图将在此自动点亮，无需拍照。';

  @override
  String get timelineBodyHint => '由你的真实训练组数自动绘制，无需上传任何数据。';

  @override
  String timelineWindow(String from, String to) {
    return '$from 至 $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 次训练',
      one: '1 次训练',
      zero: '暂无训练',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => '身材打卡提醒';

  @override
  String get notifPhotoChannelWhy => '在身材照拍摄日发送提醒。';

  @override
  String get notifPhotoTitle => '该拍身材照啦';

  @override
  String notifPhotoBody(int n) {
    return '距离上次拍照已有 $n 天。保持同姿态、同光线打卡一张吧！';
  }

  @override
  String get share => '分享';

  @override
  String get sharePick => '你想分享什么？';

  @override
  String get shareStreak => '训练日历';

  @override
  String get shareBody => '训练肌群';

  @override
  String get shareCompare => '前后身材对比';

  @override
  String get shareHint => '卡片本地生成。未经允许，不会外传。';

  @override
  String get shareFailed => '卡片生成失败';

  @override
  String get shareWeekOf => '近 7 天';

  @override
  String get shareStreakLabel => '连续训练天数';

  @override
  String get shareSessionsLabel => '训练次数';

  @override
  String get shareVolumeLabel => '总负荷';

  @override
  String get restForExercise => '该动作专属间歇时间';

  @override
  String get restUsingDefault => '跟随全局默认时间';

  @override
  String get restCustom => '仅该动作自定义';

  @override
  String get setType => '组别类型';

  @override
  String get setTypeNormal => '正式组';

  @override
  String get setTypeWarmup => '热身组';

  @override
  String get setTypeDrop => '递减组';

  @override
  String get setTypeFailure => '力竭组';

  @override
  String get addWarmup => '添加热身组';

  @override
  String platesPerSide(String plates) {
    return '单边挂片: $plates';
  }

  @override
  String get howTo => '动作指南';

  @override
  String get similar => '相似动作';

  @override
  String get primaryLabel => '主导肌群';

  @override
  String get secondaryLabel => '协同肌群';

  @override
  String get none => '无';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 组',
      one: '$n 组',
    );
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return '$v 容量';
  }

  @override
  String get weeklyPlan => '每周计划';

  @override
  String get yourRoutines => '我的计划';

  @override
  String get noRoutines => '暂无计划。创建一个计划并添加训练动作吧。';

  @override
  String get newRoutine => '新建计划';

  @override
  String get routineName => '计划名称';

  @override
  String get schedule => '安排日程';

  @override
  String get addFromList => '从下方列表中添加动作。';

  @override
  String get addExercises => '添加动作';

  @override
  String get deleteRoutine => '删除此计划？';

  @override
  String exercisesWithCount(int n) {
    return '动作 · $n';
  }

  @override
  String setDay(String day) {
    return '设为$day';
  }

  @override
  String get newRoutineName => '新计划';

  @override
  String get dragToReorder => '拖动带点的手柄调整顺序，这就是你的训练顺序。';

  @override
  String reorderHandle(String name) {
    return '拖动重新排序 $name';
  }

  @override
  String get removeFromRoutine => '从计划中移除';

  @override
  String get dropExercise => '移除此动作？';

  @override
  String dropExerciseBody(String name) {
    return '“$name” 将从本次训练中移除，已记录的数据不会丢失。';
  }

  @override
  String get drop => '移除';

  @override
  String get resetData => '清空全部数据';

  @override
  String get resetTitle => '确定清空所有数据？';

  @override
  String get resetBody => '将清空所有训练记录、个人纪录、计划、笔记及个人资料。此操作不可逆，如有需要，请先导出备份。';

  @override
  String get resetConfirm => '清空全部数据';

  @override
  String get resetDone => '所有数据已清空';

  @override
  String get support => '支持与帮助';

  @override
  String get reportBug => '反馈 Bug';

  @override
  String get requestFeature => '功能建议';

  @override
  String get starOnGithub => '在 GitHub 上点个 Star';

  @override
  String get buyCoffee => '请作者喝杯咖啡';

  @override
  String get cantOpenLink => '无法打开该链接';

  @override
  String get theme => '外观主题';

  @override
  String get darkTheme => '深色模式';

  @override
  String get lightTheme => '浅色模式';

  @override
  String get amoledTheme => 'AMOLED 纯黑';

  @override
  String get editDuration => '训练时长';

  @override
  String get sessionName => '训练名称';

  @override
  String get nameWorkout => '起个名字';

  @override
  String get sessionNameHint => '例如：腿、推、全身';

  @override
  String get secondaryPickHint => '点选这个动作还会锻炼到的其他肌肉。';

  @override
  String get languageLabel => '语言';

  @override
  String get unitsLabel => '单位';

  @override
  String get restTimer => '组间休息计时器';

  @override
  String get alarmBlockedTitle => '通知权限未开启';

  @override
  String get alarmBlockedBody => '锁屏状态下将无法响铃提醒组间休息结束';

  @override
  String get alarmBlockedAction => '去开启';

  @override
  String get alarmSound => '提示音';

  @override
  String get alarmDefaultName => '默认声音';

  @override
  String get alarmSoundHint => '可导入自定义音频，长度不超过 15 秒';

  @override
  String get alarmChoose => '选择音频文件…';

  @override
  String get alarmPreview => '试听当前声音';

  @override
  String get alarmReset => '恢复默认声音';

  @override
  String get alarmTooLong => '音频时长不能超过 15 秒';

  @override
  String get alarmInvalid => '无法读取该音频文件';

  @override
  String alarmChanged(String name) {
    return '提示音已设置为 “$name”';
  }

  @override
  String get alarmChangedDefault => '已恢复为默认提示音';

  @override
  String get addActivityWidget => '添加今日动态微件';

  @override
  String get addStatsWidget => '添加统计概览微件';

  @override
  String get pinUnsupported => '请从手机桌面启动器的微件菜单中手动添加';

  @override
  String get background => '背景纹理';

  @override
  String get bgNone => '纯色无底纹';

  @override
  String get bgDots => '点阵';

  @override
  String get bgGrid => '网格';

  @override
  String get exportCsv => '导出训练记录 (CSV)';

  @override
  String get exportBackup => '导出完整备份 (JSON)';

  @override
  String get importBackup => '导入备份';

  @override
  String get importHint => '选择从 GymMane 导出的 .json 备份文件。这将会覆盖你当前的数据。';

  @override
  String get import => '导入';

  @override
  String get chooseFile => '选择文件';

  @override
  String get importFromApp => '从其他应用导入';

  @override
  String get importUnknownFormat => '该文件需要日期、动作、次数和重量这几列';

  @override
  String get importZipNoWeights => '该 zip 压缩包中未包含体重数据文件';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已导入 $n 条体重记录',
      one: '已导入 $n 条体重记录',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => '无法读取该文件';

  @override
  String get importUnitTitle => '该文件使用什么重量单位？';

  @override
  String get importUnitBody => '导入的数据中未注明重量单位。';

  @override
  String get importNothing => '没有可导入的新数据';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已导入 $n 次训练记录',
      one: '已导入 $n 次训练记录',
    );
    return '$_temp0';
  }

  @override
  String get aboutGymmane => '关于 GymMane';

  @override
  String get yourProfile => '个人资料';

  @override
  String get autofills => '用于自动填充计算器参数';

  @override
  String get onbUnitsWhy => '用于重量、围度和距离。可随时在设置中更改。';

  @override
  String get nameLabel => '昵称';

  @override
  String get sexLabel => '生理性别';

  @override
  String get macroProtein => '蛋白质';

  @override
  String get macroCarbs => '碳水';

  @override
  String get macroFat => '脂肪';

  @override
  String get male => '男';

  @override
  String get female => '女';

  @override
  String get ageLabel => '年龄';

  @override
  String get birthDate => 'Date of birth';

  @override
  String get heightLabel => '身高';

  @override
  String get weightLabel => '体重';

  @override
  String get weeklyGoal => '每周训练目标';

  @override
  String get activityLabel => '日常活动量';

  @override
  String get addPhoto => '添加头像';

  @override
  String get removePhoto => '移除头像';

  @override
  String get takePhoto => '拍照';

  @override
  String get chooseGallery => '从相册选择';

  @override
  String get backupImported => '备份已成功导入';

  @override
  String get backupFailed => '无法读取该备份文件';

  @override
  String get nothingToExport => '暂无可导出的数据，请先记录一次训练';

  @override
  String calculatorsCount(int n) {
    return '专为训练打造的 $n 款实用计算器';
  }

  @override
  String get result => '计算结果';

  @override
  String get weightLifted => '负重量';

  @override
  String get repsPerformed => '完成次数';

  @override
  String get neck => '颈围';

  @override
  String get waist => '腰围';

  @override
  String get hip => '臀围（女性）';

  @override
  String get targetWeight => '目标重量';

  @override
  String get workingWeight => '正式组重量';

  @override
  String get activityLevel => '日常活动水平';

  @override
  String get barWeight => '杠铃杆重';

  @override
  String get perSide => '单侧配重';

  @override
  String get justTheBar => '仅空杆。';

  @override
  String perSideCount(int n) {
    return '单侧各 $n 片';
  }

  @override
  String get toolNameRm => '极限重量 (1RM)';

  @override
  String get toolNameBmi => 'BMI 指数';

  @override
  String get toolNameCal => '卡路里';

  @override
  String get toolNameBf => '体脂率';

  @override
  String get toolNamePlate => '杠铃片';

  @override
  String get toolNameWarmup => '热身组';

  @override
  String get toolTitleRm => '1RM 极限力量计算器';

  @override
  String get toolTitleBmi => 'BMI 身体质量指数计算器';

  @override
  String get toolTitleCal => '每日热量与营养素计算器';

  @override
  String get toolTitleBf => '体脂率估算器';

  @override
  String get toolTitlePlate => '杠铃片配重计算器';

  @override
  String get toolTitleWarmup => '热身组推算工具';

  @override
  String get toolHintRm => '估算单次最大重量（Epley 公式）';

  @override
  String get toolHintCal => '估算每日维持热量（TDEE）';

  @override
  String get toolHintBf => '美国海军体脂估算法';

  @override
  String get toolHintPlate => '杠铃总重量';

  @override
  String get toolHintWarmup => '目标正式组重量';

  @override
  String get toolDescRm => '估算单次最大重量';

  @override
  String get toolDescBmi => '身体质量指数';

  @override
  String get toolDescCal => '每日热量及营养素建议';

  @override
  String get toolDescBf => '体脂百分比估算';

  @override
  String get toolDescPlate => '杠铃配重片组合推算';

  @override
  String get toolDescWarmup => '热身递增组建议';

  @override
  String get bmiUnderweight => '偏瘦';

  @override
  String get bmiNormal => '正常';

  @override
  String get bmiOverweight => '超重';

  @override
  String get bmiObese => '肥胖';

  @override
  String get actSedentary => '久坐少动';

  @override
  String get actLight => '轻度活动';

  @override
  String get actActive => '高强度活动';

  @override
  String get actModerate => '中度活动';

  @override
  String get actSedentaryHint => 'Desk job and little or no training';

  @override
  String get actLightHint => 'You train 1 or 2 days a week';

  @override
  String get actModerateHint => 'You train 3 to 5 days a week';

  @override
  String get actActiveHint =>
      'You train 6 or 7 days a week or have a physical job';

  @override
  String activityFromWorkouts(String level) {
    return 'Your workouts say: $level';
  }

  @override
  String get activityUse => 'Use';

  @override
  String get muscleChest => '胸肌';

  @override
  String get muscleBack => '背部';

  @override
  String get muscleLowerBack => '下背';

  @override
  String get muscleShoulders => '肩部';

  @override
  String get muscleBiceps => '肱二头肌';

  @override
  String get muscleTriceps => '肱三头肌';

  @override
  String get muscleForearm => '前臂';

  @override
  String get muscleTrapezius => '斜方肌';

  @override
  String get muscleAbdomen => '腹肌';

  @override
  String get muscleObliques => '腹外斜肌';

  @override
  String get muscleQuads => '股四头肌';

  @override
  String get muscleHamstrings => '腘绳肌';

  @override
  String get muscleGlutes => '臀肌';

  @override
  String get muscleCalves => '小腿';

  @override
  String get mgChest => '胸部';

  @override
  String get mgBack => '背部';

  @override
  String get mgLegs => '腿部';

  @override
  String get mgShoulders => '肩部';

  @override
  String get mgArms => '手臂';

  @override
  String get mgCore => '核心';

  @override
  String get equipBarbell => '杠铃';

  @override
  String get equipDumbbell => '哑铃';

  @override
  String get equipCable => '绳索';

  @override
  String get equipMachine => '固定器械';

  @override
  String get equipBodyweight => '自重';

  @override
  String get equipWeighted => '负重自重';

  @override
  String get equipBand => '弹力带';

  @override
  String get equipKettlebell => '壶铃';

  @override
  String get equipRings => '吊环';

  @override
  String get equipOther => '其他';

  @override
  String get diffBeginner => '初学者';

  @override
  String get diffAdvanced => '高阶';

  @override
  String get diffIntermediate => '进阶';

  @override
  String get about => '关于';

  @override
  String version(String v) {
    return '版本 $v';
  }

  @override
  String get freeForever => '永久免费';

  @override
  String get freeForeverWhy => '无订阅、无广告、无付费功能。';

  @override
  String get fullyOffline => '完全离线';

  @override
  String get fullyOfflineWhy => '无账号、无服务器。';

  @override
  String get yoursToTake => '数据归你所有';

  @override
  String get yoursToTakeWhy => '随时导出为 CSV 文件，也可一键清空所有数据。';

  @override
  String get whatsInside => '功能一览';

  @override
  String exercisesInside(int n) {
    return '$n 项内置动作';
  }

  @override
  String get exercisesInsideWhy => '全部配有动作动画和分步图文指导。';

  @override
  String get calculatorsInside => '12 款实用计算器';

  @override
  String get calculatorsInsideWhy =>
      '涵盖 1RM、杠铃片、BMI、热量、体脂率、FFMI、热身、RPE 负重以及 DOTS 和 Wilks 力量评分。';

  @override
  String get mathInside => '真实可信的数据';

  @override
  String get mathInsideWhy => '容量、纪录和打卡连胜均由你的真实训练组数如实计算，绝无虚饰。';

  @override
  String get aboutToolsTitle => 'Calculators';

  @override
  String get aboutToolsWhy =>
      '1RM, plates, calories and more, each with its formula.';

  @override
  String get aboutContact => 'Contact and support';

  @override
  String get writeToMe => 'Write to me';

  @override
  String get streakCaps => '连续打卡';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '天',
      one: '天',
    );
    return '$_temp0';
  }

  @override
  String get reset => '重置';

  @override
  String get welcomeKicker => '欢迎使用';

  @override
  String get welcomeBlurb => '所有数据均保存在你的手机上。无账号、无网络连接要求、无任何费用。';

  @override
  String get welcomeStart => '立即开始';

  @override
  String onbStep(int i, int n) {
    return '第 $i 步 / 共 $n 步';
  }

  @override
  String get onbNameTitle => '我们该如何称呼你？';

  @override
  String get onbNameHint => '你的名字或昵称';

  @override
  String get onbPhotoAdd => '添加照片';

  @override
  String get onbPhotoChange => '更换照片';

  @override
  String get onbPhotoTitle => '给你的资料配张头像';

  @override
  String get onbPhotoWhy => '可选。照片只存在手机里，随时可以在个人资料里更换。';

  @override
  String get onbPhotoLater => '稍后';

  @override
  String get onbNameWhy => '仅用于应用内的日常问候，绝不会离开你的手机。';

  @override
  String get onbBodyTitle => '身体基本数据';

  @override
  String get onbBodyWhy => '用于为计算器提供基础参数，可随时在“设置”中修改。';

  @override
  String get onbGoalTitle => '你计划每周训练几次？';

  @override
  String get onbGoalWhy => '用于设定每周目标环。诚实记录，量力而行。';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '每周 $n 次',
      one: '每周 $n 次',
    );
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => '选择重量单位：公斤还是磅？';

  @override
  String get next => '下一步';

  @override
  String get back => '上一步';

  @override
  String get skip2 => '跳过';

  @override
  String get madeWithLoveBy => '用心制作';

  @override
  String get sourceCode => '开源代码';

  @override
  String get suggested => '推荐动作';

  @override
  String get results => '搜索结果';

  @override
  String get noMatches => '未找到匹配该关键词的动作。';

  @override
  String get tapToEdit => '点击铅笔修改记录，点击垃圾桶删除。';

  @override
  String get editEntry => '编辑记录';

  @override
  String get editEntryHint => '调整任意组的次数或负重重量。';

  @override
  String get removeSet => '删除此组';

  @override
  String get continueWorkout => '继续本次训练';

  @override
  String get continueWorkoutBody => '恢复为进行中的训练状态，已完成组保持勾选。再次完成时将覆盖保存在原训练日期。';

  @override
  String get addBodyWidget => '添加肌群桌面小组件';

  @override
  String get repsOnly => '仅记次数';

  @override
  String get repsOnlyHint => '纯自重动作，记录时无需输入重量。';

  @override
  String get eachSide => '左右各一次';

  @override
  String get eachSideHint => '计时器每侧各走一次，两侧都做完后才开始休息。';

  @override
  String get useDefaultArt => '恢复为默认动作图';

  @override
  String daysShort(int n) {
    return '${n}d';
  }

  @override
  String get focusCard => '今日重点';

  @override
  String get autoAdvance => '自动进入下一个动作';

  @override
  String get keepScreenOn => '训练时保持屏幕常亮';

  @override
  String get hrStrapSetting => 'Heart rate monitor';

  @override
  String get hrStrapHint =>
      'A strap or watch that broadcasts your heart rate over Bluetooth';

  @override
  String get hrStrapConnect => 'Connect';

  @override
  String get hrStrapForgetTitle => 'Forget this monitor?';

  @override
  String get hrStrapForgetBody =>
      'GymMane will stop reading its heart rate during workouts.';

  @override
  String get hrStrapForget => 'Forget';

  @override
  String get lockWorkout => '锁定屏幕';

  @override
  String get unlockWorkout => '解锁';

  @override
  String get holdToUnlock => '长按解锁';

  @override
  String get liveChannel => '进行中的训练';

  @override
  String get liveChannelWhy => '训练时显示当前动作、组数和休息倒计时';

  @override
  String liveSet(int n, int total) {
    return '第 $n/$total 组';
  }

  @override
  String get liveResting => '休息中';

  @override
  String get liveAllDone => '所有组已完成';

  @override
  String get autoAdvanceHint => '最后一组后进入下一个';

  @override
  String get placePlates => '杠铃片和杠铃杆';

  @override
  String get platesAll => '全部可用';

  @override
  String platesOwned(int n) {
    return '$n 种';
  }

  @override
  String get platePairs => '对数';

  @override
  String plateAchievable(String w) {
    return '最接近可加到：$w';
  }

  @override
  String get autoWarmup => '先做热身组';

  @override
  String get autoWarmupHint => '开始训练时自动加入热身组。';

  @override
  String get trainReminder => '训练提醒';

  @override
  String get trainReminderHint => '在你安排了计划的日子，按这个时间提醒你。';

  @override
  String get reminderExactTime => '精确时间';

  @override
  String get toastSoundSetting => '提示音';

  @override
  String get toastSoundHint => '每条提示一声轻响';

  @override
  String get notifTrainChannel => '训练提醒';

  @override
  String get notifTrainChannelWhy => '在你安排训练的日子提醒你。';

  @override
  String get notifTrainTitle => '该训练了';

  @override
  String get notifTrainBody => '你的训练计划在等你。';

  @override
  String get planIntro => '只用这份清单里的动作，帮我做一份训练计划。';

  @override
  String get planFormat => '只用 JSON 回答，格式如下：';

  @override
  String get planNothing => '该文件中的动作都不在你的动作库里';

  @override
  String get planFailed => '无法读取该训练计划文件';

  @override
  String get routineGroup => '分组';

  @override
  String get newGroup => '新建分组';

  @override
  String get noGroup => '不分组';

  @override
  String get groupNameHint => '推 / 拉 / 腿，5×5…';

  @override
  String get filters => '筛选';

  @override
  String get setsPlannedHint => '为每个动作选好组数，训练开始时就已经排好。';

  @override
  String get nextTime => '下次';

  @override
  String get nextHold => '保持重量，直到完成全部次数';

  @override
  String get bgPhoto => '你的照片';

  @override
  String get bgPhotoPick => '选择照片';

  @override
  String get bgPhotoChange => '更换照片';

  @override
  String get bgPhotoRemove => '移除照片';

  @override
  String get bgDim => '变暗程度';

  @override
  String get dimSoft => '轻';

  @override
  String get dimMedium => '中';

  @override
  String get dimStrong => '重';

  @override
  String get bgPhotoHint => '照片在最底层，会调暗以保证界面清晰。';

  @override
  String get reminderSmart => '智能';

  @override
  String get reminderFixed => '固定时间';

  @override
  String get reminderSmartHint => '按你实际训练的日子和时间提醒；当天已经练过就不再打扰。';

  @override
  String get reminderSmartEmpty => '再多记录几次训练，它就会学到你的规律。';

  @override
  String habitFocus(String day) {
    return '你在$day常练的';
  }

  @override
  String get duplicateRoutine => '复制训练计划';

  @override
  String copySuffix(String name) {
    return '$name（副本）';
  }

  @override
  String get saveAsRoutine => '保存为训练计划';

  @override
  String get savedAsRoutine => '已保存为训练计划';

  @override
  String get templates => '现成计划';

  @override
  String get templatesHint => '经典训练计划，用你自己的动作库拼成。之后都能改。';

  @override
  String templateAdded(int n) {
    return '已加入 $n 个训练计划';
  }

  @override
  String get tplFullbody => '每周三次全身训练，新手从这里开始。';

  @override
  String get tplPpl => '推、拉、腿，每周三天或六天。';

  @override
  String get tplArnold => '胸背、肩臂、腿。经典六天分化。';

  @override
  String get tplUpperlower => '上肢和下肢，每周四天。';

  @override
  String get tplStronglifts => '两个训练日，五组五次，交替进行。';

  @override
  String get tplStartingstrength => '每次都练深蹲，两个训练日交替。';

  @override
  String get tplHome => '只需要一根单杠和地板。';

  @override
  String dayCount(int n) {
    return '$n 天';
  }

  @override
  String get logRpe => '记录用力程度（RPE）';

  @override
  String get rpeHint => '10 表示一次也做不动了，8 表示还能再做两次。';

  @override
  String get superset => '超级组';

  @override
  String get supersetLink => '与下一个动作相连';

  @override
  String get supersetUnlink => '与下一个动作断开';

  @override
  String get supersetHint => '相连的动作之间不休息，直接进入下一个。';

  @override
  String get jumpSet => '跳组';

  @override
  String get jumpSetHint => '每个串联动作之后也休息，然后再做下一个。';

  @override
  String get jumpSetLink => '设为跳组';

  @override
  String get aiRoutine => '用 AI 生成计划';

  @override
  String get aiIntro =>
      'GymMane 不会和任何 AI 通信。你把动作清单导出，粘贴给你惯用的助手，再把它的回答导回来。手机不会自己往外发任何东西。';

  @override
  String aiMissing(int n) {
    return '有 $n 个名称不在你的动作库里';
  }

  @override
  String get importOtherCsv => '任何含日期、动作、次数和重量的 CSV';

  @override
  String get importAppsHint =>
      'Your workouts are added to what you already have. Nothing is replaced, and workouts you already imported are skipped.';

  @override
  String get importAskApp => '需要其他 app？告诉我';

  @override
  String get awardFirstStepName => '第一步';

  @override
  String get awardFirstStepLine => '欢迎来到 GymMane，这枚是送你的。';

  @override
  String get awardFirstWorkoutName => '第一次训练';

  @override
  String get awardFirstWorkoutLine => '第一次已经记录好了，最难的就是这一步。';

  @override
  String get awardFirstRoutineName => '第一个计划';

  @override
  String get awardFirstRoutineLine => '你已经有了可以回头再练的计划。';

  @override
  String get awardFirstRecordName => '第一个纪录';

  @override
  String get awardFirstRecordLine => '你刷新了某个动作的最好成绩。';

  @override
  String get awardStreak3Name => '连续三天';

  @override
  String get awardStreak3Line => '连续三天，一切都是这样开始的。';

  @override
  String get awardTonne1Name => '一吨';

  @override
  String get awardTonne1Line => '所有组加起来举起了一千公斤。';

  @override
  String get awardSets100Name => '一百组';

  @override
  String get awardSets100Line => '一组一组，练满了一百组。';

  @override
  String get awardHours10Name => '十小时';

  @override
  String get awardHours10Line => '十个小时的训练时间。';

  @override
  String get awardWorkouts50Name => '五十次训练';

  @override
  String get awardWorkouts50Line => '五十次训练已经完成。';

  @override
  String get awardHours50Name => '五十小时';

  @override
  String get awardHours50Line => '在健身房里度过了五十个小时。';

  @override
  String get awardsTitle => '勋章';

  @override
  String get yearTitle => '你的一年';

  @override
  String get yearBestMonth => '最佳月份';

  @override
  String get yearMonths => '月';

  @override
  String get awardSpinHint => '拖动勋章即可旋转';

  @override
  String get awardUnlocked => '解锁新成就';

  @override
  String get awardNice => '太棒了！';

  @override
  String get awardSaveImage => '保存图片';

  @override
  String get awardSaved => '已保存到相册';

  @override
  String get awardStreak7Name => '七天';

  @override
  String get awardStreak7Line => '整整一周，一天都没落下。';

  @override
  String get awardStreak30Name => '三十天';

  @override
  String get awardStreak30Line => '连续一个月，已经成为习惯。';

  @override
  String get awardWorkouts100Name => '一百次训练';

  @override
  String get awardWorkouts100Line => '完整记录了一百次训练。';

  @override
  String get awardTonnes100Name => '一百吨';

  @override
  String get awardTonnes100Line => '你举起的总重量达到 100,000 公斤。';

  @override
  String get awardSets1000Name => '一千组';

  @override
  String get awardSets1000Line => '一组一组，累积到一千组。';

  @override
  String get profile => '个人资料';

  @override
  String get editProfile => '编辑资料';

  @override
  String get pickBadge => '徽章';

  @override
  String get statWorkouts => '训练次数';

  @override
  String get statTrained => '训练时长';

  @override
  String get statSets => '组数';

  @override
  String get statLifted => '总重量';

  @override
  String get statStreak => '连续';

  @override
  String get statDays => '天';

  @override
  String get unitHours => '小时';

  @override
  String get unitDays => '天';

  @override
  String get snapshots => '照片';

  @override
  String get snapNow => '拍一张';

  @override
  String get addCover => '添加封面';

  @override
  String get addTodayWidget => '今天是否完成';

  @override
  String get photosCard => '你的照片';

  @override
  String get handleLabel => '用户名';

  @override
  String get setupTitle => '填好这些，页面其余部分会自动补全';

  @override
  String get setupHint => '这里的每个数字都来自你的记录，不会发送到任何地方。';

  @override
  String get setupWorkout => '记录第一次训练';

  @override
  String get setupWeight => '记下你的体重';

  @override
  String get setupMeasures => '量一下围度';

  @override
  String get setupPhoto => '拍第一张进度照片';

  @override
  String get progressTitle => '进度';

  @override
  String get tileVolume30 => '容量 · 30天';

  @override
  String get tileAddWeight => '记一下';

  @override
  String get heatToneTitle => '热力图颜色';

  @override
  String get heatToneHint => '只改变网格和人体的配色。';

  @override
  String get thisWeekTitle => '本周';

  @override
  String get momentsEmptyTitle => '这里还什么都没有';

  @override
  String get deletePhotoTitle => '删除这张照片？';

  @override
  String get deletePhotoBody => '删除后无法恢复。';

  @override
  String get awardsEarned => '已获得';

  @override
  String get awardsLocked => '未解锁';

  @override
  String get awardStreak100Name => '一百天';

  @override
  String get awardWorkouts10Name => '十次训练';

  @override
  String get awardWorkouts10Line => '最初的十次最难，也最关键。';

  @override
  String get awardWorkouts365Name => '三百六十五';

  @override
  String get awardWorkouts365Line => '一年中每一天都有一次训练，一次次记录下来。';

  @override
  String get awardFood1Name => 'First bite';

  @override
  String get awardFood1Line => 'Your first meal logged.';

  @override
  String get awardFood7Name => 'A week on the plate';

  @override
  String get awardFood7Line => 'Food logged on seven different days.';

  @override
  String get awardWater30Name => 'Well watered';

  @override
  String get awardWater30Line => 'Water logged on thirty different days.';

  @override
  String get awardFood30Name => 'Kitchen habit';

  @override
  String get awardFood30Line => 'Food logged on thirty different days.';

  @override
  String get awardFood100Name => 'Fuel keeper';

  @override
  String get awardFood100Line => 'A hundred days of meals logged.';

  @override
  String get awardKm5Name => 'First 5K';

  @override
  String get awardKm5Line => 'Five kilometres of cardio in total.';

  @override
  String get awardKm21Name => 'Half marathon';

  @override
  String get awardKm21Line => 'Twenty-one kilometres covered in total.';

  @override
  String get awardKm42Name => 'Marathon';

  @override
  String get awardKm42Line => 'A full marathon of distance, piece by piece.';

  @override
  String get awardKm100Name => 'The hundred';

  @override
  String get awardKm100Line => 'A hundred kilometres behind you.';

  @override
  String get awardKm250Name => 'Long road';

  @override
  String get awardKm250Line => 'Two hundred and fifty kilometres covered.';

  @override
  String get awardStreak365Name => 'A whole year';

  @override
  String get awardStreak365Line => 'A streak of 365 days. Few ever get here.';

  @override
  String get awardWorkouts500Name => 'Five hundred';

  @override
  String get awardWorkouts500Line => 'Five hundred workouts logged.';

  @override
  String get awardWorkouts1000Name => 'The thousand';

  @override
  String get awardWorkouts1000Line =>
      'A thousand workouts. A life of training.';

  @override
  String get awardTonnes1000Name => 'A thousand tonnes';

  @override
  String get awardTonnes1000Line => 'A million kilos lifted across your sets.';

  @override
  String get awardHours500Name => 'Five hundred hours';

  @override
  String get awardHours500Line =>
      'Five hundred hours of training on the clock.';

  @override
  String get awardRecords100Name => 'Record hunter';

  @override
  String get awardRecords100Line => 'A hundred personal records broken.';

  @override
  String get awardHeavyDayName => 'Heavy day';

  @override
  String get awardHeavyDayLine => 'Ten tonnes moved in a single workout.';

  @override
  String get awardEarlyBirdName => 'Early bird';

  @override
  String get awardEarlyBirdLine => 'Twenty-five workouts started before 7 am.';

  @override
  String get awardExercises75Name => 'Explorer';

  @override
  String get awardExercises75Line =>
      'Seventy-five different exercises trained.';

  @override
  String get awardSets10000Name => 'Ten thousand';

  @override
  String get awardSets10000Line => 'Ten thousand sets finished, one at a time.';

  @override
  String get awardWinterName => 'Winter edition';

  @override
  String get awardWinterLine =>
      'Five workouts between 20 December and 6 January. Only while winter lasts.';

  @override
  String get festiveSetting => 'Christmas';

  @override
  String get festiveSettingHint => 'Snow, a hat and lights until 6 January';

  @override
  String get festiveEve => 'Christmas Eve';

  @override
  String get festiveChristmas => 'Christmas Day';

  @override
  String get festiveNewYearsEve => 'New Year\'s Eve';

  @override
  String get festiveNewYear => 'New Year\'s Day';

  @override
  String get festiveKings => 'Epiphany';

  @override
  String yearCardTitle(String year) {
    return 'Your $year';
  }

  @override
  String get awardTonnes10Name => '十吨';

  @override
  String get awardTonnes10Line => '一万公斤已经从你手中经过。';

  @override
  String get awardHours100Name => '一百小时';

  @override
  String get awardHours100Line => '杠铃之下的一百个小时。';

  @override
  String awardWonOn(String date) {
    return '$date 获得';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': '金色',
      'blue': '蓝色',
      'green': '绿色',
      'other': '徽章',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return '自 $date';
  }

  @override
  String levelShort(int n) {
    return '等级 $n';
  }

  @override
  String levelToNext(int n, int next) {
    return '再练 $n 次升到 $next 级';
  }

  @override
  String heightCm(int n) {
    return '$n 厘米';
  }

  @override
  String heatToneName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'ember': '炭橙',
      'green': '绿色',
      'blue': '蓝色',
      'mono': '灰色',
      'other': '颜色',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n 组';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return '本周 $n/$goal';
  }

  @override
  String momentCount(int n) {
    return '$n 张照片';
  }

  @override
  String photosSelected(int n) {
    return '已选 $n 张';
  }

  @override
  String deletePhotosTitle(int n) {
    return '删除 $n 张照片？';
  }

  @override
  String get momentsEmptyHint => '拍下健身房、白板、杠铃的配重……任何你想记住的东西。照片只留在手机里，只有你能看到。';

  @override
  String get awardStreak100Line => '连续一百天。这已经不是靠动力，而是你本来的样子。';

  @override
  String get coverLabel => '封面';

  @override
  String get removeCover => '移除封面';

  @override
  String get startTitle => '开始训练';

  @override
  String get logTitle => '记录训练';

  @override
  String get logHint => '没有计时器，只要填上你做过的内容。';

  @override
  String get orStartFrom => '或者从这里开始';

  @override
  String get pickExercisesOption => '挑选动作';

  @override
  String get chooseFocusOption => '选择训练重点';

  @override
  String get plannedRoutine => '已安排';

  @override
  String get logWorkoutAction => '记录一次训练';

  @override
  String get logging => '记录中';

  @override
  String get placesLabel => '我的场所';

  @override
  String get undo => '撤销';

  @override
  String get deleteSet => '删除这一组';

  @override
  String get setDeleted => '已删除这一组';

  @override
  String get removeWarmup => '移除热身';

  @override
  String get addWeightAction => '添加负重';

  @override
  String get workoutOverview => '本次训练';

  @override
  String get allExercisesShort => '全部';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total 组';
  }

  @override
  String get nowLabel => '当前';

  @override
  String get deleteWorkout => '删除训练';

  @override
  String get deleteWorkoutBody => '这次训练及其所有组都会从记录中删除。';

  @override
  String get themeAuto => '自动';

  @override
  String get themeAutoHint => '跟随系统';

  @override
  String get demoSizeTitle => '训练时的动作演示';

  @override
  String get demoLarge => '大';

  @override
  String get demoSmall => '小';

  @override
  String get demoOff => '隐藏';

  @override
  String get demoLoopTitle => '演示动画';

  @override
  String get demoLoopAlways => '循环';

  @override
  String get demoLoopShort => '10 秒';

  @override
  String get demoLoopHint => '播放约 10 秒后停在起始姿势。点按演示可再次观看。';

  @override
  String get alarmStyleTitle => '休息结束时';

  @override
  String get alarmStyleLoud => '始终响铃';

  @override
  String get alarmStyleQuiet => '跟随静音模式';

  @override
  String get alarmStyleVibrate => '仅振动';

  @override
  String get alarmStyleHint => '“始终响铃”使用闹钟音量，静音时也会响。“跟随静音模式”使用通知音量，手机静音时只振动。';

  @override
  String get suggestedPicks => '为你推荐';

  @override
  String get moreOptions => '更多选择';

  @override
  String get suggestInWorkouts => '在快速训练中推荐';

  @override
  String get suggestInWorkoutsHint => '关闭后不会出现在为你挑选的动作里，但仍可手动添加。';

  @override
  String get onbPlaceTitle => '你在哪里训练？';

  @override
  String get onbPlaceWhy => '选出你训练的所有地点。我们只推荐你在每个地点能做的动作。';

  @override
  String get onbPlaceGear => '那里有哪些器材？';

  @override
  String distanceCol(String unit) {
    return '距离（$unit）';
  }

  @override
  String get timeCol => '时间';

  @override
  String get timePerSideCol => '时间/每侧';

  @override
  String get timeMinutesTitle => '时间（分钟）';

  @override
  String get timeSecondsTitle => '时间（秒）';

  @override
  String distanceTitle(String unit) {
    return '距离（$unit）';
  }

  @override
  String get holdLabel => '坚持';

  @override
  String get stopLabel => '停止';

  @override
  String startHold(String time) {
    return '开始 · $time';
  }

  @override
  String get exerciseTypeLabel => '记录方式';

  @override
  String get typeReps => '次数和重量';

  @override
  String get typeTime => '时间';

  @override
  String get typeCardio => '距离和时间';

  @override
  String get exerciseTypeHint => '跑步、游泳等有氧记录距离和时间；平板支撑等静态动作只记录时间。';

  @override
  String get howToLabel => '动作要领（可选）';

  @override
  String get howToHint => '每行一个步骤';

  @override
  String get editExercise => '编辑动作';

  @override
  String get saveChanges => '保存修改';

  @override
  String get noStepsYet => '还没有步骤。写下你自己的做法，方便以后回顾。';

  @override
  String get addSteps => '写下步骤';

  @override
  String get setTypeRestPause => '休息暂停';

  @override
  String get setTypeNormalInfo => '普通组，计入训练量和个人纪录。';

  @override
  String get setTypeWarmupInfo => '用于热身的轻重量组，不计入训练量和个人纪录。';

  @override
  String get setTypeDropInfo => '一组结束后立刻降低重量，不休息继续做。';

  @override
  String get setTypeFailureInfo => '做到无法再以标准动作完成一次为止。记录实际完成的次数。';

  @override
  String get setTypeRestPauseInfo => '一组后休息 10 到 20 秒，再挤出几次。';

  @override
  String get planFormatNotes =>
      '动作名称请完全按照列表书写。\"sets\"、\"reps\"、\"weight\"（按给定单位）、\"rest\"（秒）和 \"days\" 都是可选的。\"superset\": true 表示与下一个动作组成超级组。多周计划请像第二个示例那样放在 \"weeks\" 里。';

  @override
  String get planSets => '规划每组';

  @override
  String get planSetsHint => '设置每组的类型、次数和重量。重量留“自动”则沿用你上次的训练。';

  @override
  String get planHintReps => '选择每组的类型和次数。“自动”会从上次训练开始。';

  @override
  String get planHintTime => '选择每组的类型和时长。“自动”会从上次训练开始。';

  @override
  String get planHintTimeWeight => '选择每组的类型、时长和重量。“自动”会从上次训练开始。';

  @override
  String get planHintCardio => '选择每组的距离和时长。“自动”会从上次训练开始。';

  @override
  String get timeOnly => '仅计时';

  @override
  String get autoValue => '自动';

  @override
  String get clearPlan => '清除计划';

  @override
  String get shareRoutine => '分享训练计划';

  @override
  String get shareWeek => '分享我的一周';

  @override
  String get shareWeekHint => '你所有的训练计划，以及各自安排在哪天。';

  @override
  String shareMessage(String name) {
    return '$name，用 GymMane 打开这个文件即可添加。';
  }

  @override
  String get importRoutines => '导入训练计划';

  @override
  String get importPasteHint =>
      '在这里粘贴训练计划：GymMane 分享的内容、AI 的回答、JSON 或 CSV 都可以。';

  @override
  String get pasteAction => '粘贴';

  @override
  String routineCount(int n) {
    return '$n 个训练计划';
  }

  @override
  String get useTheirSchedule => '同时采用它的每周安排';

  @override
  String get useTheirScheduleHint => '它包含的日子会替换你在那些天的安排。';

  @override
  String get addToMyRoutines => '添加到我的计划';

  @override
  String routinesAdded(int n) {
    return '已添加 $n 个训练计划';
  }

  @override
  String get nothingToImport => '这里没有 GymMane 能导入的内容';

  @override
  String get aiStepCopy => '复制请求。它包含你的动作列表和 GymMane 能读取的格式。';

  @override
  String get aiStepAsk => '把它粘贴到任意 AI 里，说出你的需求：每周几天、目标、几周。';

  @override
  String get aiStepPaste => '把它的回答粘贴在下面并导入，无需创建文件。';

  @override
  String get copyForAi => '复制给 AI';

  @override
  String get copiedDone => '已复制';

  @override
  String get aiPasteHint => '在这里粘贴 AI 的回答';

  @override
  String get importAction => '导入';

  @override
  String get showFormat => '查看格式';

  @override
  String get shareAsFile => '以文件分享';

  @override
  String get recoveryTab => '恢复';

  @override
  String recoveryOverall(int pct) {
    return '身体已恢复 $pct%';
  }

  @override
  String get recoveryAllFresh => '全部恢复了，今天练什么都可以。';

  @override
  String recoveryStill(String muscles) {
    return '仍在恢复：$muscles';
  }

  @override
  String get recoveryTired => '疲劳';

  @override
  String get recoveryFresh => '充沛';

  @override
  String get recoveryHint => '点一块肌肉查看它的恢复程度。越近的训练组影响越大，越吃力的组（按 RPE）影响更大。';

  @override
  String recoveryPct(int pct) {
    return '已恢复 $pct%';
  }

  @override
  String readyInHours(int h) {
    return '约 $h 小时后恢复';
  }

  @override
  String get tplAbcd => '四天：胸+三头、背+二头、腿、肩+腹。';

  @override
  String get tplAbcde => '五天，每天一个部位：胸、背、腿、肩、手臂。';

  @override
  String get elapsedCaps => '已用时';

  @override
  String get tapToChange => '点按更改';

  @override
  String get swipeToSkipHint => '将计时器向一侧滑动即可跳过休息。';

  @override
  String get screenLocked => '屏幕已锁定';

  @override
  String get lockedHint => '长按顶部的指纹图标即可解锁';

  @override
  String get liveDoneSet => '完成这一组';

  @override
  String get liveSkipRest => '跳过休息';

  @override
  String get livePause => '暂停';

  @override
  String get liveResume => '继续';

  @override
  String get liveNext => '下一个';

  @override
  String liveUpNext(String name) {
    return '下一个：$name';
  }

  @override
  String get stickerOpen => '分享到照片上';

  @override
  String get stickerNoPhoto => '不用照片';

  @override
  String get stickerWorkout => '训练';

  @override
  String get stickerStreak => '连续';

  @override
  String get stickerDate => '日期';

  @override
  String get stickerHint => '拖动来移动，双指缩放或旋转';

  @override
  String get stickerSaved => '已保存到相册';

  @override
  String get stickerAnimated => 'Animated';

  @override
  String get stickerMakingVideo => 'Making the video…';

  @override
  String get stickerVideoSaved => 'Video saved to your gallery';

  @override
  String get stickerMotionDraw => 'Trace';

  @override
  String get stickerMotionComet => 'Comet';

  @override
  String get stickerWeek => '本周';

  @override
  String get getReady => '准备';

  @override
  String sideOfTwo(String n) {
    return '第 $n/2 侧';
  }

  @override
  String get switchSides => '换另一侧';

  @override
  String get stickerGallery => '相册';

  @override
  String get stickerCamera => '相机';

  @override
  String get shareIntroTitle => '分享这个计划';

  @override
  String get shareIntroBody =>
      '发给你的伴侣、朋友或家人。他们会收到一个小文件，用 GymMane 打开，一点就能加入，组数和重量都在。';

  @override
  String get removedFromRoutine => '已从计划中移除';

  @override
  String get radarTitle => '最近 30 天';

  @override
  String get radarHint => '看看哪些部位需要多练';

  @override
  String get radarEmpty => '练几天就能看到你的均衡情况';

  @override
  String get radarBalanced => '目前很均衡';

  @override
  String radarFocus(String list) {
    return '需要多练：$list';
  }

  @override
  String get countdownReady => '准备';

  @override
  String get countdownSkip => '点一下立即开始';

  @override
  String get countdownSetting => '开始前倒计时';

  @override
  String get effortSetting => '记录每组强度';

  @override
  String get effortHint =>
      'RPE：10 表示一次都做不动了，8 表示还能再做两次。RIR 表示还剩几次。记录后，估算 1RM 会使用 RPE 表。';

  @override
  String get rirHint => '0 表示一次都做不动了，2 表示还能再做两次。';

  @override
  String get addWeekWidget => '添加本周小组件';

  @override
  String get gamificationSetting => '勋章和等级';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 次',
      one: '$n 次',
    );
    return '$_temp0';
  }

  @override
  String get prBestSet => '最佳一组';

  @override
  String get weekStartSetting => '每周开始于';

  @override
  String get streakByGoalSetting => 'Streak by weekly goal';

  @override
  String get stepOutOfWorkout => '暂停并离开';

  @override
  String get saveToRoutine => '将更改保存到训练计划';

  @override
  String get routineUpdated => '训练计划已更新';

  @override
  String saveChangesTitle(String name) {
    return '将更改保存到$name？';
  }

  @override
  String get saveChangesBody => '下次开始时，训练计划会包含这些更改。';

  @override
  String get routineOrderChanged => '新的动作顺序';

  @override
  String get mineOnly => '我创建的';

  @override
  String createNamed(String name) {
    return '没有？创建“$name”';
  }

  @override
  String get orStartWith => '或者从这里开始';

  @override
  String get warmupFocus => '热身';

  @override
  String get warmupFocusHint => '有无器械都能做的灵活性与激活';

  @override
  String get cardioFocus => '有氧';

  @override
  String get cardioFocusHint => '跑步、骑行、划船或跳绳，按距离和时间记录';

  @override
  String get homeRecommended => '首页推荐';

  @override
  String get homeRoutines => '首页的计划';

  @override
  String get homeRoutinesHint => '最近练过的在前';

  @override
  String get homeWeekStats => '首页的本周';

  @override
  String get homeWeekStatsHint => '本周的训练量、组数和纪录';

  @override
  String get stepsSetting => '来自 Health Connect 的步数';

  @override
  String get stepsSettingHint => '首页显示今日步数';

  @override
  String get stepsToday => '今日步数';

  @override
  String stepsOfGoal(String goal) {
    return '/ $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return '今天 $count 步';
  }

  @override
  String get stepsGoal => '每日步数目标';

  @override
  String get stepsNoAccess => '无法读取步数';

  @override
  String get stepsGrant => '点按以在 Health Connect 中允许';

  @override
  String get stepsInfoRead => '只读取步数。不读取其他任何内容，也不会写入 Health Connect。';

  @override
  String get stepsInfoLocal => '步数只保存在手机上。GymMane 从不联网。';

  @override
  String get stepsInfoOff => '可随时在设置或 Health Connect 中关闭。';

  @override
  String get stepsManage => '管理权限';

  @override
  String get routineDoneToday => '今天已完成 · 干得好';

  @override
  String get trainAgain => '再练一次';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 天前',
      one: '昨天完成',
      zero: '今天完成',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => '已归档';

  @override
  String get archiveExercise => '归档动作';

  @override
  String get restoreExercise => '恢复';

  @override
  String get archivedToast => '动作已归档';

  @override
  String get archivedToastHint => '可在 动作 › 已归档 中找到';

  @override
  String get archivedBanner => '已归档：不会出现在列表和推荐中，训练记录会保留。';

  @override
  String get videoMarksHint => '在某一步暂停并点图钉，下次可直接跳到这里。';

  @override
  String get videoMarkHere => '把这一步标记在这里';

  @override
  String get sectionGeneral => '通用';

  @override
  String get sectionTraining => '训练';

  @override
  String get sectionAlerts => '提醒与闹钟';

  @override
  String get sectionHome => '首页';

  @override
  String get sectionWidgets => '小组件';

  @override
  String get sectionData => '数据与备份';

  @override
  String get multiPlanSetting => '一天多个训练计划';

  @override
  String get multiPlanHint => '点选这一天的每个计划，按添加顺序进行。';

  @override
  String routineOfDay(int n, int total) {
    return '今天第 $n/$total 个';
  }

  @override
  String get nextToday => '今天的下一个';

  @override
  String get planAboutMe => '关于我：';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex，$age 岁，身高 $height，体重 $weight。';
  }

  @override
  String planDays(int n) {
    return '我想每周训练 $n 天。';
  }

  @override
  String get planNoHistory => '还没有训练记录：请把我当作新手，训练量和重量要保守。';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '最近 30 天训练了 $n 次。',
      one: '最近 30 天训练了 1 次。',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => '最近的最佳组';

  @override
  String get planAskFirst =>
      '如果你不知道我的目标（力量、增肌、减脂或一般体能）或每次能练多久，请先用一条简短消息问我。知道后只用 JSON 回答。';

  @override
  String get backToTop => '回到顶部';

  @override
  String get deleteExerciseTitle => '删除这个动作？';

  @override
  String deleteExerciseBody(String name) {
    return '“$name”将从动作库和训练计划中移除，之前的训练记录会保留。';
  }

  @override
  String get exportForStravaHint =>
      '请在浏览器中打开 strava.com/upload/select 上传（Strava 应用无法导入文件），会显示为带组数的力量训练。';

  @override
  String get manualStartTime => '开始时间';

  @override
  String get manualDuration => '时长';

  @override
  String get manualDurationUnset => '添加时长';

  @override
  String get stravaRow => '导出到 Strava';

  @override
  String get stravaBeta => '测试版';

  @override
  String get stravaIntro =>
      '选择一次训练导出到 Strava。你会得到一个 .fit 文件：在浏览器中打开 strava.com/upload/select 上传，会显示为带组数的力量训练。';

  @override
  String get stravaEmpty => '还没有可导出的训练。';

  @override
  String get tapToPause => '点按暂停';

  @override
  String get holdPausedHint => '已暂停 · 点按继续';

  @override
  String get finishHoldNow => '现在完成这组';

  @override
  String get barWeightExercise => '杠铃杆或滑车重量';

  @override
  String get barWeightHint => '杠铃片计算器会用到';

  @override
  String get barWeightCustom => '自定义 · 点按重置';

  @override
  String get groupRename => '重命名分组';

  @override
  String get groupUngroup => '取消分组,保留计划';

  @override
  String get groupDeleteAll => '删除分组及其计划';

  @override
  String groupDeleteTitle(String name) {
    return '删除“$name”?';
  }

  @override
  String groupDeleteBody(String count) {
    return '将删除$count。训练记录会保留。';
  }

  @override
  String get tplRr => 'r/bodyweightfitness 的经典计划:每周三天全身训练。变轻松了就进阶到下一级。';

  @override
  String get levelUpKicker => '下一步';

  @override
  String levelUpBody(int reps, String name) {
    return '$name 连续两次训练完成 3×$reps。准备好进阶了吗?';
  }

  @override
  String levelUpSwap(String routine) {
    return '在$routine中替换';
  }

  @override
  String get levelUpSee => '看看怎么做';

  @override
  String get levelUpLater => '以后再说';

  @override
  String get levelUpStay => '继续做这个';

  @override
  String levelUpSwapped(String name, String routine) {
    return '$name 已加入$routine';
  }

  @override
  String get levelUpStayed => '不再为这个动作提示进阶';

  @override
  String get levelHintsSetting => '提示下一步进阶';

  @override
  String get heatmapLabelsSetting => '在活动图上显示星期和月份';

  @override
  String get rmPercent => '百分比';

  @override
  String rmAtPercent(String pct) {
    return '最大重量的 $pct';
  }

  @override
  String get copyWorkout => '复制为文本';

  @override
  String get goalSet => '设定目标';

  @override
  String get goalTargetReps => '目标次数';

  @override
  String goalToGo(String value) {
    return '还差 $value';
  }

  @override
  String get goalReached => '目标达成';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '还剩 $n 天',
    );
    return '$_temp0';
  }

  @override
  String get goalOverdue => '已过期限';

  @override
  String get goalDeadline => '截止日期';

  @override
  String get goalNoDeadline => '无截止日期';

  @override
  String get goalRemove => '删除目标';

  @override
  String get exerciseNameMissing => '请输入名称';

  @override
  String get aliasesLabel => '别名（可选）';

  @override
  String get aliasesHint => '其他叫法，用逗号分隔';

  @override
  String alsoCalled(String names) {
    return '又称：$names';
  }

  @override
  String get addToRoutine => '加入计划';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已在 $n 个计划中',
      zero: '还没加入任何计划',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => '已在其中';

  @override
  String get restInRoutine => '本计划中的休息';

  @override
  String get restInRoutineHint => '与动作设置相同';

  @override
  String get restInRoutineReset => '仅此处 · 点按恢复';

  @override
  String get swapExercise => '更换动作';

  @override
  String get swapShort => '更换';

  @override
  String swapHint(String name) {
    return '今天用它代替$name。结束时可以保留到计划中。';
  }

  @override
  String get swapKeepsDone => '已完成的组会保留，新动作接着做剩下的。';

  @override
  String swapSameMuscle(String muscle) {
    return '同一肌群 · $muscle';
  }

  @override
  String get swapDoneBefore => '做过';

  @override
  String get multiPlanSettingHint => '同一天安排多个计划';

  @override
  String get levelHintsHint => '推荐更难的版本';

  @override
  String get focusCardHint => '今天的计划，显示在首页顶部';

  @override
  String get gamificationHint => '奖牌、等级和庆祝';

  @override
  String get exerciseSettings => '此动作的设置';

  @override
  String get exerciseSettingsHint => '休息、渐进、热身等';

  @override
  String get appIcon => '应用图标';

  @override
  String get appIconHint => 'GymMane 在主屏幕上的样子';

  @override
  String get appIconColors => '颜色';

  @override
  String get appIconDesigns => '设计';

  @override
  String get appIconNote => '主屏幕可能需要几秒钟才会显示变化。';

  @override
  String get appIconDefault => '原版';

  @override
  String get appIconLight => '浅色';

  @override
  String get appIconSand => '沙色';

  @override
  String get appIconGraphite => '石墨';

  @override
  String get appIconSage => '鼠尾草';

  @override
  String get appIconNight => '夜色';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => '奖牌';

  @override
  String get appIconGlass => '玻璃';

  @override
  String get appIconStopwatch => '秒表';

  @override
  String get appIconMarble => '大理石';

  @override
  String get nfcRow => 'NFC 贴纸';

  @override
  String get nfcRowHint => '手机靠近即可查看今天的训练';

  @override
  String get nfcTitle => 'NFC 贴纸';

  @override
  String get nfcSubtitle => '一张贴纸管一整周';

  @override
  String get nfcPoint1 => '今天的训练，马上就绪';

  @override
  String get nfcPoint1Body => '把手机靠近，今天的训练计划就会连同动作一起打开。准备好了再开始。';

  @override
  String get nfcPoint2 => '休息日会告诉你';

  @override
  String get nfcPoint2Body => '如果今天是休息日你会看到，想练也照样可以练。';

  @override
  String get nfcPoint3 => '只需写入一次';

  @override
  String get nfcPoint3Body => '随时修改计划：贴纸总会打开当天安排的内容。';

  @override
  String get nfcUse => '使用贴纸';

  @override
  String get nfcUseHint => '关闭时，靠近贴纸不会有任何反应';

  @override
  String get nfcWrite => '写入贴纸';

  @override
  String get nfcOn => '开启';

  @override
  String get nfcOff => '关闭';

  @override
  String get todayRestBody => '休息也是计划的一部分。肌肉在你恢复时生长。';

  @override
  String get todayNotNow => '以后再说';

  @override
  String get nfcWaitTitle => '把贴纸靠近手机';

  @override
  String get nfcWaitBody => '贴在手机背面靠近摄像头的位置，直到手机振动。';

  @override
  String get nfcTip => '任何 NTAG213、215 或 216 贴纸都可以。它们最常见，价格也很便宜。';

  @override
  String get nfcDoneTitle => '贴纸已就绪';

  @override
  String get nfcDoneBody => '贴在你到达时能看到的地方：健身包、水瓶或储物柜。';

  @override
  String get nfcOffTitle => 'NFC 已关闭';

  @override
  String get nfcOffBody => '请在手机设置中打开 NFC 以写入贴纸。';

  @override
  String get nfcOpenSettings => '打开设置';

  @override
  String get nfcFailTitle => '无法写入';

  @override
  String get nfcErrLocked => '这张贴纸已锁定，无法写入。';

  @override
  String get nfcErrSmall => '这张贴纸放不下。请使用 NTAG213 或更大的贴纸。';

  @override
  String get nfcErrLost => '贴纸在完成前移动了。请保持不动再试一次。';

  @override
  String get nfcErrUnsupported => '不支持这张贴纸。请使用 NTAG213、215 或 216。';

  @override
  String get nfcRetry => '再试一次';

  @override
  String get raceTitle => '与上次训练相比';

  @override
  String raceSince(String date) {
    return '与 $date 相比';
  }

  @override
  String get raceAhead => '你领先了';

  @override
  String get raceBehind => '还在追赶';

  @override
  String get raceEven => '不相上下';

  @override
  String get raceToday => '今天';

  @override
  String get raceThen => '当时';

  @override
  String get raceHint => '只比较相同的组：如果你做了 2 组，就和那天的前 2 组比较。';

  @override
  String get placeActiveNow => '你在这里';

  @override
  String get placeTapToUse => '点按在这里训练';

  @override
  String get intervalDays => '天';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target 天';
  }

  @override
  String get toolNameRpe => '按 RPE 算重量';

  @override
  String get toolTitleRpe => '按 RPE 算重量';

  @override
  String get toolDescRpe => '想要的强度该用多重';

  @override
  String get toolNameDots => '力量水平';

  @override
  String get toolTitleDots => '力量水平（DOTS）';

  @override
  String get toolDescDots => '相对体重的力量';

  @override
  String rpeResultHint(int reps, String rpe) {
    return '$reps 次 · RPE $rpe';
  }

  @override
  String get rpeYourSet => '刚做完的一组';

  @override
  String get rpeGoal => '你想做的';

  @override
  String rpeOneRmLine(String value) {
    return '预估 1RM：$value';
  }

  @override
  String get rpeExplain => 'RPE 10 表示一次也做不了了；8 表示还剩两次。';

  @override
  String get dotsBestLifts => '你的最佳成绩';

  @override
  String get dotsSquat => '深蹲';

  @override
  String get dotsBench => '卧推';

  @override
  String get dotsDeadlift => '硬拉';

  @override
  String dotsTotalLine(String value) {
    return '总计：$value';
  }

  @override
  String get dotsExplain => '不论体重，都能和任何人比较力量。用你的单次最佳成绩或预估 1RM。';

  @override
  String get dotsLevel0 => '新手';

  @override
  String get dotsLevel1 => '中级';

  @override
  String get dotsLevel2 => '高级';

  @override
  String get dotsLevel3 => '很高级';

  @override
  String get dotsLevel4 => '精英';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Wilks 系数';

  @override
  String get toolDescWilks => '力量举的经典评分';

  @override
  String get wilksExplain => '力量举的经典公式。2020 年被 DOTS 取代，但很多比赛和排名仍在使用。';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => '去脂体重指数';

  @override
  String get toolDescFfmi => '相对身高的肌肉量';

  @override
  String get ffmiBodyFat => '体脂率';

  @override
  String ffmiLeanLine(String value) {
    return '去脂体重：$value';
  }

  @override
  String get ffmiExplain => '类似 BMI，但不算脂肪：只计算去脂体重，并按身高校正，让高个子和矮个子能公平比较。';

  @override
  String get ffmiLevel0 => '低于平均';

  @override
  String get ffmiLevel1 => '平均';

  @override
  String get ffmiLevel2 => '高于平均';

  @override
  String get ffmiLevel3 => '优秀';

  @override
  String get ffmiLevel4 => '卓越';

  @override
  String get rpeEffortLabel => '强度（RPE）';

  @override
  String get restRowHint => '组间休息，动作没有单独设置时使用';

  @override
  String get effortRowHint => '每组记录 RPE 或 RIR';

  @override
  String get countdownHint => '第一组前 3、2、1 倒数';

  @override
  String get keepScreenOnHint => '训练时屏幕保持常亮';

  @override
  String get librePodsHrmSetting => 'Control AirPods heart rate with LibrePods';

  @override
  String get librePodsHrmHint =>
      'Starts heart rate on your AirPods Pro 3 with the workout, shows it live and stops it at the end';

  @override
  String get librePodsHrmMissing =>
      'LibrePods isn\'t installed, so this does nothing yet';

  @override
  String get demoSizeRowHint => '训练时显示的动作图';

  @override
  String get demoLoopRowHint => '动画循环还是停止';

  @override
  String get trainReminderRowHint => '训练日提醒你';

  @override
  String get alarmSoundRowHint => '休息结束时的声音';

  @override
  String get alarmStyleRowHint => '静音模式下是否响铃';

  @override
  String get recommendedRowHint => '首页推荐的动作';

  @override
  String get weightStepSetting => '重量步长';

  @override
  String get weightStepHint => '− 和 + 按钮每次增减的量';

  @override
  String get prBestWorkout => '最佳训练';

  @override
  String get mergeExercise => '合并';

  @override
  String mergeExerciseInto(String name) {
    return '将 $name 合并到…';
  }

  @override
  String get mergeExerciseTitle => '合并动作？';

  @override
  String mergeExerciseBody(String from, String to) {
    return '「$from」的全部记录将转到「$to」。「$from」仍保留在你的动作库中。此操作无法撤销。';
  }

  @override
  String get mergedToast => '记录已合并';

  @override
  String get nutrition => '饮食';

  @override
  String get nutritionHomeEmpty => '饮水、蛋白质和热量';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · 蛋白质 $protein 克';
  }

  @override
  String get nutritionToday => '今天';

  @override
  String get nutritionYesterday => '昨天';

  @override
  String get nutritionGoals => '每日目标';

  @override
  String get kcalLabel => '热量';

  @override
  String get kcalOver => '超出';

  @override
  String get waterLabel => '饮水';

  @override
  String get waterDone => '已达成目标';

  @override
  String get waterCustom => '其他量';

  @override
  String get glassSize => '杯子容量';

  @override
  String get supplementsLabel => '补剂';

  @override
  String get supplementsEmpty => '点一下添加，或点 + 添加自己的。';

  @override
  String get addSupplement => '新补剂';

  @override
  String get supplementNameHint => '肌酸、维生素 D…';

  @override
  String removeSupplementTitle(String name) {
    return '删除$name？';
  }

  @override
  String get removeSupplementBody => '标记过的日子也会一起删除。';

  @override
  String get suppCreatine => '肌酸';

  @override
  String get suppVitaminD => '维生素 D';

  @override
  String get suppOmega3 => 'Omega-3';

  @override
  String get suppMagnesium => '镁';

  @override
  String get suppMultivitamin => '复合维生素';

  @override
  String get suppCaffeine => '咖啡因';

  @override
  String get myFoods => '我的食物';

  @override
  String get newFood => '新食物';

  @override
  String get editFood => '编辑食物';

  @override
  String get foodNameHint => '蛋白粉、燕麦、面包…';

  @override
  String get servingLabel => '份量';

  @override
  String get servingHint => '1 勺 · 30 克';

  @override
  String get perServing => '每份';

  @override
  String get servingsLabel => '份';

  @override
  String get foodPhotoHint => '纯色背景下会变成贴纸。';

  @override
  String get cutoutWorking => '正在抠图…';

  @override
  String get cutoutTry => '抠图';

  @override
  String get cutoutKeep => '整张照片';

  @override
  String deleteFoodTitle(String name) {
    return '删除$name？';
  }

  @override
  String get deleteFoodBody => '它会从你的食物中移除，已记录的内容保留。';

  @override
  String get mealBreakfast => '早餐';

  @override
  String get mealLunch => '午餐';

  @override
  String get mealDinner => '晚餐';

  @override
  String get mealSnacks => '加餐';

  @override
  String get nothingLogged => '还没有记录。';

  @override
  String addToMeal(String meal) {
    return '添加到$meal';
  }

  @override
  String get quickAdd => '快速添加';

  @override
  String get quickAddHint => '只记数字，不保存食物。';

  @override
  String get quickAddName => '吃了什么？（可选）';

  @override
  String get logFood => '添加';

  @override
  String loggedToast(String meal) {
    return '已添加到$meal';
  }

  @override
  String get entryRemoved => '已删除';

  @override
  String get goalsFromProfile => '按我的资料计算';

  @override
  String get goalsFromProfileHint => '热量来自你的资料，每公斤体重 1.8 克蛋白质和 35 毫升水。';

  @override
  String get kcalEaten => '已吃';

  @override
  String get kcalRemaining => '剩余';

  @override
  String waterTapHint(String amount) {
    return '点杯子：+ $amount';
  }

  @override
  String get shakeEmpty => '点一下选择你的奶昔';

  @override
  String shakeTapHint(String name) {
    return '点一下：+ $name';
  }

  @override
  String get shakePick => '你的奶昔';

  @override
  String get shakePickHint => '点杯子即可一次记录。';

  @override
  String get proteinLetter => '蛋';

  @override
  String get carbsLetter => '碳';

  @override
  String get fatLetter => '脂';

  @override
  String get addBurnedLabel => '加上消耗的热量';

  @override
  String get addBurnedHint => '消耗的热量按训练时长和体重估算。';

  @override
  String get amountLabel => '数量';

  @override
  String amountIn(String unit) {
    return '数量（$unit）';
  }

  @override
  String get bodyweightLabel => '体重';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已复制 $count 种食物',
    );
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => '已记录的内容保持不变。';

  @override
  String get fiberLabel => '膳食纤维';

  @override
  String get sugarLabel => '糖';

  @override
  String get sodiumLabel => '钠';

  @override
  String get foodDatabase => '食物库';

  @override
  String get kcalBurned => '消耗';

  @override
  String get mealOptions => '餐次选项';

  @override
  String get moreNutrients => '膳食纤维、糖和钠';

  @override
  String ofGoal(int goal, String unit) {
    return '/ $goal $unit';
  }

  @override
  String per100(String unit) {
    return '每 100 $unit';
  }

  @override
  String get perServingShort => '每份';

  @override
  String get foodCategory => '分类';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个',
    );
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 片',
    );
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 勺',
    );
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 汤匙',
    );
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 茶匙',
    );
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 杯',
    );
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 杯',
    );
    return '$_temp0';
  }

  @override
  String get recentFoods => '最近';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 种食物',
    );
    return '$_temp0';
  }

  @override
  String get renameLabel => '重命名';

  @override
  String get repeatFrom => '从这里复用';

  @override
  String get repeatNone => '其他日子这一餐还没有记录。';

  @override
  String get restDayGoals => '休息日使用不同目标';

  @override
  String get trainingDays => '训练日';

  @override
  String get restDays => '休息日';

  @override
  String get trainingDay => '训练日';

  @override
  String get saveAsMeal => '保存为一餐';

  @override
  String get savedMealNameHint => '例如：常吃的早餐';

  @override
  String get savedMealToast => '已保存';

  @override
  String get savedMeals => '已保存的餐';

  @override
  String get searchFoodsHint => '搜索食物';

  @override
  String get searchFoodsEmpty => '在 500 多种带图片的食物中搜索，或创建你自己的。';

  @override
  String searchFoodsNone(String query) {
    return '没有找到“$query”。把它创建成你的食物吧。';
  }

  @override
  String get servingWeight => '克';

  @override
  String get weekAverage => '本周';

  @override
  String get weekAvgEnergy => '日均';

  @override
  String get weekAvgProtein => '每日蛋白质';

  @override
  String get weekEnergyOnTarget => '热量达标';

  @override
  String get weekProteinOnTarget => '蛋白质达标';

  @override
  String weekProteinAvg(int grams) {
    return '每天蛋白质 $grams 克';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$days 天中 $met 天达标';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已记录 $count 天',
    );
    return '$_temp0';
  }

  @override
  String get weekNoData => '还没有记录';

  @override
  String get weekOnTargetHint => '达标：热量在目标 ±10% 以内，且蛋白质至少达到 90%。';

  @override
  String get weightGoalLabel => '目标体重';

  @override
  String weightGoalTitle(String unit) {
    return '目标体重（$unit）';
  }

  @override
  String weightGoalLine(String weight) {
    return '目标 $weight';
  }

  @override
  String get weightGoalNone => '长按设置目标';

  @override
  String get weightGoalReached => '已达成目标';

  @override
  String weightToLose(String weight) {
    return '还需减 $weight';
  }

  @override
  String weightToGain(String weight) {
    return '还需增 $weight';
  }

  @override
  String get aminoHis => '组氨酸';

  @override
  String get aminoIle => '异亮氨酸';

  @override
  String get aminoLeu => '亮氨酸';

  @override
  String get aminoLys => '赖氨酸';

  @override
  String get aminoSaa => '蛋氨酸';

  @override
  String get aminoAaa => '苯丙氨酸';

  @override
  String get aminoThr => '苏氨酸';

  @override
  String get aminoTrp => '色氨酸';

  @override
  String get aminoVal => '缬氨酸';

  @override
  String get animalProtein => '动物蛋白';

  @override
  String get proteinQuality => '蛋白质质量';

  @override
  String get qualityComplete => '完全';

  @override
  String get qualityAlmost => '接近完全';

  @override
  String get qualityIncomplete => '不完全';

  @override
  String get qualityNoData => '暂无数据';

  @override
  String get qualityNoDataHint => '记录食物库中的食物即可查看氨基酸。';

  @override
  String get qualityAllCovered => '九种必需氨基酸都已满足。';

  @override
  String qualityLimiting(String amino) {
    return '缺少$amino。搭配富含它的食物吧。';
  }

  @override
  String qualityCoverage(int pct) {
    return '基于你 $pct% 的蛋白质计算：自己创建的食物没有氨基酸数据。';
  }

  @override
  String get fatTypes => '脂肪类型';

  @override
  String get fatSaturated => '饱和';

  @override
  String get fatMono => '单不饱和';

  @override
  String get fatPoly => '多不饱和';

  @override
  String satLimitLine(String grams, int limit) {
    return '饱和脂肪 $grams 克，上限 $limit 克（热量的 10%）';
  }

  @override
  String get sugarSodium => '糖和钠';

  @override
  String get shakeCard => '蛋白奶昔';

  @override
  String get mealOther => '餐';

  @override
  String get mealAdd => '添加一餐';

  @override
  String get mealAddHint => '例如：训练前';

  @override
  String get mealsOfDay => '一天的餐次';

  @override
  String get mealsHint => '想建几餐都行。删除一餐后，它的记录会移到上一餐。';

  @override
  String get trackersTitle => '自定义';

  @override
  String get trackersHint => '只保留你想追踪的内容。';

  @override
  String get trackersDaily => '当日概览';

  @override
  String get trackersDetail => '详细';

  @override
  String get trackersCards => '卡片';

  @override
  String get prepTitle => '备餐';

  @override
  String get prepNewShort => '新备餐';

  @override
  String get prepNew => '新备餐';

  @override
  String get prepEdit => '编辑备餐';

  @override
  String get prepHint => '整锅记录一次，然后一点点吃。';

  @override
  String get prepEmpty => '做了好几天的量？记录一次，之后只需说吃了剩下的多少。';

  @override
  String get prepNameHint => '例如：鸡肉饭';

  @override
  String get prepDefaultName => '备餐';

  @override
  String get prepIngredients => '食材';

  @override
  String get prepAddIngredient => '添加食材';

  @override
  String get prepCookedWeight => '熟重';

  @override
  String prepCookedHint(String grams) {
    return '做好后连锅称重更准确。留空则用生重总和（$grams 克）。';
  }

  @override
  String get prepNeedWeight => '请填写熟重：有些食材没有克数。';

  @override
  String prepLeftOf(String left, String total) {
    return '剩 $left，共 $total';
  }

  @override
  String get prepOfWhatsLeft => '剩余的 %';

  @override
  String get prepAll => '全部';

  @override
  String prepLogAmount(String grams) {
    return '记录 $grams';
  }

  @override
  String get prepWeighLeft => '称一下剩余';

  @override
  String get prepFinished => '这份备餐已吃完。';

  @override
  String get approxValues => '约值';

  @override
  String get editValues => '编辑数值';

  @override
  String get editValuesHint => '只修改这一条记录。若要以后都更正，请在“我的食物”中编辑。';

  @override
  String get editLibraryHint => '将以相同照片保存为你的食物';

  @override
  String per100Line(String energy, String unit) {
    return '每 100 $unit $energy';
  }

  @override
  String get rawLabel => '生';

  @override
  String get cookedLabel => '熟';

  @override
  String get rawHint => '烹饪前重量';

  @override
  String cookedHint(String factor) {
    return '烹饪后重量（生重 ×$factor）';
  }

  @override
  String get servingsUnit => '份';

  @override
  String logAmount(String energy) {
    return '记录 · $energy';
  }

  @override
  String get catFruit => '水果';

  @override
  String get catVeg => '蔬菜';

  @override
  String get catMeat => '肉类';

  @override
  String get catFish => '鱼类';

  @override
  String get catEgg => '蛋类';

  @override
  String get catDairy => '乳制品';

  @override
  String get catGrain => '谷物';

  @override
  String get catBakery => '面包';

  @override
  String get catLegume => '豆类';

  @override
  String get catNut => '坚果';

  @override
  String get catOil => '油';

  @override
  String get catPantry => '干货';

  @override
  String get catDrink => '饮品';

  @override
  String get catSauce => '酱料';

  @override
  String get catSpice => '香料';

  @override
  String get searchFoodsPrompt => '你吃了什么？';

  @override
  String get shelfEmpty => '搜索食物或给你的食物拍照：最常记录的会出现在这里。';

  @override
  String get repeatEntry => '再记一次';

  @override
  String get notifSuppChannel => '补剂';

  @override
  String get notifSuppChannelWhy => '每日服用补剂提醒';

  @override
  String get energySplit => '热量来源';

  @override
  String get typicalServing => '常见份量';

  @override
  String cookedYieldLine(String factor) {
    return '重量为生重的 $factor 倍';
  }

  @override
  String get readyDishes => '菜品';

  @override
  String weightLastLine(String weight) {
    return '上次称重 $weight';
  }

  @override
  String get proteinAnimalShort => '动物性';

  @override
  String get proteinPlantShort => '植物性';

  @override
  String kcalFromMacros(String value) {
    return '这些宏量营养素约合 $value';
  }

  @override
  String get useValue => '使用';

  @override
  String get suppRowHint => '点按打勾 · 长按查看详情';

  @override
  String get suppPhoto => '照片';

  @override
  String get suppDose => '剂量';

  @override
  String get suppDoseHint => '5 g、2 粒胶囊…';

  @override
  String get suppRemind => '提醒我';

  @override
  String mealPlanDefault(int n) {
    return '计划 $n';
  }

  @override
  String get mealPlansTitle => '饮食计划';

  @override
  String get mealPlanNew => '新计划';

  @override
  String fromPlan(String name) {
    return '来自 $name';
  }

  @override
  String get logPlan => '记录';

  @override
  String get planFromDay => '复制这一天';

  @override
  String get planNewHint => '像安排训练计划一样安排每一天，然后一键记录整顿饭。';

  @override
  String get planLogDay => '记录空着的餐次';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已记录 $n 种食物',
    );
    return '$_temp0';
  }

  @override
  String get planNoPlan => '无计划';

  @override
  String get planWeekHint => '点按某一天来为它安排计划。';

  @override
  String get planDuplicate => '复制';

  @override
  String planDeleteTitle(String name) {
    return '删除 $name？';
  }

  @override
  String get planDeleteBody => '你的训练安排都会保留，只删除这份保存的周计划。';

  @override
  String get sectionBeta => '测试版';

  @override
  String get nutritionBeta => '饮食';

  @override
  String get nutritionBetaHint => '餐食、饮水和补剂';

  @override
  String get nutritionAboutTitle => '关于饮食';

  @override
  String get nutritionAboutSub => '它是什么，以及它永远不会是什么。';

  @override
  String get nutritionAboutWhatTitle => '训练的一部分';

  @override
  String get nutritionAboutWhat =>
      '一种在训练旁边记录饮食、饮水、蛋白质和补剂的简单方式。GymMane 首先是一款健身房应用：饮食功能是为了让你把一切放在一个地方，而不是取代专门的饮食应用。';

  @override
  String get nutritionAboutScanTitle => '没有扫码，永远不会有';

  @override
  String get nutritionAboutScan =>
      '扫一下条形码就自动填好所有信息会很方便。但这需要联网和一个庞大的在线食物数据库，你吃的东西会进入别人的服务器。这些数据会显示你什么时候吃、吃什么、如何照顾自己的身体，可能被用于广告或落入大公司手中。所以没有扫码功能，以后也不会有。';

  @override
  String get nutritionAboutLocalTitle => '一切都在你的手机上';

  @override
  String get nutritionAboutLocal =>
      '应用内置 500 多种带图片的食物。你可以添加自己的食物、更换图片、编辑数值。和 GymMane 的其他部分一样，一切都留在你的手机上。';

  @override
  String get nutritionAboutBetaTitle => '仍是测试版';

  @override
  String get nutritionAboutIdeasTitle => 'Ideas and suggestions';

  @override
  String get nutritionAboutBeta =>
      '如果缺少什么，请在 GitHub 上提出。只是别要扫码或更大的食物数据库：除了隐私问题，这还会让应用变得重得多。不需要饮食功能？在设置中关闭即可，你的数据会保留。';

  @override
  String get nutritionAboutSuggest => '提个建议';

  @override
  String get betaAboutTitle => 'About the beta';

  @override
  String get betaAboutWhyTitle => 'Why they are in beta';

  @override
  String get betaAboutWhy =>
      'Routes and Recovery already work, but they are young. Some screens and details may still change while they get polished.';

  @override
  String get betaAboutDataTitle => 'Your data is safe';

  @override
  String get betaAboutData =>
      'What you log here is saved like the rest and goes into your backup. Turning a beta off only hides it: your data stays.';

  @override
  String get betaAboutNextTitle => 'What comes next';

  @override
  String get betaAboutNext =>
      'They get better with each version, partly thanks to what you tell me. When they feel finished they leave beta, just like Nutrition did.';

  @override
  String get betaAboutIdeas =>
      'Found something odd or miss a feature? Tell me on GitHub and it goes on the list.';

  @override
  String get nutritionAboutOk => '知道了';

  @override
  String get planShare => '分享';

  @override
  String get planImport => '导入计划';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已导入 $n 个计划',
    );
    return '$_temp0';
  }

  @override
  String get planImportNone => '这个文件里没有饮食计划。';

  @override
  String get planMoveUp => '上移';

  @override
  String get planMoveDown => '下移';

  @override
  String get cutoutEdit => '修整抠图';

  @override
  String get cutoutEditHint => '拖动来擦除或恢复。点按某个区域可整块去掉或恢复。双指缩放。';

  @override
  String get cutoutErase => '擦除';

  @override
  String get cutoutRestore => '恢复';

  @override
  String get cutoutReset => '恢复自动';

  @override
  String get cutoutByHand => '手动抠图';

  @override
  String notifSuppTitleFor(String names) {
    return '该吃了：$names';
  }

  @override
  String get notifSuppTap => '吃完后在 GymMane 里打勾。';

  @override
  String get suppNoneToday => '今天没有要吃的。';

  @override
  String get suppOtherDays => '其他日子';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '每 $n 天',
      one: '每天',
    );
    return '$_temp0';
  }

  @override
  String get suppDaily => '每天';

  @override
  String suppFromDate(String date) {
    return '从 $date 起';
  }

  @override
  String suppUntilDate(String date) {
    return '到 $date 为止';
  }

  @override
  String get suppSomeDays => '部分日子';

  @override
  String get suppEveryShort => '每 X 天';

  @override
  String get suppWhen => '时间';

  @override
  String get suppEveryLead => '每';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '天');
    return '$_temp0';
  }

  @override
  String get suppStarts => '开始';

  @override
  String get suppEnds => '结束';

  @override
  String get suppTomorrow => '明天';

  @override
  String get suppPickDate => '选择日期';

  @override
  String get suppNever => '从不';

  @override
  String get suppOneWeek => '1 周后';

  @override
  String get suppOneMonth => '1 个月后';

  @override
  String get planPickHint => '为这一天选个计划，或新建一个。';

  @override
  String planSetForDay(String day) {
    return '已为$day设定计划';
  }

  @override
  String get planSaved => '计划已保存';

  @override
  String get planDiscardTitle => '放弃更改？';

  @override
  String get planDiscardBody => '你做的更改不会保存。';

  @override
  String get planDiscard => '放弃';

  @override
  String get planEdit => '编辑计划';

  @override
  String get planNameHint => '夏天、旅行…';

  @override
  String get planDaysQuestion => '哪几天？';

  @override
  String get planDaysHint => '这些天它会出现在饮食里，一键就能记录。';

  @override
  String get planDaysNone => '至少选一天，否则它不会出现在任何地方。';

  @override
  String get planNothingToLog => '这些餐次已经记录过了';

  @override
  String get planSave => '保存计划';

  @override
  String get planToday => '今天的计划';

  @override
  String get planLogRest => '记录其余的';

  @override
  String get dishNew => '创建我的菜品';

  @override
  String get dishNewHint => '选好食材和分量，保存后一键记录。';

  @override
  String get dishEdit => '编辑菜品';

  @override
  String get dishNameHint => '例如：妈妈做的扁豆';

  @override
  String get dishIngredients => '食材';

  @override
  String get dishEmptyHint => '按你平时吃的分量，添加里面的东西。';

  @override
  String get dishSave => '保存菜品';

  @override
  String get dishNeedsName => '给它起个名字';

  @override
  String get dishNeedsItems => '至少添加一种食材';

  @override
  String get suppHistory => '最近 14 天';

  @override
  String suppTakenOf(int n, int total) {
    return '已吃 $n/$total';
  }

  @override
  String get suppNoReminder => '不提醒';

  @override
  String get suppMarkTaken => '标记为已吃';

  @override
  String get suppUnmark => '取消标记';

  @override
  String get suppEdit => '编辑';

  @override
  String get mealMoveTo => '移到';

  @override
  String get mealClear => '清空这一餐';

  @override
  String get mealCleared => '这一餐已清空';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已移动 $count 种食物',
    );
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => '重复一整天';

  @override
  String createFoodNamed(String name) {
    return '创建“$name”';
  }

  @override
  String get entryDay => '日期';

  @override
  String get movedToDay => '已移动';

  @override
  String get favFoodsHint => '点按食物上的 ☆';

  @override
  String get favFoodsEmpty => '点按任意食物上的星标，就能把它留在这里，随手可用。';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 餐',
    );
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty => '从餐次的 ••• 菜单保存，或者自己做一道菜品。';

  @override
  String get sugarLimitLabel => '糖上限';

  @override
  String get sodiumLimitLabel => '钠上限';

  @override
  String get waterOptions => '饮水选项';

  @override
  String get waterNone => '还没有记录饮水。';

  @override
  String get waterDailyGoal => '每日饮水';

  @override
  String get trackersScreen => '屏幕';

  @override
  String get vesselMotion => '晃动的水和摇摇杯';

  @override
  String get vesselMotionHint => '如果屏幕感觉卡顿就关掉：杯子照样会满，只是不再晃动。';

  @override
  String get planFixedWeek => '固定每周';

  @override
  String get planRotation => '轮换';

  @override
  String get rotationTitle => '轮换';

  @override
  String get rotationHint => '不论星期几，下一次就是上次之后的那个。';

  @override
  String get rotationEmpty => '按你要做的顺序添加计划：A、B、C…';

  @override
  String rotationProgress(int done, int total) {
    return '本轮已完成 $done/$total';
  }

  @override
  String get rotationNext => '下一个';

  @override
  String get rotationAdd => '添加计划';

  @override
  String get rotationPickHint => '按点选的顺序加入。';

  @override
  String get rotationSkip => '跳到下一个';

  @override
  String get rotationRestart => '开始新一轮';

  @override
  String get rotationMakeNext => '设为下一个';

  @override
  String get rotationRemove => '移出轮换';

  @override
  String rotationPlace(int n, int total) {
    return '轮换第 $n/$total 个';
  }

  @override
  String get moveToDay => '改到另一天';

  @override
  String get moveToDayHint => '仅此一次；每周计划不变。';

  @override
  String get movedToast => '训练已改期';

  @override
  String get backToPlan => '恢复每周计划';

  @override
  String get tomorrow => '明天';

  @override
  String get untrainedTab => '未练';

  @override
  String get untrainedRecent => '最近';

  @override
  String get untrainedLong => '很久前';

  @override
  String untrainedWaiting(String list) {
    return '最久没练：$list';
  }

  @override
  String get untrainedAllRecent => '本周每块肌肉都练到了，不错。';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 天前',
      one: '昨天练过',
      zero: '今天练过',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => '还没练过';

  @override
  String get layoutSetting => '训练视图';

  @override
  String get layoutCards => '卡片';

  @override
  String get layoutList => '列表';

  @override
  String get layoutHint => '卡片一次显示一个动作；列表把整次训练按组放在一个屏幕上。';

  @override
  String get layoutRowHint => '一次一个动作，或整次训练列表';

  @override
  String get previousCol => '上次';

  @override
  String get usePrevious => '沿用上次的数值';

  @override
  String get skipShort => '跳过';

  @override
  String get moveUp => '上移';

  @override
  String get moveDown => '下移';

  @override
  String get widgetNutritionOff => '在 设置 › 测试版 中打开饮食，才能使用这个小组件。';

  @override
  String get widgetNutritionOffHome =>
      'Turn on Nutrition in Settings › Home to use this widget.';

  @override
  String get widgetPickShake => '选择你的奶昔';

  @override
  String get heatRangeSetting => '活动日历';

  @override
  String get heatRangeWeeks => '12 周';

  @override
  String get heatRangeYear => '12 个月';

  @override
  String get heatRangeHint => '12 个月显示一整年。左右滑动可一直回看到你的第一次训练。';

  @override
  String get pdfPlan => '计划导出为 PDF';

  @override
  String get pdfPlanHint => '一页清爽的周计划和所有训练，可直接打印或发送。';

  @override
  String get pdfExport => '导出为 PDF';

  @override
  String get pdfFooter => '免费、开源、离线可用';

  @override
  String get shakeTag => '这是奶昔';

  @override
  String get shakeTagHint => '会出现在“你的奶昔”里';

  @override
  String get shakeNone => '给你的奶昔做上标记，这里就只显示它们。';

  @override
  String get shakeMarkLabel => '标记为奶昔';

  @override
  String get shakeNew => '新奶昔';

  @override
  String get shakeUntag => '不是奶昔';

  @override
  String get pdfKicker => '训练计划';

  @override
  String get pdfStatDays => '天 / 周';

  @override
  String get pdfStatMinutes => '分钟 / 次';

  @override
  String pdfMinutes(int n) {
    return '约 $n 分钟';
  }

  @override
  String get workoutNotesTitle => '动作备注';

  @override
  String get workoutNoteEvery => '每次';

  @override
  String get workoutNoteNext => '下一次';

  @override
  String get workoutNoteEveryHint => '每次做这个动作都会显示，适合记座椅或滑轮的设置。';

  @override
  String get workoutNoteNextHint => '只在下一次显示，之后自动消失。';

  @override
  String workoutNoteFromLast(String date) {
    return '上次留下 · $date';
  }

  @override
  String get workoutNoteHint => '座椅第 2 孔，滑轮 19…';

  @override
  String get notePinWorkout => '训练时显示';

  @override
  String get assistedSetting => '助力器械';

  @override
  String get assistedSettingHint => '配重在帮你，所以越少越好：纪录和建议会往下走。';

  @override
  String get assistedRecordHint => '最少助力';

  @override
  String get trainAgainLabel => '还没练？再提醒一次';

  @override
  String get trainAgainOff => '不用';

  @override
  String trainAgainAfter(int n) {
    return '+$n 小时';
  }

  @override
  String get trainAgainHint => '只提醒一次，且仅在当天还没记录训练时。';

  @override
  String get notifTrainAgainBody => '今天还来得及练。';

  @override
  String nextDeload(int n) {
    return '减轻：连续 $n 次没做满次数';
  }

  @override
  String get historyTitle => '历史';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 次训练',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => '本月没有训练';

  @override
  String get historyEmptyHint => '左右滑动或点箭头查看其他月份。';

  @override
  String historyMore(int n) {
    return '另外 $n 个';
  }

  @override
  String get stopwatch => '秒表';

  @override
  String get proteinSource => '蛋白质来源';

  @override
  String get proteinMixedShort => '混合';

  @override
  String get kcalActive => '活动';

  @override
  String get kcalEstimated => '估算';

  @override
  String get kcalYours => '你的数值';

  @override
  String kcalTotalRest(String value) {
    return '合计 $value，含静息消耗';
  }

  @override
  String get inclineLabel => '坡度';

  @override
  String get kcalUseOwn => '使用我的数值';

  @override
  String get kcalBackToEstimate => '恢复估算';

  @override
  String get kcalNeedsData => '填写距离和时间即可估算热量';

  @override
  String get kcalHowEstimated => '根据距离、时间、坡度和体重估算（ACSM 公式）。';

  @override
  String get kcalOwnTitle => '活动热量';

  @override
  String get planMine => '我的计划';

  @override
  String get planNew => '新计划';

  @override
  String get planSaveWeek => '保存本周';

  @override
  String get planSaveWeekHint => '把当前一周保存为可随时切回的计划';

  @override
  String get planEmptyWeek => '从空白的一周开始';

  @override
  String get planEmptyWeekHint => '当前一周会保存为计划';

  @override
  String get planName => '计划名称';

  @override
  String get planRename => '重命名';

  @override
  String get planDelete => '删除计划';

  @override
  String get plansHint => '对本周的修改会保存到所选计划';

  @override
  String get progression => '渐进方式';

  @override
  String get progManual => '手动';

  @override
  String get progManualHint => '不给建议：每次重量由你决定。';

  @override
  String get progLinear => '线性';

  @override
  String get progLinearHint => '完成所有次数就加重。';

  @override
  String get progDouble => '双重渐进';

  @override
  String get progDoubleHint => '先把次数加到区间上限，再加重量。';

  @override
  String get progVolume => '次数、组数和重量';

  @override
  String get progVolumeHint => '先加次数到上限，再加一组，最后加重量。';

  @override
  String get progAmrap => '最后一组做到力竭';

  @override
  String get progAmrapHint => '最后一组：能做多少做多少。达到目标两倍就加两档。';

  @override
  String get progStep => '加重幅度';

  @override
  String get progRange => '次数区间';

  @override
  String get progSets => '组数';

  @override
  String get progDeload => '失败几次后减重';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 次',
      one: '1 次',
    );
    return '$_temp0';
  }

  @override
  String get progDeloadPct => '减重幅度';

  @override
  String get progApply => '自动填好下次训练';

  @override
  String get progApplyHint => '关闭时只作为建议显示。';

  @override
  String get nextMoreReps => '同样重量，多做一次';

  @override
  String get nextAddSet => '多一组';

  @override
  String get nextAmrap => '最后一组：能做多少做多少';

  @override
  String fillDay(String amount) {
    return '补齐今天 · $amount';
  }

  @override
  String leftAfterKcal(String kcal) {
    return '还剩 $kcal';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return '还剩 $kcal 和 $grams g 蛋白质';
  }

  @override
  String leftAfterOver(String kcal) {
    return '超出目标 $kcal';
  }

  @override
  String perDayUnit(String unit) {
    return '每天 $unit';
  }

  @override
  String get byZone => '按部位';

  @override
  String get importAlreadyHave => '你已经有这些计划了，可以作为副本再次添加。';

  @override
  String get importAsCopy => '添加为副本';

  @override
  String get routineExerciseNote => '训练计划备注';

  @override
  String get importRoutineNotes => '添加缺少的训练计划备注';

  @override
  String get routineNotesAdded => '已添加训练计划备注';

  @override
  String get importOwned => '已拥有';

  @override
  String get setDuplicated => '已复制这一组';

  @override
  String get setTypeCluster => '簇组';

  @override
  String get setTypeClusterInfo => '把一组拆成几个小段，中间休息 15–30 秒。记录总次数。';

  @override
  String timesBodyweight(String value) {
    return '体重的 $value 倍';
  }

  @override
  String get archiveRoutine => '归档训练计划';

  @override
  String get routineArchived => '已归档训练计划';

  @override
  String get archivedRoutines => '已归档';

  @override
  String get autoBackup => '自动备份';

  @override
  String get autoBackupHint =>
      '把全部数据打包成 ZIP 保存到你选的文件夹。用 Nextcloud、Syncthing 等同步应用同步这个文件夹，就能在手机之外留一份副本。';

  @override
  String get autoBackupFolder => '选择文件夹';

  @override
  String get autoBackupNoFolder => '尚未选择文件夹';

  @override
  String get autoBackupOff => '关闭';

  @override
  String get autoBackupWorkout => '每次训练后';

  @override
  String get autoBackupDaily => '每天一次';

  @override
  String get autoBackupWeekly => '每周一次';

  @override
  String get autoBackupOnLeave => '离开应用时';

  @override
  String get autoBackupKeep => '保留份数';

  @override
  String get autoBackupNow => '立即备份';

  @override
  String autoBackupLast(String when) {
    return '上次备份 $when';
  }

  @override
  String get autoBackupNever => '还没有备份';

  @override
  String get autoBackupLost => '上次备份没能保存，请重新选择文件夹。';

  @override
  String get autoBackupSaved => '备份已保存';

  @override
  String get prepPortions => '份数';

  @override
  String get rotationAddRest => '添加休息日';

  @override
  String get rotationRestHint => '第二天会自动跳过';

  @override
  String get rotationRestToday => '今天';

  @override
  String get rotationSkipRest => '跳过这个休息日';

  @override
  String rotationRestUpNext(String name) {
    return '接下来：$name';
  }

  @override
  String get trainAnyway => '照样训练';

  @override
  String get healthTitle => '健康';

  @override
  String get healthSetting => '健康数据';

  @override
  String get healthSettingHint => '在进度中显示 Health Connect 数据';

  @override
  String get healthPickTitle => '健康数据';

  @override
  String get healthPickHint =>
      '选择要从 Health Connect 读取的项目。Android 会为每一项询问一次。数据只读取，永远不会离开手机。';

  @override
  String get healthGroupHeart => '心脏';

  @override
  String get healthGroupVitals => '生命体征';

  @override
  String get healthGroupActivity => '活动';

  @override
  String get healthRestingHr => '静息心率';

  @override
  String get healthHeartRate => '平均心率';

  @override
  String get healthHrv => '心率变异性';

  @override
  String get healthSpo2 => '血氧';

  @override
  String get healthRespiration => '呼吸频率';

  @override
  String get healthBloodPressure => '血压';

  @override
  String get healthTemperature => '体温';

  @override
  String get healthSleep => '睡眠';

  @override
  String get healthDistance => '距离';

  @override
  String get healthFloors => '爬楼层数';

  @override
  String get healthElevation => '累计爬升';

  @override
  String get healthActiveKcal => '活动热量';

  @override
  String get healthNoData => '暂无数据';

  @override
  String get healthReadFailed => '无法读取';

  @override
  String get healthAllow => '点按以允许';

  @override
  String get healthLast7 => '最近 7 天';

  @override
  String get healthAvg30 => '30 天平均';

  @override
  String get healthLow => '最低';

  @override
  String get healthHigh => '最高';

  @override
  String get healthFrom => '来自 Health Connect · 最近 30 天';

  @override
  String get healthBpm => '次/分';

  @override
  String get healthBreaths => '次/分';

  @override
  String get weekTab => '本周';

  @override
  String get muscleSetsList => '各肌群组数';

  @override
  String get fatTrans => '反式';

  @override
  String get fatTypesHint => '可选。标签上没有的留空即可。';

  @override
  String get sessionPhotos => '训练照片';

  @override
  String get sessionPhotosAdd => '添加照片';

  @override
  String get sessionPhotosHint => '也会保存在“你的照片”中。';

  @override
  String get ladderTitle => '进阶';

  @override
  String get ladderHint =>
      '按从易到难排列步骤。连续两次训练完成 3 组 8 次（慢速动作 5 次）后，GymMane 会建议下一步。';

  @override
  String get ladderBuiltIn => '基于应用自带的进阶。添加、删除或重新排序步骤后，它就属于此计划。';

  @override
  String get ladderNone => '还没有。点按创建。';

  @override
  String ladderStep(int n, int total) {
    return '第 $n 步，共 $total 步';
  }

  @override
  String get ladderAdd => '添加步骤';

  @override
  String get ladderInRoutine => '在计划中';

  @override
  String get ladderClear => '使用应用自带';

  @override
  String get ladderPick => '选择一个步骤';

  @override
  String get periodWeek => '本周';

  @override
  String get periodMonth => '本月';

  @override
  String get periodYear => '今年';

  @override
  String get periodAll => '全部时间';

  @override
  String get settingsSearch => '搜索设置';

  @override
  String get settingsNoResults => '没有这个名称的设置';

  @override
  String get settingsGroupApp => '你的应用';

  @override
  String get settingsGroupHome => '首页与扩展';

  @override
  String get settingsGroupData => '数据与帮助';

  @override
  String get healthAllowAll => '全部开启';

  @override
  String get healthSeeAll => '查看全部';

  @override
  String get healthPinTitle => '显示在卡片上';

  @override
  String get healthPinHint => '为进度卡片最多选 3 项。';

  @override
  String get blurSetting => '模糊效果';

  @override
  String get blurSettingHint => '手机卡顿时关闭';

  @override
  String get lowEndTitle => '你的手机内存较少';

  @override
  String get lowEndBody => '关闭模糊后会更流畅。可在 设置 → 通用 中重新开启。';

  @override
  String get lowEndOff => '关闭模糊';

  @override
  String get lowEndKeep => '保留';

  @override
  String get momentsThisMonth => '本月';

  @override
  String get momentsDays => '有照片的天数';

  @override
  String get awardsPick => '选择显示在个人资料';

  @override
  String get awardsPickHint => '点选你想在个人资料中展示的';

  @override
  String get gymPassPicture => '保存一张二维码/条码照片';

  @override
  String get gymPassPictureHint => '适用于应用读不出的码：以最高亮度显示你的照片';

  @override
  String get gymPassPictureFormat => '照片';

  @override
  String get gymPassUsePicture => '保存照片';

  @override
  String get gymPassChangePicture => '更换照片';

  @override
  String get cropTitle => '裁剪码';

  @override
  String get cropHint => '拖动四角，只留下码';

  @override
  String get rotatePhoto => '旋转';

  @override
  String get cardioNoSets => '有氧不计入每周各肌群组数';

  @override
  String get countsAsWater => '计入饮水';

  @override
  String get countsAsWaterHint => '适用于用水冲的奶昔：记录时也会计入饮水';

  @override
  String get waterPerServing => '每份含水';

  @override
  String get estOneRm => '估算 1RM';

  @override
  String get newInWorkout => '本次训练新增';

  @override
  String newInWorkoutHint(String routine) {
    return '用刚做的组数把它加到$routine。计划的其他部分不变。';
  }

  @override
  String get addedToRoutine => '已添加';

  @override
  String get addShort => '添加';

  @override
  String get allTimeLifted => '总举重量';

  @override
  String get pctBodyweight => '体重占比';

  @override
  String get ofBodyweight => '占你体重';

  @override
  String get recoveryStateMid => '恢复中';

  @override
  String get recoveryStateReady => '已就绪';

  @override
  String recoveringIn(String time) {
    return '$time后进入恢复中';
  }

  @override
  String readyIn(String time) {
    return '$time后就绪';
  }

  @override
  String get recoveryReadyNow => '可以再练了';

  @override
  String get restAfterThisSet => '这一组后的休息';

  @override
  String restUsual(String time) {
    return '平时:$time';
  }

  @override
  String get restJustToday => '只限今天这一组';

  @override
  String get restUseUsual => '恢复平时的休息';

  @override
  String get restChange => '修改';

  @override
  String get noRestTimer => '不计时';

  @override
  String get sessionMuscles => '本次训练的肌肉';

  @override
  String get sessionMusclesHint => '浅色是还没练的,亮色是已完成。按肌肉统计组数,辅助肌算一半。';

  @override
  String get miniBodySetting => '计划上的小肌肉图';

  @override
  String get miniBodySettingHint => '每个计划练到的肌肉';

  @override
  String get balanceTitle => '力量平衡';

  @override
  String get balanceWhy => '原理';

  @override
  String get balanceGood => '你的基础动作很平衡';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift落后了:大约还差$gap';
  }

  @override
  String get balanceHint =>
      '把你最近4个月的估算1RM与经典比例对比:深蹲100%、硬拉120%、卧推75%、划船52%、推举45%。明显低于其他动作的通常是短板。';

  @override
  String get balanceEven => '平衡';

  @override
  String get balanceBehindShort => '落后';

  @override
  String get balanceAheadShort => '领先';

  @override
  String get holdProgress => '按时间进阶';

  @override
  String get holdProgressHint => '每组都撑住时增加秒数';

  @override
  String holdProgressOn(int s) {
    return '每次撑住所有组 +$s 秒';
  }

  @override
  String get paceTitle => '每周速度';

  @override
  String get paceOn => '节奏正好';

  @override
  String get paceTooFast => '比你设定的范围快';

  @override
  String get paceTooSlow => '比你设定的范围慢';

  @override
  String get paceWrongWay => '方向反了';

  @override
  String get paceDrifting => '波动超过保持的范围';

  @override
  String get paceSetAim => '点按设定目标';

  @override
  String get paceBasis => '取最近3周体重的趋势,一顿咸晚饭骗不了它。';

  @override
  String get paceAimTitle => '你的目标是?';

  @override
  String get paceAimHint => '卡片会告诉你每周速度是否合适';

  @override
  String get paceLose => '减重';

  @override
  String get paceHold => '保持';

  @override
  String get paceGain => '增重';

  @override
  String get paceAuto => '自动';

  @override
  String get paceLoseRange => '每周体重的0.5–1%';

  @override
  String get paceHoldRange => '每周0.25%以内';

  @override
  String get paceGainRange => '每周体重的0.25–0.5%';

  @override
  String get paceAutoHint => '根据你的目标体重';

  @override
  String get weekShort => '周';

  @override
  String get weightStack => '配重片';

  @override
  String get weightStackHint => '这台器械真实的重量。+ 和 −、进阶和减载只会落在这些值上。';

  @override
  String get weightStackOff => '关闭:普通重量步进';

  @override
  String get stackFrom => '从';

  @override
  String get stackTo => '到';

  @override
  String get stackEvery => '每隔';

  @override
  String get stackFill => '填充配重';

  @override
  String get stackTapToFix => '点按某个重量可修正特殊值或删除。';

  @override
  String get stackAddWeight => '添加重量';

  @override
  String get stackEditWeight => '插销处重量';

  @override
  String get stackClear => '删除配重';

  @override
  String stackCount(int n) {
    return '$n档';
  }

  @override
  String get healthLinksTitle => '与训练联动';

  @override
  String get healthLinkHeart => '手表心率';

  @override
  String get healthLinkHeartHint => '每次训练的平均和最高心率,不管哪块手表记录';

  @override
  String get healthLinkWorkouts => 'Workouts from your watch';

  @override
  String get healthLinkWorkoutsHint =>
      'Strength, runs, rides, swims and sports from the last 30 days. Never doubles one you logged here.';

  @override
  String get healthLinkWeight => '其他应用的体重';

  @override
  String get healthLinkWeightHint => '体重秤最近30天的数据。绝不覆盖你自己输入的记录。';

  @override
  String get healthLinkDenied => 'Health Connect没有授权';

  @override
  String get healthOpenSettings => '打开';

  @override
  String hrMaxShort(int bpm) {
    return '最高 $bpm';
  }

  @override
  String get setNote => '本组备注';

  @override
  String get setNoteHint => '握法、不适、管用的小技巧…';

  @override
  String setNoteLast(String note) {
    return '上次:$note';
  }

  @override
  String get lastTimeNotes => '上次';

  @override
  String setNoteLine(int n, String note) {
    return '第$n组 · $note';
  }

  @override
  String get newMeasure => '新测量项';

  @override
  String get newMeasureHint => '想跟踪什么都行:手腕、静息心率、体水分…';

  @override
  String get measureKindLength => '长度';

  @override
  String get measureKindLengthHint => '和其他项一样用厘米或英寸';

  @override
  String get measureKindOther => '其他';

  @override
  String get measureKindOtherHint => '用你自己的单位';

  @override
  String get measureUnit => '单位';

  @override
  String get measureUnitHint => '毫米、次/分、公斤…';

  @override
  String get measureNameHint => '手腕、静息心率…';

  @override
  String get measureRename => '重命名';

  @override
  String measureDeleteTitle(String name) {
    return '删除$name?';
  }

  @override
  String get measureDeleteBody => '记录过的数值也会一并删除。';

  @override
  String get measureDelete => '删除此测量项';

  @override
  String get measureEvery => '提醒我测量';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n天后',
      one: '明天',
      zero: '今天',
    );
    return '$_temp0';
  }

  @override
  String get measureDueNow => '该测量了';

  @override
  String get notifMeasureChannel => '身体测量';

  @override
  String get notifMeasureChannelWhy => '到了再次测量的时候提醒你。';

  @override
  String get notifMeasureTitle => '该测量了';

  @override
  String notifMeasureBody(int n) {
    return '距上次已过$n天。同一位置,同一时段。';
  }

  @override
  String get healthLinkWrite => '保存你的训练';

  @override
  String get healthLinkWriteHint =>
      '每次完成的训练会带着时间和类型写入 Health Connect,让其他应用也能计入。也会发送最近30天。';

  @override
  String get healthWorkoutTitle => '训练';

  @override
  String get circuits => '计时循环';

  @override
  String get circuitsHint => '按时钟训练和休息,一轮接一轮';

  @override
  String get newCircuit => '新循环';

  @override
  String get editCircuit => '编辑循环';

  @override
  String get circuitDefaultName => '循环';

  @override
  String get circuitNameHint => '名称,如核心收尾';

  @override
  String get circuitRounds => '轮数';

  @override
  String get circuitRoundRest => '轮间休息';

  @override
  String get circuitWork => '训练';

  @override
  String get circuitRest => '休息';

  @override
  String get circuitAdd => '添加动作';

  @override
  String get circuitEmpty => '按你要做的顺序添加动作。同一个动作可以出现两次,比如左右两侧的侧平板。';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps个动作',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds轮',
    );
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => '开始';

  @override
  String get circuitGetReady => '准备';

  @override
  String circuitRoundOf(int n, int total) {
    return '第$n轮,共$total轮';
  }

  @override
  String circuitNext(String name) {
    return '下一个:$name';
  }

  @override
  String get circuitFinishLine => '最后一个就完成';

  @override
  String get circuitDone => '循环完成';

  @override
  String circuitDoneBody(String time) {
    return '$time · 已保存到历史';
  }

  @override
  String get circuitStopTitle => '停止循环?';

  @override
  String get circuitStopBody => '已完成的部分会保存到历史。';

  @override
  String get circuitStop => '停止';

  @override
  String get circuitKeepGoing => '继续';

  @override
  String circuitDeleteTitle(String name) {
    return '删除$name?';
  }

  @override
  String get circuitDeleteBody => '用它完成的训练会留在历史里。';

  @override
  String get circuitPickExercise => '选择动作';

  @override
  String get circuitNoSteps => '至少添加一个动作';

  @override
  String get circuitPrevious => '上一个';

  @override
  String get circuitUpNext => '接下来';

  @override
  String get foodGroupNew => '新分类';

  @override
  String get foodGroupHint => '即食餐、冷冻…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 种食物',
      zero: '还没有食物',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return '删除 $name？';
  }

  @override
  String get foodGroupDeleteBody => '你的食物都会保留，只是不再属于这个分类。';

  @override
  String onbHello(String name) {
    return '你好,$name';
  }

  @override
  String get onbPlaceHero => '个可做的动作';

  @override
  String get settingsRests => '休息';

  @override
  String get settingsDuring => '训练时';

  @override
  String get settingsLook => '外观';

  @override
  String get importCardTitle => '把你的训练记录搬过来';

  @override
  String get importCardBody => '支持 Hevy、Strong、FitNotes 等';

  @override
  String get checkInTitle => '状态怎么样？';

  @override
  String get checkInSleep => '睡眠';

  @override
  String get checkInEnergy => '精力';

  @override
  String get checkInSkip => '可选';

  @override
  String get checkInLevel1 => '很差';

  @override
  String get checkInLevel2 => '较差';

  @override
  String get checkInLevel3 => '一般';

  @override
  String get checkInLevel4 => '不错';

  @override
  String get checkInLevel5 => '很好';

  @override
  String get checkInSetting => '睡眠与精力';

  @override
  String get checkInSettingHint => '每次训练结束时询问';

  @override
  String get readinessTitle => '睡眠与精力';

  @override
  String get readinessWaiting => '继续给训练打分';

  @override
  String get readinessWaitingHint => '经过几天好坏不同的状态后，你会看到它们如何影响你的重量。';

  @override
  String readinessSleepLess(int n) {
    return '睡眠不足的日子你的重量少 $n%';
  }

  @override
  String readinessSleepMore(int n) {
    return '有趣：睡眠不足的日子你的重量反而多 $n%';
  }

  @override
  String get readinessSleepNone => '睡眠几乎不影响你的重量';

  @override
  String readinessEnergyLess(int n) {
    return '精力低的日子你的重量少 $n%';
  }

  @override
  String readinessEnergyMore(int n) {
    return '精力低的日子你的重量仍多 $n%';
  }

  @override
  String get readinessEnergyNone => '精力几乎不影响你的重量';

  @override
  String get readinessHint => '把每个估算 1RM 与前 90 天的最佳成绩比较。';

  @override
  String get readinessLast30 => '最近 30 天平均';

  @override
  String get kindSport => '运动';

  @override
  String get clearWorkouts => '只删除训练';

  @override
  String get clearWorkoutsNone => '没有可删除的训练';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '删除 $n 次训练？',
    );
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      '历史、纪录和奖章会被删除。训练计划、动作、照片、围度、营养和设置会保留。如果可能想恢复，请先导出备份。';

  @override
  String get clearWorkoutsConfirm => '删除训练';

  @override
  String get clearWorkoutsDone => '已删除训练';

  @override
  String get reportTitle => '报告';

  @override
  String get reportHint => '选择日期，以 PDF 或 CSV 分享';

  @override
  String get reportCustom => '其他';

  @override
  String get reportPickRange => '选择日期';

  @override
  String get reportEmpty => '这段时间没有记录。';

  @override
  String get reportKicker => '训练报告';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 天');
    return '$_temp0';
  }

  @override
  String get reportWorkouts => '训练';

  @override
  String get reportPerWeek => '每周';

  @override
  String get reportHours => '小时';

  @override
  String get reportVsPrev => '百分比与紧邻之前相同天数比较。';

  @override
  String get reportRecords => '新纪录';

  @override
  String get reportLifts => '动作';

  @override
  String get reportSessionsCol => '天数';

  @override
  String get reportBestCol => '最佳 1RM';

  @override
  String get reportChangeCol => '变化';

  @override
  String get reportBestHint => '最佳 1RM 根据你的组数估算。变化比较本报告中该动作的第一天和最后一天。';

  @override
  String get reportMuscles => '每块肌肉的组数';

  @override
  String get reportBody => '身体与恢复';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '营养 · $n 天平均',
    );
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 项新纪录',
    );
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 个动作',
    );
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return '每天 $kcal，蛋白质 $protein g · 已记录 $days 天';
  }

  @override
  String get reportShareCsv => '导出 CSV';

  @override
  String get reportChooseCsv => '选择要分享的 CSV 文件。';

  @override
  String get reportWeighIns => '体重记录';

  @override
  String get reportSessionDetails => '训练详情';

  @override
  String get reportShareCsvBoth => '导出 CSV（训练与营养）';

  @override
  String fastMinutes(int n) {
    return '$n 分钟';
  }

  @override
  String fastHours(int n) {
    return '$n 小时';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h 小时 $m 分钟';
  }

  @override
  String get fastTracker => '间歇性断食';

  @override
  String fastTitle(int fast, int eat) {
    return '断食 $fast:$eat';
  }

  @override
  String get fastOptions => '断食选项';

  @override
  String get fastWindowOpen => '进食窗口已开启';

  @override
  String get fastLeft => '剩余';

  @override
  String get fastDoneLabel => '目标达成';

  @override
  String get fastIdle => '在最后一餐之后开始';

  @override
  String fastLast(String time) {
    return '上次断食：$time';
  }

  @override
  String fastStreak(int n) {
    return '连续 $n 次';
  }

  @override
  String fastReached(String time) {
    return '超过目标 $time';
  }

  @override
  String fastEndsAt(String time) {
    return '$time 结束';
  }

  @override
  String fastSince(String time) {
    return '自 $time 起';
  }

  @override
  String get fastStartedAt => '你什么时候开始断食的？';

  @override
  String get fastStart => '开始断食';

  @override
  String fastFromMeal(String time) {
    return '从 $time 起';
  }

  @override
  String get fastEnd => '结束断食';

  @override
  String get fastCancel => '取消这次断食';

  @override
  String get fastPlan => '断食计划';

  @override
  String get fastPlanHint => '断食小时数 : 进食小时数';

  @override
  String get fastThisWeek => '最近 7 天';

  @override
  String get fastCount => '断食次数';

  @override
  String get fastReachedCount => '达成';

  @override
  String get fastAverage => '平均';

  @override
  String get fastHistory => '最近的断食';

  @override
  String get notifFastLiveChannel => '断食进行中';

  @override
  String get notifFastLiveChannelWhy => '断食期间安静的倒计时。';

  @override
  String get notifRecoveryChannel => 'Recovery timer';

  @override
  String get notifRecoveryChannelWhy =>
      'Tells you when a sauna or cold plunge phase is over';

  @override
  String get notifRecoveryLiveChannel => 'Recovery in progress';

  @override
  String get notifRecoveryLiveChannelWhy =>
      'Shows the running sauna or cold plunge timer.';

  @override
  String notifRecoveryGoalAt(String time) {
    return 'Goal at $time';
  }

  @override
  String get notifRecoveryGoal => 'Goal reached';

  @override
  String notifRecoveryPhaseNow(String done, String next) {
    return '$done over · $next now';
  }

  @override
  String get notifFastChannel => '断食';

  @override
  String get notifFastChannelWhy => '断食结束时告诉你。';

  @override
  String get notifFastLiveTitle => '断食中';

  @override
  String notifFastLiveBody(String time) {
    return '进食窗口将在 $time 开启';
  }

  @override
  String get notifFastDoneTitle => '断食完成';

  @override
  String notifFastDoneBody(int n) {
    return '$n 小时。进食窗口已开启。';
  }

  @override
  String get newExerciseHint => '只需填写名称。其他信息有帮助，也可以以后再加。';

  @override
  String get supportThanksTitle => '谢谢你在这里 🤍';

  @override
  String get supportThanksBody =>
      'GymMane 永远免费，没有广告，也没有任何隐藏收费。\n\n如果它对你的训练有帮助，请我喝杯咖啡会让我开心一整天 ☕\n如果不方便也没关系：在 GitHub 上点一颗星也一样 ⭐';

  @override
  String get perfSetting => '性能';

  @override
  String get perfSheetHint => 'GymMane 占用手机多少性能。下面每一项都可以单独调整。';

  @override
  String get perfLite => '省电';

  @override
  String get perfLiteHint => '没有模糊，动效更平缓。适合吃力的手机。';

  @override
  String get perfBalanced => '均衡';

  @override
  String get perfBalancedHint => '有模糊和动画，又不费电。';

  @override
  String get perfMax => '极致';

  @override
  String perfMaxHint(int hz) {
    return '更细腻的模糊，屏幕 $hz Hz。适合高端手机。';
  }

  @override
  String get perfMaxHintNoHz => '处处更细腻的模糊。适合高端手机。';

  @override
  String get perfCustom => '自定义';

  @override
  String get perfTweak => '微调';

  @override
  String get perfFine => '细腻模糊';

  @override
  String get perfFineHint => '面板后方边缘更柔和、背景更清晰';

  @override
  String perfHz(int hz) {
    return '屏幕 $hz Hz';
  }

  @override
  String get perfHzHint => '滚动全都更流畅，只多费一点电';

  @override
  String get lowEndLiteBody =>
      '省电模式（没有模糊，动效更平缓）在这台手机上会更流畅。可以在 设置 → 通用 → 性能 中更改。';

  @override
  String get lowEndLiteOn => '打开省电';

  @override
  String get dayOffHint => '连续打卡和提醒都不会打扰这一天';

  @override
  String get dayOffTrained => '我练了，只是没记录';

  @override
  String startMoreRoutines(int n) {
    return '$n more routines';
  }

  @override
  String get showLess => 'Show less';

  @override
  String get pdfView => 'View PDF';

  @override
  String get pdfSaved => 'PDF saved';

  @override
  String get pdfFailed => 'The PDF could not be created';

  @override
  String get resetPicks => 'Clear or restore the selection';

  @override
  String get trainedWhat => 'What did you do?';

  @override
  String get trainedWhatHint =>
      'The day already counts. Log the workout too, if you like.';

  @override
  String get trainedJustMark => 'Just keep the day marked';

  @override
  String get templateHave => 'Already in your routines';

  @override
  String get dayOffSick => '生病';

  @override
  String get dayOffTravel => '旅行';

  @override
  String get dayOffInjury => '受伤';

  @override
  String get dayOffRest => '休息';

  @override
  String get altsTitle => '替代动作';

  @override
  String get altsHint => '以防器械被占用';

  @override
  String altsPickHint(int count) {
    return '最多选 $count 个。器械被占用时，一键换掉。';
  }

  @override
  String get placeDumbbells => '哑铃';

  @override
  String get dumbbellsHint => '单只哑铃的重量。在这里，渐进加重和 + − 按钮只会落在这些数值上。';

  @override
  String get dumbbellOther => '其他重量';

  @override
  String get tuneTitle => '今天的训练量';

  @override
  String get tuneHint => '告诉我每块肌肉的感觉，我会为下次调整组数。';

  @override
  String get tuneLess => '太少';

  @override
  String get tuneRight => '刚好';

  @override
  String get tuneMore => '太多';

  @override
  String tuneNext(String sets, String name) {
    return '下次：$name $sets';
  }

  @override
  String get tuneSame => '下次保持不变';

  @override
  String get tuneSetting => '按肌肉调整组数';

  @override
  String get tuneSettingHint => '练完一个训练计划后给每块肌肉打分，组数会自动调整';

  @override
  String insightLoad(int pct) {
    return '比你平常一周多 $pct % 的组数。注意恢复。';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle：已经 $days 天没练了。';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return '你推多于拉：四周里 $a 组对 $b 组。';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return '你拉多于推：四周里 $a 组对 $b 组。';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name：比上个月强了 $pct %。';
  }

  @override
  String recapPull(String month) {
    return '继续下拉查看你的$month';
  }

  @override
  String get recapRelease => '松手';

  @override
  String recapHi(String name) {
    return '你好，$name';
  }

  @override
  String recapReady(String month) {
    return '看看你在$month都练了什么？';
  }

  @override
  String get recapGo => '开始';

  @override
  String recapEmpty(String month) {
    return '$month还没有训练。完成第一次就能解锁。';
  }

  @override
  String get recapClose => '关闭';

  @override
  String get recapShare => '分享';

  @override
  String get recapWorkoutsKicker => '这个月你训练了';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '次');
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '分布在$n天',
      one: '只在1天',
    );
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => '杠铃下的时间';

  @override
  String recapLongest(String time, String date) {
    return '最长训练：$time，$date';
  }

  @override
  String get recapVolumeKicker => '你举起了';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '相当于举起$count辆车',
      one: '相当于举起一辆车',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return '最多：$name，$volume';
  }

  @override
  String get recapMuscleKicker => '本月肌肉';

  @override
  String get recapRecordsKicker => '新纪录';

  @override
  String recapNoRecords(int n) {
    return '这次没有新纪录，但你完成了$n组。';
  }

  @override
  String get recapHabitKicker => '你的时段';

  @override
  String recapHabitStart(String time) {
    return '你通常在$time开始';
  }

  @override
  String get recapShareKicker => '你的月度回顾，可以分享了';

  @override
  String get recapTickWorkouts => '训练';

  @override
  String get recapTickTime => '时间';

  @override
  String get recapTickVolume => '负重';

  @override
  String get recapTickRecords => '纪录';

  @override
  String recapAvg(int n) {
    return '平均每次$n分钟';
  }

  @override
  String get recapLiftKicker => '本月动作';

  @override
  String get recapBest => '最佳';

  @override
  String get recapTimes => '天数';

  @override
  String get recapDaysLabel => '天数';

  @override
  String get recapAvgLabel => '平均';

  @override
  String recapCalendarLine(int workouts, int days) {
    return '$days天训练$workouts次';
  }

  @override
  String get recapFavLabel => '你的日子';

  @override
  String get recapWatermark => '免费健身日志';

  @override
  String get recapTickSteps => '步数';

  @override
  String get recapTickFood => '饮食';

  @override
  String get recapCardioKicker => '有氧';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n次训练',
      one: '1次训练',
    );
    return '$_temp0共$minutes分钟';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n次有氧训练',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return '最常做：$name';
  }

  @override
  String get recapStepsKicker => '你走了';

  @override
  String get recapStepsWord => '步';

  @override
  String recapStepsAvg(String value) {
    return '日均$value';
  }

  @override
  String recapStepsBest(String value, String date) {
    return '最佳一天：$value，$date';
  }

  @override
  String get recapFoodKicker => '你的餐盘';

  @override
  String get recapLiftRest => '紧随其后';

  @override
  String recapSameAs(String month) {
    return '与$month持平';
  }

  @override
  String recapMoreThan(String value, String month) {
    return '比$month多$value';
  }

  @override
  String recapLessThan(String value, String month) {
    return '比$month少$value';
  }

  @override
  String get recapTickMedals => '奖牌';

  @override
  String get recapTickSleep => '睡眠';

  @override
  String get recapMedalsKicker => '获得的奖牌';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '还有$n枚',
    );
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => '你睡了';

  @override
  String get recapSleepAvg => '平均每晚';

  @override
  String recapSleepBest(String value, String date) {
    return '最佳一晚：$value，$date';
  }

  @override
  String get recapCardSummary => '总结';

  @override
  String get recapCardCalendar => '日历';

  @override
  String get recapCardLift => '动作';

  @override
  String get recapPeakKicker => '最艰苦的一次训练';

  @override
  String get recapTickPeak => '训练';

  @override
  String get recapFreshKicker => '本月首次尝试';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '个新动作');
    return '$_temp0';
  }

  @override
  String get recapTickFresh => '新';

  @override
  String get recapYearWorkoutsKicker => 'This year you trained';

  @override
  String get recapYearMuscleKicker => 'Muscle of the year';

  @override
  String get recapYearShareKicker => 'Your year, ready to share';

  @override
  String get recapYearLiftKicker => 'Exercise of the year';

  @override
  String get recapYearFreshKicker => 'First time this year';

  @override
  String get recapYearFoodStarKicker => 'Your food of the year';

  @override
  String recapBestMonth(String month, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n workouts',
      one: '1 workout',
    );
    return 'Best month: $month, with $_temp0';
  }

  @override
  String recapStreak(int n) {
    return '连续$n天，你的最长连续记录';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n次训练',
    );
    return '一年前：$_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return '本月遗漏：$muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return '每日蛋白质 · 目标 $goal g';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '出现在餐盘$n天',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => '蛋白质 · g/天';

  @override
  String get recapFoodGoalDays => '达标';

  @override
  String get recapFoodWaterLabel => '饮水/天';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n天');
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => '本月食物';

  @override
  String get onbSpeedTitle => '让它运行流畅';

  @override
  String get onbSpeedWhy => '你的手机好像有点吃力。把这些关掉，一切都会更顺：试一试，看看预览。';

  @override
  String get onbSpeedMotion => '动画';

  @override
  String get onbSpeedBlurHint => '面板和栏后面的磨砂玻璃';

  @override
  String get onbSpeedMotionHint => '滑入的页面和面板';

  @override
  String get onbSpeedLater => '随时可以在 设置 › 通用 › 性能 中更改。';

  @override
  String get notifSoundSetting => '通知声音';

  @override
  String get notifSoundRowHint => '每种提醒的声音';

  @override
  String get notifSoundHint => '为每种提醒选一个声音。“手机铃声”会打开手机里的声音，大多数手机还能在那里添加你自己的歌。';

  @override
  String get notifSoundTrain => '训练';

  @override
  String get notifSoundFood => '饮食、补剂和断食';

  @override
  String get notifSoundOther => '照片和围度';

  @override
  String get notifSoundNormal => '默认';

  @override
  String get notifSoundPhone => '手机铃声';

  @override
  String get notifSoundSilent => '静音';

  @override
  String get notifSoundPhoneHint => '点按试听，立即保存。';

  @override
  String get notifSoundMore => '其他文件…';

  @override
  String get notifSoundChange => '更改';

  @override
  String get workoutNoteAdd => '置顶备注：座椅、握法、器械…';

  @override
  String get autoProgressSetting => '自动渐进';

  @override
  String get autoProgressRowHint => '它为下次给出的建议';

  @override
  String get autoProgressOff => '关闭';

  @override
  String get autoProgressWeight => '加重量';

  @override
  String get autoProgressReps => '加次数';

  @override
  String get autoProgressHint =>
      '开始训练时，GymMane 会为每个动作填好下一步。选“加次数”时，每组每次加一次，加到 12 次后加重量，再从 8 次重新开始。每个动作仍可在它自己的页面里调整。';

  @override
  String get noteFolders => '文件夹';

  @override
  String get noteFolderNew => '新文件夹';

  @override
  String get noteFolderEdit => '编辑文件夹';

  @override
  String get noteFolderName => '文件夹名称';

  @override
  String get noteFolderLabel => '文件夹';

  @override
  String get noteFolderNone => '不放入文件夹';

  @override
  String get noteFolderDelete => '删除文件夹？';

  @override
  String get noteFolderDeleteBody => '笔记都会保留，只是移出这个文件夹。';

  @override
  String get foodArchivedToast => '食物已归档';

  @override
  String get planArchivedToast => '计划已归档';

  @override
  String get suppArchivedToast => '补剂已归档';

  @override
  String get voiceSetting => '训练语音';

  @override
  String get voiceSettingHint => '用手机的语音播报下一组，并为休息结束倒数';

  @override
  String get voiceHello => '语音已开启';

  @override
  String voiceRest(String time) {
    return '休息 $time。';
  }

  @override
  String voiceNext(String name, String load) {
    return '下一个：$name，$load。';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$weight 做 $reps 次';
  }

  @override
  String voiceReps(int reps) {
    return '$reps 次';
  }

  @override
  String get voiceGo => '开始！';

  @override
  String get deloadSetting => '减量周';

  @override
  String get deloadOff => '从不';

  @override
  String deloadEvery(int weeks) {
    return '每 $weeks 周';
  }

  @override
  String get deloadHint => '每隔几周安排轻松一周来恢复：组数减半，重量减 10 %。这一周不计入渐进。';

  @override
  String get deloadRowHint => '每隔几周轻松一周';

  @override
  String get deloadNow => '减量周';

  @override
  String get deloadNowHint => '今天组数减半，重量减 10 %';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks 周后',
      one: '下周',
      zero: '本周',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => '照常训练';

  @override
  String get voiceSheetTitle => '语音如何工作';

  @override
  String get voicePointRest => '勾选一组后，它会告诉你休息时间和接下来做什么。';

  @override
  String get voicePointCount => '休息快结束时它会数 3、2、1，叫你回来。';

  @override
  String get voicePointPhone => '它使用手机的语音，在你的音乐上方播放。';

  @override
  String get voiceTry => '试听语音';

  @override
  String get voiceNoEngine => '你的手机没有开启语音引擎。';

  @override
  String get voiceNoLang => '缺少你所用语言的语音。请在手机的语音设置里下载。';

  @override
  String get voiceOpenSettings => '语音设置';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分钟',
    );
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 秒',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnd => '';

  @override
  String get repRecordsTitle => '各次数的最佳重量';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '粒胶囊');
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '片');
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '勺');
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '滴');
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '份');
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'IU';

  @override
  String get suppLeft => '余量';

  @override
  String get suppLeftHint => '可选';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '还够 $n 天',
    );
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 天');
    return '$_temp0';
  }

  @override
  String get suppRanOut => '已用完';

  @override
  String get lightSession => '轻量训练';

  @override
  String get lightSessionHint => '会保存到历史和统计里，但不会改变你接下来的目标。';

  @override
  String get lightSessionNote => '不计入渐进';

  @override
  String get lightSessionOff => '关闭';

  @override
  String get eachSideRepsHint => '左右两侧的次数分开记录。渐进以较弱的一侧为准。';

  @override
  String get repsLeftCol => '次数 左';

  @override
  String get repsRightCol => '次数 右';

  @override
  String get repsLeftTitle => '左侧次数';

  @override
  String get repsRightTitle => '右侧次数';

  @override
  String sidesReps(int l, int r) {
    return '左$l 右$r';
  }

  @override
  String get progSchemeTitle => '重量渐进';

  @override
  String get groupMoveUp => '组合上移';

  @override
  String get groupMoveDown => '组合下移';

  @override
  String get mealAiRow => '问问 AI';

  @override
  String get mealAiRowHint => '复制请求，粘贴回答';

  @override
  String get mealAiTitle => '用 AI 安排饮食';

  @override
  String get mealAiSubtitle => '适用于任何聊天机器人。应用始终离线。';

  @override
  String get mealAiStepAsk => '提问';

  @override
  String get mealAiStepPaste => '粘贴';

  @override
  String get mealAiWholeDay => '一整天';

  @override
  String get mealAiTarget => '目标';

  @override
  String mealAiLeft(String kcal, int protein) {
    return '今天你还剩 $kcal 和 $protein g 蛋白质';
  }

  @override
  String get mealAiStyle => '你的口味';

  @override
  String get mealAiTagProtein => '高蛋白';

  @override
  String get mealAiTagVeggie => '素食';

  @override
  String get mealAiTagVegan => '纯素';

  @override
  String get mealAiTagNoGluten => '无麸质';

  @override
  String get mealAiTagNoLactose => '无乳糖';

  @override
  String get mealAiTagQuick => '快手';

  @override
  String get mealAiTagNoCook => '免烹饪';

  @override
  String get mealAiTagCheap => '省钱';

  @override
  String get mealAiNotesHint => '家里有… 我不喜欢… 过敏…';

  @override
  String get mealAiOptions => '方案';

  @override
  String get mealAiCopy => '复制请求';

  @override
  String get mealAiCopied => '请求已复制';

  @override
  String get mealAiCopiedHint => '粘贴到你的 AI 里，拿着回答回到这里';

  @override
  String get mealAiShowText => '查看请求';

  @override
  String get mealAiHideText => '隐藏请求';

  @override
  String get mealAiPasteHint => '把 AI 的回答粘贴到这里';

  @override
  String get mealAiReview => '检查回答';

  @override
  String get mealAiUnreadable => '我在这段文字里没找到任何食物';

  @override
  String get mealAiUnreadableHint => '请 AI 只发送 JSON，放在一个代码块里，并使用请求中的格式。';

  @override
  String get mealAiCopyFix => '复制这句话';

  @override
  String mealAiOption(int n) {
    return '方案 $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return '添加到$meal';
  }

  @override
  String get mealAiAddDay => '添加到今天';

  @override
  String get mealAiAddPick => '添加';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已添加 $n 种食物',
    );
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => '保存为食谱';

  @override
  String get mealAiSavePlan => '保存为计划';

  @override
  String get mealAiRecipeSaved => '食谱已保存';

  @override
  String get mealAiPlanSaved => '计划已保存';

  @override
  String get mealAiFlagEstimated => 'AI 估算';

  @override
  String get mealAiFlagAdjusted => '已按宏量营养素修正热量';

  @override
  String get mealAiFlagDoubtful => '数字对不上，请检查';

  @override
  String get mealAiFlagNoValues => '没有营养数值';

  @override
  String get mealAiFlagNoAmount => '没有给出分量';

  @override
  String get mealAiTruncated => '回答似乎被截断了。我保留了完整的食物。';

  @override
  String get mealAiAmount => '分量';

  @override
  String mealAiTargetLine(String kcal) {
    return '目标 $kcal';
  }

  @override
  String get mealAiNothingChosen => '至少打开一种食物';

  @override
  String get cholesterolLabel => '胆固醇';

  @override
  String get mealAiFlagMatched => '和你保存的食物相同';

  @override
  String get mealAiNotSame => '不一样';

  @override
  String get homeOrderRow => '板块顺序';

  @override
  String get homeOrderHint => '长按并拖动，调整首页的顺序。';

  @override
  String get homeOrderFolders => '快捷入口';

  @override
  String get equipNew => '新建';

  @override
  String get equipNewTitle => '新器材';

  @override
  String get equipNewHint => '例如：举重腰带';

  @override
  String get homeOrderWeekdays => '本周打卡';

  @override
  String get repsMaxTitle => '次数上限';

  @override
  String get repsRangeHint => '长按次数可设置范围，例如 8-12。';

  @override
  String get repsRangeClear => '移除范围';

  @override
  String get noteLinksLabel => '链接';

  @override
  String get noteLinkAdd => '添加链接';

  @override
  String get noteLinkEdit => '编辑链接';

  @override
  String get noteLinkNameHint => '名称';

  @override
  String get noteLinkUrlHint => '网址';

  @override
  String get noteLinkInvalid => '这个网址看起来不对';

  @override
  String get changeRest => '动作间休息';

  @override
  String get changeRestHint => '最后一组之后，下一个动作之前';

  @override
  String get notifSuppTake => '已吃';

  @override
  String get sideRest => '左右侧之间休息';

  @override
  String get sideRestHint => '单侧动作：第一个 ✓ 结束一侧';

  @override
  String get gfxCompat => '兼容图形';

  @override
  String get gfxCompatHint => '适用于文字显示错乱的手机。模糊保留，部分效果会简化';

  @override
  String get gfxRestartTitle => '重启 GymMane？';

  @override
  String get gfxRestartBody => '它会关闭再打开，以改变绘制屏幕的方式。你保存的内容都不会丢失。';

  @override
  String get gfxRestart => '重启';

  @override
  String get webSynced => '已同步另一台设备的更改';

  @override
  String get webSyncedPhone => '手机上的更改已同步';

  @override
  String get webWelcomeBlurb => '所有内容都留在你自己的服务器上。没有账号，没有云，不用付费。';

  @override
  String get webOwnServer => '你的服务器，你说了算';

  @override
  String get webOwnServerWhy => '没有账号，也没有第三方云。你的数据就在你运行它的地方。';

  @override
  String get webServerSaved => '已保存到你的服务器';

  @override
  String get webServerOffline => '无法连接到你的服务器';

  @override
  String get webServerLocal => '已保存在此浏览器';

  @override
  String get webServerTitle => '你的服务器';

  @override
  String webPhoneLast(String date) {
    return '手机的最近备份：$date';
  }

  @override
  String get webPhoneNone => '还没有来自手机的备份';

  @override
  String get webPhoneScan => '从手机获取';

  @override
  String get webPhoneExport => '发送到手机';

  @override
  String get webPhoneExportDone => '已放入共享文件夹。手机同步时会取走';

  @override
  String get webPhoneImported => '手机上的更改已同步';

  @override
  String get webPhoneNothing => '手机没有新内容';

  @override
  String get webPhoneHow =>
      '在手机上把自动备份打开到一个用 Syncthing 同步的文件夹。服务器和手机会自动取回对方的更改，合并时绝不会删除任何东西。';

  @override
  String get webPhoneGuide => '如何设置';

  @override
  String get webSignOut => '退出登录';

  @override
  String get wearSyncTitle => '手机';

  @override
  String get wearSyncNever => '尚未同步';

  @override
  String wearSyncLast(String when) {
    return '已于 $when 同步';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 次训练等待发送到手机',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => '立即同步';

  @override
  String get wearSyncHow => '在手机上开启 设置 › Wear OS 手表，并在两边都打开 GymMane。';

  @override
  String get routinesOrder => '调整训练计划顺序';

  @override
  String get routinesOrderHint => '拖动以更改显示顺序。';

  @override
  String get webPhoneOff => '这台服务器关闭了手机同步';

  @override
  String get toolGroupBody => '身体';

  @override
  String get toolNameProtein => '蛋白质';

  @override
  String get toolTitleProtein => '每日蛋白质';

  @override
  String get toolDescProtein => '每天该吃多少蛋白质';

  @override
  String get toolHintProtein => '每天的克数，分到各餐';

  @override
  String get proteinGoalLabel => '目标';

  @override
  String get proteinExplain =>
      '基于大多数研究对训练人群一致认可的范围：减重时多吃一些，以保住肌肉。超过也很安全，只是额外收益不大。';

  @override
  String get toolNameWater => '饮水';

  @override
  String get toolTitleWater => '每日饮水';

  @override
  String get toolDescWater => '每天该喝多少';

  @override
  String get toolHintWater => '每天的升数，包含食物';

  @override
  String get waterTrainingLabel => '每天训练时长';

  @override
  String get waterExplain => '每公斤体重约 35 ml，每训练一分钟再多喝一点。天热时多喝。';

  @override
  String get autoBackupSync => '立即同步';

  @override
  String get autoBackupMerged => '其他设备上的更改已同步';

  @override
  String get autoBackupShareHint =>
      'Share this folder with Syncthing and each device brings in what the others leave here.';

  @override
  String get autoBackupKeepSync => 'Keep devices in sync';

  @override
  String get autoBackupKeepSyncHint =>
      'Saves after each change and checks the folder every few minutes';

  @override
  String get webPhoneFolder => '共享文件夹';

  @override
  String get webPhoneFolderHow =>
      '在安装服务器时选定。要更改，请在服务器的 .env 文件中设置 GYMMANE_SYNC 并重启。';

  @override
  String get webPhoneOffHow => '要开启，请从服务器的 .env 文件中删除 GYMMANE_SYNC=off 并重启。';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已同步 $n 台手机',
      zero: '还没有手机同步过',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return '无法读取文件夹：$error';
  }

  @override
  String get duplicateExercise => '复制';

  @override
  String exerciseCopyName(String name) {
    return '$name（副本）';
  }

  @override
  String get foodAiRow => 'Fill in with an AI';

  @override
  String get foodAiRowHint => 'From a label, a screenshot or a link';

  @override
  String get foodAiTitle => 'Food with AI';

  @override
  String get foodAiHow =>
      'Copy the request and paste it into any chatbot together with a photo of the nutrition label, a screenshot of the product or a link to it. Then paste its answer here.';

  @override
  String get foodAiCheck =>
      'The form fills itself in. Check the values against the label before saving.';

  @override
  String get foodAiFill => 'Fill in the food';

  @override
  String get foodAiFilled => 'Food filled in';

  @override
  String get foodAiFilledHint => 'Check the values before saving';

  @override
  String get fastAdd => 'Add a past fast';

  @override
  String get fastAddTitle => 'Add a fast';

  @override
  String get fastEditTitle => 'Edit fast';

  @override
  String get fastStartRow => 'Start';

  @override
  String get fastEndRow => 'End';

  @override
  String get fastEndedAt => 'When did you end it?';

  @override
  String fastLasted(String time) {
    return 'Lasted $time';
  }

  @override
  String get fastErrFuture => 'The end can\'t be later than now';

  @override
  String get fastErrOrder => 'The end has to come after the start';

  @override
  String get fastErrShort => 'A fast lasts at least 10 minutes';

  @override
  String get fastErrOverlap => 'It overlaps another fast';

  @override
  String get fastSaved => 'Fast saved';

  @override
  String get fastAdjust => 'Adjust';

  @override
  String get keepCounting => '继续计时';

  @override
  String get keepCountingHint => '到时间会响，一直走到你停下';

  @override
  String get holdOvertime => '超时';

  @override
  String get pairSetting => '一对哑铃';

  @override
  String get pairSettingHint => '记录一只的重量，训练量按两只算。';

  @override
  String get helpCommon => '常见问题';

  @override
  String get helpQuestions => '问题';

  @override
  String get helpNoResults => '没有匹配的内容，换个词试试';

  @override
  String get helpLbQ => '可以只给一个动作用 lb 吗？';

  @override
  String helpLbA(String option) {
    return '可以。训练时打开该动作的 ⋯ 菜单，选择“$option”。';
  }

  @override
  String get helpSupersetQ => '怎么做超级组？';

  @override
  String get helpSupersetA => '在训练计划编辑器里，点两个动作之间的链接把它们连起来。';

  @override
  String get helpRangeQ => '怎么设置 8-12 这样的次数范围？';

  @override
  String get helpRangeA => '在训练计划编辑器里长按次数。';

  @override
  String get helpRestQ => '每个动作可以有自己的休息时间吗？';

  @override
  String helpRestA(String settings, String rest, String section) {
    return '可以：打开动作 › $settings › $rest。默认休息在 设置 › $section。';
  }

  @override
  String get helpSidesQ => '怎么分开记录左右两边？';

  @override
  String helpSidesA(String settings, String sides) {
    return '打开动作 › $settings › $sides。';
  }

  @override
  String get helpPairQ => '哑铃：记一只还是两只？';

  @override
  String helpPairA(String pair) {
    return '记一只。在动作设置里开启“$pair”，训练量会按两只算。';
  }

  @override
  String get helpKeepQ => '计时组可以超过设定时间吗？';

  @override
  String helpKeepA(String keep) {
    return '可以：在动作设置里开启“$keep”。到时间会响，并继续计时直到你停下。';
  }

  @override
  String get helpDayOffQ => '怎么标记休息日、生病或出行的日子？';

  @override
  String get helpDayOffA => '在首页长按本周里的那一天。连续记录和提醒都不会受影响。';

  @override
  String get helpImportQ => '能从 Hevy、Strong 或其他应用导入训练吗？';

  @override
  String helpImportA(String section, String row) {
    return '可以：设置 › $section › $row。还能读取 FitNotes、Fitbod、JEFIT、StrongLifts、Liftosaur 和 Lyfta。';
  }

  @override
  String get helpPhoneQ => '怎么把数据搬到新手机？';

  @override
  String helpPhoneA(String section, String import) {
    return '在 设置 › $section 导出一份副本，在新手机上用“$import”打开。';
  }

  @override
  String get helpSlowQ => '应用在我的手机上很卡';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return '设置 › $section › $perf › $lite。会关掉最耗性能的模糊效果。';
  }

  @override
  String get helpStreakQ => 'Why did my streak break?';

  @override
  String helpStreakA(String section, String row) {
    return 'With a weekly plan, a planned day without a workout breaks it. Mark the day off with a long press on Home, or turn on Settings › $section › $row so only your weekly goal counts.';
  }

  @override
  String get helpPlatesQ => '杠铃上要放几片杠铃片？';

  @override
  String helpPlatesA(String tool, String places) {
    return '用工具里的“$tool”。你健身房的杠铃片和杠铃在“$places”里设置。';
  }

  @override
  String get helpRaceQ => '怎么和上次训练比较？';

  @override
  String helpRaceA(String race) {
    return '训练时点顶部的胶囊：“$race”。';
  }

  @override
  String get helpFastQ => '我忘了结束断食';

  @override
  String helpFastA(String adjust) {
    return '结束它并点通知上的“$adjust”，或在断食面板里点那次断食来修改时间。';
  }

  @override
  String get helpGo => '带我去';

  @override
  String get helpHomeOrderQ => '可以调整首页的顺序吗？';

  @override
  String helpHomeOrderA(String section, String row) {
    return '可以：设置 › $section › “$row”。按住拖动各个板块，或关掉不用的。';
  }

  @override
  String get helpCustomQ => '可以创建自己的动作吗？';

  @override
  String helpCustomA(String button) {
    return '可以：在动作里点“$button”。选好名称、肌肉和器械，用起来和其他动作一样。';
  }

  @override
  String get helpWarmupQ => '应用能帮我加热身组吗？';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return '可以：打开动作 › $settings › “$warm”。想手动算，用工具里的“$tool”。';
  }

  @override
  String get helpPassQ => '能把健身房会员卡放进应用吗？';

  @override
  String helpPassA(String row, String section) {
    return '可以：设置 › $section 里的“$row”。会显示门口扫描用的条形码或二维码。';
  }

  @override
  String get helpStepsQ => '为什么看不到我的步数？';

  @override
  String helpStepsA(String row, String section) {
    return '步数来自 Health Connect，Android 14 及以上自带。较旧的手机上没有。如果你有，在 设置 › $section 里开启“$row”。';
  }

  @override
  String get helpNfcQ => '能用手机碰一下开始训练吗？';

  @override
  String helpNfcA(String row, String section) {
    return '可以，用 NFC 贴纸：设置 › $section 里的“$row”。贴在健身房，碰一下就打开今天的训练。';
  }

  @override
  String get helpCleanQ => '怎么让营养页面更简洁？';

  @override
  String helpCleanA(String button) {
    return '在营养页面点顶部的滑块按钮（“$button”），关掉你不记录的项目。';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return '也练到 $muscles';
  }

  @override
  String get wearSyncAllow => '允许蓝牙';

  @override
  String get wearSyncSearching => '正在寻找手机…';

  @override
  String get wearSyncNotFound => '未找到手机';

  @override
  String get wearSyncBluetoothOff => '蓝牙已关闭';

  @override
  String get watchRow => 'Wear OS 手表';

  @override
  String get watchTitle => 'Wear OS 手表';

  @override
  String get watchSubtitle => '训练计划戴在手腕上，训练记录回到手机里';

  @override
  String get watchPoint1 => '在手表上安装 GymMane';

  @override
  String get watchPoint1Body => '和手机上是同一个应用。点击查看安装指南。';

  @override
  String get watchPoint2 => '在两边都打开 GymMane';

  @override
  String get watchPoint2Body => '它们通过手机和手表之间已有的蓝牙自动同步。无需联网。';

  @override
  String get watchPoint3 => '用手表训练';

  @override
  String get watchPoint3Body => '你在手表上的训练，会在下次两边都打开时传到手机。';

  @override
  String get watchUse => '与手表同步';

  @override
  String get watchUseHint => '有手表才需要。会请求蓝牙权限';

  @override
  String get watchTurnOnBluetooth => '打开蓝牙';

  @override
  String get watchSyncNow => '立即同步';

  @override
  String get watchSearching => '正在寻找手表…';

  @override
  String get watchSearchingHint => '如果还没打开，请在手表上打开 GymMane。';

  @override
  String get watchBluetoothOff => '蓝牙已关闭。';

  @override
  String get watchNotFound => '未找到手表。请在手表上打开 GymMane 后重试。';

  @override
  String get watchNever => '尚未同步。';

  @override
  String watchLast(String when) {
    return '已于 $when 同步。';
  }

  @override
  String watchLastWith(String name, String when) {
    return '已于 $when 与 $name 同步。';
  }

  @override
  String get watchTip => '测试版：还没在所有手表上试过。如有问题，请在 GitHub 上告诉我们。';

  @override
  String get mineralsTracker => 'Iron and potassium';

  @override
  String get ironLabel => 'Iron';

  @override
  String get potassiumLabel => 'Potassium';

  @override
  String mineralsCoverage(int known, int total) {
    return '$known of $total foods today have iron and potassium';
  }

  @override
  String get mineralsHint =>
      'Few foods in the list come with iron and potassium, so the total only counts the ones that do. Add them to your own foods or with the AI.';

  @override
  String get qsRow => '快捷设置磁贴';

  @override
  String get qsRowHint => '从顶部面板打开今天的训练或健身房会员卡';

  @override
  String get qsTitle => '快捷设置磁贴';

  @override
  String get qsSubtitle => '下拉快捷设置，一点就到，不用找应用';

  @override
  String get qsToday => '今天的训练';

  @override
  String get qsTodayHint => '和 NFC 贴纸一样：打开今天的安排';

  @override
  String get qsPass => '健身房会员卡';

  @override
  String qsPassHint(String name) {
    return '打开 $name，方便在门口刷卡';
  }

  @override
  String get qsPassNone => '请先添加健身房会员卡';

  @override
  String get qsRest => '休息日';

  @override
  String get qsAdd => '添加';

  @override
  String get qsAdded => '已添加';

  @override
  String get qsManual => '下拉快捷设置，点铅笔，把 GymMane 磁贴拖到你的磁贴里。';

  @override
  String get qsPassUse => '从快捷设置打开';

  @override
  String get qsPassUseHint => '快捷设置磁贴会打开这张卡';

  @override
  String get measureAbdomen => '腹围';

  @override
  String get bfNeckBelow => '颈围（喉结下方）';

  @override
  String get bfAbdomen => '腹围（肚脐高度）';

  @override
  String get bfWaistNarrow => '腰围（最细处）';

  @override
  String get bfHipWide => '臀围（最宽处）';

  @override
  String get measureBp => '血压';

  @override
  String get measureLeft => '左';

  @override
  String get measureRight => '右';

  @override
  String get measureLeftShort => '左';

  @override
  String get measureRightShort => '右';

  @override
  String get measureOneValue => '单个数值';

  @override
  String get measureNoteHint => '备注（可选）';

  @override
  String get bpHigh => '收缩压';

  @override
  String get bpLow => '舒张压';

  @override
  String get bpPulse => '脉搏';

  @override
  String get bpPulseAdd => '+ 脉搏';

  @override
  String get autoHold => '计时组连续进行';

  @override
  String get autoHoldHint => '休息结束后，下一个计时组自动开始';

  @override
  String get recoveryTitle => '恢复';

  @override
  String get recoverySettingHint => '桑拿、冷水和呼吸，与力量训练分开';

  @override
  String get recoveryKindSauna => '桑拿';

  @override
  String get recoveryKindCold => '冷水浴';

  @override
  String get recoveryKindContrast => '冷热交替';

  @override
  String get recoveryKindBreath => '呼吸';

  @override
  String get recoveryDescSauna => '时间、温度和轮数';

  @override
  String get recoveryDescCold => '冰浴或冷水淋浴';

  @override
  String get recoveryDescContrast => '冷热交替，一轮接一轮';

  @override
  String get recoveryDescBreath => '有引导，让一切慢下来';

  @override
  String get recoveryThisWeek => '本周';

  @override
  String get recoveryHeat => '热';

  @override
  String get recoveryCold => '冷';

  @override
  String get recoveryLog => '记录';

  @override
  String get recoveryRecent => '最近';

  @override
  String get recoveryEmpty => '还没有记录。记录一次桑拿、冷水浴或几分钟呼吸练习：它与训练分开保存。';

  @override
  String get recoveryMinutes => '分钟';

  @override
  String get recoveryTemp => '温度';

  @override
  String get recoveryRounds => '轮数';

  @override
  String get recoveryAdd => '添加';

  @override
  String get recoveryNoteHint => '感觉如何？（可选）';

  @override
  String get recoveryTooShort => 'Under 10 seconds, so it wasn\'t saved';

  @override
  String get recoveryTimer => '计时';

  @override
  String get recoveryTimerStop => '停止';

  @override
  String get recoveryDeleteTitle => '删除这条记录？';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 轮',
      one: '1 轮',
    );
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return '本周 $min 分钟';
  }

  @override
  String get breathIn => '吸气';

  @override
  String get breathHold => '屏住';

  @override
  String get breathOut => '呼气';

  @override
  String get breathRest => '休息';

  @override
  String get breathBox => '方块';

  @override
  String get breathRelax => '放松';

  @override
  String get breathEven => '均匀';

  @override
  String get breathStart => '开始';

  @override
  String get breathAgain => '再来';

  @override
  String get breathDone => '完成';

  @override
  String get mealAiNoData => 'The AI answered in words, with no data';

  @override
  String get mealAiNoDataHint =>
      'Paste the whole request again. Some assistants refuse when they can’t see the photo or the meal isn’t clear: describe it in one sentence.';

  @override
  String get mealAiCutOff => 'The answer got cut off';

  @override
  String get mealAiCutOffHint =>
      'Ask it to send the rest, or to answer with fewer foods.';

  @override
  String get recoveryGoal => '目标';

  @override
  String get recoveryRest => '休息';

  @override
  String get recoveryStart => '开始计时';

  @override
  String get recoveryJustLog => '不计时直接记录';

  @override
  String get recoveryWhen => 'When';

  @override
  String get recoveryWhenHelp => 'When was the session?';

  @override
  String get recoveryErrFuture => 'That time hasn\'t come yet';

  @override
  String recoveryRoundOf(int n, int total) {
    return '第 $n 轮，共 $total 轮';
  }

  @override
  String get recoveryPause => '暂停';

  @override
  String get recoveryResume => '继续';

  @override
  String get recoveryNext => '下一步';

  @override
  String get recoveryFinish => '结束';

  @override
  String get recoveryOvertime => '超时';

  @override
  String get recoveryFeel => '感觉如何？';

  @override
  String get recoveryFeelLow => '更差';

  @override
  String get recoveryFeelHigh => '更好';

  @override
  String get recoveryGoalHeat => '热的目标（每周分钟）';

  @override
  String get recoveryGoalCold => '冷的目标（每周分钟）';

  @override
  String recoveryOfGoal(int min) {
    return '本周目标 $min 分钟';
  }

  @override
  String recoveryBestCold(String time) {
    return '最长冷水：$time';
  }

  @override
  String recoveryBestHold(String time) {
    return '最长屏息：$time';
  }

  @override
  String get recoveryReadyAll => 'Ready for anything';

  @override
  String get recoveryReadyMost => 'Ready for almost anything';

  @override
  String get recoveryReadyEasy => 'Take it easy today';

  @override
  String recoveryGoalDone(int done, int goal) {
    return '$done of $goal min';
  }

  @override
  String get recoveryCalm => 'Slow down';

  @override
  String get recoveryMobility => '灵活性与拉伸';

  @override
  String get recoveryMobilityHint => '在动作库中打开拉伸';

  @override
  String get recoveryTipTitle => '开始之前';

  @override
  String get recoveryTipBody => '多喝水，感到头晕就出来，不要独自进行高强度冷水。如果有心脏或血压问题，请先咨询医生。';

  @override
  String get recoveryTipOk => '知道了';

  @override
  String get breathRetention => '屏息';

  @override
  String breathRetentionHow(int breaths, int rounds) {
    return '深呼吸 $breaths 次，然后呼气并在舒适的范围内屏住。$rounds 轮。';
  }

  @override
  String get breathRetentionSafe => '坐着或躺着进行，绝不要在水中或开车时进行。';

  @override
  String get breathFast => '深呼吸';

  @override
  String get breathHoldOut => '呼气并屏住';

  @override
  String get breathRelease => '呼吸';

  @override
  String get breathRecover => '吸气并屏住';

  @override
  String get bodyLoadSetting => '计入体重';

  @override
  String get bodyLoadSettingHint => '训练量使用你当天的体重加上额外负重（辅助动作减去辅助）。纪录仍按额外负重计算。';

  @override
  String get lengthUnitsLabel => '身体围度';

  @override
  String get workoutFullView => '完整视图';

  @override
  String routineRepeatTag(int n, int total) {
    return '第 $n 块，共 $total 块';
  }

  @override
  String get routineAddAgain => '再次添加';

  @override
  String get routineAddAgainHint => '在本次训练稍后再做一次，有自己的组';

  @override
  String get routineAddedAgain => '已再次添加到末尾';

  @override
  String get routineAddedAgainHint => '拖到你做它的位置';

  @override
  String get restGlowSetting => '休息结束时亮光';

  @override
  String get restGlowHint => '休息结束时屏幕边缘会发光，即使听不到提示音也能注意到';

  @override
  String bodyweightRatio(String x) {
    return '你的预估 1RM 是体重的 $x×';
  }

  @override
  String get healthAddReading => '添加读数';

  @override
  String get healthFromYours => '来自 Health Connect 和你自己的读数 · 最近 30 天';

  @override
  String get reportKindSummary => '概览';

  @override
  String get reportKindSummaryHint => '一眼看清这段时间：总计、纪录和平均值';

  @override
  String get reportKindTraining => '训练';

  @override
  String get reportKindTrainingHint => '给教练：每次训练及其组数、RPE 和备注';

  @override
  String get reportKindNutrition => '营养';

  @override
  String get reportKindNutritionHint => '给营养师：目标、每日总计和每一餐';

  @override
  String get reportKindFull => '全部';

  @override
  String get reportKindFullHint => '训练、营养、身体和健康，逐日记录';

  @override
  String get reportKindFullNoFoodHint => '训练、身体和健康，逐日记录';

  @override
  String get reportKickerTraining => '详细训练报告';

  @override
  String get reportKickerNutrition => '营养报告';

  @override
  String get reportKickerFull => '完整报告';

  @override
  String get reportWorkoutLog => '训练日志';

  @override
  String get reportFoodLog => '饮食日志';

  @override
  String get reportDayByDay => '逐日';

  @override
  String get reportGoalsLabel => '每日目标';

  @override
  String get reportGoalsRest => '休息日目标';

  @override
  String get reportKcalOnTarget => '热量在目标 10 % 以内的天数';

  @override
  String get reportProteinMet => '达到蛋白质目标的天数';

  @override
  String get reportDailyTotals => '每日总计';

  @override
  String get reportDateCol => '日期';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 次读数',
      one: '1 次读数',
    );
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => '健康 · 每日平均';

  @override
  String get reportBodyHealth => '身体与健康';

  @override
  String get reportCopyMarkdown => '复制为 Markdown';

  @override
  String reportDetailCap(int n) {
    return '详细报告最多涵盖 $n 天，截至你选择的最后一天。';
  }

  @override
  String get nutritionCopyDay => '复制这一天';

  @override
  String get nutritionCopyFood => '仅饮食';

  @override
  String get nutritionCopyFoodHint => '餐次、食物、热量和宏量营养素';

  @override
  String get nutritionCopyAll => '整天';

  @override
  String get nutritionCopyAllHint => '还包括训练、体重和健康数据';

  @override
  String get routineGroupHint => '分组是整理训练计划的文件夹。动作仍保留在计划中。';

  @override
  String get ramadanSuhoor => 'Suhoor';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanMode => 'Ramadan mode';

  @override
  String get ramadanModeHint =>
      'Fast from suhoor to iftar every day, count your fasts and the days to make up. Breakfast and dinner become Suhoor and Iftar.';

  @override
  String get ramadanTimesHint =>
      'Use your city\'s times and adjust them every few days.';

  @override
  String ramadanDay(int n) {
    return 'Ramadan · day $n';
  }

  @override
  String get ramadanUntilIftar => 'Until iftar';

  @override
  String get ramadanEatWindow => 'You can eat';

  @override
  String ramadanIftarAt(String time) {
    return 'Iftar at $time';
  }

  @override
  String ramadanSuhoorUntil(String time) {
    return 'Suhoor until $time';
  }

  @override
  String get ramadanSkippedToday => 'Not fasting today';

  @override
  String get ramadanSkippedHint => 'It counts as a day to make up';

  @override
  String ramadanFasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n fasts',
      one: '1 fast',
    );
    return '$_temp0';
  }

  @override
  String ramadanOwed(int n) {
    return '$n to make up';
  }

  @override
  String get ramadanSkip => 'Not fasting today';

  @override
  String get ramadanSkipUndo => 'Fasting today';

  @override
  String get ramadanRestart => 'Start a new Ramadan';

  @override
  String get ramadanRestartBody =>
      'Your fasts and days to make up go back to zero.';

  @override
  String get trendFullView => '完整视图';

  @override
  String get trendTop => '最重的一组';

  @override
  String get trendTopAssisted => '辅助最少';

  @override
  String get trendReps => '次数最多';

  @override
  String get trendVolume => '训练量';

  @override
  String get trendTotalReps => '总次数';

  @override
  String get trendSlope => '趋势';

  @override
  String get trendFlat => '平稳';

  @override
  String trendUpMonth(String v) {
    return '每月约增加 $v';
  }

  @override
  String trendDownMonth(String v) {
    return '每月约减少 $v';
  }

  @override
  String trendUpWeek(String v) {
    return '每周约增加 $v';
  }

  @override
  String trendDownWeek(String v) {
    return '每周约减少 $v';
  }

  @override
  String get trendFlatLine => '这段时间保持平稳';

  @override
  String trendPerMonth(String v) {
    return '$v/月';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/周';
  }

  @override
  String get trendLineHint => '虚线是你的趋势。在图表上滑动可查看每一天。';

  @override
  String get trendNeedMore => '在这段时间再多记录几次才能看到趋势。';

  @override
  String get muscleGoalsHint => '你希望每块肌肉做多少个高强度组。先为所有肌肉选一个等级，再逐个微调。';

  @override
  String get muscleGoalsAll => '所有肌肉';

  @override
  String get muscleLevelKeep => '维持';

  @override
  String get muscleLevelLight => '轻量';

  @override
  String get muscleLevelStandard => '标准';

  @override
  String get muscleLevelHigh => '较高';

  @override
  String get muscleLevelMax => '很高';

  @override
  String get muscleGoalsWeek => '每周';

  @override
  String get muscleGoalsMonth => '每月';

  @override
  String get muscleGoalOff => '不练';

  @override
  String get muscleGoalReset => '与全部相同';

  @override
  String get muscleGoalsEdit => '目标';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$done/$goal';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$total 块肌肉中 $n 块达标';
  }

  @override
  String get addMusclesWidget => '添加各肌肉组数小组件';

  @override
  String get widgetHintMuscles => '本周每块肌肉的组数，以列表显示';

  @override
  String get bodyShareSetting => '体重占比';

  @override
  String get bodyShareHint => '你移动了多少体重。俯卧撑约 65 %，引体向上和深蹲 100 %。';

  @override
  String bodyShareCustom(int percent) {
    return '自定义值 · 点按恢复为 $percent %';
  }

  @override
  String get recoveryAdjust => '调整';

  @override
  String get recoverySpeedTitle => '你的恢复';

  @override
  String get recoverySpeedHint => '如果图上显示肌肉已恢复但仍然酸痛，请选择慢。';

  @override
  String get recoverySpeedLabel => '你恢复得多快';

  @override
  String get recoverySpeedFast => '快';

  @override
  String get recoverySpeedNormal => '正常';

  @override
  String get recoverySpeedSlow => '慢';

  @override
  String get recoveryHowItWorks =>
      '它会计算每组的次数、这组对你有多重（与你该动作的最佳成绩相比）以及你记录的用力程度：做到力竭的一组比保留 3 次余力的一组更累，长时间的训练也需要更久才能恢复。';

  @override
  String get trendChange => '这段时间的变化';

  @override
  String get trendCount => '记录数';

  @override
  String get trendLow => '最低';

  @override
  String get dayTapHint => '点按动作或时间即可修改。';

  @override
  String get forgotEndTitle => '忘记结束了？';

  @override
  String forgotEndBody(String time) {
    return '你的最后一组在 $time。如果你在那时就停了，请在那个时间结束训练，这样时长才正确。';
  }

  @override
  String forgotEndAction(String time) {
    return '在 $time 结束';
  }

  @override
  String get suppProgressTitle => 'Supplement streak';

  @override
  String get suppProgressAll => 'All supplements';

  @override
  String get suppStreakNow => 'Streak';

  @override
  String get suppStreakBest => 'Best streak';

  @override
  String get suppThisMonth => 'This month';

  @override
  String suppDaysN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get suppLegendAll => 'All taken';

  @override
  String get suppLegendSome => 'Some';

  @override
  String get suppLegendNone => 'Missed';

  @override
  String get suppEachOne => 'Each one, last 30 days';

  @override
  String get suppSince => 'Taking it since';

  @override
  String get suppTotalTakes => 'Times taken';

  @override
  String get suppLast30 => 'Last 30 days';

  @override
  String get suppNotDueYet => 'Nothing due yet';

  @override
  String get scanRow => 'Scan a barcode';

  @override
  String get scanRowHint => 'With GymMane Scanner';

  @override
  String get scannerTitle => 'GymMane Scanner';

  @override
  String get scannerKicker => 'Community app · not part of GymMane';

  @override
  String get scannerBody =>
      'Scan a barcode and it sends you the food, ready to check.';

  @override
  String get scannerBody2 =>
      'It looks products up online, so it lives in its own app.';

  @override
  String get scannerGet => 'Get GymMane Scanner';

  @override
  String get routeDistanceCaps => 'DISTANCE';

  @override
  String get routeSplits => 'Splits';

  @override
  String get routePaceCaps => 'PACE';

  @override
  String get routeLabel => 'Route';

  @override
  String get routeMoving => 'Moving time';

  @override
  String get routeClimb => 'Elevation gain';

  @override
  String get routeHeart => 'Avg heart rate';

  @override
  String get routeSpeed => 'Avg speed';

  @override
  String get routeEnergy => 'Calories';

  @override
  String get routeBpm => 'bpm';

  @override
  String get routeLook => 'Route style';

  @override
  String get routeLookNormal => 'Normal';

  @override
  String get routeLook3d => '3D';

  @override
  String get routeLookLed => 'LED';

  @override
  String get routeLineColor => 'Line color';

  @override
  String get importRoute => 'Import a route';

  @override
  String get importRouteHint => 'GPX or FIT · Strava, Garmin, Komoot';

  @override
  String get routeNoneFound => 'No route in that file';

  @override
  String get routeAlreadyHere => 'Those routes were already here';

  @override
  String routesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n routes added',
      one: 'Route added',
    );
    return '$_temp0';
  }

  @override
  String get routeAdd => 'Add the route';

  @override
  String get routeAddHint => 'GPX or FIT from your watch, Strava or Komoot';

  @override
  String get useRuler => 'Use the ruler';

  @override
  String get aiSetting => 'Features with AI';

  @override
  String get importPasteHintNoAi =>
      'Paste a routine here: one shared from GymMane, JSON or CSV.';

  @override
  String get momentAddNote => 'Add a note';

  @override
  String get momentNoteTitle => 'Photo note';

  @override
  String get momentNoteHint => 'Pump, lighting, time of day…';

  @override
  String get saveChangesPickBody =>
      'Pick the changes to keep. Next time you start the routine, it will have them.';

  @override
  String get stretchStartNow => 'Start now';

  @override
  String get stretchStartHint => 'A session with just this stretch, to log it';

  @override
  String get stretchAddToSession => 'Add to the workout';

  @override
  String get stretchAddHint => 'It goes into the workout you have open';

  @override
  String get hevyPasteRow => 'Paste a workout from Hevy';

  @override
  String get hevyPasteHint =>
      'In Hevy, share the workout as text, copy it and paste it here. Exercises are matched to the library by name.';

  @override
  String get hevyPasteNothing => 'No sets in this text yet.';

  @override
  String get hevyImport => 'Add to history';

  @override
  String get routesBeta => 'Routes';

  @override
  String get routesBetaHint => 'Runs, rides and hikes from GPX or FIT files';

  @override
  String get routesEmpty =>
      'Import a run, ride or hike from Strava, Garmin, Komoot or your watch (GPX or FIT) and it shows up here with its map, splits and bests.';

  @override
  String routesHomeDetail(int n, String distance) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n routes',
      one: '1 route',
    );
    return '$_temp0 this month · $distance';
  }

  @override
  String get routeBestsCaps => 'BESTS';

  @override
  String get routeRecord => 'Record';

  @override
  String get routeLongest => 'Longest';

  @override
  String routeYourBest(String time) {
    return 'Your best $time';
  }

  @override
  String get widgetGlassIos => 'Glass widgets';

  @override
  String get widgetGlassIosHint => 'How to see them with the iPhone glass';

  @override
  String get widgetGlassIosBody => 'Your wallpaper shows through them';

  @override
  String get widgetGlassIosStep1 =>
      'Touch and hold the Home Screen, tap Edit and then Customize';

  @override
  String get widgetGlassIosStep2 => 'Choose Clear';

  @override
  String get widgetGlassIosNote =>
      'The iPhone turns it on, not the app, and app icons change too. It needs iOS 26.';

  @override
  String get widgetGlassSetting => 'See-through background';

  @override
  String get widgetGlassHint =>
      'Lets your wallpaper show behind the widgets. On Samsung with One UI 7 or later it shows blurred.';

  @override
  String get widgetOpacity => 'Opacity';

  @override
  String get saveToMyFoods => 'Save to My foods';

  @override
  String get savedToMyFoods => 'Saved to My foods';

  @override
  String get feelTitle => 'How did it go?';

  @override
  String get feelStars => 'Rating';

  @override
  String get feelStrain => 'Effort';

  @override
  String get strainLevel1 => 'Easy';

  @override
  String get strainLevel2 => 'Comfortable';

  @override
  String get strainLevel3 => 'Hard';

  @override
  String get strainLevel4 => 'Very hard';

  @override
  String get strainLevel5 => 'All out';

  @override
  String get stickerAdd => 'Add another';

  @override
  String get inYourRoutines => 'In your routines';

  @override
  String get progEffortCap => 'Max effort';

  @override
  String nextTough(String cap) {
    return 'same weight: last time went past $cap';
  }

  @override
  String get colorPickTitle => 'Your colour';

  @override
  String get colorPickUse => 'Use this colour';

  @override
  String get tplCalisPush =>
      '5-level bodyweight push progression from negatives to one-arm push-ups';

  @override
  String get tplCalisPull =>
      'Warm-up plus 5 levels from rows and hangs to strict pull-ups';

  @override
  String get tplCalisSquat =>
      'Warm-up plus 5 levels from deep squats to unassisted pistol squats';

  @override
  String get holdToFinish => 'Hold to finish';

  @override
  String get arrangeAction => 'Arrange';

  @override
  String get arrangeTitle => 'Arrange this routine';

  @override
  String get arrangeSpread => 'Spread the muscles';

  @override
  String get arrangeSpreadHint =>
      'Reorders so the same muscle doesn\'t come twice in a row';

  @override
  String get arrangePair => 'Make supersets';

  @override
  String get arrangePairHint =>
      'Links back-to-back exercises that share no muscle';

  @override
  String get arrangeSpreadDone => 'Routine reordered';

  @override
  String arrangePairDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n supersets made',
      one: '1 superset made',
    );
    return '$_temp0';
  }

  @override
  String get arrangeNothing => 'Already in good order';

  @override
  String get wearHeartLive => 'Heart rate during workouts';

  @override
  String bpReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n readings',
      one: '1 reading',
      zero: 'No readings yet',
    );
    return '$_temp0';
  }

  @override
  String get bpNormal => 'Normal';

  @override
  String get bpElevated => 'Elevated';

  @override
  String get bpStage1 => 'High · stage 1';

  @override
  String get bpStage2 => 'High · stage 2';

  @override
  String get bpCrisis => 'Very high';

  @override
  String get bpInNormal => 'Normal readings';

  @override
  String bpShare(int a, int b) {
    return '$a of $b';
  }

  @override
  String get bpAvgPulse => 'Average pulse';

  @override
  String get bpGuide =>
      'Categories follow the AHA guide: normal is under 120/80.';

  @override
  String get bpEmpty =>
      'Log your blood pressure and you\'ll see it here: the latest reading, how it changes and every entry.';

  @override
  String get bpDeleteTitle => 'Delete this reading?';

  @override
  String get historyAsRoutine => 'Save as a routine';

  @override
  String get historyAllWarmup => 'Mark all as warm-up';

  @override
  String get historyUnmarkWarmup => 'Undo warm-up';

  @override
  String get openExerciseSettings => 'Exercise settings';

  @override
  String get suppOrderTitle => 'Order supplements';

  @override
  String get suppOrderHint => 'Drag them into the order you take them.';

  @override
  String get suppOrderByTime => 'Sort by time';

  @override
  String suppHistoryTitle(String date) {
    return 'Taken every day since $date?';
  }

  @override
  String suppHistoryBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ticks the $count days it was due, so your stats start with your history.',
      one: 'Ticks the 1 day it was due, so your stats start with your history.',
    );
    return '$_temp0 You can untick any day later.';
  }

  @override
  String get suppHistoryYes => 'Tick them';

  @override
  String get suppHistoryNo => 'Start empty';

  @override
  String suppHistoryDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ticked',
      one: '1 day ticked',
    );
    return '$_temp0';
  }

  @override
  String get hcSection => 'Health Connect';

  @override
  String get hcFoodWrite => 'Save your meals';

  @override
  String get hcFoodWriteHint =>
      'Each food you log goes to Health Connect with its calories and nutrients, so other apps count it too. Also sends the last 30 days.';

  @override
  String get monthlyAvgTitle => 'Monthly average';

  @override
  String get yearlyAvgTitle => 'Yearly average';

  @override
  String get weightDeleteTitle => 'Delete this weigh-in?';

  @override
  String get filterPinHint => 'Hold a filter to pin it to the bar';

  @override
  String get filterUnpinned => 'Unpinned from the bar';

  @override
  String get voicePointStart =>
      'When you start, it tells you the first set. If you don\'t rest, it tells you the next one right away.';

  @override
  String get dayStartSetting => 'Day starts';

  @override
  String get dayStartMidnight => 'Midnight';

  @override
  String get dayStartHint =>
      'Anything you log before this time (workouts, meals, water) counts for the day before. Handy if you go to bed late.';

  @override
  String get voiceLangLabel => 'Voice language';

  @override
  String get voiceLangSame => 'Same as the app';

  @override
  String get voiceLangHint => 'It can differ from the app\'s';

  @override
  String platesFrom(String gym) {
    return 'Plates at $gym';
  }

  @override
  String get platesStandard => 'Standard plates';

  @override
  String get platesSetYours => 'Set yours';

  @override
  String get progScheme => 'Set scheme';

  @override
  String get progSchemeStraight => 'Straight';

  @override
  String get progSchemeTop => 'Top set';

  @override
  String get progSchemePyramid => 'Pyramid';

  @override
  String get progSchemeTopHint =>
      'One heavy set, then lighter ones. The heavy one decides when to go up.';

  @override
  String get progSchemePyramidHint =>
      'Each set lighter with 2 more reps. The first one decides when to go up.';

  @override
  String get progSchemeDrop => 'Lighter sets';

  @override
  String get progSchemeNext => 'Next time';

  @override
  String get shareInstagramStory => 'Share to your Instagram story';

  @override
  String get progWave => '5/3/1';

  @override
  String get progWaveHint =>
      '4 weeks: 5s, 3s, 5/3/1 and a light one, on a training max. Hit the last set and it goes up.';

  @override
  String get progWaveTm => 'Training max';

  @override
  String get progWaveStep => 'Up each cycle';

  @override
  String get progWaveExtra => 'Light extra sets';

  @override
  String get progWaveFail => 'Missed it? Lower by';

  @override
  String progWaveWeek(int n) {
    return 'Week $n of 4';
  }

  @override
  String get progWaveNoTm =>
      'Set your training max to start: about 90 % of your best single.';

  @override
  String nextWave(int n) {
    return 'week $n of 4 · last set, all you can';
  }

  @override
  String get nextWaveLight => 'light week: the cycle closes here';

  @override
  String repOfN(int n, int total) {
    return 'Rep $n of $total';
  }

  @override
  String get repHold => 'Hold each rep';

  @override
  String get repHoldHint => 'For rehab and control';

  @override
  String get repHoldOn => 'Counts every hold for you';

  @override
  String startRepHold(int reps, int s) {
    return 'Start · $reps × $s s';
  }

  @override
  String get rampUsed => 'Your automatic warm-ups use it';

  @override
  String get rampAdd => 'Add step';

  @override
  String rampStep(int n) {
    return 'Warm-up step $n';
  }

  @override
  String get rampPct => 'Of your working weight';

  @override
  String get rampReps => 'Reps';

  @override
  String get rampRemove => 'Remove step';

  @override
  String get rampReset => 'Back to the usual ramp';

  @override
  String get detailTargetPectoralisMajor => 'Pectoralis major';

  @override
  String get detailTargetPectoralisMajorClavicular =>
      'Pectoralis major (clavicular part)';

  @override
  String get detailTargetPectoralisMajorSternocostal =>
      'Pectoralis major (sternocostal part)';

  @override
  String get detailTargetPectoralisMajorAbdominal =>
      'Pectoralis major (abdominal part)';

  @override
  String get detailTargetPectoralisMinor => 'Pectoralis minor';

  @override
  String get detailTargetDeltoidAnterior => 'Anterior deltoid';

  @override
  String get detailTargetDeltoidLateral => 'Lateral deltoid';

  @override
  String get detailTargetDeltoidPosterior => 'Posterior deltoid';

  @override
  String get detailTargetTrapeziusUpper => 'Upper trapezius';

  @override
  String get detailTargetTrapeziusMiddle => 'Middle trapezius';

  @override
  String get detailTargetTrapeziusLower => 'Lower trapezius';

  @override
  String get detailTargetSerratusAnterior => 'Serratus anterior';

  @override
  String get detailTargetRhomboids => 'Rhomboids';

  @override
  String get detailTargetRhomboidMajor => 'Rhomboid major';

  @override
  String get detailTargetRhomboidMinor => 'Rhomboid minor';

  @override
  String get detailTargetLevatorScapulae => 'Levator scapulae';

  @override
  String get detailTargetLatissimusDorsi => 'Latissimus dorsi';

  @override
  String get detailTargetTeresMajor => 'Teres major';

  @override
  String get detailTargetSupraspinatus => 'Supraspinatus';

  @override
  String get detailTargetInfraspinatus => 'Infraspinatus';

  @override
  String get detailTargetTeresMinor => 'Teres minor';

  @override
  String get detailTargetSubscapularis => 'Subscapularis';

  @override
  String get detailTargetBicepsBrachii => 'Biceps brachii';

  @override
  String get detailTargetBicepsBrachiiLong => 'Biceps brachii (long head)';

  @override
  String get detailTargetBicepsBrachiiShort => 'Biceps brachii (short head)';

  @override
  String get detailTargetBrachialis => 'Brachialis';

  @override
  String get detailTargetBrachioradialis => 'Brachioradialis';

  @override
  String get detailTargetTricepsBrachii => 'Triceps brachii';

  @override
  String get detailTargetTricepsBrachiiLong => 'Triceps brachii (long head)';

  @override
  String get detailTargetTricepsBrachiiLateral =>
      'Triceps brachii (lateral head)';

  @override
  String get detailTargetTricepsBrachiiMedial =>
      'Triceps brachii (medial head)';

  @override
  String get detailTargetAnconeus => 'Anconeus';

  @override
  String get detailTargetForearmPronators => 'Forearm pronators';

  @override
  String get detailTargetPronatorTeres => 'Pronator teres';

  @override
  String get detailTargetPronatorQuadratus => 'Pronator quadratus';

  @override
  String get detailTargetForearmSupinators => 'Forearm supinators';

  @override
  String get detailTargetSupinator => 'Supinator';

  @override
  String get detailTargetWristFlexors => 'Wrist flexors';

  @override
  String get detailTargetFlexorCarpiRadialis => 'Flexor carpi radialis';

  @override
  String get detailTargetFlexorCarpiUlnaris => 'Flexor carpi ulnaris';

  @override
  String get detailTargetPalmarisLongus => 'Palmaris longus';

  @override
  String get detailTargetWristExtensors => 'Wrist extensors';

  @override
  String get detailTargetExtensorCarpiRadialisLongus =>
      'Extensor carpi radialis longus';

  @override
  String get detailTargetExtensorCarpiRadialisBrevis =>
      'Extensor carpi radialis brevis';

  @override
  String get detailTargetExtensorCarpiUlnaris => 'Extensor carpi ulnaris';

  @override
  String get detailTargetExtrinsicFingerFlexors => 'Extrinsic finger flexors';

  @override
  String get detailTargetFlexorDigitorumSuperficialis =>
      'Flexor digitorum superficialis';

  @override
  String get detailTargetFlexorDigitorumProfundus =>
      'Flexor digitorum profundus';

  @override
  String get detailTargetFlexorPollicisLongus => 'Flexor pollicis longus';

  @override
  String get detailTargetExtrinsicFingerExtensors =>
      'Extrinsic finger extensors';

  @override
  String get detailTargetExtensorDigitorum => 'Extensor digitorum';

  @override
  String get detailTargetExtensorIndicis => 'Extensor indicis';

  @override
  String get detailTargetExtensorDigitiMinimi => 'Extensor digiti minimi';

  @override
  String get detailTargetExtensorPollicisLongus => 'Extensor pollicis longus';

  @override
  String get detailTargetExtensorPollicisBrevis => 'Extensor pollicis brevis';

  @override
  String get detailTargetThenarMuscles => 'Thenar muscles';

  @override
  String get detailTargetHypothenarMuscles => 'Hypothenar muscles';

  @override
  String get detailTargetHandInterossei => 'Hand interossei';

  @override
  String get detailTargetHandLumbricals => 'Hand lumbricals';

  @override
  String get detailTargetAdductorPollicis => 'Adductor pollicis';

  @override
  String get detailTargetRectusAbdominis => 'Rectus abdominis';

  @override
  String get detailTargetAbdominalObliques => 'Abdominal obliques';

  @override
  String get detailTargetExternalOblique => 'External oblique';

  @override
  String get detailTargetInternalOblique => 'Internal oblique';

  @override
  String get detailTargetTransversusAbdominis => 'Transversus abdominis';

  @override
  String get detailTargetErectorSpinae => 'Erector spinae';

  @override
  String get detailTargetIliocostalis => 'Iliocostalis (erector spinae column)';

  @override
  String get detailTargetLongissimus => 'Longissimus (erector spinae column)';

  @override
  String get detailTargetSpinalis => 'Spinalis (erector spinae column)';

  @override
  String get detailTargetLumbarMultifidus => 'Lumbar multifidus';

  @override
  String get detailTargetSemispinalisThoracis => 'Semispinalis thoracis';

  @override
  String get detailTargetQuadratusLumborum => 'Quadratus lumborum';

  @override
  String get detailTargetQuadriceps => 'Quadriceps';

  @override
  String get detailTargetVasti => 'Vasti';

  @override
  String get detailTargetRectusFemoris => 'Rectus femoris';

  @override
  String get detailTargetVastusLateralis => 'Vastus lateralis';

  @override
  String get detailTargetVastusMedialis => 'Vastus medialis';

  @override
  String get detailTargetVastusIntermedius => 'Vastus intermedius';

  @override
  String get detailTargetHipExtendingHamstrings => 'Hip-extending hamstrings';

  @override
  String get detailTargetKneeFlexingHamstrings => 'Knee-flexing hamstrings';

  @override
  String get detailTargetBicepsFemorisLong => 'Biceps femoris (long head)';

  @override
  String get detailTargetBicepsFemorisShort => 'Biceps femoris (short head)';

  @override
  String get detailTargetSemitendinosus => 'Semitendinosus';

  @override
  String get detailTargetSemimembranosus => 'Semimembranosus';

  @override
  String get detailTargetGluteusMaximus => 'Gluteus maximus';

  @override
  String get detailTargetGluteusMedius => 'Gluteus medius';

  @override
  String get detailTargetGluteusMinimus => 'Gluteus minimus';

  @override
  String get detailTargetGlutealAbductors => 'Gluteal abductors';

  @override
  String get detailTargetTricepsSurae => 'Triceps surae';

  @override
  String get detailTargetGastrocnemiusMedial => 'Gastrocnemius (medial head)';

  @override
  String get detailTargetGastrocnemiusLateral => 'Gastrocnemius (lateral head)';

  @override
  String get detailTargetSoleus => 'Soleus';

  @override
  String get detailRegionChest => 'Chest';

  @override
  String get detailRegionShoulders => 'Shoulders and upper back';

  @override
  String get detailRegionArms => 'Arms and hands';

  @override
  String get detailRegionTrunk => 'Trunk and spine';

  @override
  String get detailRegionLegs => 'Glutes and legs';

  @override
  String get detailTargets => 'Muscles in detail';

  @override
  String get detailSets => 'Muscles in detail';

  @override
  String get detailEmptySelection => 'None yet';

  @override
  String get detailSearchTargets => 'Search muscles';

  @override
  String get detailClear => 'Clear all';

  @override
  String get detailReset => 'Restore default';

  @override
  String get detailCreate => 'Your own label';

  @override
  String get detailLabelName => 'New label';

  @override
  String get detailDuplicateLabel => 'That name is already in use';

  @override
  String get detailUnavailable => 'Removed label';

  @override
  String get detailExplain => 'A set counts for every muscle it works.';

  @override
  String get detailAnatomy => 'Muscles';

  @override
  String get detailGroups => 'Groups';

  @override
  String get detailCustom => 'Your labels';

  @override
  String get detailNoSets => 'No sets in this period yet';

  @override
  String get detailNoAssigned => 'Edit your exercises to sort these sets';

  @override
  String get detailShowZero => 'Show untrained ones';

  @override
  String get detailZero => 'No sets';

  @override
  String get detailTargetNeckFlexors => 'Neck flexors';

  @override
  String get detailTargetNeckExtensors => 'Neck extensors';

  @override
  String get detailTargetNeckLateralFlexors => 'Neck lateral flexors';

  @override
  String get detailTargetSternocleidomastoid => 'Sternocleidomastoid';

  @override
  String get detailTargetScaleneAnterior => 'Anterior scalene';

  @override
  String get detailTargetScaleneMiddle => 'Middle scalene';

  @override
  String get detailTargetScalenePosterior => 'Posterior scalene';

  @override
  String get detailTargetLongusColli => 'Longus colli';

  @override
  String get detailTargetLongusCapitis => 'Longus capitis';

  @override
  String get detailTargetSpleniusCapitis => 'Splenius capitis';

  @override
  String get detailTargetSpleniusCervicis => 'Splenius cervicis';

  @override
  String get detailTargetSemispinalisCapitis => 'Semispinalis capitis';

  @override
  String get detailTargetSemispinalisCervicis => 'Semispinalis cervicis';

  @override
  String get detailTargetCervicalMultifidus => 'Cervical multifidus';

  @override
  String get detailTargetHipAdductors => 'Hip adductors';

  @override
  String get detailTargetAdductorMagnus => 'Adductor magnus';

  @override
  String get detailTargetAdductorMagnusAdductor =>
      'Adductor magnus (adductor part)';

  @override
  String get detailTargetAdductorMagnusIschiocondylar =>
      'Adductor magnus (ischiocondylar part)';

  @override
  String get detailTargetAdductorLongus => 'Adductor longus';

  @override
  String get detailTargetAdductorBrevis => 'Adductor brevis';

  @override
  String get detailTargetGracilis => 'Gracilis';

  @override
  String get detailTargetPectineus => 'Pectineus';

  @override
  String get detailTargetHipFlexors => 'Hip flexors';

  @override
  String get detailTargetIliopsoas => 'Iliopsoas';

  @override
  String get detailTargetIliacus => 'Iliacus';

  @override
  String get detailTargetPsoasMajor => 'Psoas major';

  @override
  String get detailTargetSartorius => 'Sartorius';

  @override
  String get detailTargetTensorFasciaeLatae => 'Tensor fasciae latae';

  @override
  String get detailTargetDeepHipRotators => 'Deep hip rotators';

  @override
  String get detailTargetPiriformis => 'Piriformis';

  @override
  String get detailTargetObturatorInternus => 'Obturator internus';

  @override
  String get detailTargetObturatorExternus => 'Obturator externus';

  @override
  String get detailTargetGemellusSuperior => 'Superior gemellus';

  @override
  String get detailTargetGemellusInferior => 'Inferior gemellus';

  @override
  String get detailTargetQuadratusFemoris => 'Quadratus femoris';

  @override
  String get detailTargetAnkleDorsiflexors => 'Ankle dorsiflexors';

  @override
  String get detailTargetLateralFibularis => 'Lateral fibularis muscles';

  @override
  String get detailTargetTibialisAnterior => 'Tibialis anterior';

  @override
  String get detailTargetTibialisPosterior => 'Tibialis posterior';

  @override
  String get detailTargetFibularisLongus => 'Fibularis longus';

  @override
  String get detailTargetFibularisBrevis => 'Fibularis brevis';

  @override
  String get detailTargetFibularisTertius => 'Fibularis tertius';

  @override
  String get detailTargetExtrinsicToeFlexors => 'Extrinsic toe flexors';

  @override
  String get detailTargetExtrinsicToeExtensors => 'Extrinsic toe extensors';

  @override
  String get detailTargetFlexorHallucisLongus => 'Flexor hallucis longus';

  @override
  String get detailTargetFlexorDigitorumLongus => 'Flexor digitorum longus';

  @override
  String get detailTargetExtensorHallucisLongus => 'Extensor hallucis longus';

  @override
  String get detailTargetExtensorDigitorumLongus => 'Extensor digitorum longus';

  @override
  String get detailTargetIntrinsicFootMuscles => 'Intrinsic foot muscles';

  @override
  String get detailTargetAbductorHallucis => 'Abductor hallucis';

  @override
  String get detailTargetFlexorHallucisBrevis => 'Flexor hallucis brevis';

  @override
  String get detailTargetAdductorHallucis => 'Adductor hallucis';

  @override
  String get detailTargetAbductorDigitiMinimiFoot =>
      'Abductor digiti minimi (foot)';

  @override
  String get detailTargetFlexorDigitiMinimiBrevisFoot =>
      'Flexor digiti minimi brevis (foot)';

  @override
  String get detailTargetFlexorDigitorumBrevis => 'Flexor digitorum brevis';

  @override
  String get detailTargetQuadratusPlantae => 'Quadratus plantae';

  @override
  String get detailTargetFootLumbricals => 'Foot lumbricals';

  @override
  String get detailTargetPlantarInterossei => 'Plantar interossei';

  @override
  String get detailTargetDorsalFootInterossei => 'Dorsal foot interossei';

  @override
  String get detailTargetExtensorDigitorumBrevis => 'Extensor digitorum brevis';

  @override
  String get detailTargetExtensorHallucisBrevis => 'Extensor hallucis brevis';

  @override
  String get detailRegionNeck => 'Neck';

  @override
  String get detailRegionHip => 'Hip';

  @override
  String get detailRegionFoot => 'Lower leg and foot';

  @override
  String get detailNoMatches => 'Nothing found';

  @override
  String get detailSelected => 'Selected';

  @override
  String get detailTargetGastrocnemius => 'Gastrocnemius';

  @override
  String get detailManageLabel => 'Rename or delete';

  @override
  String get detailDeleteLabel => 'Delete label?';

  @override
  String detailDeleteLabelBody(String name) {
    return '$name is removed from every exercise that uses it. Your workouts stay as they are.';
  }

  @override
  String detailCustomName(String name) {
    return '$name (yours)';
  }

  @override
  String detailDuplicateName(String name, String index) {
    return '$name ($index)';
  }

  @override
  String get detailLabelHint => 'Grip, mobility…';

  @override
  String detailCreateNamed(String name) {
    return 'Add “$name”';
  }

  @override
  String detailUnclassifiedSets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sets have no detail yet.',
      one: '1 set has no detail yet.',
    );
    return '$_temp0';
  }

  @override
  String get periodTracking => '月经周期追踪';

  @override
  String get periodTrackingHint => '周期记录为可选功能；不启用就不会显示或打扰你。';

  @override
  String get periodSlowDownHint => '如果你觉得有需要，可以选择强度较低的训练。';

  @override
  String get periodLogTitle => '月经记录';

  @override
  String get periodEstimateDisclaimer => '这只是日历估算，不是避孕方法或医疗建议。';

  @override
  String get periodCalendarIntro => '选择一天记录经期和可选的每日详情。';

  @override
  String get periodLegendLogged => '已记录的经期';

  @override
  String get periodLegendProjected => '预计经期';

  @override
  String get periodLegendFertile => '预计易孕期';

  @override
  String get periodLegendDetails => '已记录当天详情';

  @override
  String get periodShowPeriodForecast => '显示预计经期';

  @override
  String get periodShowFertilityForecast => '显示预计易孕期';

  @override
  String get periodForecastNeedsHistory => '暂无个人估算。请至少记录两次周期开始和两次已结束的经期。';

  @override
  String get periodNextExpected => '预计下次经期';

  @override
  String get periodEstimatedPhase => '当天的预计阶段';

  @override
  String get periodLearnPhases => '了解周期阶段';

  @override
  String get periodPhasesTitle => '周期阶段';

  @override
  String get periodPhasesIntro => '这只是一般指南。阶段时间因人和周期而异。';

  @override
  String get periodPhaseMenstrual => '月经期';

  @override
  String get periodPhaseFollicular => '卵泡期';

  @override
  String get periodPhaseOvulatory => '排卵期';

  @override
  String get periodPhaseLuteal => '黄体期';

  @override
  String get periodPhaseMenstrualInfo => '月经期间，子宫内膜会脱落。';

  @override
  String get periodPhaseFollicularInfo => '卵泡发育，子宫内膜可能再次增厚。';

  @override
  String get periodPhaseOvulatoryInfo => '排卵可能发生在此阶段附近；日历估算无法确认排卵。';

  @override
  String get periodPhaseLutealInfo => '此阶段在排卵后，持续时间和症状可能不同。';

  @override
  String get periodPhaseCaveat =>
      '这些说明仅用于科普，不是诊断或判断生育能力的方法。如有健康疑虑，请咨询合格的医疗专业人员。';

  @override
  String get periodSelectedDay => '所选日期';

  @override
  String get periodEndOnSelectedDay => '标记月经于当天结束';

  @override
  String get periodStartOnSelectedDay => '标记月经于当天开始';

  @override
  String get periodAlreadyRecorded => '当天已在记录的经期范围内。';

  @override
  String get periodDailyDetailsTitle => '每日详情';

  @override
  String get periodDailyWellbeing => 'Daily wellbeing';

  @override
  String get periodDailyWellbeingHint => 'Optional ratings for this day, separate from workout check-ins.';

  @override
  String get periodFromHealthConnect => '来自 Health Connect';

  @override
  String get periodFlow => '经量';

  @override
  String get periodFlowIntensity => '经量强度';

  @override
  String get periodFlowSpotting => '点滴出血';

  @override
  String get periodFlowLight => '少';

  @override
  String get periodFlowMedium => '中';

  @override
  String get periodFlowHeavy => '多';

  @override
  String get periodClots => '观察到血块';

  @override
  String get periodClotsNone => '无';

  @override
  String get periodClotsSmall => '小';

  @override
  String get periodClotsMedium => '中';

  @override
  String get periodClotsLarge => '大';

  @override
  String get periodPainLevel => '疼痛或痉挛 (0–10)';

  @override
  String get periodNone => '无';

  @override
  String get periodSymptoms => '症状';

  @override
  String get periodCervicalMucus => '宫颈黏液';

  @override
  String get periodMucusDry => '干燥';

  @override
  String get periodMucusSticky => '黏稠';

  @override
  String get periodMucusCreamy => '乳霜状';

  @override
  String get periodMucusWatery => '水样';

  @override
  String get periodMucusEggWhite => '蛋清状';

  @override
  String get periodProduct => '经期用品';

  @override
  String get periodProductPad => '卫生巾';

  @override
  String get periodProductTampon => '卫生棉条';

  @override
  String get periodProductCup => '月经杯';

  @override
  String get periodProductDisc => '月经碟';

  @override
  String get periodProductOther => '其他';

  @override
  String get periodProductProfile => 'Product profile';

  @override
  String get periodProductNoProfileSelected => 'No profile selected';

  @override
  String get periodProductProfileHistoryHint =>
      'Reuse a device profile; each event keeps a snapshot so later edits do not change history.';

  @override
  String get periodProductAddProfile => 'Add profile';

  @override
  String get periodProductEditProfile => 'Edit profile';

  @override
  String get periodProductRemoveProfile => 'Remove profile';

  @override
  String get periodProductRemoveProfileConfirmation =>
      'This removes the reusable profile only. Saved event snapshots stay in your history.';

  @override
  String get periodProductProfileName => 'Profile name';

  @override
  String get periodProductCapacityMl => 'Capacity';

  @override
  String get periodProductAbsorbency => 'Absorbency';

  @override
  String get periodProductAbsorbencyLight => 'Light';

  @override
  String get periodProductAbsorbencyRegular => 'Regular';

  @override
  String get periodProductAbsorbencySuper => 'Super';

  @override
  String get periodProductAbsorbencySuperPlus => 'Super plus';

  @override
  String get periodProductStop => 'Stop using product';

  @override
  String get periodProductStopped => 'Use stopped';

  @override
  String get periodProductReadingTitle => 'Log a product reading';

  @override
  String get periodProductReadingHint =>
      'This is an observation, not a safety guarantee. Skip the reading if you are unsure.';

  @override
  String get periodProductCheckReadingTitle => 'Record a check reading';

  @override
  String get periodProductCheckReadingHint =>
      'Record what you observed. A check does not restart the current interval.';

  @override
  String get periodProductChangeReadingTitle => 'Reading before replacement';

  @override
  String get periodProductChangeReadingHint =>
      'If known, record the used product before replacing or emptying it. This change starts a fresh interval.';

  @override
  String get periodProductReadingVolume => 'Observed volume';

  @override
  String periodProductCapacityHint(int capacity) {
    return 'Profile capacity: $capacity mL';
  }

  @override
  String get periodProductFullness => 'Approximate saturation';

  @override
  String get periodProductSaveWithoutReading => 'Save without reading';

  @override
  String periodProductEventVolume(int ml) {
    return 'Observed $ml mL';
  }

  @override
  String periodProductEventFullness(int percent) {
    return 'Approx. $percent% full';
  }

  @override
  String get periodProductRequiredValue => 'Enter a valid value.';

  @override
  String get periodInsightsTitle => 'Cycle & training patterns';

  @override
  String get periodInsightsIntro =>
      'Explore your daily wellbeing and workout check-ins across estimated cycle phases and days.';

  @override
  String periodInsightsDailyDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unique days',
      one: '1 unique day',
      zero: 'no days',
    );
    return 'Wellbeing logged: $_temp0';
  }

  @override
  String periodInsightsRatedSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rated sessions',
      one: '1 rated session',
      zero: 'no rated sessions',
    );
    return 'Workout ratings: $_temp0';
  }

  @override
  String get periodInsightsDailySection => 'Daily wellbeing';

  @override
  String get periodInsightsWorkoutSection => 'Workout sessions';

  @override
  String get periodInsightsWorkoutEnergy => 'Session energy';

  @override
  String get periodInsightsWorkoutSleep => 'Session sleep';

  @override
  String get periodInsightsWorkoutStrain => 'Workout strain';

  @override
  String get periodInsightsWorkoutFeel => 'Session feel';

  @override
  String get periodInsightsByPhase => 'By estimated phase';

  @override
  String get periodInsightsByCycleDay => 'By cycle day';

  @override
  String get periodInsightsNoData =>
      'Add day-level energy or sleep in the period calendar, or rate a workout, to build your cycle charts.';

  @override
  String get periodInsightsNoMetric =>
      'There are no observations for this measure yet. Choose another measure or add a rating.';

  @override
  String get periodInsightsNoPhase =>
      'No phase can be estimated for these records yet. Log a period start to begin a cycle comparison.';

  @override
  String get periodInsightsNoCycleDays =>
      'No cycle days can be estimated for these records yet. Log a period start to begin a cycle-day comparison.';

  @override
  String periodInsightsDailyMetricCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unique logged days',
      one: '1 unique logged day',
    );
    return 'Based on $_temp0';
  }

  @override
  String periodInsightsWorkoutMetricCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rated workout sessions',
      one: '1 rated workout session',
    );
    return 'Based on $_temp0';
  }

  @override
  String get periodInsightsLowSample =>
      'Early signal only: fewer than three observations. Treat this as a prompt for reflection, not a conclusion.';

  @override
  String periodInsightsUnassignedPhase(int count) {
    return '$count observation(s) have no estimated phase because no earlier period start is logged.';
  }

  @override
  String periodInsightsUnassignedCycleDay(int count) {
    return '$count observation(s) have no estimated cycle day because no earlier period start is logged.';
  }

  @override
  String get periodInsightsEstimatedNote =>
      'Cycle phases and cycle days are estimates based on recorded period starts and typical cycle assumptions.';

  @override
  String get periodInsightsAssociationNote =>
      'These are patterns in your records, not evidence that your cycle caused a change in wellbeing or training.';

  @override
  String periodInsightsCount(int count) {
    return 'n = $count';
  }

  @override
  String periodInsightsPhasePoint(String phase, String mean, int count) {
    return '$phase: average $mean out of 5 from $count observations';
  }

  @override
  String periodInsightsPhasePointEmpty(String phase) {
    return '$phase: no recorded observations';
  }

  @override
  String get periodInsightsPhaseScale => 'Average rating on a 1–5 scale · n is the number of observations';

  @override
  String get periodInsightsCycleDayScale =>
      'Average rating on a 1–5 scale · observation counts are shown below each bar';

  @override
  String periodInsightsCycleDayPoint(int day, String mean, int count) {
    return 'Cycle day $day: average $mean from $count observations';
  }

  @override
  String periodInsightsCycleDayLabel(int day) {
    return 'Day $day';
  }

  @override
  String get periodLegendWellbeing => 'Daily wellbeing';

  @override
  String get periodLegendProduct => 'Product events';

  @override
  String get periodProductTimerTitle => 'Product check estimate';

  @override
  String get periodProductTimerNone =>
      'Log a product change to start an interval. A check alone will not restart the timer.';

  @override
  String get periodProductTimerStopped => 'Use is stopped. There is no active estimate or reminder.';

  @override
  String get periodProductTimerInsufficient =>
      'There is not enough compatible reading history for an estimate. Log more observations or choose a personal fallback interval.';

  @override
  String periodProductTimerModeled(int count) {
    return 'Estimate modeled from $count measured intervals.';
  }

  @override
  String get periodProductTimerFallback =>
      'Using your personal fallback interval; this is not based on measured fullness.';

  @override
  String get periodProductTimerOverdue => 'The estimated check time has passed. This is not a safety alert.';

  @override
  String periodProductDueAt(String time) {
    return 'Estimated check time: $time';
  }

  @override
  String periodProductCountdown(int hours, int minutes) {
    return '$hours h $minutes min remaining';
  }

  @override
  String get periodProductEstimateCaveat =>
      'Estimates are uncertain and are not guarantees of product safety. Follow product instructions and your own needs.';

  @override
  String get periodProductReminderSettings => 'Product check reminders';

  @override
  String get periodProductReminderHint => 'Optional notifications based on your estimate.';

  @override
  String get periodProductReminderLead => 'Reminder lead time';

  @override
  String periodProductLeadMinutes(int minutes) {
    return '$minutes minutes before';
  }

  @override
  String periodProductReminderTarget(int percent) {
    return 'Personal check target: $percent%';
  }

  @override
  String get periodProductReminderFallback => 'Personal interval fallback';

  @override
  String get periodProductFallbackHint =>
      'Used only when there is not enough compatible measured history. Choose an interval that fits your product instructions and needs.';

  @override
  String get periodProductNoFallback => 'Off';

  @override
  String periodProductFallbackHours(int hours) {
    return '$hours h after change';
  }

  @override
  String get periodProductReminderTitle => 'Product check reminder';

  @override
  String get periodProductReminderBody =>
      'Your personal estimate suggests checking your product now. This is not a safety guarantee.';

  @override
  String get periodProductOverdueTitle => 'Estimated product check time passed';

  @override
  String get periodProductOverdueBody =>
      'The estimated time has passed. Check or change your product if you need to.';

  @override
  String get periodCheckProduct => '检查用品';

  @override
  String get periodChangeProduct => '更换 / 倒空';

  @override
  String get periodProductChecked => '已检查';

  @override
  String get periodProductChanged => '已更换或倒空';

  @override
  String get periodPrivateNotes => '备注';

  @override
  String get periodHealthConnectHint =>
      '启用后，受支持的经量和宫颈黏液记录可与 Health Connect 同步。备注和其他详情保留在 Jesselicious 中。';

  @override
  String get periodOptional => '可选';

  @override
  String get periodNotRecorded => '未记录';

  @override
  String get periodDaySaved => '每日详情已保存。';

  @override
  String get periodCycleDetails => '周期详情';

  @override
  String get periodCycleNotes => '周期备注';

  @override
  String get periodCycleLength => '周期长度';

  @override
  String periodDays(int days) {
    return '$days 天';
  }

  @override
  String get periodCycleRecord => '经期记录';

  @override
  String get periodStarted => '开始';

  @override
  String get periodEnded => '结束';

  @override
  String get periodEditCycle => '编辑周期详情';

  @override
  String get periodSymptomCramps => '痉挛';

  @override
  String get periodSymptomBloating => '腹胀';

  @override
  String get periodSymptomHeadache => '头痛';

  @override
  String get periodSymptomFatigue => '疲劳';

  @override
  String get periodSymptomLowMood => '情绪低落';

  @override
  String get periodSymptomNausea => '恶心';

  @override
  String get periodSymptomBackPain => '背痛';

  @override
  String get periodSymptomBreastTenderness => '乳房胀痛';

  @override
  String get periodSymptomDiarrhea => '腹泻';

  @override
  String get periodSymptomCravings => '食欲渴望';

  @override
  String get periodSymptomInsomnia => '睡眠困难';

  @override
  String get periodSymptomDizziness => '头晕';

  @override
  String get healthLinkReadPeriods => '读取经期记录';

  @override
  String get healthLinkReadPeriodsHint => '导入其他健康应用记录的经期。';

  @override
  String get healthLinkWritePeriods => '与 Health Connect 分享经期记录';

  @override
  String get healthLinkWritePeriodsHint =>
      '将 Jesselicious 的经期记录发送到 Health Connect。';

  @override
  String get periodHealthPermissionDenied => '尚未授予 Health Connect 权限。';

  @override
  String get healthPeriodSources => 'Jesselicious 记录 · Health Connect';

  @override
  String get periodMarkOngoing => '标记为当前经期';

  @override
  String get periodAverageCycle => '平均周期长度';

  @override
  String get periodOptionalDetails => '可选详情';

  @override
  String get periodOngoing => '进行中';

  @override
  String get periodAddEntry => '添加记录';

  @override
  String get periodAlreadyStarted => '当天已经记录了月经开始。';

  @override
  String get healthPickHintIos =>
      'Pick what to bring from Apple Health. It\'s only read, and it never leaves your phone.';

  @override
  String get hrStrapSearching => 'Looking for monitors nearby…';

  @override
  String get hrStrapNone => 'No monitor found. Put it on and try again.';

  @override
  String get setMoveHint => 'Hold its number to move it';

  @override
  String seeAllCount(int n) {
    return 'See all $n';
  }

  @override
  String get measureChart => 'Chart';

  @override
  String get measureChartsOver => 'Change over';

  @override
  String get dotsFromWorkouts => 'From your workouts';

  @override
  String get dotsUseLifts => 'Use these lifts';

  @override
  String get weekOlder => 'Previous week';

  @override
  String get weekNewer => 'Next week';

  @override
  String get ingredientNew => 'Create ingredient';

  @override
  String get ingredientNewHint => 'Type its name and numbers';

  @override
  String get ingredientSave => 'Save to my foods too';

  @override
  String get ingredientSaveHint => 'So you can use it again';

  @override
  String get ingredientEdit => 'Edit ingredient';

  @override
  String get addMonthWidget => 'Add month widget';

  @override
  String get widgetHintMonth => 'The days you trained this month';

  @override
  String get addTodayMiniWidget => 'Today, small (1×1)';

  @override
  String get widgetHintTodayMini => 'Only the tick, in a single square.';

  @override
  String get warmupRest => 'Warm-up rest';

  @override
  String get warmupRestHint => 'After each warm-up set';

  @override
  String setKindEdit(int count, String sets, String kind) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sets $sets: $kind',
      one: 'set $sets: $kind',
    );
    return '$_temp0';
  }

  @override
  String get placesGear => 'My places and their equipment';

  @override
  String get placesGearHint => 'What your gym has, or what you have at home';

  @override
  String get hideSwap => 'Don\'t suggest this exercise again';

  @override
  String get hideSwapHint => 'Get it back in Exercises › Archived';

  @override
  String get equipBike => 'Stationary bike';

  @override
  String get wattsTitle => 'Average watts';

  @override
  String get wattsHint => 'The number your bike shows when you finish';

  @override
  String get wattsClear => 'Remove';

  @override
  String wattsValue(int n) {
    return '$n W';
  }

  @override
  String placeFixTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n exercises in your routines can\'t be done here',
      one: '$n exercise in your routines can\'t be done here',
    );
    return '$_temp0';
  }

  @override
  String get placeFixSee => 'See and swap';

  @override
  String get placeFixSheet => 'Not possible here';

  @override
  String get placeFixHint =>
      'Swap only the ones you want. Nothing changes on its own.';

  @override
  String placeFixNeeds(String gear) {
    return 'Needs: $gear';
  }

  @override
  String get placeFixSwap => 'Swap';

  @override
  String get placeFixOther => 'Pick another';

  @override
  String get placeFixNone => 'Nothing similar with this equipment';

  @override
  String placeFixDone(String routine) {
    return 'Swapped in $routine';
  }

  @override
  String get placeFixClear => 'All set: every routine works here';

  @override
  String placeFixInstead(String name) {
    return 'Instead of $name';
  }

  @override
  String get planMuscles => 'Muscles in your week';

  @override
  String get planMusclesHint =>
      'What you train if you do your whole weekly plan';

  @override
  String get planMusclesHintRotation =>
      'What you train in a normal week of your rotation';

  @override
  String planMusclesMissing(String names) {
    return 'Short on $names';
  }

  @override
  String planMusclesAnd(String first, String last) {
    return '$first and $last';
  }

  @override
  String planMusclesMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'and $n more muscles',
      one: 'and $n more muscle',
    );
    return '$_temp0';
  }

  @override
  String get planMusclesGood => 'Your week covers every muscle';

  @override
  String get planMusclesShort => 'Falling short';

  @override
  String get planMusclesFine => 'Going well';

  @override
  String get planMusclesNobody => 'No routine in your plan trains it';

  @override
  String get planMusclesGoals => 'Change my goals';

  @override
  String get routeWatch => 'Bring the route from your watch';

  @override
  String get routeWatchHint => 'Android asks you first';

  @override
  String get routeFromFile => 'Or add it from a file';

  @override
  String get routeWatchNone => 'The route was not added';

  @override
  String watchUnnamed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Your watch sent $n workouts without saying what they were',
      one: 'Your watch sent a workout without saying what it was',
    );
    return '$_temp0';
  }

  @override
  String get watchUnnamedRope => 'It was jump rope';

  @override
  String get watchUnnamedSkip => 'Something else, leave it out';

  @override
  String get watchUnnamedHint => 'I will remember it for next time';

  @override
  String get watchUnnamedRow => 'Unnamed workouts are jump rope';

  @override
  String get watchUnnamedRowHint =>
      'When your watch only says \"other workout\"';

  @override
  String get addStepsWidget => 'Add steps widget';

  @override
  String get widgetHintSteps =>
      'Footprints that light up as you walk. Make it bigger to see your week';

  @override
  String get stepsWidgetOff => 'Tap to turn on';

  @override
  String get widgetSessionDone => 'Done for today';

  @override
  String get widgetSessionRest => 'Time to recover';

  @override
  String get addSessionWidget => 'Today\'s workout';

  @override
  String get widgetHintSession => 'What\'s on today and a button to start';

  @override
  String get nutritionCalendarTitle => 'Your calendar';

  @override
  String get nutritionCalendarHint => 'Tap a day to see what you ate.';

  @override
  String get goalsInGrams => 'Grams';

  @override
  String get goalsInPercent => 'Percent';

  @override
  String get goalsPercentHint =>
      'Split your calories: raise one and the other two drop to match. The grams follow.';

  @override
  String get pinByHand => 'Add it by hand';

  @override
  String get pinIos =>
      'Touch and hold the Home Screen, tap Edit and look for GymMane in the widgets';

  @override
  String get notifSoundTones => 'Tones';

  @override
  String get notifSoundHintIos =>
      'Pick a sound for each kind of reminder: a GymMane tone or your own audio. Long audio plays its first 29 seconds.';

  @override
  String get nfcIosStep1 => 'Create an automation';

  @override
  String get nfcIosStep1Body =>
      'In Shortcuts, open Automation, add a new one and choose NFC. Scan your sticker and give it a name.';

  @override
  String get nfcIosStep2 => 'Let it run by itself';

  @override
  String get nfcIosStep2Body =>
      'Choose “Run Immediately” so it does not ask every time.';

  @override
  String get nfcIosStep3 => 'Add the GymMane action';

  @override
  String get nfcIosStep3Body =>
      'Look for GymMane and choose “Today\'s workout” or “Gym pass”.';

  @override
  String get nfcIosOpen => 'Open Shortcuts';

  @override
  String get nfcIosTip =>
      'Any NFC sticker works and you do not need to write it. You need an iPhone XS, XR or later.';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class AppLocalizationsZhHant extends AppLocalizationsZh {
  AppLocalizationsZhHant() : super('zh_Hant');

  @override
  String get languageName => '繁體中文';

  @override
  String vsLastMonthLabel(String pct) {
    return '較上個月 $pct%';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return '等級 $level · $streak';
  }

  @override
  String get save => '儲存';

  @override
  String get cancel => '取消';

  @override
  String get cancelCaps => '取消';

  @override
  String get deleteCaps => '刪除';

  @override
  String get done => '完成';

  @override
  String get set => '設定';

  @override
  String get home => '首頁';

  @override
  String get progress => '進度';

  @override
  String get exercises => '動作';

  @override
  String get settings => '設定';

  @override
  String get today => '今天';

  @override
  String get thisWeek => '本週';

  @override
  String get recommended => '推薦';

  @override
  String get goal => '目標';

  @override
  String get volume => '訓練量';

  @override
  String get setsToday => '今日組數';

  @override
  String get prs => '紀錄';

  @override
  String get todaysFocus => '今日重點';

  @override
  String get todaysRoutine => '今日課表';

  @override
  String get startWorkout => '開始訓練';

  @override
  String get routines => '課表';

  @override
  String get tools => '工具';

  @override
  String get firstSessionHint => '選擇肌群並記錄第一次訓練';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 個動作',
      one: '$n 個動作',
    );
    return '$_temp0';
  }

  @override
  String get pushDay => '推日';

  @override
  String get pullDay => '拉日';

  @override
  String get legDay => '腿部';

  @override
  String get pushFocus => '胸 · 肩 · 三頭肌';

  @override
  String get pullFocus => '背 · 二頭肌 · 斜方肌';

  @override
  String get legFocus => '股四頭肌 · 腿後肌 · 臀肌';

  @override
  String get train => '訓練';

  @override
  String get step1 => '第 1 步，共 2 步';

  @override
  String get step2 => '第 2 步，共 2 步';

  @override
  String get chooseFocus => '選擇重點';

  @override
  String get buildSession => '建立訓練';

  @override
  String get tapMuscles => '點選你想訓練的肌群，正面與背面。';

  @override
  String get continueBtn => '繼續';

  @override
  String get nothingForFocus => '此重點暫無動作';

  @override
  String get goBackPick => '返回並選擇你的資料庫中有動作的肌群。';

  @override
  String pickedHint(int n) {
    return '我們已為你安排訓練，點選即可新增或移除這 $n 個動作中的任一項。';
  }

  @override
  String get pickAnExercise => '選擇動作';

  @override
  String get searchAllExercises => '搜尋動作…';

  @override
  String get noExercisesMatch => '沒有相符的動作';

  @override
  String get createItInstead => '改為建立自己的動作';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 個動作',
      one: '$n 個動作',
    );
    return '開始 · $_temp0';
  }

  @override
  String get inProgress => '進行中';

  @override
  String get paused => '已暫停';

  @override
  String get last => '上次';

  @override
  String get rest => '休息';

  @override
  String get skip => '略過';

  @override
  String get addSet => '+ 新增一組';

  @override
  String get finishSession => '結束訓練';

  @override
  String get setDone => '本組完成';

  @override
  String get nextExercise => '下一個動作';

  @override
  String get dropExerciseAction => '移除動作';

  @override
  String get restOff => '關閉';

  @override
  String get miniRest => '休息暫停與簇組休息';

  @override
  String get miniRestHint => '休息暫停或簇組之前';

  @override
  String get gymPass => '健身房通行證';

  @override
  String get gymPassEmpty => '把健身房的條碼存在這裡，進門不用拿卡';

  @override
  String get gymPassAdd => '新增通行證';

  @override
  String get gymPassScan => '拍下這個條碼';

  @override
  String get gymPassScanHint => '用手機相機';

  @override
  String get gymPassPhoto => '從照片或截圖';

  @override
  String get gymPassPhotoHint => '例如健身房 App 裡的截圖';

  @override
  String get gymPassType => '輸入號碼';

  @override
  String get gymPassTypeHint => '條碼：輸入下方印著的號碼';

  @override
  String get gymPassNotFound => '這張圖裡沒有 QR 碼。換一張更清楚的，或直接輸入號碼。';

  @override
  String get gymPassName => '健身房名稱';

  @override
  String get gymPassDefaultName => '我的健身房';

  @override
  String get gymPassCode => '號碼';

  @override
  String get gymPassFormat => '條碼類型';

  @override
  String get gymPassInvalid => '這個號碼不符合此類條碼的格式';

  @override
  String get gymPassShowHint => '對準掃描器即可，亮度會自動調高。';

  @override
  String get gymPassDeleted => '通行證已刪除';

  @override
  String get gymPassEdit => '編輯通行證';

  @override
  String get gymPassShow => '進門時出示';

  @override
  String get gymPassPrivate => '只存在你的手機上，不會上傳任何內容。';

  @override
  String get gymPassColor => '顏色';

  @override
  String get gymPassRescan => '重新讀取';

  @override
  String get gymPassReading => '正在讀取…';

  @override
  String get gymPassSettingHint => '個人資料裡的健身房會員卡';

  @override
  String get gymPassMember => '會員';

  @override
  String get widgetHintActivity => '你的訓練日分布圖';

  @override
  String get widgetHintStats => '本週連續天數、訓練量與次數';

  @override
  String get widgetHintBody => '你練過的肌肉';

  @override
  String get widgetHintToday => '一眼看清：今天練了嗎？';

  @override
  String get widgetHintWeek => '本週計畫，逐日顯示';

  @override
  String get supportHintBug => '在 GitHub 上告訴我哪裡出了問題';

  @override
  String get supportHintFeature => '為 App 提個想法';

  @override
  String get supportHintStar => '讓更多人找到它';

  @override
  String get supportHintCoffee => '支持開發。免費且無廣告';

  @override
  String get bodyweightNoteHint => '新增備註：感覺如何、在嘗試什麼…（選填）';

  @override
  String exerciseUnitSwitch(String unit) {
    return '此動作使用 $unit';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => '次數';

  @override
  String weightCol(String unit) {
    return '重量 ($unit)';
  }

  @override
  String get repsTitle => '次數';

  @override
  String weightTitle(String unit) {
    return '重量 ($unit)';
  }

  @override
  String get sessionComplete => '訓練已記錄';

  @override
  String get finishHeadlinePr => '新的個人紀錄';

  @override
  String get finishHeadlineGoal => '已達成本週目標';

  @override
  String get finishHeadlineStreak => '連續紀錄保持中';

  @override
  String get finishHeadlineDefault => '又完成一次訓練';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs 個動作',
      one: '1 個動作',
    );
    return '你在 $_temp0中舉出了新高。已記錄下來。';
  }

  @override
  String get finishBodyGoal => '你已完成本週預定的訓練次數。';

  @override
  String finishBodyStreak(int streak) {
    return '連續 $streak 天。最難的是不要停下來。';
  }

  @override
  String get finishBodyDefault => '已記錄並計入。持續才會帶來進步。';

  @override
  String get vsLastTime => '與上次相比';

  @override
  String get firstTime => '首次記錄';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 個新紀錄',
      one: '$n 個新紀錄',
    );
    return '$_temp0';
  }

  @override
  String get duration => '時長';

  @override
  String get setsCaps => '組數';

  @override
  String exerciseXofY(int i, int n) {
    return '動作 $i/$n';
  }

  @override
  String get decrease => '減少';

  @override
  String get increase => '增加';

  @override
  String markSet(int n) {
    return '將第 $n 組標記為完成';
  }

  @override
  String get pauseWorkout => '暫停訓練';

  @override
  String get resumeWorkout => '繼續訓練';

  @override
  String get discardTitle => '捨棄這次訓練？';

  @override
  String get discardBody => '這次訓練的組數資料將會遺失。';

  @override
  String get keepTraining => '繼續訓練';

  @override
  String get discard => '捨棄';

  @override
  String get notifRestChannel => '休息計時器';

  @override
  String get notifRestChannelWhy => '在組間休息結束時通知你';

  @override
  String get notifAlertChannel => '休息計時器（提醒）';

  @override
  String get notifAlertChannelWhy => '休息一結束就顯示橫幅提醒';

  @override
  String get restOverTitle => '休息結束';

  @override
  String get restOverBody => '繼續吧，下一組在等你。';

  @override
  String get allTimeSessions => '訓練';

  @override
  String get allTimeTime => '時間';

  @override
  String get allTimeSets => '組數';

  @override
  String get consistency => '持續性';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已記錄 $n 次訓練',
      one: '已記錄 $n 次訓練',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    return '連續 $n 天';
  }

  @override
  String get bodyweight => '體重';

  @override
  String get logBodyweight => '記錄體重';

  @override
  String get trackWeight => '追蹤你的體重變化';

  @override
  String get muscleMap => '肌肉地圖';

  @override
  String get bodyMap => '身體圖';

  @override
  String get days7 => '7 天';

  @override
  String get days30 => '30 天';

  @override
  String get days90 => '90 天';

  @override
  String get days365 => '1 年';

  @override
  String get daysAll => '全部';

  @override
  String get weeklyAvgTitle => '每週平均';

  @override
  String weekOfDate(String date) {
    return '$date 那週';
  }

  @override
  String weightChangeRange(String change) {
    return '這段時間 $change';
  }

  @override
  String get heatLow => '未訓練';

  @override
  String get heatHigh => '最大訓練量';

  @override
  String get muscleMapEmpty => '記錄一次訓練後，你的身體會在這裡開始亮起。';

  @override
  String get muscleMapHint => '點選肌肉查看訓練情況。';

  @override
  String muscleMapBehind(String names) {
    return '落後：$names';
  }

  @override
  String ofTarget(int pct) {
    return '目標的 $pct%';
  }

  @override
  String get muscleSplit => '肌群分布';

  @override
  String get personalRecords => '個人紀錄';

  @override
  String get strength1rm => '力量 · 估算 1RM';

  @override
  String get strengthEmpty => '同一動作記錄兩次後，力量曲線會顯示在這裡。';

  @override
  String oneRmEst(String w) {
    return '估算 1RM：$w';
  }

  @override
  String get restDayShort => '休息日';

  @override
  String get restDay => '休息日，沒有紀錄。';

  @override
  String get delete => '刪除';

  @override
  String get deleteEntry => '刪除此紀錄？';

  @override
  String deleteEntryBody(String name) {
    return '「$name」會從這一天、紀錄與圖表中移除。';
  }

  @override
  String get bodyweightHistory => '歷史';

  @override
  String get exercisesCaps => '動作';

  @override
  String get timeCaps => '時間';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '資料庫中有 $n 個動作',
      one: '資料庫中有 $n 個動作',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => '搜尋動作';

  @override
  String get muscleFilter => '肌群';

  @override
  String get levelFilter => '等級';

  @override
  String get kindLabel => '類型';

  @override
  String get kindStrength => '力量';

  @override
  String get kindCalisthenics => '自重訓練';

  @override
  String get kindCardio => '有氧';

  @override
  String get kindStretch => '伸展';

  @override
  String get newExercise => '新增動作';

  @override
  String get exerciseName => '動作名稱';

  @override
  String get equipmentLabel => '器材';

  @override
  String get addExercise => '新增動作';

  @override
  String get advanced => '進階';

  @override
  String get demoMedia => '示範';

  @override
  String get addMedia => '新增媒體';

  @override
  String get mediaHint => '圖片、GIF 或影片';

  @override
  String get changeMedia => '變更';

  @override
  String get videoSelected => '已選擇影片';

  @override
  String get favouritesOnly => '收藏';

  @override
  String get noFavouritesYet => '尚無收藏';

  @override
  String get noFavouritesHint => '點選動作旁的星號即可收藏在這裡。';

  @override
  String get clearFilters => '清除篩選條件';

  @override
  String get quickAddAmount => '吃了多少';

  @override
  String get homeCardsTitle => '首頁卡片';

  @override
  String get homeCardsHint => '開啟的內容會顯示在首頁';

  @override
  String get homeCardFocus => '今天';

  @override
  String get homeCardSteps => '步數';

  @override
  String get homeCardWeek => '本週';

  @override
  String get homeCardRoutines => '訓練計畫';

  @override
  String get homeCardRecommended => '推薦';

  @override
  String get textSizeSetting => '文字大小';

  @override
  String get textSizeSmall => '小';

  @override
  String get textSizeNormal => '標準';

  @override
  String get textSizeLarge => '大';

  @override
  String get textSizeHint => '在手機文字大小之上再調整';

  @override
  String get calmMotionSetting => '減少動畫';

  @override
  String get calmMotionHint => '頁面出現時不再滑入';

  @override
  String get dishArchive => '封存';

  @override
  String get dishUnarchive => '還原';

  @override
  String get dishArchivedToast => '料理已封存';

  @override
  String get filterShowLabel => '顯示';

  @override
  String get noExercisesFound => '找不到動作';

  @override
  String get noExercisesHint => '試試其他搜尋方式或清除篩選條件。';

  @override
  String get personalRecord => '個人紀錄';

  @override
  String get history => '歷史';

  @override
  String get noHistory => '尚無訓練紀錄。進行這個動作以建立歷史資料。';

  @override
  String get notes => '筆記';

  @override
  String get notePlaceholder => '提示、設定、感受…';

  @override
  String notHere(String gear, String place) {
    return '$place 沒有 $gear';
  }

  @override
  String get notHereWhy => '換成你今天真的能使用的器材。';

  @override
  String get altHere => '你在這裡可以做的';

  @override
  String get places => '我的地點';

  @override
  String get placesHint => '設定每個地點有哪些器材，資料庫就只會顯示你實際能做的動作。';

  @override
  String get placeAll => '任何地方';

  @override
  String get placeNew => '新增地點';

  @override
  String get placeNamePlaceholder => '家、健身房、公園…';

  @override
  String get placeGearLabel => '可用器材';

  @override
  String placeExercises(int n) {
    return '這裡有 $n 個動作';
  }

  @override
  String get placeEmptyTitle => '隨時隨地訓練';

  @override
  String get placeEmptyBody => '地點就是你在那裡擁有的器材清單。先選一個開始，之後可再編輯。';

  @override
  String get placeDeleteTitle => '刪除地點';

  @override
  String get placeDeleteBody => '只會刪除地點，你的動作與訓練會保留。';

  @override
  String get placeGym => '健身房';

  @override
  String get placeHome => '家';

  @override
  String get placeOutdoors => '戶外';

  @override
  String get placeFilterLabel => '地點';

  @override
  String get noGearOnly => '無器材';

  @override
  String placeActive(String name) {
    return '在 $name 訓練';
  }

  @override
  String get journal => '日誌';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 則筆記',
      one: '1 則筆記',
      zero: '沒有筆記',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => '筆記';

  @override
  String get noteKindPlan => '計畫';

  @override
  String get noteKindDone => '成功';

  @override
  String get noteKindPain => '不適';

  @override
  String get noteFilterAll => '全部';

  @override
  String get newNote => '新增筆記';

  @override
  String get editNote => '編輯筆記';

  @override
  String get addNote => '新增筆記';

  @override
  String get noteEmptyTitle => '尚無任何筆記';

  @override
  String get noteEmptyBody => '記錄提示、下次計畫、訓練感受，想的話也可附上照片或影片。';

  @override
  String get noteNoneForExercise => '此動作尚無筆記。';

  @override
  String get noteKindLabel => '類型';

  @override
  String get noteTextLabel => '筆記';

  @override
  String get noteDateLabel => '日期';

  @override
  String get noteExerciseLabel => '動作';

  @override
  String get noteMediaLabel => '照片與影片';

  @override
  String get noteGeneral => '無動作';

  @override
  String get noteAttach => '附加';

  @override
  String get noteRemoveMedia => '移除附件';

  @override
  String get deleteNoteTitle => '刪除筆記';

  @override
  String get deleteNoteBody => '筆記及所有附件將永久刪除。';

  @override
  String get noteToday => '今天';

  @override
  String get noteYesterday => '昨天';

  @override
  String get noteAllNotes => '所有筆記';

  @override
  String get noteCalendar => '日曆';

  @override
  String get noteNoneOnDay => '這一天沒有任何筆記';

  @override
  String get noteAddOnDay => '為這一天新增筆記';

  @override
  String get notePrevMonth => '上個月';

  @override
  String get noteNextMonth => '下個月';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '本月 $n 則筆記',
      one: '本月 1 則筆記',
      zero: '本月沒有筆記',
    );
    return '$_temp0';
  }

  @override
  String get measures => '身體尺寸';

  @override
  String get measuresHint => '從頸部到小腿，不只看槓鈴，也觀察身體的變化。';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 筆測量',
      one: '1 筆測量',
      zero: '沒有測量',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => '尚未測量';

  @override
  String get measureHistory => '歷史';

  @override
  String get measureNeck => '頸部';

  @override
  String get measureShoulders => '肩';

  @override
  String get measureChest => '胸圍';

  @override
  String get measureArm => '手臂';

  @override
  String get measureForearm => '前臂';

  @override
  String get measureWaist => '腰圍';

  @override
  String get measureHips => '臀圍';

  @override
  String get measureThigh => '大腿';

  @override
  String get measureCalf => '小腿';

  @override
  String get measureBodyfat => '體脂';

  @override
  String get timeline => '時間軸';

  @override
  String get hidePhotos => '隱藏照片';

  @override
  String get showPhotos => '顯示照片';

  @override
  String get timelineHint => '相同姿勢、相同地點、相同光線。一年後你會難以置信。';

  @override
  String get timelineEmptyTitle => '第一張照片會開始追蹤';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 張照片',
      one: '1 張照片',
      zero: '沒有照片',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => '正面';

  @override
  String get poseSide => '側面';

  @override
  String get poseBack => '背面';

  @override
  String get photoEvery => '提醒我';

  @override
  String photoEveryDays(int n) {
    return '每 $n 天';
  }

  @override
  String get photoEveryOff => '永不';

  @override
  String get timelineEvery => '每隔以下天數分組';

  @override
  String get custom => '自訂';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '距下一張照片還有 $n 天',
      one: '下一張照片是明天',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => '該拍照片了，今天拍一張吧';

  @override
  String get addTodayPhotos => '新增今天的照片';

  @override
  String posePhoto(String pose) {
    return '$pose照片';
  }

  @override
  String get compare => '比較';

  @override
  String get compareNeedTwo => '在不同的兩天拍攝相同姿勢，就能在這裡比較。';

  @override
  String dayNumber(int n) {
    return '第 $n 天';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '相隔 $n 天',
      one: '相隔 1 天',
      zero: '同一天',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => '刪除這一天';

  @override
  String get deleteDayBody => '這一天的照片也會永久刪除。';

  @override
  String get timelinePhotos => '照片';

  @override
  String get timelineBody => '肌肉地圖';

  @override
  String get timelineBodyEmpty => '記錄訓練後，肌肉地圖會開始填滿，不需要照片。';

  @override
  String get timelineBodyHint => '由你自己的組數資料建立，不會上傳任何內容。';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 次訓練',
      one: '1 次訓練',
      zero: '沒有訓練',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => '進度照片';

  @override
  String get notifPhotoChannelWhy => '到下一張進度照片時間時提醒你。';

  @override
  String get notifPhotoTitle => '該拍進度照片了';

  @override
  String notifPhotoBody(int n) {
    return '距上一張已 $n 天。相同姿勢、相同光線。';
  }

  @override
  String get share => '分享';

  @override
  String get sharePick => '你想顯示什麼？';

  @override
  String get shareStreak => '連續紀錄與持續性';

  @override
  String get shareBody => '訓練肌群';

  @override
  String get shareCompare => '之前 / 之後';

  @override
  String get shareHint => '卡片在你的手機上建立。直到你選擇傳送位置前，任何內容都不會離開手機。';

  @override
  String get shareFailed => '無法建立卡片';

  @override
  String get shareWeekOf => '最近 7 天';

  @override
  String get shareStreakLabel => '連續天數';

  @override
  String get shareSessionsLabel => '訓練';

  @override
  String get shareVolumeLabel => '訓練量';

  @override
  String get restForExercise => '此動作的休息';

  @override
  String get restUsingDefault => '使用預設時間';

  @override
  String get restCustom => '僅此動作';

  @override
  String get setType => '組別類型';

  @override
  String get setTypeNormal => '正式組';

  @override
  String get setTypeWarmup => '暖身';

  @override
  String get setTypeDrop => '遞減組';

  @override
  String get setTypeFailure => '力竭';

  @override
  String get addWarmup => '暖身';

  @override
  String platesPerSide(String plates) {
    return '每側：$plates';
  }

  @override
  String get howTo => '如何進行';

  @override
  String get similar => '類似';

  @override
  String get primaryLabel => '主要';

  @override
  String get secondaryLabel => '次要';

  @override
  String get none => '無';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 組',
      one: '$n 組',
    );
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return '訓練量 $v';
  }

  @override
  String get weeklyPlan => '每週計畫';

  @override
  String get yourRoutines => '你的課表';

  @override
  String get noRoutines => '尚無課表。建立一個並加入你的動作。';

  @override
  String get newRoutine => '新增課表';

  @override
  String get routineName => '課表名稱';

  @override
  String get schedule => '排程';

  @override
  String get addFromList => '從下方清單新增動作。';

  @override
  String get addExercises => '新增動作';

  @override
  String get deleteRoutine => '刪除此課表？';

  @override
  String exercisesWithCount(int n) {
    return '動作 · $n';
  }

  @override
  String setDay(String day) {
    return '設定 $day';
  }

  @override
  String get newRoutineName => '新增課表';

  @override
  String get dragToReorder => '拖曳帶點的把手調整順序，這就是你的訓練順序。';

  @override
  String reorderHandle(String name) {
    return '重新排序 $name';
  }

  @override
  String get removeFromRoutine => '從課表移除';

  @override
  String get dropExercise => '移除此動作？';

  @override
  String dropExerciseBody(String name) {
    return '「$name」會從這次訓練移除。已記錄的內容不會遺失。';
  }

  @override
  String get drop => '移除';

  @override
  String get resetData => '刪除我的所有資料';

  @override
  String get resetTitle => '全部刪除？';

  @override
  String get resetBody => '訓練、紀錄、課表、筆記與個人檔案都會刪除。此操作無法復原，如有需要請先匯出備份。';

  @override
  String get resetConfirm => '全部刪除';

  @override
  String get resetDone => '所有資料已刪除';

  @override
  String get support => '支援';

  @override
  String get reportBug => '回報錯誤';

  @override
  String get requestFeature => '建議功能';

  @override
  String get starOnGithub => '在 GitHub 給星';

  @override
  String get buyCoffee => '請我喝咖啡';

  @override
  String get cantOpenLink => '無法開啟連結';

  @override
  String get theme => '主題';

  @override
  String get darkTheme => '深色';

  @override
  String get lightTheme => '淺色';

  @override
  String get amoledTheme => 'AMOLED 純黑';

  @override
  String get editDuration => '訓練時長';

  @override
  String get sessionName => '訓練名稱';

  @override
  String get nameWorkout => '取個名字';

  @override
  String get sessionNameHint => '例如：腿、推、全身';

  @override
  String get secondaryPickHint => '點選這個動作還會鍛鍊到的其他肌肉。';

  @override
  String get languageLabel => '語言';

  @override
  String get unitsLabel => '單位';

  @override
  String get restTimer => '休息計時器';

  @override
  String get alarmBlockedTitle => '通知已關閉';

  @override
  String get alarmBlockedBody => '螢幕鎖定時休息鬧鐘不會響';

  @override
  String get alarmBlockedAction => '開啟';

  @override
  String get alarmSound => '鬧鐘聲音';

  @override
  String get alarmDefaultName => '預設';

  @override
  String get alarmSoundHint => '使用自己的聲音，最長 15 秒';

  @override
  String get alarmChoose => '選擇聲音…';

  @override
  String get alarmPreview => '播放目前聲音';

  @override
  String get alarmReset => '重設為預設聲音';

  @override
  String get alarmTooLong => '這個聲音超過 15 秒';

  @override
  String get alarmInvalid => '無法讀取此音訊檔案';

  @override
  String alarmChanged(String name) {
    return '鬧鐘聲音設為「$name」';
  }

  @override
  String get alarmChangedDefault => '已恢復預設聲音';

  @override
  String get addActivityWidget => '新增活動小工具';

  @override
  String get addStatsWidget => '新增統計小工具';

  @override
  String get pinUnsupported => '請從啟動器的小工具選單加入';

  @override
  String get background => '背景';

  @override
  String get bgNone => '無';

  @override
  String get bgDots => '圓點';

  @override
  String get bgGrid => '格線';

  @override
  String get exportCsv => '匯出訓練（CSV）';

  @override
  String get exportBackup => '匯出備份（ZIP）';

  @override
  String get importBackup => '匯入備份';

  @override
  String get importHint => '選擇從 GymMane 匯出的 .zip 備份（或舊版 .json）。目前資料（包括媒體）將被取代。';

  @override
  String get import => '匯入';

  @override
  String get chooseFile => '選擇檔案';

  @override
  String get importFromApp => '從其他應用程式匯入';

  @override
  String get importUnknownFormat => '此檔案需要包含日期、動作、次數與重量欄位';

  @override
  String get importZipNoWeights => '此 ZIP 中沒有體重檔案';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已匯入 $n 筆體重紀錄',
      one: '已匯入 $n 筆體重紀錄',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => '無法讀取此檔案';

  @override
  String get importUnitTitle => '這個檔案使用哪種單位？';

  @override
  String get importUnitBody => '此匯出檔未標示重量單位。';

  @override
  String get importNothing => '沒有新的內容可匯入';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已匯入 $n 次訓練',
      one: '已匯入 $n 次訓練',
    );
    return '$_temp0';
  }

  @override
  String get aboutGymmane => '關於 GymMane';

  @override
  String get yourProfile => '你的個人檔案';

  @override
  String get autofills => '自動填入計算器';

  @override
  String get onbUnitsWhy => '用於重量、圍度與距離。可隨時在設定中變更。';

  @override
  String get nameLabel => '姓名';

  @override
  String get sexLabel => '性別';

  @override
  String get macroProtein => '蛋白質';

  @override
  String get macroCarbs => '碳水化合物';

  @override
  String get macroFat => '脂肪';

  @override
  String get male => '男性';

  @override
  String get female => '女性';

  @override
  String get ageLabel => '年齡';

  @override
  String get heightLabel => '身高';

  @override
  String get weightLabel => '體重';

  @override
  String get weeklyGoal => '每週目標';

  @override
  String get activityLabel => '活動量';

  @override
  String get addPhoto => '新增照片';

  @override
  String get removePhoto => '移除照片';

  @override
  String get takePhoto => '拍照';

  @override
  String get chooseGallery => '從相簿選擇';

  @override
  String get backupImported => '備份已匯入';

  @override
  String get backupFailed => '無法讀取此備份';

  @override
  String get nothingToExport => '尚無可匯出的內容，請先記錄一次訓練';

  @override
  String calculatorsCount(int n) {
    return '$n 個訓練計算器';
  }

  @override
  String get result => '結果';

  @override
  String get weightLifted => '舉起重量';

  @override
  String get repsPerformed => '完成次數';

  @override
  String get neck => '頸部';

  @override
  String get waist => '腰圍';

  @override
  String get hip => '臀圍（女性）';

  @override
  String get targetWeight => '目標體重';

  @override
  String get workingWeight => '訓練重量';

  @override
  String get activityLevel => '活動等級';

  @override
  String get barWeight => '槓鈴重量';

  @override
  String get perSide => '每側';

  @override
  String get justTheBar => '只有槓鈴桿。';

  @override
  String perSideCount(int n) {
    return '每側 × $n';
  }

  @override
  String get toolNameRm => '1RM';

  @override
  String get toolNameBmi => 'BMI';

  @override
  String get toolNameCal => '卡路里';

  @override
  String get toolNameBf => '體脂';

  @override
  String get toolNamePlate => '槓片';

  @override
  String get toolNameWarmup => '暖身';

  @override
  String get toolTitleRm => '1RM 計算器';

  @override
  String get toolTitleBmi => 'BMI 計算器';

  @override
  String get toolTitleCal => '卡路里與宏量營養素';

  @override
  String get toolTitleBf => '體脂率';

  @override
  String get toolTitlePlate => '槓片計算器';

  @override
  String get toolTitleWarmup => '暖身組';

  @override
  String get toolHintRm => '估算單次最大重量（Epley 公式）';

  @override
  String get toolHintCal => '估算每日維持所需熱量';

  @override
  String get toolHintBf => '依美國海軍法估算';

  @override
  String get toolHintPlate => '槓鈴總重量';

  @override
  String get toolHintWarmup => '目標訓練重量';

  @override
  String get toolDescRm => '估算單次最大重量';

  @override
  String get toolDescBmi => '身體質量指數';

  @override
  String get toolDescCal => '卡路里與宏量營養素';

  @override
  String get toolDescBf => '體脂百分比';

  @override
  String get toolDescPlate => '槓片計算器';

  @override
  String get toolDescWarmup => '漸進暖身組';

  @override
  String get bmiUnderweight => '體重過輕';

  @override
  String get bmiNormal => '正常體重';

  @override
  String get bmiOverweight => '過重';

  @override
  String get bmiObese => '肥胖';

  @override
  String get actSedentary => '久坐';

  @override
  String get actLight => '輕度';

  @override
  String get actActive => '活躍';

  @override
  String get actModerate => '中等';

  @override
  String get muscleChest => '胸';

  @override
  String get muscleBack => '背';

  @override
  String get muscleLowerBack => '下背';

  @override
  String get muscleShoulders => '肩';

  @override
  String get muscleBiceps => '二頭肌';

  @override
  String get muscleTriceps => '三頭肌';

  @override
  String get muscleForearm => '前臂';

  @override
  String get muscleTrapezius => '斜方肌';

  @override
  String get muscleAbdomen => '腹肌';

  @override
  String get muscleObliques => '腹斜肌';

  @override
  String get muscleQuads => '股四頭肌';

  @override
  String get muscleHamstrings => '腿後肌';

  @override
  String get muscleGlutes => '臀肌';

  @override
  String get muscleCalves => '小腿';

  @override
  String get mgChest => '胸';

  @override
  String get mgBack => '背';

  @override
  String get mgLegs => '腿部';

  @override
  String get mgShoulders => '肩';

  @override
  String get mgArms => '手臂';

  @override
  String get mgCore => '核心';

  @override
  String get equipBarbell => '槓鈴';

  @override
  String get equipDumbbell => '啞鈴';

  @override
  String get equipCable => '滑輪';

  @override
  String get equipMachine => '機械';

  @override
  String get equipBodyweight => '自體重量';

  @override
  String get equipWeighted => '負重';

  @override
  String get equipBand => '彈力帶';

  @override
  String get equipKettlebell => '壺鈴';

  @override
  String get equipRings => '吊環';

  @override
  String get equipOther => '其他';

  @override
  String get diffBeginner => '初學者';

  @override
  String get diffAdvanced => '進階';

  @override
  String get diffIntermediate => '中階';

  @override
  String get about => '關於';

  @override
  String version(String v) {
    return '版本 $v';
  }

  @override
  String get freeForever => '永久免費';

  @override
  String get freeForeverWhy => '無訂閱、無廣告、沒有付費鎖定功能。';

  @override
  String get fullyOffline => '100% 離線';

  @override
  String get fullyOfflineWhy => '不需帳號、不連伺服器。你的訓練資料永遠不會離開這支手機。';

  @override
  String get yoursToTake => '資料屬於你';

  @override
  String get yoursToTakeWhy => '隨時匯出為 CSV，並可一次刪除所有資料。';

  @override
  String get whatsInside => '內容';

  @override
  String exercisesInside(int n) {
    return '$n 個動作';
  }

  @override
  String get exercisesInsideWhy => '每個動作都有動畫與逐步說明。';

  @override
  String get calculatorsInside => '12 個計算器';

  @override
  String get calculatorsInsideWhy =>
      '1RM、槓片、BMI、卡路里、體脂、FFMI、暖身、RPE 重量與 DOTS、Wilks 力量評分，全都基於公開公式。';

  @override
  String get mathInside => '透明計算';

  @override
  String get mathInsideWhy => '訓練量、紀錄與組數都依你的資料計算，沒有只是裝飾的數字。';

  @override
  String get streakCaps => '連續';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '天',
      one: '天',
    );
    return '$_temp0';
  }

  @override
  String get reset => '重設';

  @override
  String get welcomeKicker => '歡迎使用';

  @override
  String get welcomeBlurb => '所有資料都留在手機上。不需帳號、不需網路、不用付費。';

  @override
  String get welcomeStart => '開始';

  @override
  String onbStep(int i, int n) {
    return '第 $i 步，共 $n 步';
  }

  @override
  String get onbNameTitle => '我們該怎麼稱呼你？';

  @override
  String get onbNameHint => '你的名字';

  @override
  String get onbPhotoAdd => '新增照片';

  @override
  String get onbPhotoChange => '更換照片';

  @override
  String get onbPhotoTitle => '替你的個人檔案配張頭像';

  @override
  String get onbPhotoWhy => '可選。照片只存在手機裡，隨時可以在個人檔案裡更換。';

  @override
  String get onbPhotoLater => '稍後';

  @override
  String get onbNameWhy => '僅用於稱呼你。永遠不會離開你的手機。';

  @override
  String get onbBodyTitle => '一些數據';

  @override
  String get onbBodyWhy => '這些資料用於計算器，你可以隨時在設定中修改。';

  @override
  String get onbGoalTitle => '你多久訓練一次？';

  @override
  String get onbGoalWhy => '設定每週目標。請務實，不要過度勉強。';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '每週 $n 次訓練',
      one: '每週 $n 次訓練',
    );
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => '公斤還是磅？';

  @override
  String get next => '下一步';

  @override
  String get back => '返回';

  @override
  String get skip2 => '略過';

  @override
  String get madeWithLoveBy => '用心製作';

  @override
  String get sourceCode => '原始碼';

  @override
  String get suggested => '建議';

  @override
  String get results => '結果';

  @override
  String get noMatches => '沒有符合此搜尋的動作。';

  @override
  String get tapToEdit => '點選鉛筆修正紀錄，或點垃圾桶刪除。';

  @override
  String get editEntry => '編輯';

  @override
  String get editEntryHint => '修正任何一組的次數或重量。';

  @override
  String get removeSet => '刪除本組';

  @override
  String get continueWorkout => '繼續';

  @override
  String get continueWorkoutBody => '訓練會以已勾選的組數繼續。再次完成後，會以原始日期儲存。';

  @override
  String get addBodyWidget => '新增肌肉地圖小工具';

  @override
  String get repsOnly => '僅次數';

  @override
  String get repsOnlyHint => '此動作不記錄重量。';

  @override
  String get eachSide => '左右各一次';

  @override
  String get eachSideHint => '計時器每側各跑一次，兩側都做完後才開始休息。';

  @override
  String get useDefaultArt => '恢復預設插圖';

  @override
  String daysShort(int n) {
    return '$n 天';
  }

  @override
  String get focusCard => '今日重點';

  @override
  String get autoAdvance => '自動前往下一個';

  @override
  String get keepScreenOn => '訓練時保持螢幕開啟';

  @override
  String get lockWorkout => '鎖定螢幕';

  @override
  String get unlockWorkout => '解鎖';

  @override
  String get holdToUnlock => '長按以解鎖';

  @override
  String get liveChannel => '訓練進行中';

  @override
  String get liveChannelWhy => '訓練時顯示目前的動作、組數和休息計時';

  @override
  String liveSet(int n, int total) {
    return '第 $n 組，共 $total 組';
  }

  @override
  String get liveResting => '休息中';

  @override
  String get liveAllDone => '所有組數已完成';

  @override
  String get autoAdvanceHint => '最後一組後進入下一個';

  @override
  String get placePlates => '槓片與槓鈴桿';

  @override
  String get platesAll => '全部可用';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 種尺寸',
      one: '$n 種尺寸',
    );
    return '$_temp0';
  }

  @override
  String get platePairs => '對數';

  @override
  String plateAchievable(String w) {
    return '最接近的可用重量：$w';
  }

  @override
  String get autoWarmup => '從暖身組開始';

  @override
  String get autoWarmupHint => '開啟訓練時加入漸進暖身組。';

  @override
  String get trainReminder => '訓練提醒';

  @override
  String get trainReminderHint => '在這個時間提醒你，但只會在課表排定的日子提醒。';

  @override
  String get reminderExactTime => '精確時間';

  @override
  String get toastSoundSetting => '提示音';

  @override
  String get toastSoundHint => '每則提示一聲輕響';

  @override
  String get notifTrainChannel => '訓練提醒';

  @override
  String get notifTrainChannelWhy => '在你安排的日子提醒你訓練。';

  @override
  String get notifTrainTitle => '該訓練了';

  @override
  String get notifTrainBody => '你的課表在等你。';

  @override
  String get planIntro => '請只使用此清單中的動作為我建立訓練課表。';

  @override
  String get planFormat => '只以 JSON 回覆，格式如下：';

  @override
  String get planNothing => '此檔案中的動作都與你的資料庫不符';

  @override
  String get planFailed => '這個檔案不是 GymMane 能讀取的課表';

  @override
  String get routineGroup => '群組';

  @override
  String get newGroup => '新增群組';

  @override
  String get noGroup => '無群組';

  @override
  String get groupNameHint => '推 / 拉 / 腿、5×5…';

  @override
  String get filters => '篩選條件';

  @override
  String get setsPlannedHint => '為每個動作選擇需要的組數。訓練開啟時會全部準備好。';

  @override
  String get nextTime => '下次';

  @override
  String get nextHold => '維持相同重量，直到完成所有次數';

  @override
  String get bgPhoto => '你的照片';

  @override
  String get bgPhotoPick => '選擇照片';

  @override
  String get bgPhotoChange => '變更照片';

  @override
  String get bgPhotoRemove => '移除照片';

  @override
  String get bgDim => '變暗程度';

  @override
  String get dimSoft => '輕微';

  @override
  String get dimMedium => '中等';

  @override
  String get dimStrong => '強烈';

  @override
  String get bgPhotoHint => '它會顯示在整個介面背後，並加深以保持可讀性。';

  @override
  String get reminderSmart => '智慧';

  @override
  String get reminderFixed => '固定時間';

  @override
  String get reminderSmartHint => '它會使用你實際訓練的日子與時間；如果當天已訓練，就不再提醒。';

  @override
  String get reminderSmartEmpty => '再記錄幾次訓練，讓它學習你的習慣。';

  @override
  String habitFocus(String day) {
    return '你通常在 $day 訓練的內容';
  }

  @override
  String get duplicateRoutine => '複製課表';

  @override
  String copySuffix(String name) {
    return '$name（副本）';
  }

  @override
  String get saveAsRoutine => '儲存為課表';

  @override
  String get savedAsRoutine => '已儲存為課表';

  @override
  String get templates => '現成課表';

  @override
  String get templatesHint => '以你的資料庫建立的經典課表，之後所有內容都可修改。';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已新增 $n 個課表',
      one: '已新增 $n 個課表',
    );
    return '$_temp0';
  }

  @override
  String get tplFullbody => '每週三次全身訓練，非常適合入門。';

  @override
  String get tplPpl => '推、拉、腿。每週三天或六天。';

  @override
  String get tplArnold => '胸背、肩臂、腿。經典六天分化。';

  @override
  String get tplUpperlower => '上半身與下半身，每週四天。';

  @override
  String get tplStronglifts => '兩套五組五次的訓練交替進行。';

  @override
  String get tplStartingstrength => '每次訓練都有深蹲，兩套訓練交替進行。';

  @override
  String get tplHome => '只需要引體向上桿與地板。';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 天',
      one: '$n 天',
    );
    return '$_temp0';
  }

  @override
  String get logRpe => '記錄用力程度（RPE）';

  @override
  String get rpeHint => '10 = 無法再做一次；8 = 約還能做兩次。';

  @override
  String get superset => '超級組';

  @override
  String get supersetLink => '與下一個連接';

  @override
  String get supersetUnlink => '與下一個斷開';

  @override
  String get supersetHint => '連接的動作之間不休息，直接進入下一個動作。';

  @override
  String get jumpSet => '跳組';

  @override
  String get jumpSetHint => '每個串聯動作之後也休息，然後再做下一個。';

  @override
  String get jumpSetLink => '設為跳組';

  @override
  String get aiRoutine => 'AI 課表';

  @override
  String get aiIntro =>
      'GymMane 絕不直接與 AI 通訊。你先匯出動作清單，貼到你已在使用的 AI 助手，再把回覆匯入。任何資料都不會自行離開手機。';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '有 $n 個名稱不在你的資料庫',
      one: '有 1 個名稱不在你的資料庫',
    );
    return '$_temp0';
  }

  @override
  String get importOtherCsv => '任何包含日期、動作、次數與重量的 CSV';

  @override
  String get importAskApp => '需要其他應用程式？請求加入支援';

  @override
  String get awardFirstStepName => '第一步';

  @override
  String get awardFirstStepLine => '歡迎來到 GymMane。這個送給你。';

  @override
  String get awardFirstWorkoutName => '第一次訓練';

  @override
  String get awardFirstWorkoutLine => '第一次已記錄。這是最難的一次。';

  @override
  String get awardFirstRoutineName => '第一個課表';

  @override
  String get awardFirstRoutineLine => '現在你有一個可以持續回來執行的計畫。';

  @override
  String get awardFirstRecordName => '第一個紀錄';

  @override
  String get awardFirstRecordLine => '你在一個動作中刷新了最佳成績。';

  @override
  String get awardStreak3Name => '連續三天';

  @override
  String get awardStreak3Line => '連續三天。就是這樣開始的。';

  @override
  String get awardTonne1Name => '一噸';

  @override
  String get awardTonne1Line => '所有組數累計舉起一千公斤。';

  @override
  String get awardSets100Name => '一百組';

  @override
  String get awardSets100Line => '完成一百組，一組一組累積而來。';

  @override
  String get awardHours10Name => '十小時';

  @override
  String get awardHours10Line => '累積訓練十小時。';

  @override
  String get awardWorkouts50Name => '五十次訓練';

  @override
  String get awardWorkouts50Line => '你已完成五十次訓練。';

  @override
  String get awardHours50Name => '五十小時';

  @override
  String get awardHours50Line => '花了五十小時訓練。';

  @override
  String get awardsTitle => '獎牌';

  @override
  String get yearTitle => '你的年度';

  @override
  String get yearBestMonth => '最佳月份';

  @override
  String get yearMonths => '個月';

  @override
  String get awardSpinHint => '滑動獎牌讓它旋轉';

  @override
  String get awardUnlocked => '解鎖新成就';

  @override
  String get awardNice => '很棒！';

  @override
  String get awardSaveImage => '儲存圖片';

  @override
  String get awardSaved => '已儲存到相簿';

  @override
  String get awardStreak7Name => '七天';

  @override
  String get awardStreak7Line => '整整一週，一天都沒漏掉。';

  @override
  String get awardStreak30Name => '三十天';

  @override
  String get awardStreak30Line => '連續一個月。現在已成為習慣。';

  @override
  String get awardWorkouts100Name => '一百次訓練';

  @override
  String get awardWorkouts100Line => '從頭到尾記錄一百次訓練。';

  @override
  String get awardTonnes100Name => '一百噸';

  @override
  String get awardTonnes100Line => '你累積舉起的重量達到 100,000 公斤。';

  @override
  String get awardSets1000Name => '一千組';

  @override
  String get awardSets1000Line => '一組一組累積到一千。';

  @override
  String get profile => '個人檔案';

  @override
  String get editProfile => '編輯個人檔案';

  @override
  String get pickBadge => '徽章';

  @override
  String get statWorkouts => '訓練';

  @override
  String get statTrained => '訓練';

  @override
  String get statSets => '組數';

  @override
  String get statLifted => '舉起';

  @override
  String get statStreak => '連續';

  @override
  String get statDays => '天';

  @override
  String get unitHours => '小時';

  @override
  String get unitDays => '天';

  @override
  String get snapshots => '照片';

  @override
  String get snapNow => '現在拍攝';

  @override
  String get addCover => '新增封面';

  @override
  String get addTodayWidget => '今日訓練是否完成';

  @override
  String get photosCard => '你的照片';

  @override
  String get handleLabel => '使用者名稱';

  @override
  String get setupTitle => '填寫這些資料後，頁面其餘內容會自動填入';

  @override
  String get setupHint => '這裡的每個數字都來自你的紀錄。任何資料都不會傳送到其他地方。';

  @override
  String get setupWorkout => '記錄第一次訓練';

  @override
  String get setupWeight => '記錄體重';

  @override
  String get setupMeasures => '測量身體尺寸';

  @override
  String get setupPhoto => '拍第一張進度照片';

  @override
  String get progressTitle => '進度';

  @override
  String get tileVolume30 => '訓練量 · 30 天';

  @override
  String get tileAddWeight => '新增你的數值';

  @override
  String get heatToneTitle => '熱度顏色';

  @override
  String get heatToneHint => '只會改變格線與身體的顏色。';

  @override
  String get thisWeekTitle => '本週';

  @override
  String get momentsEmptyTitle => '這裡目前沒有內容';

  @override
  String get deletePhotoTitle => '刪除這張照片？';

  @override
  String get deletePhotoBody => '它將被永久刪除。';

  @override
  String get awardsEarned => '已獲得';

  @override
  String get awardsLocked => '未解鎖';

  @override
  String get awardStreak100Name => '一百天';

  @override
  String get awardWorkouts10Name => '十次訓練';

  @override
  String get awardWorkouts10Line => '前十次最能帶來改變。';

  @override
  String get awardWorkouts365Name => '三百六十五';

  @override
  String get awardWorkouts365Line => '相當於一年每一天的一次訓練，一次一次記錄下來。';

  @override
  String get awardTonnes10Name => '十噸';

  @override
  String get awardTonnes10Line => '一萬公斤從你手中舉起。';

  @override
  String get awardHours100Name => '一百小時';

  @override
  String get awardHours100Line => '計時器運轉著，在槓鈴下度過一百小時。';

  @override
  String awardWonOn(String date) {
    return '於 $date 獲得';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': '金色',
      'blue': '藍色',
      'green': '綠色',
      'other': '徽章',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return '自 $date 起';
  }

  @override
  String levelShort(int n) {
    return '等級 $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '距等級 $next 還有 $n 次訓練',
      one: '距等級 $next 還有 1 次訓練',
    );
    return '$_temp0';
  }

  @override
  String heightCm(int n) {
    return '$n 公分';
  }

  @override
  String heatToneName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'ember': '餘燼',
      'green': '綠色',
      'blue': '藍色',
      'mono': '灰色',
      'other': '顏色',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n 組';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return '本週 $n / $goal';
  }

  @override
  String momentCount(int n) {
    return '$n 張照片';
  }

  @override
  String photosSelected(int n) {
    return '已選 $n 張';
  }

  @override
  String deletePhotosTitle(int n) {
    return '刪除 $n 張照片？';
  }

  @override
  String get momentsEmptyHint => '拍下健身房、白板、上好槓片的槓鈴，任何你想記住的東西。照片留在手機上，只有你看得到。';

  @override
  String get awardStreak100Line => '連續一百天。這已不只是動力，而是習慣。';

  @override
  String get coverLabel => '封面';

  @override
  String get removeCover => '移除封面';

  @override
  String get startTitle => '開始訓練';

  @override
  String get logTitle => '記錄訓練';

  @override
  String get logHint => '不使用計時器，只要填入你做了什麼。';

  @override
  String get orStartFrom => '或從這裡開始';

  @override
  String get pickExercisesOption => '選擇動作';

  @override
  String get chooseFocusOption => '選擇重點';

  @override
  String get plannedRoutine => '已排定';

  @override
  String get logWorkoutAction => '記錄訓練';

  @override
  String get logging => '記錄中';

  @override
  String get placesLabel => '我的地點';

  @override
  String get undo => '復原';

  @override
  String get deleteSet => '刪除這一組';

  @override
  String get setDeleted => '已刪除這一組';

  @override
  String get removeWarmup => '移除熱身';

  @override
  String get addWeightAction => '增加重量';

  @override
  String get workoutOverview => '本次訓練';

  @override
  String get allExercisesShort => '全部';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total 組';
  }

  @override
  String get nowLabel => '現在';

  @override
  String get deleteWorkout => '刪除訓練';

  @override
  String get deleteWorkoutBody => '這次訓練及其所有組數都會從紀錄中刪除。';

  @override
  String get themeAuto => '自動';

  @override
  String get themeAutoHint => '跟隨手機';

  @override
  String get demoSizeTitle => '訓練時的動作示範';

  @override
  String get demoLarge => '大';

  @override
  String get demoSmall => '小';

  @override
  String get demoOff => '隱藏';

  @override
  String get demoLoopTitle => '示範動畫';

  @override
  String get demoLoopAlways => '循環';

  @override
  String get demoLoopShort => '10 秒';

  @override
  String get demoLoopHint => '播放約 10 秒後停在起始姿勢。點按示範即可再看一次。';

  @override
  String get alarmStyleTitle => '休息結束時';

  @override
  String get alarmStyleLoud => '一律響鈴';

  @override
  String get alarmStyleQuiet => '遵循靜音模式';

  @override
  String get alarmStyleVibrate => '僅震動';

  @override
  String get alarmStyleHint => '「一律響鈴」使用鬧鐘音量，靜音時也會響。「遵循靜音模式」使用通知音量，手機靜音時只會震動。';

  @override
  String get suggestedPicks => '為你推薦';

  @override
  String get moreOptions => '更多選項';

  @override
  String get suggestInWorkouts => '在快速訓練中推薦';

  @override
  String get suggestInWorkoutsHint => '關閉後不會出現在推薦中，但仍可手動加入。';

  @override
  String get onbPlaceTitle => '你在哪裡訓練？';

  @override
  String get onbPlaceWhy => '選出你訓練的所有地點。我們只會推薦你在每個地點能做的動作。';

  @override
  String get onbPlaceGear => '那裡有什麼器材？';

  @override
  String distanceCol(String unit) {
    return '距離（$unit）';
  }

  @override
  String get timeCol => '時間';

  @override
  String get timePerSideCol => '時間/每側';

  @override
  String get timeMinutesTitle => '時間（分鐘）';

  @override
  String get timeSecondsTitle => '時間（秒）';

  @override
  String distanceTitle(String unit) {
    return '距離（$unit）';
  }

  @override
  String get holdLabel => '撐住';

  @override
  String get stopLabel => '停止';

  @override
  String startHold(String time) {
    return '開始 · $time';
  }

  @override
  String get exerciseTypeLabel => '記錄方式';

  @override
  String get typeReps => '次數和重量';

  @override
  String get typeTime => '時間';

  @override
  String get typeCardio => '距離和時間';

  @override
  String get exerciseTypeHint => '跑步或游泳等有氧運動記錄距離和時間。平板支撐等靜態動作記錄時間。';

  @override
  String get howToLabel => '做法（選填）';

  @override
  String get howToHint => '每行一個步驟';

  @override
  String get editExercise => '編輯動作';

  @override
  String get saveChanges => '儲存變更';

  @override
  String get noStepsYet => '還沒有步驟。寫下你自己的做法，免得忘記。';

  @override
  String get addSteps => '寫下步驟';

  @override
  String get setTypeRestPause => '休息暫停';

  @override
  String get setTypeNormalInfo => '一般組，計入訓練量和個人紀錄。';

  @override
  String get setTypeWarmupInfo => '用於熱身的輕重量組，不計入訓練量和個人紀錄。';

  @override
  String get setTypeDropInfo => '一組結束後立刻降低重量，不休息繼續做。';

  @override
  String get setTypeFailureInfo => '做到無法再以標準動作完成一次為止。記錄實際完成的次數。';

  @override
  String get setTypeRestPauseInfo => '一組後休息 10 到 20 秒，再擠出幾次。';

  @override
  String get planFormatNotes =>
      '動作名稱請完全照清單上的寫。\"sets\"、\"reps\"、\"weight\"（使用指定單位）、以秒計的 \"rest\" 和 \"days\" 都是選填。\"superset\": true 會把動作和下一個連起來。多週計畫請像第二個範例一樣，把課表放在 \"weeks\" 裡。';

  @override
  String get planSets => '規劃組數';

  @override
  String get planSetsHint => '選擇每一組的類型、次數和重量。重量設為自動就會從上次訓練開始。';

  @override
  String get planHintReps => '選擇每組的類型和次數。「自動」會從上次訓練開始。';

  @override
  String get planHintTime => '選擇每組的類型和時長。「自動」會從上次訓練開始。';

  @override
  String get planHintTimeWeight => '選擇每組的類型、時長和重量。「自動」會從上次訓練開始。';

  @override
  String get planHintCardio => '選擇每組的距離和時長。「自動」會從上次訓練開始。';

  @override
  String get timeOnly => '僅計時';

  @override
  String get autoValue => '自動';

  @override
  String get clearPlan => '清除規劃';

  @override
  String get shareRoutine => '分享課表';

  @override
  String get shareWeek => '分享我的一週';

  @override
  String get shareWeekHint => '你所有的課表和各自的日子。';

  @override
  String shareMessage(String name) {
    return '$name，用 GymMane 開啟檔案即可加入。';
  }

  @override
  String get importRoutines => '匯入課表';

  @override
  String get importPasteHint => '在這裡貼上課表：從 GymMane 分享的、AI 的回答、JSON 或 CSV。';

  @override
  String get pasteAction => '貼上';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 個課表',
    );
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => '也使用它的每週安排';

  @override
  String get useTheirScheduleHint => '它帶來的日子會取代你在那幾天的安排。';

  @override
  String get addToMyRoutines => '加入我的課表';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已加入 $n 個課表',
    );
    return '$_temp0';
  }

  @override
  String get nothingToImport => '這裡沒有 GymMane 能匯入的內容';

  @override
  String get aiStepCopy => '複製這段請求。裡面有你的動作清單和 GymMane 讀得懂的格式。';

  @override
  String get aiStepAsk => '貼到任何 AI，說出你的需求：每週幾天、目標、幾週。';

  @override
  String get aiStepPaste => '把它的回答貼在下方並匯入，不需要檔案。';

  @override
  String get copyForAi => '複製給 AI';

  @override
  String get copiedDone => '已複製';

  @override
  String get aiPasteHint => '在這裡貼上 AI 的回答';

  @override
  String get importAction => '匯入';

  @override
  String get showFormat => '查看格式';

  @override
  String get shareAsFile => '以檔案分享';

  @override
  String get recoveryTab => '恢復';

  @override
  String recoveryOverall(int pct) {
    return '身體恢復 $pct%';
  }

  @override
  String get recoveryAllFresh => '全部都恢復了。今天練什麼都可以。';

  @override
  String recoveryStill(String muscles) {
    return '仍在恢復：$muscles';
  }

  @override
  String get recoveryTired => '疲勞';

  @override
  String get recoveryFresh => '恢復';

  @override
  String get recoveryHint => '點一下肌肉看它恢復了多少。越近的組數影響越大，越吃力的組數（依 RPE）影響更大。';

  @override
  String recoveryPct(int pct) {
    return '已恢復 $pct%';
  }

  @override
  String readyInHours(int h) {
    return '約 $h 小時後可練';
  }

  @override
  String get tplAbcd => '四天：胸和三頭、背和二頭、腿、肩和腹。';

  @override
  String get tplAbcde => '五天，每天一個部位：胸、背、腿、肩、手臂。';

  @override
  String get elapsedCaps => '已經過';

  @override
  String get tapToChange => '點一下更改';

  @override
  String get swipeToSkipHint => '將計時器往旁邊滑即可略過休息。';

  @override
  String get screenLocked => '螢幕已鎖定';

  @override
  String get lockedHint => '長按上方的指紋圖示即可解鎖';

  @override
  String get liveDoneSet => '完成這一組';

  @override
  String get liveSkipRest => '略過休息';

  @override
  String get livePause => '暫停';

  @override
  String get liveResume => '繼續';

  @override
  String get liveNext => '下一個';

  @override
  String liveUpNext(String name) {
    return '接下來：$name';
  }

  @override
  String get stickerOpen => '分享到照片上';

  @override
  String get stickerNoPhoto => '不用照片';

  @override
  String get stickerWorkout => '訓練';

  @override
  String get stickerStreak => '連續';

  @override
  String get stickerDate => '日期';

  @override
  String get stickerHint => '拖曳移動，雙指縮放或旋轉';

  @override
  String get stickerSaved => '已儲存到相簿';

  @override
  String get stickerWeek => '本週';

  @override
  String get getReady => '準備';

  @override
  String sideOfTwo(String n) {
    return '第 $n/2 側';
  }

  @override
  String get switchSides => '換另一側';

  @override
  String get stickerGallery => '相簿';

  @override
  String get stickerCamera => '相機';

  @override
  String get shareIntroTitle => '分享這個課表';

  @override
  String get shareIntroBody =>
      '傳給你的伴侶、朋友或家人。他們會收到一個小檔案，用 GymMane 開啟，一點就能加入，組數和重量都在。';

  @override
  String get removedFromRoutine => '已從課表移除';

  @override
  String get radarTitle => '最近 30 天';

  @override
  String get radarHint => '看看哪些部位需要多練';

  @override
  String get radarEmpty => '練幾天就能看到你的均衡情況';

  @override
  String get radarBalanced => '目前很均衡';

  @override
  String radarFocus(String list) {
    return '需要多練：$list';
  }

  @override
  String get countdownReady => '準備';

  @override
  String get countdownSkip => '點一下立即開始';

  @override
  String get countdownSetting => '開始前倒數';

  @override
  String get effortSetting => '記錄每組強度';

  @override
  String get effortHint =>
      'RPE：10 表示一次都做不動了，8 表示還能再做兩次。RIR 表示還剩幾次。記錄後，估算 1RM 會使用 RPE 表。';

  @override
  String get rirHint => '0 表示一次都做不動了，2 表示還能再做兩次。';

  @override
  String get addWeekWidget => '新增本週小工具';

  @override
  String get gamificationSetting => '獎牌和等級';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 次',
      one: '$n 次',
    );
    return '$_temp0';
  }

  @override
  String get prBestSet => '最佳一組';

  @override
  String get weekStartSetting => '每週開始於';

  @override
  String get stepOutOfWorkout => '暫停並離開';

  @override
  String get saveToRoutine => '將變更儲存到課表';

  @override
  String get routineUpdated => '課表已更新';

  @override
  String saveChangesTitle(String name) {
    return '將變更儲存到$name？';
  }

  @override
  String get saveChangesBody => '下次開始時，課表會包含這些變更。';

  @override
  String get routineOrderChanged => '新的動作順序';

  @override
  String get mineOnly => '我建立的';

  @override
  String createNamed(String name) {
    return '沒有？建立「$name」';
  }

  @override
  String get orStartWith => '或者從這裡開始';

  @override
  String get warmupFocus => '熱身';

  @override
  String get warmupFocusHint => '有無器材都能做的靈活度與啟動';

  @override
  String get cardioFocus => '有氧';

  @override
  String get cardioFocusHint => '跑步、騎車、划船或跳繩，按距離和時間記錄';

  @override
  String get homeRecommended => '首頁推薦';

  @override
  String get homeRoutines => '首頁的課表';

  @override
  String get homeRoutinesHint => '最近練過的在前';

  @override
  String get homeWeekStats => '首頁的本週';

  @override
  String get homeWeekStatsHint => '本週的訓練量、組數和紀錄';

  @override
  String get stepsSetting => '來自 Health Connect 的步數';

  @override
  String get stepsSettingHint => '首頁顯示今日步數';

  @override
  String get stepsToday => '今日步數';

  @override
  String stepsOfGoal(String goal) {
    return '/ $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return '今天 $count 步';
  }

  @override
  String get stepsGoal => '每日步數目標';

  @override
  String get stepsNoAccess => '無法讀取步數';

  @override
  String get stepsGrant => '點按以在 Health Connect 中允許';

  @override
  String get stepsInfoRead => '只讀取步數。不讀取其他任何內容，也不會寫入 Health Connect。';

  @override
  String get stepsInfoLocal => '步數只保存在手機上。GymMane 從不連網。';

  @override
  String get stepsInfoOff => '可隨時在設定或 Health Connect 中關閉。';

  @override
  String get stepsManage => '管理權限';

  @override
  String get routineDoneToday => '今天完成了 · 做得好';

  @override
  String get trainAgain => '再練一次';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 天前',
      one: '昨天完成',
      zero: '今天完成',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => '已封存';

  @override
  String get archiveExercise => '封存動作';

  @override
  String get restoreExercise => '還原';

  @override
  String get archivedToast => '動作已封存';

  @override
  String get archivedToastHint => '可在 動作 › 已封存 中找到';

  @override
  String get archivedBanner => '已封存：不會出現在清單和推薦中，訓練紀錄會保留。';

  @override
  String get videoMarksHint => '在某一步暫停並點圖釘，下次可直接跳到這裡。';

  @override
  String get videoMarkHere => '把這一步標記在這裡';

  @override
  String get sectionGeneral => '一般';

  @override
  String get sectionTraining => '訓練';

  @override
  String get sectionAlerts => '提醒與鬧鐘';

  @override
  String get sectionHome => '首頁';

  @override
  String get sectionWidgets => '小工具';

  @override
  String get sectionData => '資料與備份';

  @override
  String get multiPlanSetting => '一天多個課表';

  @override
  String get multiPlanHint => '點選這一天的每個課表，依加入順序進行。';

  @override
  String routineOfDay(int n, int total) {
    return '今天第 $n/$total 個';
  }

  @override
  String get nextToday => '今天的下一個';

  @override
  String get planAboutMe => '關於我：';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex，$age 歲，身高 $height，體重 $weight。';
  }

  @override
  String planDays(int n) {
    return '我想每週訓練 $n 天。';
  }

  @override
  String get planNoHistory => '還沒有訓練紀錄：請把我當作新手，訓練量和重量要保守。';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '最近 30 天訓練了 $n 次。',
      one: '最近 30 天訓練了 1 次。',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => '最近的最佳組';

  @override
  String get planAskFirst =>
      '如果你不知道我的目標（力量、增肌、減脂或一般體能）或每次能練多久，請先用一則簡短訊息問我。知道後只用 JSON 回答。';

  @override
  String get backToTop => '回到頂端';

  @override
  String get deleteExerciseTitle => '刪除這個動作？';

  @override
  String deleteExerciseBody(String name) {
    return '「$name」將從動作庫和課表中移除，之前的訓練紀錄會保留。';
  }

  @override
  String get exportForStravaHint =>
      '請在瀏覽器中開啟 strava.com/upload/select 上傳（Strava App 無法匯入檔案），會顯示為含組數的重量訓練。';

  @override
  String get manualStartTime => '開始時間';

  @override
  String get manualDuration => '時長';

  @override
  String get manualDurationUnset => '新增時長';

  @override
  String get stravaRow => '匯出到 Strava';

  @override
  String get stravaBeta => '測試版';

  @override
  String get stravaIntro =>
      '選擇一次訓練匯出到 Strava。你會得到一個 .fit 檔：在瀏覽器中開啟 strava.com/upload/select 上傳，會顯示為含組數的重量訓練。';

  @override
  String get stravaEmpty => '還沒有可匯出的訓練。';

  @override
  String get tapToPause => '點按暫停';

  @override
  String get holdPausedHint => '已暫停 · 點按繼續';

  @override
  String get finishHoldNow => '現在完成這組';

  @override
  String get barWeightExercise => '槓鈴桿或滑車重量';

  @override
  String get barWeightHint => '槓片計算器會用到';

  @override
  String get barWeightCustom => '自訂 · 點按重設';

  @override
  String get groupRename => '重新命名群組';

  @override
  String get groupUngroup => '取消群組,保留課表';

  @override
  String get groupDeleteAll => '刪除群組及其課表';

  @override
  String groupDeleteTitle(String name) {
    return '刪除「$name」?';
  }

  @override
  String groupDeleteBody(String count) {
    return '將刪除$count。訓練紀錄會保留。';
  }

  @override
  String get tplRr => 'r/bodyweightfitness 的經典計畫:每週三天全身訓練。變輕鬆了就進階到下一級。';

  @override
  String get levelUpKicker => '下一步';

  @override
  String levelUpBody(int reps, String name) {
    return '$name 連續兩次訓練完成 3×$reps。準備好進階了嗎?';
  }

  @override
  String levelUpSwap(String routine) {
    return '在$routine中替換';
  }

  @override
  String get levelUpSee => '看看怎麼做';

  @override
  String get levelUpLater => '以後再說';

  @override
  String get levelUpStay => '繼續做這個';

  @override
  String levelUpSwapped(String name, String routine) {
    return '$name 已加入$routine';
  }

  @override
  String get levelUpStayed => '不再為這個動作提示進階';

  @override
  String get levelHintsSetting => '提示下一步進階';

  @override
  String get heatmapLabelsSetting => '在活動圖上顯示星期和月份';

  @override
  String get rmPercent => '百分比';

  @override
  String rmAtPercent(String pct) {
    return '最大重量的 $pct';
  }

  @override
  String get copyWorkout => '複製為文字';

  @override
  String get goalSet => '設定目標';

  @override
  String get goalTargetReps => '目標次數';

  @override
  String goalToGo(String value) {
    return '還差 $value';
  }

  @override
  String get goalReached => '目標達成';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '還剩 $n 天',
    );
    return '$_temp0';
  }

  @override
  String get goalOverdue => '已過期限';

  @override
  String get goalDeadline => '截止日期';

  @override
  String get goalNoDeadline => '無截止日期';

  @override
  String get goalRemove => '刪除目標';

  @override
  String get exerciseNameMissing => '請輸入名稱';

  @override
  String get aliasesLabel => '別名（選填）';

  @override
  String get aliasesHint => '其他叫法，用逗號分隔';

  @override
  String alsoCalled(String names) {
    return '又稱：$names';
  }

  @override
  String get addToRoutine => '加入課表';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已在 $n 個課表中',
      zero: '還沒加入任何課表',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => '已在其中';

  @override
  String get restInRoutine => '本課表中的休息';

  @override
  String get restInRoutineHint => '與動作設定相同';

  @override
  String get restInRoutineReset => '僅此處 · 點按還原';

  @override
  String get swapExercise => '更換動作';

  @override
  String get swapShort => '更換';

  @override
  String swapHint(String name) {
    return '今天用它代替$name。結束時可以保留到課表中。';
  }

  @override
  String get swapKeepsDone => '已完成的組會保留，新動作接著做剩下的。';

  @override
  String swapSameMuscle(String muscle) {
    return '同一肌群 · $muscle';
  }

  @override
  String get swapDoneBefore => '做過';

  @override
  String get multiPlanSettingHint => '同一天安排多個課表';

  @override
  String get levelHintsHint => '推薦更難的版本';

  @override
  String get focusCardHint => '今天的課表，顯示在首頁頂部';

  @override
  String get gamificationHint => '獎牌、等級和慶祝';

  @override
  String get exerciseSettings => '此動作的設定';

  @override
  String get exerciseSettingsHint => '休息、漸進、熱身等';

  @override
  String get appIcon => '應用程式圖示';

  @override
  String get appIconHint => 'GymMane 在主畫面上的樣子';

  @override
  String get appIconColors => '顏色';

  @override
  String get appIconDesigns => '設計';

  @override
  String get appIconNote => '主畫面可能需要幾秒鐘才會顯示變更。';

  @override
  String get appIconDefault => '原版';

  @override
  String get appIconLight => '淺色';

  @override
  String get appIconSand => '沙色';

  @override
  String get appIconGraphite => '石墨';

  @override
  String get appIconSage => '鼠尾草';

  @override
  String get appIconNight => '夜色';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => '獎牌';

  @override
  String get appIconGlass => '玻璃';

  @override
  String get appIconStopwatch => '碼錶';

  @override
  String get appIconMarble => '大理石';

  @override
  String get nfcRow => 'NFC 貼紙';

  @override
  String get nfcRowHint => '手機靠近即可查看今天的訓練';

  @override
  String get nfcTitle => 'NFC 貼紙';

  @override
  String get nfcSubtitle => '一張貼紙管一整週';

  @override
  String get nfcPoint1 => '今天的訓練，馬上就緒';

  @override
  String get nfcPoint1Body => '把手機靠近，今天的訓練計畫就會連同動作一起開啟。準備好了再開始。';

  @override
  String get nfcPoint2 => '休息日會告訴你';

  @override
  String get nfcPoint2Body => '如果今天是休息日你會看到，想練也照樣可以練。';

  @override
  String get nfcPoint3 => '只需寫入一次';

  @override
  String get nfcPoint3Body => '隨時修改計畫：貼紙總會開啟當天安排的內容。';

  @override
  String get nfcUse => '使用貼紙';

  @override
  String get nfcUseHint => '關閉時，靠近貼紙不會有任何反應';

  @override
  String get nfcWrite => '寫入貼紙';

  @override
  String get nfcOn => '開啟';

  @override
  String get nfcOff => '關閉';

  @override
  String get todayRestBody => '休息也是計畫的一部分。肌肉在你恢復時生長。';

  @override
  String get todayNotNow => '以後再說';

  @override
  String get nfcWaitTitle => '把貼紙靠近手機';

  @override
  String get nfcWaitBody => '貼在手機背面靠近相機的位置，直到手機震動。';

  @override
  String get nfcTip => '任何 NTAG213、215 或 216 貼紙都可以。它們最常見，價格也很便宜。';

  @override
  String get nfcDoneTitle => '貼紙已就緒';

  @override
  String get nfcDoneBody => '貼在你抵達時看得到的地方：健身包、水瓶或置物櫃。';

  @override
  String get nfcOffTitle => 'NFC 已關閉';

  @override
  String get nfcOffBody => '請在手機設定中開啟 NFC 以寫入貼紙。';

  @override
  String get nfcOpenSettings => '開啟設定';

  @override
  String get nfcFailTitle => '無法寫入';

  @override
  String get nfcErrLocked => '這張貼紙已鎖定，無法寫入。';

  @override
  String get nfcErrSmall => '這張貼紙放不下。請使用 NTAG213 或更大的貼紙。';

  @override
  String get nfcErrLost => '貼紙在完成前移動了。請保持不動再試一次。';

  @override
  String get nfcErrUnsupported => '不支援這張貼紙。請使用 NTAG213、215 或 216。';

  @override
  String get nfcRetry => '再試一次';

  @override
  String get raceTitle => '與上次訓練相比';

  @override
  String raceSince(String date) {
    return '與 $date 相比';
  }

  @override
  String get raceAhead => '你領先了';

  @override
  String get raceBehind => '還在追趕';

  @override
  String get raceEven => '不相上下';

  @override
  String get raceToday => '今天';

  @override
  String get raceThen => '當時';

  @override
  String get raceHint => '只比較相同的組：如果你做了 2 組，就和那天的前 2 組比較。';

  @override
  String get placeActiveNow => '你在這裡';

  @override
  String get placeTapToUse => '點按在這裡訓練';

  @override
  String get intervalDays => '天';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target 天';
  }

  @override
  String get toolNameRpe => '按 RPE 算重量';

  @override
  String get toolTitleRpe => '按 RPE 算重量';

  @override
  String get toolDescRpe => '想要的強度該用多重';

  @override
  String get toolNameDots => '力量水準';

  @override
  String get toolTitleDots => '力量水準（DOTS）';

  @override
  String get toolDescDots => '相對體重的力量';

  @override
  String rpeResultHint(int reps, String rpe) {
    return '$reps 次 · RPE $rpe';
  }

  @override
  String get rpeYourSet => '剛做完的一組';

  @override
  String get rpeGoal => '你想做的';

  @override
  String rpeOneRmLine(String value) {
    return '預估 1RM：$value';
  }

  @override
  String get rpeExplain => 'RPE 10 表示一次也做不了了；8 表示還剩兩次。';

  @override
  String get dotsBestLifts => '你的最佳成績';

  @override
  String get dotsSquat => '深蹲';

  @override
  String get dotsBench => '臥推';

  @override
  String get dotsDeadlift => '硬舉';

  @override
  String dotsTotalLine(String value) {
    return '總計：$value';
  }

  @override
  String get dotsExplain => '不論體重，都能和任何人比較力量。用你的單次最佳成績或預估 1RM。';

  @override
  String get dotsLevel0 => '新手';

  @override
  String get dotsLevel1 => '中級';

  @override
  String get dotsLevel2 => '高級';

  @override
  String get dotsLevel3 => '很高級';

  @override
  String get dotsLevel4 => '菁英';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Wilks 係數';

  @override
  String get toolDescWilks => '健力的經典評分';

  @override
  String get wilksExplain => '健力的經典公式。2020 年被 DOTS 取代，但許多比賽和排名仍在使用。';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => '去脂體重指數';

  @override
  String get toolDescFfmi => '相對身高的肌肉量';

  @override
  String get ffmiBodyFat => '體脂';

  @override
  String ffmiLeanLine(String value) {
    return '去脂體重：$value';
  }

  @override
  String get ffmiExplain => '類似 BMI，但不算脂肪：只計算去脂體重，並依身高校正，讓高個子和矮個子能公平比較。';

  @override
  String get ffmiLevel0 => '低於平均';

  @override
  String get ffmiLevel1 => '平均';

  @override
  String get ffmiLevel2 => '高於平均';

  @override
  String get ffmiLevel3 => '優秀';

  @override
  String get ffmiLevel4 => '卓越';

  @override
  String get rpeEffortLabel => '強度（RPE）';

  @override
  String get restRowHint => '組間休息，動作沒有單獨設定時使用';

  @override
  String get effortRowHint => '每組記錄 RPE 或 RIR';

  @override
  String get countdownHint => '第一組前 3、2、1 倒數';

  @override
  String get keepScreenOnHint => '訓練時螢幕保持常亮';

  @override
  String get demoSizeRowHint => '訓練時顯示的動作圖';

  @override
  String get demoLoopRowHint => '動畫循環還是停止';

  @override
  String get trainReminderRowHint => '訓練日提醒你';

  @override
  String get alarmSoundRowHint => '休息結束時的聲音';

  @override
  String get alarmStyleRowHint => '靜音模式下是否響鈴';

  @override
  String get recommendedRowHint => '首頁推薦的動作';

  @override
  String get weightStepSetting => '重量步長';

  @override
  String get weightStepHint => '− 和 + 按鈕每次增減的量';

  @override
  String get prBestWorkout => '最佳訓練';

  @override
  String get mergeExercise => '合併';

  @override
  String mergeExerciseInto(String name) {
    return '將 $name 合併到…';
  }

  @override
  String get mergeExerciseTitle => '合併動作？';

  @override
  String mergeExerciseBody(String from, String to) {
    return '「$from」的全部紀錄將轉到「$to」。「$from」仍保留在你的動作庫中。此操作無法復原。';
  }

  @override
  String get mergedToast => '紀錄已合併';

  @override
  String get nutrition => '飲食';

  @override
  String get nutritionHomeEmpty => '飲水、蛋白質和熱量';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · 蛋白質 $protein 克';
  }

  @override
  String get nutritionToday => '今天';

  @override
  String get nutritionYesterday => '昨天';

  @override
  String get nutritionGoals => '每日目標';

  @override
  String get kcalLabel => '熱量';

  @override
  String get kcalOver => '超出';

  @override
  String get waterLabel => '飲水';

  @override
  String get waterDone => '已達成目標';

  @override
  String get waterCustom => '其他份量';

  @override
  String get glassSize => '杯子容量';

  @override
  String get supplementsLabel => '補充品';

  @override
  String get supplementsEmpty => '點一下加入，或點 + 加入自己的。';

  @override
  String get addSupplement => '新補充品';

  @override
  String get supplementNameHint => '肌酸、維生素 D…';

  @override
  String removeSupplementTitle(String name) {
    return '刪除$name？';
  }

  @override
  String get removeSupplementBody => '標記過的日子也會一起刪除。';

  @override
  String get suppCreatine => '肌酸';

  @override
  String get suppVitaminD => '維生素 D';

  @override
  String get suppOmega3 => 'Omega-3';

  @override
  String get suppMagnesium => '鎂';

  @override
  String get suppMultivitamin => '綜合維他命';

  @override
  String get suppCaffeine => '咖啡因';

  @override
  String get myFoods => '我的食物';

  @override
  String get newFood => '新食物';

  @override
  String get editFood => '編輯食物';

  @override
  String get foodNameHint => '乳清蛋白、燕麥、麵包…';

  @override
  String get servingLabel => '份量';

  @override
  String get servingHint => '1 勺 · 30 克';

  @override
  String get perServing => '每份';

  @override
  String get servingsLabel => '份';

  @override
  String get foodPhotoHint => '純色背景下會變成貼紙。';

  @override
  String get cutoutWorking => '去背中…';

  @override
  String get cutoutTry => '去背';

  @override
  String get cutoutKeep => '整張照片';

  @override
  String deleteFoodTitle(String name) {
    return '刪除$name？';
  }

  @override
  String get deleteFoodBody => '會從你的食物中移除，已記錄的內容保留。';

  @override
  String get mealBreakfast => '早餐';

  @override
  String get mealLunch => '午餐';

  @override
  String get mealDinner => '晚餐';

  @override
  String get mealSnacks => '點心';

  @override
  String get nothingLogged => '還沒有記錄。';

  @override
  String addToMeal(String meal) {
    return '加到$meal';
  }

  @override
  String get quickAdd => '快速加入';

  @override
  String get quickAddHint => '只記數字，不儲存食物。';

  @override
  String get quickAddName => '吃了什麼？（選填）';

  @override
  String get logFood => '加入';

  @override
  String loggedToast(String meal) {
    return '已加到$meal';
  }

  @override
  String get entryRemoved => '已刪除';

  @override
  String get goalsFromProfile => '依我的資料計算';

  @override
  String get goalsFromProfileHint => '熱量來自你的資料，每公斤體重 1.8 克蛋白質和 35 毫升水。';

  @override
  String get kcalEaten => '已吃';

  @override
  String get kcalRemaining => '剩餘';

  @override
  String waterTapHint(String amount) {
    return '點杯子：+ $amount';
  }

  @override
  String get shakeEmpty => '點一下選擇你的奶昔';

  @override
  String shakeTapHint(String name) {
    return '點一下：+ $name';
  }

  @override
  String get shakePick => '你的奶昔';

  @override
  String get shakePickHint => '點杯子就能一次記錄。';

  @override
  String get proteinLetter => '蛋';

  @override
  String get carbsLetter => '碳';

  @override
  String get fatLetter => '脂';

  @override
  String get addBurnedLabel => '加上消耗的熱量';

  @override
  String get addBurnedHint => '消耗的熱量依訓練時長和體重估算。';

  @override
  String get amountLabel => '數量';

  @override
  String amountIn(String unit) {
    return '數量（$unit）';
  }

  @override
  String get bodyweightLabel => '體重';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已複製 $count 種食物',
    );
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => '已記錄的內容維持不變。';

  @override
  String get fiberLabel => '膳食纖維';

  @override
  String get sugarLabel => '糖';

  @override
  String get sodiumLabel => '鈉';

  @override
  String get foodDatabase => '食物庫';

  @override
  String get kcalBurned => '消耗';

  @override
  String get mealOptions => '餐次選項';

  @override
  String get moreNutrients => '膳食纖維、糖和鈉';

  @override
  String ofGoal(int goal, String unit) {
    return '/ $goal $unit';
  }

  @override
  String per100(String unit) {
    return '每 100 $unit';
  }

  @override
  String get perServingShort => '每份';

  @override
  String get foodCategory => '分類';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個',
    );
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 片',
    );
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 勺',
    );
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 湯匙',
    );
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 茶匙',
    );
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 杯',
    );
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 杯',
    );
    return '$_temp0';
  }

  @override
  String get recentFoods => '最近';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 種食物',
    );
    return '$_temp0';
  }

  @override
  String get renameLabel => '重新命名';

  @override
  String get repeatFrom => '從這裡沿用';

  @override
  String get repeatNone => '其他日子這一餐還沒有記錄。';

  @override
  String get restDayGoals => '休息日使用不同目標';

  @override
  String get trainingDays => '訓練日';

  @override
  String get restDays => '休息日';

  @override
  String get trainingDay => '訓練日';

  @override
  String get saveAsMeal => '儲存為一餐';

  @override
  String get savedMealNameHint => '例如：常吃的早餐';

  @override
  String get savedMealToast => '已儲存';

  @override
  String get savedMeals => '已儲存的餐';

  @override
  String get searchFoodsHint => '搜尋食物';

  @override
  String get searchFoodsEmpty => '在 500 多種附照片的食物中搜尋，或建立你自己的。';

  @override
  String searchFoodsNone(String query) {
    return '找不到「$query」。把它建立成你的食物吧。';
  }

  @override
  String get servingWeight => '克';

  @override
  String get weekAverage => '本週';

  @override
  String get weekAvgEnergy => '每日平均';

  @override
  String get weekAvgProtein => '每日蛋白質';

  @override
  String get weekEnergyOnTarget => '熱量達標';

  @override
  String get weekProteinOnTarget => '蛋白質達標';

  @override
  String weekProteinAvg(int grams) {
    return '每天蛋白質 $grams 克';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$days 天中 $met 天達標';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已記錄 $count 天',
    );
    return '$_temp0';
  }

  @override
  String get weekNoData => '還沒有記錄';

  @override
  String get weekOnTargetHint => '達標：熱量在目標 ±10% 以內，且蛋白質至少達到 90%。';

  @override
  String get weightGoalLabel => '目標體重';

  @override
  String weightGoalTitle(String unit) {
    return '目標體重（$unit）';
  }

  @override
  String weightGoalLine(String weight) {
    return '目標 $weight';
  }

  @override
  String get weightGoalNone => '長按設定目標';

  @override
  String get weightGoalReached => '已達成目標';

  @override
  String weightToLose(String weight) {
    return '還要減 $weight';
  }

  @override
  String weightToGain(String weight) {
    return '還要增 $weight';
  }

  @override
  String get aminoHis => '組胺酸';

  @override
  String get aminoIle => '異白胺酸';

  @override
  String get aminoLeu => '白胺酸';

  @override
  String get aminoLys => '離胺酸';

  @override
  String get aminoSaa => '甲硫胺酸';

  @override
  String get aminoAaa => '苯丙胺酸';

  @override
  String get aminoThr => '蘇胺酸';

  @override
  String get aminoTrp => '色胺酸';

  @override
  String get aminoVal => '纈胺酸';

  @override
  String get animalProtein => '動物性蛋白質';

  @override
  String get proteinQuality => '蛋白質品質';

  @override
  String get qualityComplete => '完全';

  @override
  String get qualityAlmost => '接近完全';

  @override
  String get qualityIncomplete => '不完全';

  @override
  String get qualityNoData => '尚無資料';

  @override
  String get qualityNoDataHint => '記錄食物庫裡的食物就能看到胺基酸。';

  @override
  String get qualityAllCovered => '九種必需胺基酸都已滿足。';

  @override
  String qualityLimiting(String amino) {
    return '缺少$amino。搭配富含它的食物吧。';
  }

  @override
  String qualityCoverage(int pct) {
    return '以你 $pct% 的蛋白質計算：自己建立的食物沒有胺基酸資料。';
  }

  @override
  String get fatTypes => '脂肪種類';

  @override
  String get fatSaturated => '飽和';

  @override
  String get fatMono => '單元不飽和';

  @override
  String get fatPoly => '多元不飽和';

  @override
  String satLimitLine(String grams, int limit) {
    return '飽和脂肪 $grams 克，上限 $limit 克（熱量的 10%）';
  }

  @override
  String get sugarSodium => '糖和鈉';

  @override
  String get shakeCard => '蛋白奶昔';

  @override
  String get mealOther => '餐';

  @override
  String get mealAdd => '新增一餐';

  @override
  String get mealAddHint => '例如：訓練前';

  @override
  String get mealsOfDay => '一天的餐次';

  @override
  String get mealsHint => '想建幾餐都可以。刪除一餐後，它的記錄會移到上一餐。';

  @override
  String get trackersTitle => '自訂';

  @override
  String get trackersHint => '只留下你想追蹤的項目。';

  @override
  String get trackersDaily => '當日概覽';

  @override
  String get trackersDetail => '詳細';

  @override
  String get trackersCards => '卡片';

  @override
  String get prepTitle => '備餐';

  @override
  String get prepNewShort => '新備餐';

  @override
  String get prepNew => '新備餐';

  @override
  String get prepEdit => '編輯備餐';

  @override
  String get prepHint => '整鍋記錄一次，然後一點一點吃。';

  @override
  String get prepEmpty => '煮了好幾天的份量？記錄一次，之後只要說吃了剩下的多少。';

  @override
  String get prepNameHint => '例如：雞肉飯';

  @override
  String get prepDefaultName => '備餐';

  @override
  String get prepIngredients => '食材';

  @override
  String get prepAddIngredient => '新增食材';

  @override
  String get prepCookedWeight => '熟重';

  @override
  String prepCookedHint(String grams) {
    return '煮好後連鍋秤重更準確。留空則用生重總和（$grams 克）。';
  }

  @override
  String get prepNeedWeight => '請填寫熟重：有些食材沒有克數。';

  @override
  String prepLeftOf(String left, String total) {
    return '剩 $left，共 $total';
  }

  @override
  String get prepOfWhatsLeft => '剩餘的 %';

  @override
  String get prepAll => '全部';

  @override
  String prepLogAmount(String grams) {
    return '記錄 $grams';
  }

  @override
  String get prepWeighLeft => '秤一下剩餘';

  @override
  String get prepFinished => '這份備餐已吃完。';

  @override
  String get approxValues => '約略值';

  @override
  String get editValues => '編輯數值';

  @override
  String get editValuesHint => '只修改這一筆記錄。若要之後都更正，請在「我的食物」中編輯。';

  @override
  String get editLibraryHint => '會以相同照片儲存為你的食物';

  @override
  String per100Line(String energy, String unit) {
    return '每 100 $unit $energy';
  }

  @override
  String get rawLabel => '生';

  @override
  String get cookedLabel => '熟';

  @override
  String get rawHint => '烹調前重量';

  @override
  String cookedHint(String factor) {
    return '烹調後重量（生重 ×$factor）';
  }

  @override
  String get servingsUnit => '份';

  @override
  String logAmount(String energy) {
    return '記錄 · $energy';
  }

  @override
  String get catFruit => '水果';

  @override
  String get catVeg => '蔬菜';

  @override
  String get catMeat => '肉類';

  @override
  String get catFish => '魚類';

  @override
  String get catEgg => '蛋類';

  @override
  String get catDairy => '乳製品';

  @override
  String get catGrain => '穀物';

  @override
  String get catBakery => '麵包';

  @override
  String get catLegume => '豆類';

  @override
  String get catNut => '堅果';

  @override
  String get catOil => '油';

  @override
  String get catPantry => '乾貨';

  @override
  String get catDrink => '飲品';

  @override
  String get catSauce => '醬料';

  @override
  String get catSpice => '香料';

  @override
  String get searchFoodsPrompt => '你吃了什麼？';

  @override
  String get shelfEmpty => '搜尋食物或幫你的食物拍照：最常記錄的會出現在這裡。';

  @override
  String get repeatEntry => '再記一次';

  @override
  String get notifSuppChannel => '補充品';

  @override
  String get notifSuppChannelWhy => '每日服用補充品提醒';

  @override
  String get energySplit => '熱量來源';

  @override
  String get typicalServing => '常見份量';

  @override
  String cookedYieldLine(String factor) {
    return '重量為生重的 $factor 倍';
  }

  @override
  String get readyDishes => '料理';

  @override
  String weightLastLine(String weight) {
    return '上次量體重 $weight';
  }

  @override
  String get proteinAnimalShort => '動物性';

  @override
  String get proteinPlantShort => '植物性';

  @override
  String kcalFromMacros(String value) {
    return '這些巨量營養素約為 $value';
  }

  @override
  String get useValue => '使用';

  @override
  String get suppRowHint => '點一下打勾 · 長按看詳細資訊';

  @override
  String get suppPhoto => '相片';

  @override
  String get suppDose => '劑量';

  @override
  String get suppDoseHint => '5 g、2 顆膠囊…';

  @override
  String get suppRemind => '提醒我';

  @override
  String mealPlanDefault(int n) {
    return '計畫 $n';
  }

  @override
  String get mealPlansTitle => '飲食計畫';

  @override
  String get mealPlanNew => '新計畫';

  @override
  String fromPlan(String name) {
    return '來自 $name';
  }

  @override
  String get logPlan => '記錄';

  @override
  String get planFromDay => '複製這一天';

  @override
  String get planNewHint => '像排課表一樣規劃每一天，再一鍵記錄整餐。';

  @override
  String get planLogDay => '記錄空著的餐';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已記錄 $n 種食物',
    );
    return '$_temp0';
  }

  @override
  String get planNoPlan => '沒有計畫';

  @override
  String get planWeekHint => '點一下某天，替它安排計畫。';

  @override
  String get planDuplicate => '複製';

  @override
  String planDeleteTitle(String name) {
    return '要刪除 $name 嗎？';
  }

  @override
  String get planDeleteBody => '你的訓練安排都會保留，只刪除這份儲存的週計畫。';

  @override
  String get sectionBeta => '測試版';

  @override
  String get nutritionBeta => '飲食';

  @override
  String get nutritionBetaHint => '餐食、飲水和補劑';

  @override
  String get nutritionAboutTitle => '關於飲食';

  @override
  String get nutritionAboutSub => '它是什麼，以及它永遠不會是什麼。';

  @override
  String get nutritionAboutWhatTitle => '訓練的一部分';

  @override
  String get nutritionAboutWhat =>
      '一種在訓練旁邊記錄飲食、飲水、蛋白質和補充品的簡單方式。GymMane 首先是一款健身房 App：飲食功能是為了讓你把一切放在同一個地方，而不是取代專門的飲食 App。';

  @override
  String get nutritionAboutScanTitle => '沒有掃描，永遠不會有';

  @override
  String get nutritionAboutScan =>
      '掃一下條碼就自動填好所有資訊會很方便。但這需要連網和一個龐大的線上食物資料庫，你吃的東西會進到別人的伺服器。這些資料會顯示你什麼時候吃、吃什麼、如何照顧自己的身體，可能被用於廣告或落入大公司手中。所以沒有掃描功能，以後也不會有。';

  @override
  String get nutritionAboutLocalTitle => '一切都在你的手機上';

  @override
  String get nutritionAboutLocal =>
      'App 內建 500 多種附照片的食物。你可以新增自己的食物、更換照片、編輯數值。和 GymMane 的其他部分一樣，一切都留在你的手機上。';

  @override
  String get nutritionAboutBetaTitle => '仍是測試版';

  @override
  String get nutritionAboutBeta =>
      '如果缺少什麼，請在 GitHub 上提出。只是別要掃描或更大的食物資料庫：除了隱私問題，這還會讓 App 變得重很多。不需要飲食功能？在設定中關閉即可，你的資料會保留。';

  @override
  String get nutritionAboutSuggest => '提個建議';

  @override
  String get nutritionAboutOk => '知道了';

  @override
  String get planShare => '分享';

  @override
  String get planImport => '匯入計畫';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已匯入 $n 個計畫',
    );
    return '$_temp0';
  }

  @override
  String get planImportNone => '這個檔案裡沒有飲食計畫。';

  @override
  String get planMoveUp => '上移';

  @override
  String get planMoveDown => '下移';

  @override
  String get cutoutEdit => '修整去背';

  @override
  String get cutoutEditHint => '拖曳來擦除或還原。點一下某個區域可整塊移除或還原。用兩指縮放。';

  @override
  String get cutoutErase => '擦除';

  @override
  String get cutoutRestore => '還原';

  @override
  String get cutoutReset => '回到自動';

  @override
  String get cutoutByHand => '手動去背';

  @override
  String notifSuppTitleFor(String names) {
    return '該吃了：$names';
  }

  @override
  String get notifSuppTap => '吃完後在 GymMane 裡打勾。';

  @override
  String get suppNoneToday => '今天沒有要吃的。';

  @override
  String get suppOtherDays => '其他日子';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '每 $n 天',
      one: '每天',
    );
    return '$_temp0';
  }

  @override
  String get suppDaily => '每天';

  @override
  String suppFromDate(String date) {
    return '從 $date 起';
  }

  @override
  String suppUntilDate(String date) {
    return '到 $date 為止';
  }

  @override
  String get suppSomeDays => '部分日子';

  @override
  String get suppEveryShort => '每 X 天';

  @override
  String get suppWhen => '時間';

  @override
  String get suppEveryLead => '每';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '天');
    return '$_temp0';
  }

  @override
  String get suppStarts => '開始';

  @override
  String get suppEnds => '結束';

  @override
  String get suppTomorrow => '明天';

  @override
  String get suppPickDate => '選擇日期';

  @override
  String get suppNever => '永不';

  @override
  String get suppOneWeek => '1 週後';

  @override
  String get suppOneMonth => '1 個月後';

  @override
  String get planPickHint => '替這一天挑個計畫，或建立新的。';

  @override
  String planSetForDay(String day) {
    return '已替$day設定計畫';
  }

  @override
  String get planSaved => '計畫已儲存';

  @override
  String get planDiscardTitle => '要捨棄變更嗎？';

  @override
  String get planDiscardBody => '你做的變更不會儲存。';

  @override
  String get planDiscard => '捨棄';

  @override
  String get planEdit => '編輯計畫';

  @override
  String get planNameHint => '夏天、旅行…';

  @override
  String get planDaysQuestion => '哪幾天？';

  @override
  String get planDaysHint => '這幾天它會出現在飲食裡，一鍵就能記錄。';

  @override
  String get planDaysNone => '至少選一天，不然它不會出現在任何地方。';

  @override
  String get planNothingToLog => '這些餐已經記錄過了';

  @override
  String get planSave => '儲存計畫';

  @override
  String get planToday => '今天的計畫';

  @override
  String get planLogRest => '記錄其餘的';

  @override
  String get dishNew => '建立我的料理';

  @override
  String get dishNewHint => '選好食材和份量，儲存後一鍵記錄。';

  @override
  String get dishEdit => '編輯料理';

  @override
  String get dishNameHint => '例如：媽媽煮的扁豆';

  @override
  String get dishIngredients => '食材';

  @override
  String get dishEmptyHint => '依你平常吃的份量，加入裡面的東西。';

  @override
  String get dishSave => '儲存料理';

  @override
  String get dishNeedsName => '替它取個名字';

  @override
  String get dishNeedsItems => '至少加入一種食材';

  @override
  String get suppHistory => '最近 14 天';

  @override
  String suppTakenOf(int n, int total) {
    return '已吃 $n/$total';
  }

  @override
  String get suppNoReminder => '不提醒';

  @override
  String get suppMarkTaken => '標記為已吃';

  @override
  String get suppUnmark => '取消標記';

  @override
  String get suppEdit => '編輯';

  @override
  String get mealMoveTo => '移到';

  @override
  String get mealClear => '清空這一餐';

  @override
  String get mealCleared => '這一餐已清空';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已移動 $count 種食物',
    );
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => '重複一整天';

  @override
  String createFoodNamed(String name) {
    return '建立「$name」';
  }

  @override
  String get entryDay => '日期';

  @override
  String get movedToDay => '已移動';

  @override
  String get favFoodsHint => '點一下食物上的 ☆';

  @override
  String get favFoodsEmpty => '點一下任何食物的星號，就能把它留在這裡，隨手可用。';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 餐',
    );
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty => '從餐的 ••• 選單儲存，或自己組一道料理。';

  @override
  String get sugarLimitLabel => '糖上限';

  @override
  String get sodiumLimitLabel => '鈉上限';

  @override
  String get waterOptions => '喝水選項';

  @override
  String get waterNone => '還沒有記錄喝水。';

  @override
  String get waterDailyGoal => '每日喝水';

  @override
  String get trackersScreen => '螢幕';

  @override
  String get vesselMotion => '晃動的水和搖搖杯';

  @override
  String get vesselMotionHint => '如果螢幕感覺卡卡的就關掉：杯子一樣會裝滿，只是不再晃動。';

  @override
  String get planFixedWeek => '固定每週';

  @override
  String get planRotation => '輪換';

  @override
  String get rotationTitle => '輪換';

  @override
  String get rotationHint => '不論星期幾，下一次就是上次之後的那個。';

  @override
  String get rotationEmpty => '按你要做的順序加入計畫：A、B、C…';

  @override
  String rotationProgress(int done, int total) {
    return '本輪已完成 $done/$total';
  }

  @override
  String get rotationNext => '下一個';

  @override
  String get rotationAdd => '加入計畫';

  @override
  String get rotationPickHint => '依點選的順序加入。';

  @override
  String get rotationSkip => '跳到下一個';

  @override
  String get rotationRestart => '開始新一輪';

  @override
  String get rotationMakeNext => '設為下一個';

  @override
  String get rotationRemove => '移出輪換';

  @override
  String rotationPlace(int n, int total) {
    return '輪換第 $n/$total 個';
  }

  @override
  String get moveToDay => '改到另一天';

  @override
  String get moveToDayHint => '僅此一次；每週計畫不變。';

  @override
  String get movedToast => '訓練已改期';

  @override
  String get backToPlan => '恢復每週計畫';

  @override
  String get tomorrow => '明天';

  @override
  String get untrainedTab => '未練';

  @override
  String get untrainedRecent => '最近';

  @override
  String get untrainedLong => '很久前';

  @override
  String untrainedWaiting(String list) {
    return '最久沒練：$list';
  }

  @override
  String get untrainedAllRecent => '本週每塊肌肉都練到了，不錯。';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 天前',
      one: '昨天練過',
      zero: '今天練過',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => '還沒練過';

  @override
  String get layoutSetting => '訓練檢視';

  @override
  String get layoutCards => '卡片';

  @override
  String get layoutList => '清單';

  @override
  String get layoutHint => '卡片一次顯示一個動作；清單把整次訓練按組放在一個畫面上。';

  @override
  String get layoutRowHint => '一次一個動作，或整次訓練清單';

  @override
  String get previousCol => '上次';

  @override
  String get usePrevious => '沿用上次的數值';

  @override
  String get skipShort => '略過';

  @override
  String get moveUp => '上移';

  @override
  String get moveDown => '下移';

  @override
  String get widgetNutritionOff => '在 設定 › 測試版 開啟飲食，才能使用這個小工具。';

  @override
  String get widgetPickShake => '選擇你的奶昔';

  @override
  String get heatRangeSetting => '活動日曆';

  @override
  String get heatRangeWeeks => '12 週';

  @override
  String get heatRangeYear => '12 個月';

  @override
  String get heatRangeHint => '12 個月顯示一整年。左右滑動可一路回看到你的第一次訓練。';

  @override
  String get pdfPlan => '計畫匯出為 PDF';

  @override
  String get pdfPlanHint => '一頁清爽的週計畫和所有訓練，可直接列印或傳送。';

  @override
  String get pdfExport => '匯出為 PDF';

  @override
  String get pdfFooter => '免費、開源、離線可用';

  @override
  String get shakeTag => '這是奶昔';

  @override
  String get shakeTagHint => '會出現在「你的奶昔」';

  @override
  String get shakeNone => '替你的奶昔加上標記，這裡就只顯示它們。';

  @override
  String get shakeMarkLabel => '標記為奶昔';

  @override
  String get shakeNew => '新奶昔';

  @override
  String get shakeUntag => '不是奶昔';

  @override
  String get pdfKicker => '訓練計畫';

  @override
  String get pdfStatDays => '天 / 週';

  @override
  String get pdfStatMinutes => '分鐘 / 次';

  @override
  String pdfMinutes(int n) {
    return '約 $n 分鐘';
  }

  @override
  String get workoutNotesTitle => '動作備註';

  @override
  String get workoutNoteEvery => '每次';

  @override
  String get workoutNoteNext => '下一次';

  @override
  String get workoutNoteEveryHint => '每次做這個動作都會顯示，適合記座椅或滑輪的設定。';

  @override
  String get workoutNoteNextHint => '只在下一次顯示，之後自動消失。';

  @override
  String workoutNoteFromLast(String date) {
    return '上次留下 · $date';
  }

  @override
  String get workoutNoteHint => '座椅第 2 孔，滑輪 19…';

  @override
  String get notePinWorkout => '訓練時顯示';

  @override
  String get assistedSetting => '助力器械';

  @override
  String get assistedSettingHint => '配重在幫你，所以越少越好：紀錄和建議會往下走。';

  @override
  String get assistedRecordHint => '最少助力';

  @override
  String get trainAgainLabel => '還沒練？再提醒一次';

  @override
  String get trainAgainOff => '不用';

  @override
  String trainAgainAfter(int n) {
    return '+$n 小時';
  }

  @override
  String get trainAgainHint => '只提醒一次，且僅在當天還沒記錄訓練時。';

  @override
  String get notifTrainAgainBody => '今天還來得及練。';

  @override
  String nextDeload(int n) {
    return '減輕：連續 $n 次沒做滿次數';
  }

  @override
  String get historyTitle => '歷史';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 次訓練',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => '本月沒有訓練';

  @override
  String get historyEmptyHint => '左右滑動或點箭頭查看其他月份。';

  @override
  String historyMore(int n) {
    return '另外 $n 個';
  }

  @override
  String get stopwatch => '碼錶';

  @override
  String get proteinSource => '蛋白質來源';

  @override
  String get proteinMixedShort => '混合';

  @override
  String get kcalActive => '活動';

  @override
  String get kcalEstimated => '估算';

  @override
  String get kcalYours => '你的數值';

  @override
  String kcalTotalRest(String value) {
    return '合計 $value，含靜息消耗';
  }

  @override
  String get inclineLabel => '坡度';

  @override
  String get kcalUseOwn => '使用我的數值';

  @override
  String get kcalBackToEstimate => '恢復估算';

  @override
  String get kcalNeedsData => '填寫距離和時間即可估算熱量';

  @override
  String get kcalHowEstimated => '根據距離、時間、坡度和體重估算（ACSM 公式）。';

  @override
  String get kcalOwnTitle => '活動熱量';

  @override
  String get planMine => '我的計畫';

  @override
  String get planNew => '新計畫';

  @override
  String get planSaveWeek => '儲存本週';

  @override
  String get planSaveWeekHint => '把目前這週儲存為可隨時切回的計畫';

  @override
  String get planEmptyWeek => '從空白的一週開始';

  @override
  String get planEmptyWeekHint => '目前這週會儲存為計畫';

  @override
  String get planName => '計畫名稱';

  @override
  String get planRename => '重新命名';

  @override
  String get planDelete => '刪除計畫';

  @override
  String get plansHint => '對本週的修改會儲存到所選計畫';

  @override
  String get progression => '漸進方式';

  @override
  String get progManual => '手動';

  @override
  String get progManualHint => '不給建議：每次重量由你決定。';

  @override
  String get progLinear => '線性';

  @override
  String get progLinearHint => '完成所有次數就加重。';

  @override
  String get progDouble => '雙重漸進';

  @override
  String get progDoubleHint => '先把次數加到區間上限，再加重量。';

  @override
  String get progVolume => '次數、組數和重量';

  @override
  String get progVolumeHint => '先加次數到上限，再加一組，最後加重量。';

  @override
  String get progAmrap => '最後一組做到力竭';

  @override
  String get progAmrapHint => '最後一組：能做多少做多少。達到目標兩倍就加兩檔。';

  @override
  String get progStep => '加重幅度';

  @override
  String get progRange => '次數區間';

  @override
  String get progSets => '組數';

  @override
  String get progDeload => '失敗幾次後減重';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 次',
      one: '1 次',
    );
    return '$_temp0';
  }

  @override
  String get progDeloadPct => '減重幅度';

  @override
  String get progApply => '自動填好下次訓練';

  @override
  String get progApplyHint => '關閉時只作為建議顯示。';

  @override
  String get nextMoreReps => '同樣重量，多做一次';

  @override
  String get nextAddSet => '多一組';

  @override
  String get nextAmrap => '最後一組：能做多少做多少';

  @override
  String fillDay(String amount) {
    return '補滿今天 · $amount';
  }

  @override
  String leftAfterKcal(String kcal) {
    return '還剩 $kcal';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return '還剩 $kcal 和 $grams g 蛋白質';
  }

  @override
  String leftAfterOver(String kcal) {
    return '超出目標 $kcal';
  }

  @override
  String perDayUnit(String unit) {
    return '每天 $unit';
  }

  @override
  String get byZone => '按部位';

  @override
  String get importAlreadyHave => '你已經有這些課表了，可以作為副本再次新增。';

  @override
  String get importAsCopy => '新增為副本';

  @override
  String get routineExerciseNote => '訓練計畫備註';

  @override
  String get importRoutineNotes => '新增缺少的訓練計畫備註';

  @override
  String get routineNotesAdded => '已新增訓練計畫備註';

  @override
  String get importOwned => '已擁有';

  @override
  String get setDuplicated => '已複製這一組';

  @override
  String get setTypeCluster => '簇組';

  @override
  String get setTypeClusterInfo => '把一組拆成幾個小段，中間休息 15–30 秒。記錄總次數。';

  @override
  String timesBodyweight(String value) {
    return '體重的 $value 倍';
  }

  @override
  String get archiveRoutine => '封存課表';

  @override
  String get routineArchived => '已封存課表';

  @override
  String get archivedRoutines => '已封存';

  @override
  String get autoBackup => '自動備份';

  @override
  String get autoBackupHint =>
      '把所有資料打包成 ZIP 存到你選的資料夾。用 Nextcloud、Syncthing 等同步 App 同步這個資料夾，就能在手機之外留一份副本。';

  @override
  String get autoBackupFolder => '選擇資料夾';

  @override
  String get autoBackupNoFolder => '尚未選擇資料夾';

  @override
  String get autoBackupOff => '關閉';

  @override
  String get autoBackupWorkout => '每次訓練後';

  @override
  String get autoBackupDaily => '每天一次';

  @override
  String get autoBackupWeekly => '每週一次';

  @override
  String get autoBackupOnLeave => '離開 App 時';

  @override
  String get autoBackupKeep => '保留份數';

  @override
  String get autoBackupNow => '立即備份';

  @override
  String autoBackupLast(String when) {
    return '上次備份 $when';
  }

  @override
  String get autoBackupNever => '還沒有備份';

  @override
  String get autoBackupLost => '上次備份沒能儲存，請重新選擇資料夾。';

  @override
  String get autoBackupSaved => '備份已儲存';

  @override
  String get prepPortions => '份數';

  @override
  String get rotationAddRest => '新增休息日';

  @override
  String get rotationRestHint => '隔天會自動跳過';

  @override
  String get rotationRestToday => '今天';

  @override
  String get rotationSkipRest => '跳過這個休息日';

  @override
  String rotationRestUpNext(String name) {
    return '接下來：$name';
  }

  @override
  String get trainAnyway => '照樣訓練';

  @override
  String get healthTitle => '健康';

  @override
  String get healthSetting => '健康資料';

  @override
  String get healthSettingHint => '在進度中顯示 Health Connect 資料';

  @override
  String get healthPickTitle => '健康資料';

  @override
  String get healthPickHint =>
      '選擇要從 Health Connect 讀取的項目。Android 會為每一項詢問一次。資料只會讀取，永遠不會離開手機。';

  @override
  String get healthGroupHeart => '心臟';

  @override
  String get healthGroupVitals => '生命徵象';

  @override
  String get healthGroupActivity => '活動';

  @override
  String get healthRestingHr => '靜止心率';

  @override
  String get healthHeartRate => '平均心率';

  @override
  String get healthHrv => '心率變異度';

  @override
  String get healthSpo2 => '血氧';

  @override
  String get healthRespiration => '呼吸頻率';

  @override
  String get healthBloodPressure => '血壓';

  @override
  String get healthTemperature => '體溫';

  @override
  String get healthSleep => '睡眠';

  @override
  String get healthDistance => '距離';

  @override
  String get healthFloors => '爬升樓層';

  @override
  String get healthElevation => '累計爬升';

  @override
  String get healthActiveKcal => '活動熱量';

  @override
  String get healthNoData => '尚無資料';

  @override
  String get healthReadFailed => '無法讀取';

  @override
  String get healthAllow => '輕觸以允許';

  @override
  String get healthLast7 => '最近 7 天';

  @override
  String get healthAvg30 => '30 天平均';

  @override
  String get healthLow => '最低';

  @override
  String get healthHigh => '最高';

  @override
  String get healthFrom => '來自 Health Connect · 最近 30 天';

  @override
  String get healthBpm => '次/分';

  @override
  String get healthBreaths => '次/分';

  @override
  String get weekTab => '本週';

  @override
  String get muscleSetsList => '各肌群組數';

  @override
  String get fatTrans => '反式';

  @override
  String get fatTypesHint => '可選。標籤上沒有的留空即可。';

  @override
  String get sessionPhotos => '訓練照片';

  @override
  String get sessionPhotosAdd => '新增照片';

  @override
  String get sessionPhotosHint => '也會保存在「你的照片」中。';

  @override
  String get ladderTitle => '進階';

  @override
  String get ladderHint =>
      '依由易到難排列步驟。連續兩次訓練完成 3 組 8 次（慢速動作 5 次）後，GymMane 會建議下一步。';

  @override
  String get ladderBuiltIn => '以應用程式內建的進階為基礎。新增、刪除或重新排序步驟後，就屬於此課表。';

  @override
  String get ladderNone => '還沒有。輕觸以建立。';

  @override
  String ladderStep(int n, int total) {
    return '第 $n 步，共 $total 步';
  }

  @override
  String get ladderAdd => '新增步驟';

  @override
  String get ladderInRoutine => '在課表中';

  @override
  String get ladderClear => '使用內建的';

  @override
  String get ladderPick => '選擇一個步驟';

  @override
  String get periodWeek => '本週';

  @override
  String get periodMonth => '本月';

  @override
  String get periodYear => '今年';

  @override
  String get periodAll => '全部時間';

  @override
  String get settingsSearch => '搜尋設定';

  @override
  String get settingsNoResults => '沒有這個名稱的設定';

  @override
  String get settingsGroupApp => '你的 App';

  @override
  String get settingsGroupHome => '首頁與延伸功能';

  @override
  String get settingsGroupData => '資料與說明';

  @override
  String get healthAllowAll => '全部開啟';

  @override
  String get healthSeeAll => '查看全部';

  @override
  String get healthPinTitle => '顯示在卡片上';

  @override
  String get healthPinHint => '為進度卡片最多選 3 項。';

  @override
  String get blurSetting => '模糊效果';

  @override
  String get blurSettingHint => '手機卡頓時關閉';

  @override
  String get lowEndTitle => '你的手機記憶體較少';

  @override
  String get lowEndBody => '關閉模糊後會更流暢。可在 設定 → 一般 重新開啟。';

  @override
  String get lowEndOff => '關閉模糊';

  @override
  String get lowEndKeep => '保留';

  @override
  String get momentsThisMonth => '本月';

  @override
  String get momentsDays => '有照片的天數';

  @override
  String get awardsPick => '選擇顯示在個人檔案';

  @override
  String get awardsPickHint => '點選你想在個人檔案展示的';

  @override
  String get gymPassPicture => '儲存一張條碼照片';

  @override
  String get gymPassPictureHint => '適用於應用程式讀不出的條碼：以最高亮度顯示你的照片';

  @override
  String get gymPassPictureFormat => '照片';

  @override
  String get gymPassUsePicture => '儲存照片';

  @override
  String get gymPassChangePicture => '更換照片';

  @override
  String get cropTitle => '裁切條碼';

  @override
  String get cropHint => '拖動四角，只留下條碼';

  @override
  String get rotatePhoto => '旋轉';

  @override
  String get cardioNoSets => '有氧不計入每週各肌群組數';

  @override
  String get countsAsWater => '計入喝水';

  @override
  String get countsAsWaterHint => '適用於用水沖泡的奶昔：記錄時也會計入喝水';

  @override
  String get waterPerServing => '每份含水';

  @override
  String get estOneRm => '估算 1RM';

  @override
  String get newInWorkout => '本次訓練新增';

  @override
  String newInWorkoutHint(String routine) {
    return '用剛做的組數把它加到$routine。計畫的其他部分不變。';
  }

  @override
  String get addedToRoutine => '已加入';

  @override
  String get addShort => '加入';

  @override
  String get allTimeLifted => '總舉重量';

  @override
  String get pctBodyweight => '體重占比';

  @override
  String get ofBodyweight => '占你體重';

  @override
  String get recoveryStateMid => '恢復中';

  @override
  String get recoveryStateReady => '已就緒';

  @override
  String recoveringIn(String time) {
    return '$time後進入恢復中';
  }

  @override
  String readyIn(String time) {
    return '$time後就緒';
  }

  @override
  String get recoveryReadyNow => '可以再練了';

  @override
  String get restAfterThisSet => '這一組後的休息';

  @override
  String restUsual(String time) {
    return '平時:$time';
  }

  @override
  String get restJustToday => '只限今天這一組';

  @override
  String get restUseUsual => '恢復平時的休息';

  @override
  String get restChange => '修改';

  @override
  String get noRestTimer => '不計時';

  @override
  String get sessionMuscles => '本次訓練的肌肉';

  @override
  String get sessionMusclesHint => '淺色是還沒練的,亮色是已完成。按肌肉統計組數,輔助肌算一半。';

  @override
  String get miniBodySetting => '計畫上的小肌肉圖';

  @override
  String get miniBodySettingHint => '每個計畫練到的肌肉';

  @override
  String get balanceTitle => '力量平衡';

  @override
  String get balanceWhy => '原理';

  @override
  String get balanceGood => '你的基礎動作很平衡';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift落後了:大約還差$gap';
  }

  @override
  String get balanceHint =>
      '把你最近4個月的估算1RM與經典比例對比:深蹲100%、硬舉120%、臥推75%、划船52%、肩推45%。明顯低於其他動作的通常是弱點。';

  @override
  String get balanceEven => '平衡';

  @override
  String get balanceBehindShort => '落後';

  @override
  String get balanceAheadShort => '領先';

  @override
  String get holdProgress => '按時間進階';

  @override
  String get holdProgressHint => '每組都撐住時增加秒數';

  @override
  String holdProgressOn(int s) {
    return '每次撐住所有組 +$s 秒';
  }

  @override
  String get paceTitle => '每週速度';

  @override
  String get paceOn => '節奏正好';

  @override
  String get paceTooFast => '比你設定的範圍快';

  @override
  String get paceTooSlow => '比你設定的範圍慢';

  @override
  String get paceWrongWay => '方向反了';

  @override
  String get paceDrifting => '波動超過維持的範圍';

  @override
  String get paceSetAim => '點按設定目標';

  @override
  String get paceBasis => '取最近3週體重的趨勢,一頓鹹晚餐騙不了它。';

  @override
  String get paceAimTitle => '你的目標是?';

  @override
  String get paceAimHint => '卡片會告訴你每週速度是否合適';

  @override
  String get paceLose => '減重';

  @override
  String get paceHold => '維持';

  @override
  String get paceGain => '增重';

  @override
  String get paceAuto => '自動';

  @override
  String get paceLoseRange => '每週體重的0.5–1%';

  @override
  String get paceHoldRange => '每週0.25%以內';

  @override
  String get paceGainRange => '每週體重的0.25–0.5%';

  @override
  String get paceAutoHint => '根據你的目標體重';

  @override
  String get weekShort => '週';

  @override
  String get weightStack => '配重片';

  @override
  String get weightStackHint => '這台器材真實的重量。+ 和 −、進階和減量只會落在這些值上。';

  @override
  String get weightStackOff => '關閉:一般重量級距';

  @override
  String get stackFrom => '從';

  @override
  String get stackTo => '到';

  @override
  String get stackEvery => '每隔';

  @override
  String get stackFill => '填入配重';

  @override
  String get stackTapToFix => '點按某個重量可修正特殊值或刪除。';

  @override
  String get stackAddWeight => '加入重量';

  @override
  String get stackEditWeight => '插銷處重量';

  @override
  String get stackClear => '刪除配重';

  @override
  String stackCount(int n) {
    return '$n格';
  }

  @override
  String get healthLinksTitle => '與訓練連動';

  @override
  String get healthLinkHeart => '手錶心率';

  @override
  String get healthLinkHeartHint => '每次訓練的平均與最高心率,不論哪支手錶記錄';

  @override
  String get healthLinkWeight => '其他 App 的體重';

  @override
  String get healthLinkWeightHint => '體重計最近30天的資料。絕不覆蓋你自己輸入的紀錄。';

  @override
  String get healthLinkDenied => 'Health Connect沒有授權';

  @override
  String get healthOpenSettings => '開啟';

  @override
  String hrMaxShort(int bpm) {
    return '最高 $bpm';
  }

  @override
  String get setNote => '本組備註';

  @override
  String get setNoteHint => '握法、不適、有用的小技巧…';

  @override
  String setNoteLast(String note) {
    return '上次:$note';
  }

  @override
  String get lastTimeNotes => '上次';

  @override
  String setNoteLine(int n, String note) {
    return '第$n組 · $note';
  }

  @override
  String get newMeasure => '新測量項';

  @override
  String get newMeasureHint => '想追蹤什麼都行:手腕、靜息心率、體水分…';

  @override
  String get measureKindLength => '長度';

  @override
  String get measureKindLengthHint => '和其他項一樣用公分或英吋';

  @override
  String get measureKindOther => '其他';

  @override
  String get measureKindOtherHint => '用你自己的單位';

  @override
  String get measureUnit => '單位';

  @override
  String get measureUnitHint => '毫米、次/分、公斤…';

  @override
  String get measureNameHint => '手腕、靜息心率…';

  @override
  String get measureRename => '重新命名';

  @override
  String measureDeleteTitle(String name) {
    return '刪除$name?';
  }

  @override
  String get measureDeleteBody => '記錄過的數值也會一併刪除。';

  @override
  String get measureDelete => '刪除此測量項';

  @override
  String get measureEvery => '提醒我測量';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n天後',
      one: '明天',
      zero: '今天',
    );
    return '$_temp0';
  }

  @override
  String get measureDueNow => '該測量了';

  @override
  String get notifMeasureChannel => '身體測量';

  @override
  String get notifMeasureChannelWhy => '到了再次測量的時候提醒你。';

  @override
  String get notifMeasureTitle => '該測量了';

  @override
  String notifMeasureBody(int n) {
    return '距上次已過$n天。同一位置,同一時段。';
  }

  @override
  String get healthLinkWrite => '儲存你的訓練';

  @override
  String get healthLinkWriteHint =>
      '每次完成的訓練會帶著時間和類型寫入 Health Connect,讓其他 App 也能計入。也會傳送最近30天。';

  @override
  String get healthWorkoutTitle => '訓練';

  @override
  String get circuits => '計時循環';

  @override
  String get circuitsHint => '照時鐘訓練和休息,一輪接一輪';

  @override
  String get newCircuit => '新循環';

  @override
  String get editCircuit => '編輯循環';

  @override
  String get circuitDefaultName => '循環';

  @override
  String get circuitNameHint => '名稱,如核心收尾';

  @override
  String get circuitRounds => '輪數';

  @override
  String get circuitRoundRest => '輪間休息';

  @override
  String get circuitWork => '訓練';

  @override
  String get circuitRest => '休息';

  @override
  String get circuitAdd => '新增動作';

  @override
  String get circuitEmpty => '按你要做的順序新增動作。同一個動作可以出現兩次,例如左右兩側的側棒式。';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps個動作',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds輪',
    );
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => '開始';

  @override
  String get circuitGetReady => '準備';

  @override
  String circuitRoundOf(int n, int total) {
    return '第$n輪,共$total輪';
  }

  @override
  String circuitNext(String name) {
    return '下一個:$name';
  }

  @override
  String get circuitFinishLine => '最後一個就完成';

  @override
  String get circuitDone => '循環完成';

  @override
  String circuitDoneBody(String time) {
    return '$time · 已儲存到紀錄';
  }

  @override
  String get circuitStopTitle => '停止循環?';

  @override
  String get circuitStopBody => '已完成的部分會儲存到紀錄。';

  @override
  String get circuitStop => '停止';

  @override
  String get circuitKeepGoing => '繼續';

  @override
  String circuitDeleteTitle(String name) {
    return '刪除$name?';
  }

  @override
  String get circuitDeleteBody => '用它完成的訓練會留在紀錄裡。';

  @override
  String get circuitPickExercise => '選擇動作';

  @override
  String get circuitNoSteps => '至少新增一個動作';

  @override
  String get circuitPrevious => '上一個';

  @override
  String get circuitUpNext => '接下來';

  @override
  String get foodGroupNew => '新分類';

  @override
  String get foodGroupHint => '即食餐、冷凍…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 種食物',
      zero: '還沒有食物',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return '要刪除 $name 嗎？';
  }

  @override
  String get foodGroupDeleteBody => '你的食物都會保留，只是不再屬於這個分類。';

  @override
  String onbHello(String name) {
    return '你好,$name';
  }

  @override
  String get onbPlaceHero => '個可做的動作';

  @override
  String get settingsRests => '休息';

  @override
  String get settingsDuring => '訓練時';

  @override
  String get settingsLook => '外觀';

  @override
  String get importCardTitle => '把你的訓練紀錄搬過來';

  @override
  String get importCardBody => '支援 Hevy、Strong、FitNotes 等';

  @override
  String get checkInTitle => '狀態如何？';

  @override
  String get checkInSleep => '睡眠';

  @override
  String get checkInEnergy => '精神';

  @override
  String get checkInSkip => '選填';

  @override
  String get checkInLevel1 => '很差';

  @override
  String get checkInLevel2 => '不太好';

  @override
  String get checkInLevel3 => '普通';

  @override
  String get checkInLevel4 => '不錯';

  @override
  String get checkInLevel5 => '很好';

  @override
  String get checkInSetting => '睡眠與精神';

  @override
  String get checkInSettingHint => '每次訓練結束時詢問';

  @override
  String get readinessTitle => '睡眠與精神';

  @override
  String get readinessWaiting => '繼續替訓練評分';

  @override
  String get readinessWaitingHint => '經過幾天好壞不同的狀態後，你會看到它們如何影響你的重量。';

  @override
  String readinessSleepLess(int n) {
    return '睡眠不足的日子你的重量少 $n%';
  }

  @override
  String readinessSleepMore(int n) {
    return '有趣：睡眠不足的日子你的重量反而多 $n%';
  }

  @override
  String get readinessSleepNone => '睡眠幾乎不影響你的重量';

  @override
  String readinessEnergyLess(int n) {
    return '精神差的日子你的重量少 $n%';
  }

  @override
  String readinessEnergyMore(int n) {
    return '精神差的日子你的重量仍多 $n%';
  }

  @override
  String get readinessEnergyNone => '精神幾乎不影響你的重量';

  @override
  String get readinessHint => '把每個估算 1RM 與前 90 天的最佳成績比較。';

  @override
  String get readinessLast30 => '最近 30 天平均';

  @override
  String get kindSport => '運動';

  @override
  String get clearWorkouts => '只刪除訓練';

  @override
  String get clearWorkoutsNone => '沒有可刪除的訓練';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '刪除 $n 次訓練？',
    );
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      '紀錄、最佳成績和獎章會被刪除。訓練計畫、動作、照片、圍度、營養和設定會保留。如果可能想復原，請先匯出備份。';

  @override
  String get clearWorkoutsConfirm => '刪除訓練';

  @override
  String get clearWorkoutsDone => '已刪除訓練';

  @override
  String get reportTitle => '報告';

  @override
  String get reportHint => '選擇日期，以 PDF 或 CSV 分享';

  @override
  String get reportCustom => '其他';

  @override
  String get reportPickRange => '選擇日期';

  @override
  String get reportEmpty => '這段期間沒有紀錄。';

  @override
  String get reportKicker => '訓練報告';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 天');
    return '$_temp0';
  }

  @override
  String get reportWorkouts => '訓練';

  @override
  String get reportPerWeek => '每週';

  @override
  String get reportHours => '小時';

  @override
  String get reportVsPrev => '百分比與緊接在前的相同天數比較。';

  @override
  String get reportRecords => '新紀錄';

  @override
  String get reportLifts => '動作';

  @override
  String get reportSessionsCol => '天數';

  @override
  String get reportBestCol => '最佳 1RM';

  @override
  String get reportChangeCol => '變化';

  @override
  String get reportBestHint => '最佳 1RM 根據你的組數估算。變化比較本報告中該動作的第一天和最後一天。';

  @override
  String get reportMuscles => '每塊肌肉的組數';

  @override
  String get reportBody => '身體與恢復';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '營養 · $n 天平均',
    );
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 項新紀錄',
    );
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 個動作',
    );
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return '每天 $kcal，蛋白質 $protein g · 已記錄 $days 天';
  }

  @override
  String get reportShareCsv => '匯出 CSV';

  @override
  String get reportChooseCsv => '選擇要分享的 CSV 檔案。';

  @override
  String get reportWeighIns => '體重紀錄';

  @override
  String get reportSessionDetails => '訓練詳情';

  @override
  String get reportShareCsvBoth => '匯出 CSV（訓練與營養）';

  @override
  String fastMinutes(int n) {
    return '$n 分鐘';
  }

  @override
  String fastHours(int n) {
    return '$n 小時';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h 小時 $m 分鐘';
  }

  @override
  String get fastTracker => '間歇性斷食';

  @override
  String fastTitle(int fast, int eat) {
    return '斷食 $fast:$eat';
  }

  @override
  String get fastOptions => '斷食選項';

  @override
  String get fastWindowOpen => '進食窗口已開啟';

  @override
  String get fastLeft => '剩餘';

  @override
  String get fastDoneLabel => '達成目標';

  @override
  String get fastIdle => '在最後一餐之後開始';

  @override
  String fastLast(String time) {
    return '上次斷食：$time';
  }

  @override
  String fastStreak(int n) {
    return '連續 $n 次';
  }

  @override
  String fastReached(String time) {
    return '超過目標 $time';
  }

  @override
  String fastEndsAt(String time) {
    return '$time 結束';
  }

  @override
  String fastSince(String time) {
    return '自 $time 起';
  }

  @override
  String get fastStartedAt => '你什麼時候開始斷食的？';

  @override
  String get fastStart => '開始斷食';

  @override
  String fastFromMeal(String time) {
    return '從 $time 起';
  }

  @override
  String get fastEnd => '結束斷食';

  @override
  String get fastCancel => '取消這次斷食';

  @override
  String get fastPlan => '斷食計畫';

  @override
  String get fastPlanHint => '斷食時數 : 進食時數';

  @override
  String get fastThisWeek => '最近 7 天';

  @override
  String get fastCount => '斷食次數';

  @override
  String get fastReachedCount => '達成';

  @override
  String get fastAverage => '平均';

  @override
  String get fastHistory => '最近的斷食';

  @override
  String get notifFastLiveChannel => '斷食進行中';

  @override
  String get notifFastLiveChannelWhy => '斷食期間安靜的倒數計時。';

  @override
  String get notifFastChannel => '斷食';

  @override
  String get notifFastChannelWhy => '斷食結束時通知你。';

  @override
  String get notifFastLiveTitle => '斷食中';

  @override
  String notifFastLiveBody(String time) {
    return '進食窗口將在 $time 開啟';
  }

  @override
  String get notifFastDoneTitle => '斷食完成';

  @override
  String notifFastDoneBody(int n) {
    return '$n 小時。進食窗口已開啟。';
  }

  @override
  String get newExerciseHint => '只需填寫名稱。其他資訊有幫助，也可以之後再加。';

  @override
  String get supportThanksTitle => '謝謝你在這裡 🤍';

  @override
  String get supportThanksBody =>
      'GymMane 永遠免費，沒有廣告，也沒有任何隱藏收費。\n\n如果它對你的訓練有幫助，請我喝杯咖啡會讓我開心一整天 ☕\n如果不方便也沒關係：在 GitHub 上點一顆星也一樣 ⭐';

  @override
  String get perfSetting => '效能';

  @override
  String get perfSheetHint => 'GymMane 要用掉手機多少效能。下面每一項都能分開調整。';

  @override
  String get perfLite => '省電';

  @override
  String get perfLiteHint => '沒有模糊，動態更平緩。適合跑不太動的手機。';

  @override
  String get perfBalanced => '平衡';

  @override
  String get perfBalancedHint => '有模糊和動畫，又不耗電。';

  @override
  String get perfMax => '極致';

  @override
  String perfMaxHint(int hz) {
    return '更細緻的模糊，螢幕 $hz Hz。適合高階手機。';
  }

  @override
  String get perfMaxHintNoHz => '處處更細緻的模糊。適合高階手機。';

  @override
  String get perfCustom => '自訂';

  @override
  String get perfTweak => '微調';

  @override
  String get perfFine => '細緻模糊';

  @override
  String get perfFineHint => '面板後方邊緣更柔和、背景更清晰';

  @override
  String perfHz(int hz) {
    return '螢幕 $hz Hz';
  }

  @override
  String get perfHzHint => '捲動全都更順，只多耗一點電';

  @override
  String get lowEndLiteBody => '省電模式（沒有模糊，動態更平緩）在這支手機上會更順。可以在 設定 → 一般 → 效能 更改。';

  @override
  String get lowEndLiteOn => '開啟省電';

  @override
  String get dayOffHint => '連續紀錄和提醒都不會打擾這一天';

  @override
  String get dayOffTrained => '我有練，只是沒記錄';

  @override
  String get dayOffSick => '生病';

  @override
  String get dayOffTravel => '旅行';

  @override
  String get dayOffInjury => '受傷';

  @override
  String get dayOffRest => '休息';

  @override
  String get altsTitle => '替代動作';

  @override
  String get altsHint => '以防器材有人在用';

  @override
  String altsPickHint(int count) {
    return '最多選 $count 個。器材有人在用時，一鍵換掉。';
  }

  @override
  String get placeDumbbells => '啞鈴';

  @override
  String get dumbbellsHint => '單支啞鈴的重量。在這裡，漸進加重和 + − 按鈕只會落在這些數值上。';

  @override
  String get dumbbellOther => '其他重量';

  @override
  String get tuneTitle => '今天的訓練量';

  @override
  String get tuneHint => '告訴我每塊肌肉的感覺，我會替下次調整組數。';

  @override
  String get tuneLess => '太少';

  @override
  String get tuneRight => '剛好';

  @override
  String get tuneMore => '太多';

  @override
  String tuneNext(String sets, String name) {
    return '下次：$name $sets';
  }

  @override
  String get tuneSame => '下次維持不變';

  @override
  String get tuneSetting => '依肌肉調整組數';

  @override
  String get tuneSettingHint => '練完一份課表後替每塊肌肉評分，組數會自動調整';

  @override
  String insightLoad(int pct) {
    return '比你平常一週多 $pct % 的組數。注意恢復。';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle：已經 $days 天沒練了。';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return '你推多於拉：四週內 $a 組對 $b 組。';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return '你拉多於推：四週內 $a 組對 $b 組。';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name：比上個月強了 $pct %。';
  }

  @override
  String recapPull(String month) {
    return '繼續下拉查看你的$month';
  }

  @override
  String get recapRelease => '放開';

  @override
  String recapHi(String name) {
    return '你好，$name';
  }

  @override
  String recapReady(String month) {
    return '看看你在$month都練了什麼？';
  }

  @override
  String get recapGo => '開始';

  @override
  String recapEmpty(String month) {
    return '$month還沒有訓練。完成第一次就能解鎖。';
  }

  @override
  String get recapClose => '關閉';

  @override
  String get recapShare => '分享';

  @override
  String get recapWorkoutsKicker => '這個月你訓練了';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '次');
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '分布在$n天',
      one: '只在1天',
    );
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => '槓鈴下的時間';

  @override
  String recapLongest(String time, String date) {
    return '最長訓練：$time，$date';
  }

  @override
  String get recapVolumeKicker => '你舉起了';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '相當於舉起$count輛車',
      one: '相當於舉起一輛車',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return '最多：$name，$volume';
  }

  @override
  String get recapMuscleKicker => '本月肌肉';

  @override
  String get recapRecordsKicker => '新紀錄';

  @override
  String recapNoRecords(int n) {
    return '這次沒有新紀錄，但你完成了$n組。';
  }

  @override
  String get recapHabitKicker => '你的時段';

  @override
  String recapHabitStart(String time) {
    return '你通常在$time開始';
  }

  @override
  String get recapShareKicker => '你的月度回顧，可以分享了';

  @override
  String get recapTickWorkouts => '訓練';

  @override
  String get recapTickTime => '時間';

  @override
  String get recapTickVolume => '負重';

  @override
  String get recapTickRecords => '紀錄';

  @override
  String recapAvg(int n) {
    return '平均每次$n分鐘';
  }

  @override
  String get recapLiftKicker => '本月動作';

  @override
  String get recapBest => '最佳';

  @override
  String get recapTimes => '天數';

  @override
  String get recapDaysLabel => '天數';

  @override
  String get recapAvgLabel => '平均';

  @override
  String recapCalendarLine(int workouts, int days) {
    return '$days天訓練$workouts次';
  }

  @override
  String get recapFavLabel => '你的日子';

  @override
  String get recapWatermark => '免費健身日誌';

  @override
  String get recapTickSteps => '步數';

  @override
  String get recapTickFood => '飲食';

  @override
  String get recapCardioKicker => '有氧';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n次訓練',
      one: '1次訓練',
    );
    return '$_temp0共$minutes分鐘';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n次有氧訓練',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return '最常做：$name';
  }

  @override
  String get recapStepsKicker => '你走了';

  @override
  String get recapStepsWord => '步';

  @override
  String recapStepsAvg(String value) {
    return '日均$value';
  }

  @override
  String recapStepsBest(String value, String date) {
    return '最佳一天：$value，$date';
  }

  @override
  String get recapFoodKicker => '你的餐盤';

  @override
  String get recapLiftRest => '緊隨其後';

  @override
  String recapSameAs(String month) {
    return '與$month持平';
  }

  @override
  String recapMoreThan(String value, String month) {
    return '比$month多$value';
  }

  @override
  String recapLessThan(String value, String month) {
    return '比$month少$value';
  }

  @override
  String get recapTickMedals => '獎牌';

  @override
  String get recapTickSleep => '睡眠';

  @override
  String get recapMedalsKicker => '獲得的獎牌';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '還有$n枚',
    );
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => '你睡了';

  @override
  String get recapSleepAvg => '平均每晚';

  @override
  String recapSleepBest(String value, String date) {
    return '最佳一晚：$value，$date';
  }

  @override
  String get recapCardSummary => '總結';

  @override
  String get recapCardCalendar => '日曆';

  @override
  String get recapCardLift => '動作';

  @override
  String get recapPeakKicker => '最艱苦的一次訓練';

  @override
  String get recapTickPeak => '訓練';

  @override
  String get recapFreshKicker => '本月首次嘗試';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '個新動作');
    return '$_temp0';
  }

  @override
  String get recapTickFresh => '新';

  @override
  String recapStreak(int n) {
    return '連續$n天，你的最長連續紀錄';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n次訓練',
    );
    return '一年前：$_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return '本月遺漏：$muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return '每日蛋白質 · 目標 $goal g';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '出現在餐盤$n天',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => '蛋白質 · g/天';

  @override
  String get recapFoodGoalDays => '達標';

  @override
  String get recapFoodWaterLabel => '飲水/天';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n天');
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => '本月食物';

  @override
  String get onbSpeedTitle => '讓它跑得順';

  @override
  String get onbSpeedWhy => '你的手機好像有點吃力。把這些關掉，一切都會更順：試試看，再看看預覽。';

  @override
  String get onbSpeedMotion => '動畫';

  @override
  String get onbSpeedBlurHint => '面板和列後方的毛玻璃';

  @override
  String get onbSpeedMotionHint => '滑入的畫面和面板';

  @override
  String get onbSpeedLater => '隨時都能在 設定 › 一般 › 效能 更改。';

  @override
  String get notifSoundSetting => '通知音效';

  @override
  String get notifSoundRowHint => '每種提醒的音效';

  @override
  String get notifSoundHint => '替每種提醒選一個音效。「手機音效」會開啟手機裡的音效，大多數手機還能在那裡加入你自己的歌。';

  @override
  String get notifSoundTrain => '訓練';

  @override
  String get notifSoundFood => '飲食、補充品和斷食';

  @override
  String get notifSoundOther => '相片和身體圍度';

  @override
  String get notifSoundNormal => '預設';

  @override
  String get notifSoundPhone => '手機音效';

  @override
  String get notifSoundSilent => '靜音';

  @override
  String get notifSoundPhoneHint => '點一下試聽，會立即儲存。';

  @override
  String get notifSoundMore => '其他檔案…';

  @override
  String get notifSoundChange => '更改';

  @override
  String get workoutNoteAdd => '置頂備註：座椅、握法、器材…';

  @override
  String get autoProgressSetting => '自動漸進';

  @override
  String get autoProgressRowHint => '它替下次給的建議';

  @override
  String get autoProgressOff => '關閉';

  @override
  String get autoProgressWeight => '加重量';

  @override
  String get autoProgressReps => '加次數';

  @override
  String get autoProgressHint =>
      '開始訓練時，GymMane 會替每個動作填好下一步。選「加次數」時，每組每次加一下，加到 12 下後加重量，再從 8 下重新開始。每個動作仍可在它自己的頁面調整。';

  @override
  String get noteFolders => '資料夾';

  @override
  String get noteFolderNew => '新資料夾';

  @override
  String get noteFolderEdit => '編輯資料夾';

  @override
  String get noteFolderName => '資料夾名稱';

  @override
  String get noteFolderLabel => '資料夾';

  @override
  String get noteFolderNone => '不放進資料夾';

  @override
  String get noteFolderDelete => '要刪除資料夾嗎？';

  @override
  String get noteFolderDeleteBody => '筆記都會保留，只是移出這個資料夾。';

  @override
  String get foodArchivedToast => '食物已封存';

  @override
  String get planArchivedToast => '計畫已封存';

  @override
  String get suppArchivedToast => '補充品已封存';

  @override
  String get voiceSetting => '訓練語音';

  @override
  String get voiceSettingHint => '用手機的語音播報下一組，並替休息結束倒數';

  @override
  String get voiceHello => '語音已開啟';

  @override
  String voiceRest(String time) {
    return '休息 $time。';
  }

  @override
  String voiceNext(String name, String load) {
    return '下一個：$name，$load。';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$weight 做 $reps 下';
  }

  @override
  String voiceReps(int reps) {
    return '$reps 下';
  }

  @override
  String get voiceGo => '開始！';

  @override
  String get deloadSetting => '減量週';

  @override
  String get deloadOff => '永不';

  @override
  String deloadEvery(int weeks) {
    return '每 $weeks 週';
  }

  @override
  String get deloadHint => '每隔幾週安排輕鬆的一週來恢復：組數減半，重量減 10 %。這一週不計入漸進。';

  @override
  String get deloadRowHint => '每隔幾週輕鬆一週';

  @override
  String get deloadNow => '減量週';

  @override
  String get deloadNowHint => '今天組數減半，重量減 10 %';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks 週後',
      one: '下週',
      zero: '本週',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => '照常訓練';

  @override
  String get voiceSheetTitle => '語音怎麼運作';

  @override
  String get voicePointRest => '勾選一組後，它會告訴你休息時間和接下來要做什麼。';

  @override
  String get voicePointCount => '休息快結束時它會數 3、2、1，叫你回來。';

  @override
  String get voicePointPhone => '它使用手機的語音，在你的音樂上方播放。';

  @override
  String get voiceTry => '試聽語音';

  @override
  String get voiceNoEngine => '你的手機沒有開啟語音引擎。';

  @override
  String get voiceNoLang => '缺少你所用語言的語音。請在手機的語音設定裡下載。';

  @override
  String get voiceOpenSettings => '語音設定';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 分鐘',
    );
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 秒',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnd => '';

  @override
  String get repRecordsTitle => '各次數的最佳重量';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '顆膠囊');
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '錠');
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '匙');
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '滴');
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '份');
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'IU';

  @override
  String get suppLeft => '剩餘量';

  @override
  String get suppLeftHint => '選填';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '還夠 $n 天',
    );
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 天');
    return '$_temp0';
  }

  @override
  String get suppRanOut => '已用完';

  @override
  String get lightSession => '輕量訓練';

  @override
  String get lightSessionHint => '會存到歷史和統計，但不會改變你接下來的目標。';

  @override
  String get lightSessionNote => '不計入漸進';

  @override
  String get lightSessionOff => '關閉';

  @override
  String get eachSideRepsHint => '左右兩側的次數分開記錄。漸進以較弱的一側為準。';

  @override
  String get repsLeftCol => '次數 左';

  @override
  String get repsRightCol => '次數 右';

  @override
  String get repsLeftTitle => '左側次數';

  @override
  String get repsRightTitle => '右側次數';

  @override
  String sidesReps(int l, int r) {
    return '左$l 右$r';
  }

  @override
  String get progSchemeTitle => '重量漸進';

  @override
  String get groupMoveUp => '群組上移';

  @override
  String get groupMoveDown => '群組下移';

  @override
  String get mealAiRow => '問問 AI';

  @override
  String get mealAiRowHint => '複製請求，貼上回答';

  @override
  String get mealAiTitle => '用 AI 安排飲食';

  @override
  String get mealAiSubtitle => '適用於任何聊天機器人。App 始終離線。';

  @override
  String get mealAiStepAsk => '提問';

  @override
  String get mealAiStepPaste => '貼上';

  @override
  String get mealAiWholeDay => '一整天';

  @override
  String get mealAiTarget => '目標';

  @override
  String mealAiLeft(String kcal, int protein) {
    return '今天你還剩 $kcal 和 $protein g 蛋白質';
  }

  @override
  String get mealAiStyle => '你的口味';

  @override
  String get mealAiTagProtein => '高蛋白';

  @override
  String get mealAiTagVeggie => '素食';

  @override
  String get mealAiTagVegan => '全素';

  @override
  String get mealAiTagNoGluten => '無麩質';

  @override
  String get mealAiTagNoLactose => '無乳糖';

  @override
  String get mealAiTagQuick => '快速';

  @override
  String get mealAiTagNoCook => '免開火';

  @override
  String get mealAiTagCheap => '省錢';

  @override
  String get mealAiNotesHint => '家裡有… 我不喜歡… 過敏…';

  @override
  String get mealAiOptions => '方案';

  @override
  String get mealAiCopy => '複製請求';

  @override
  String get mealAiCopied => '請求已複製';

  @override
  String get mealAiCopiedHint => '貼到你的 AI，再帶著回答回到這裡';

  @override
  String get mealAiShowText => '查看請求';

  @override
  String get mealAiHideText => '隱藏請求';

  @override
  String get mealAiPasteHint => '把 AI 的回答貼在這裡';

  @override
  String get mealAiReview => '檢查回答';

  @override
  String get mealAiUnreadable => '我在這段文字裡找不到任何食物';

  @override
  String get mealAiUnreadableHint => '請 AI 只傳 JSON，放在一個程式碼區塊裡，並使用請求中的格式。';

  @override
  String get mealAiCopyFix => '複製這句話';

  @override
  String mealAiOption(int n) {
    return '方案 $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return '加到$meal';
  }

  @override
  String get mealAiAddDay => '加到今天';

  @override
  String get mealAiAddPick => '加入';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已加入 $n 種食物',
    );
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => '存成食譜';

  @override
  String get mealAiSavePlan => '存成計畫';

  @override
  String get mealAiRecipeSaved => '食譜已儲存';

  @override
  String get mealAiPlanSaved => '計畫已儲存';

  @override
  String get mealAiFlagEstimated => 'AI 估算';

  @override
  String get mealAiFlagAdjusted => '已依巨量營養素修正熱量';

  @override
  String get mealAiFlagDoubtful => '數字對不起來，請檢查';

  @override
  String get mealAiFlagNoValues => '沒有營養數值';

  @override
  String get mealAiFlagNoAmount => '沒有提供份量';

  @override
  String get mealAiTruncated => '回答似乎被截斷了。我保留了完整的食物。';

  @override
  String get mealAiAmount => '份量';

  @override
  String mealAiTargetLine(String kcal) {
    return '目標 $kcal';
  }

  @override
  String get mealAiNothingChosen => '至少開啟一種食物';

  @override
  String get cholesterolLabel => '膽固醇';

  @override
  String get mealAiFlagMatched => '和你儲存的食物相同';

  @override
  String get mealAiNotSame => '不一樣';

  @override
  String get homeOrderRow => '區塊順序';

  @override
  String get homeOrderHint => '長按並拖曳，調整首頁的順序。';

  @override
  String get homeOrderFolders => '捷徑';

  @override
  String get equipNew => '新增';

  @override
  String get equipNewTitle => '新器材';

  @override
  String get equipNewHint => '例如：舉重腰帶';

  @override
  String get homeOrderWeekdays => '本週打勾';

  @override
  String get repsMaxTitle => '次數上限';

  @override
  String get repsRangeHint => '長按次數可設定範圍，例如 8-12。';

  @override
  String get repsRangeClear => '移除範圍';

  @override
  String get noteLinksLabel => '連結';

  @override
  String get noteLinkAdd => '加入連結';

  @override
  String get noteLinkEdit => '編輯連結';

  @override
  String get noteLinkNameHint => '名稱';

  @override
  String get noteLinkUrlHint => '網址';

  @override
  String get noteLinkInvalid => '這個網址看起來不對';

  @override
  String get changeRest => '動作之間休息';

  @override
  String get changeRestHint => '最後一組之後，下一個動作之前';

  @override
  String get notifSuppTake => '已吃';

  @override
  String get sideRest => '左右側之間休息';

  @override
  String get sideRestHint => '單側動作：第一個 ✓ 結束一側';

  @override
  String get gfxCompat => '相容圖形';

  @override
  String get gfxCompatHint => '適用於文字顯示錯亂的手機。模糊保留，部分效果會簡化';

  @override
  String get gfxRestartTitle => '要重新啟動 GymMane 嗎？';

  @override
  String get gfxRestartBody => '它會關閉再開啟，以改變繪製螢幕的方式。你儲存的內容都不會遺失。';

  @override
  String get gfxRestart => '重新啟動';

  @override
  String get webSynced => '已同步另一台裝置的變更';

  @override
  String get webSyncedPhone => '手機上的變更已同步';

  @override
  String get webWelcomeBlurb => '所有內容都留在你自己的伺服器上。沒有帳號，沒有雲端，不用付費。';

  @override
  String get webOwnServer => '你的伺服器，你說了算';

  @override
  String get webOwnServerWhy => '沒有帳號，也沒有第三方雲端。你的資料就在你執行它的地方。';

  @override
  String get webServerSaved => '已儲存到你的伺服器';

  @override
  String get webServerOffline => '無法連上你的伺服器';

  @override
  String get webServerLocal => '已儲存在這個瀏覽器';

  @override
  String get webServerTitle => '你的伺服器';

  @override
  String webPhoneLast(String date) {
    return '手機最近一次的備份：$date';
  }

  @override
  String get webPhoneNone => '還沒有來自手機的備份';

  @override
  String get webPhoneScan => '從手機取得';

  @override
  String get webPhoneExport => '傳送到手機';

  @override
  String get webPhoneExportDone => '已放進共用資料夾。手機同步時會取走';

  @override
  String get webPhoneImported => '手機上的變更已同步';

  @override
  String get webPhoneNothing => '手機沒有新內容';

  @override
  String get webPhoneHow =>
      '在手機上把自動備份開到一個用 Syncthing 同步的資料夾。伺服器和手機會自動取回彼此的變更，合併時絕不會刪除任何東西。';

  @override
  String get webPhoneGuide => '如何設定';

  @override
  String get webSignOut => '登出';

  @override
  String get wearSyncTitle => '手機';

  @override
  String get wearSyncNever => '尚未同步';

  @override
  String wearSyncLast(String when) {
    return '已於 $when 同步';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 次訓練等待傳到手機',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => '立即同步';

  @override
  String get wearSyncHow => '在手機上開啟 設定 › Wear OS 手錶，並在兩邊都開啟 GymMane。';

  @override
  String get routinesOrder => '調整課表順序';

  @override
  String get routinesOrderHint => '拖曳以變更顯示順序。';

  @override
  String get webPhoneOff => '這台伺服器關閉了手機同步';

  @override
  String get toolGroupBody => '身體';

  @override
  String get toolNameProtein => '蛋白質';

  @override
  String get toolTitleProtein => '每日蛋白質';

  @override
  String get toolDescProtein => '每天該吃多少蛋白質';

  @override
  String get toolHintProtein => '每天的公克數，分到各餐';

  @override
  String get proteinGoalLabel => '目標';

  @override
  String get proteinExplain =>
      '依據大多數研究對訓練族群一致認同的範圍：減重時多吃一些，以保住肌肉。超過也很安全，只是額外好處不大。';

  @override
  String get toolNameWater => '喝水';

  @override
  String get toolTitleWater => '每日喝水';

  @override
  String get toolDescWater => '每天該喝多少';

  @override
  String get toolHintWater => '每天的公升數，包含食物';

  @override
  String get waterTrainingLabel => '每天訓練時間';

  @override
  String get waterExplain => '每公斤體重約 35 ml，每訓練一分鐘再多喝一點。天氣熱時多喝。';

  @override
  String get autoBackupSync => '立即同步';

  @override
  String get autoBackupMerged => '其他裝置上的變更已同步';

  @override
  String get webPhoneFolder => '共用資料夾';

  @override
  String get webPhoneFolderHow =>
      '在安裝伺服器時選定。要更改，請在伺服器的 .env 檔案中設定 GYMMANE_SYNC 並重新啟動。';

  @override
  String get webPhoneOffHow => '要開啟，請從伺服器的 .env 檔案中刪除 GYMMANE_SYNC=off 並重新啟動。';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '已同步 $n 支手機',
      zero: '還沒有手機同步過',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return '無法讀取資料夾：$error';
  }

  @override
  String get duplicateExercise => '複製';

  @override
  String exerciseCopyName(String name) {
    return '$name（副本）';
  }

  @override
  String get keepCounting => '繼續計時';

  @override
  String get keepCountingHint => '時間到會響，一直走到你停下';

  @override
  String get holdOvertime => '超時';

  @override
  String get pairSetting => '一對啞鈴';

  @override
  String get pairSettingHint => '記錄一支的重量，訓練量算兩支。';

  @override
  String get helpCommon => '常見問題';

  @override
  String get helpQuestions => '問題';

  @override
  String get helpNoResults => '沒有符合的內容，換個詞試試';

  @override
  String get helpLbQ => '可以只讓一個動作用 lb 嗎？';

  @override
  String helpLbA(String option) {
    return '可以。訓練時打開該動作的 ⋯ 選單，選擇「$option」。';
  }

  @override
  String get helpSupersetQ => '怎麼做超級組？';

  @override
  String get helpSupersetA => '在課表編輯器裡，點兩個動作之間的連結把它們串起來。';

  @override
  String get helpRangeQ => '怎麼設定 8-12 這種次數範圍？';

  @override
  String get helpRangeA => '在課表編輯器裡長按次數。';

  @override
  String get helpRestQ => '每個動作可以有自己的休息時間嗎？';

  @override
  String helpRestA(String settings, String rest, String section) {
    return '可以：打開動作 › $settings › $rest。預設休息在 設定 › $section。';
  }

  @override
  String get helpSidesQ => '怎麼分開記錄左右兩邊？';

  @override
  String helpSidesA(String settings, String sides) {
    return '打開動作 › $settings › $sides。';
  }

  @override
  String get helpPairQ => '啞鈴：記一支還是兩支？';

  @override
  String helpPairA(String pair) {
    return '記一支。在動作設定裡開啟「$pair」，訓練量會算兩支。';
  }

  @override
  String get helpKeepQ => '計時組可以超過設定時間嗎？';

  @override
  String helpKeepA(String keep) {
    return '可以：在動作設定裡開啟「$keep」。時間到會響，並繼續計時直到你停下。';
  }

  @override
  String get helpDayOffQ => '怎麼標記休息日、生病或旅行的日子？';

  @override
  String get helpDayOffA => '在首頁長按本週的那一天。連續紀錄和提醒都不會受影響。';

  @override
  String get helpImportQ => '能從 Hevy、Strong 或其他 App 匯入訓練嗎？';

  @override
  String helpImportA(String section, String row) {
    return '可以：設定 › $section › $row。也能讀取 FitNotes、Fitbod、JEFIT、StrongLifts、Liftosaur 和 Lyfta。';
  }

  @override
  String get helpPhoneQ => '怎麼把資料搬到新手機？';

  @override
  String helpPhoneA(String section, String import) {
    return '在 設定 › $section 匯出一份副本，在新手機上用「$import」打開。';
  }

  @override
  String get helpSlowQ => 'App 在我的手機上很卡';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return '設定 › $section › $perf › $lite。會關掉最吃效能的模糊效果。';
  }

  @override
  String get helpPlatesQ => '槓上要放幾片槓片？';

  @override
  String helpPlatesA(String tool, String places) {
    return '用工具裡的「$tool」。你健身房的槓片和槓在「$places」裡設定。';
  }

  @override
  String get helpRaceQ => '怎麼跟上次訓練比較？';

  @override
  String helpRaceA(String race) {
    return '訓練時點上方的膠囊：「$race」。';
  }

  @override
  String get helpFastQ => '我忘了結束斷食';

  @override
  String helpFastA(String adjust) {
    return '結束它並點通知上的「$adjust」，或在斷食面板裡點那次斷食來修改時間。';
  }

  @override
  String get helpGo => '帶我去';

  @override
  String get helpHomeOrderQ => '可以調整首頁的順序嗎？';

  @override
  String helpHomeOrderA(String section, String row) {
    return '可以：設定 › $section › 「$row」。按住拖曳各區塊，或關掉不用的。';
  }

  @override
  String get helpCustomQ => '可以建立自己的動作嗎？';

  @override
  String helpCustomA(String button) {
    return '可以：在動作裡點「$button」。選好名稱、肌肉和器材，用起來跟其他動作一樣。';
  }

  @override
  String get helpWarmupQ => 'App 能幫我加熱身組嗎？';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return '可以：打開動作 › $settings › 「$warm」。想自己算，用工具裡的「$tool」。';
  }

  @override
  String get helpPassQ => '能把健身房會員卡放進 App 嗎？';

  @override
  String helpPassA(String row, String section) {
    return '可以：設定 › $section 裡的「$row」。會顯示門口掃描用的條碼或 QR 碼。';
  }

  @override
  String get helpStepsQ => '為什麼看不到我的步數？';

  @override
  String helpStepsA(String row, String section) {
    return '步數來自 Health Connect，Android 14 以上內建。較舊的手機沒有。如果你有，在 設定 › $section 裡開啟「$row」。';
  }

  @override
  String get helpNfcQ => '能用手機碰一下開始訓練嗎？';

  @override
  String helpNfcA(String row, String section) {
    return '可以，用 NFC 貼紙：設定 › $section 裡的「$row」。貼在健身房，碰一下就打開今天的訓練。';
  }

  @override
  String get helpCleanQ => '怎麼讓營養頁面更簡潔？';

  @override
  String helpCleanA(String button) {
    return '在營養頁面點上方的滑桿按鈕（「$button」），關掉你不記錄的項目。';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return '也練到 $muscles';
  }

  @override
  String get wearSyncAllow => '允許藍牙';

  @override
  String get wearSyncSearching => '正在尋找手機…';

  @override
  String get wearSyncNotFound => '找不到手機';

  @override
  String get wearSyncBluetoothOff => '藍牙已關閉';

  @override
  String get watchRow => 'Wear OS 手錶';

  @override
  String get watchTitle => 'Wear OS 手錶';

  @override
  String get watchSubtitle => '課表戴在手腕上，訓練紀錄回到手機裡';

  @override
  String get watchPoint1 => '在手錶上安裝 GymMane';

  @override
  String get watchPoint1Body => '跟手機上是同一個 App。點一下查看安裝指南。';

  @override
  String get watchPoint2 => '在兩邊都開啟 GymMane';

  @override
  String get watchPoint2Body => '它們透過手機和手錶之間既有的藍牙自動同步。不需要網路。';

  @override
  String get watchPoint3 => '用手錶訓練';

  @override
  String get watchPoint3Body => '你在手錶上的訓練，會在下次兩邊都開啟時傳到手機。';

  @override
  String get watchUse => '與手錶同步';

  @override
  String get watchUseHint => '有手錶才需要。會要求藍牙權限';

  @override
  String get watchTurnOnBluetooth => '開啟藍牙';

  @override
  String get watchSyncNow => '立即同步';

  @override
  String get watchSearching => '正在尋找手錶…';

  @override
  String get watchSearchingHint => '如果還沒開，請在手錶上開啟 GymMane。';

  @override
  String get watchBluetoothOff => '藍牙已關閉。';

  @override
  String get watchNotFound => '找不到手錶。請在手錶上開啟 GymMane 後再試一次。';

  @override
  String get watchNever => '尚未同步。';

  @override
  String watchLast(String when) {
    return '已於 $when 同步。';
  }

  @override
  String watchLastWith(String name, String when) {
    return '已於 $when 與 $name 同步。';
  }

  @override
  String get watchTip => '測試版：還沒在所有手錶上試過。如有問題，請在 GitHub 上告訴我們。';

  @override
  String get qsRow => '快速設定圖塊';

  @override
  String get qsRowHint => '從上方面板開啟今天的訓練或健身房會員卡';

  @override
  String get qsTitle => '快速設定圖塊';

  @override
  String get qsSubtitle => '下拉快速設定，一點就到，不用找 App';

  @override
  String get qsToday => '今天的訓練';

  @override
  String get qsTodayHint => '和 NFC 貼紙一樣：開啟今天的安排';

  @override
  String get qsPass => '健身房會員卡';

  @override
  String qsPassHint(String name) {
    return '開啟 $name，方便在門口刷卡';
  }

  @override
  String get qsPassNone => '請先新增健身房會員卡';

  @override
  String get qsRest => '休息日';

  @override
  String get qsAdd => '新增';

  @override
  String get qsAdded => '已新增';

  @override
  String get qsManual => '下拉快速設定，點鉛筆，把 GymMane 圖塊拖到你的圖塊裡。';

  @override
  String get qsPassUse => '從快速設定開啟';

  @override
  String get qsPassUseHint => '快速設定圖塊會開啟這張卡';

  @override
  String get measureAbdomen => '腹圍';

  @override
  String get bfNeckBelow => '頸圍（喉結下方）';

  @override
  String get bfAbdomen => '腹圍（肚臍高度）';

  @override
  String get bfWaistNarrow => '腰圍（最細處）';

  @override
  String get bfHipWide => '臀圍（最寬處）';

  @override
  String get measureBp => '血壓';

  @override
  String get measureLeft => '左';

  @override
  String get measureRight => '右';

  @override
  String get measureLeftShort => '左';

  @override
  String get measureRightShort => '右';

  @override
  String get measureOneValue => '單一數值';

  @override
  String get measureNoteHint => '備註（可選）';

  @override
  String get bpHigh => '收縮壓';

  @override
  String get bpLow => '舒張壓';

  @override
  String get bpPulse => '脈搏';

  @override
  String get bpPulseAdd => '+ 脈搏';

  @override
  String get autoHold => '計時組連續進行';

  @override
  String get autoHoldHint => '休息結束後，下一個計時組自動開始';

  @override
  String get recoveryTitle => '恢復';

  @override
  String get recoverySettingHint => '桑拿、冷水和呼吸，與重量訓練分開';

  @override
  String get recoveryKindSauna => '桑拿';

  @override
  String get recoveryKindCold => '冷水浴';

  @override
  String get recoveryKindContrast => '冷熱交替';

  @override
  String get recoveryKindBreath => '呼吸';

  @override
  String get recoveryDescSauna => '時間、溫度和輪數';

  @override
  String get recoveryDescCold => '冰浴或冷水淋浴';

  @override
  String get recoveryDescContrast => '冷熱交替，一輪接一輪';

  @override
  String get recoveryDescBreath => '有引導，讓一切慢下來';

  @override
  String get recoveryThisWeek => '本週';

  @override
  String get recoveryHeat => '熱';

  @override
  String get recoveryCold => '冷';

  @override
  String get recoveryLog => '記錄';

  @override
  String get recoveryRecent => '最近';

  @override
  String get recoveryEmpty => '還沒有記錄。記錄一次桑拿、冷水浴或幾分鐘呼吸練習：它與訓練分開保存。';

  @override
  String get recoveryMinutes => '分鐘';

  @override
  String get recoveryTemp => '溫度';

  @override
  String get recoveryRounds => '輪數';

  @override
  String get recoveryAdd => '新增';

  @override
  String get recoveryNoteHint => '感覺如何？（選填）';

  @override
  String get recoveryTimer => '計時';

  @override
  String get recoveryTimerStop => '停止';

  @override
  String get recoveryDeleteTitle => '刪除這筆記錄？';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 輪',
      one: '1 輪',
    );
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return '本週 $min 分鐘';
  }

  @override
  String get breathIn => '吸氣';

  @override
  String get breathHold => '屏住';

  @override
  String get breathOut => '呼氣';

  @override
  String get breathRest => '休息';

  @override
  String get breathBox => '方塊';

  @override
  String get breathRelax => '放鬆';

  @override
  String get breathEven => '均勻';

  @override
  String get breathStart => '開始';

  @override
  String get breathAgain => '再來';

  @override
  String get breathDone => '完成';

  @override
  String get recoveryGoal => '目標';

  @override
  String get recoveryRest => '休息';

  @override
  String get recoveryStart => '開始計時';

  @override
  String get recoveryJustLog => '不計時直接記錄';

  @override
  String recoveryRoundOf(int n, int total) {
    return '第 $n 輪，共 $total 輪';
  }

  @override
  String get recoveryPause => '暫停';

  @override
  String get recoveryResume => '繼續';

  @override
  String get recoveryNext => '下一步';

  @override
  String get recoveryFinish => '結束';

  @override
  String get recoveryOvertime => '超時';

  @override
  String get recoveryFeel => '感覺如何？';

  @override
  String get recoveryFeelLow => '更差';

  @override
  String get recoveryFeelHigh => '更好';

  @override
  String get recoveryGoalHeat => '熱的目標（每週分鐘）';

  @override
  String get recoveryGoalCold => '冷的目標（每週分鐘）';

  @override
  String recoveryOfGoal(int min) {
    return '本週目標 $min 分鐘';
  }

  @override
  String recoveryBestCold(String time) {
    return '最長冷水：$time';
  }

  @override
  String recoveryBestHold(String time) {
    return '最長屏息：$time';
  }

  @override
  String get recoveryMobility => '活動度與伸展';

  @override
  String get recoveryMobilityHint => '在動作庫中開啟伸展';

  @override
  String get recoveryTipTitle => '開始之前';

  @override
  String get recoveryTipBody => '多喝水，感到頭暈就出來，不要獨自進行高強度冷水。如果有心臟或血壓問題，請先諮詢醫師。';

  @override
  String get recoveryTipOk => '知道了';

  @override
  String get breathRetention => '屏息';

  @override
  String breathRetentionHow(int breaths, int rounds) {
    return '深呼吸 $breaths 次，然後呼氣並在舒適的範圍內屏住。$rounds 輪。';
  }

  @override
  String get breathRetentionSafe => '坐著或躺著進行，絕不要在水中或開車時進行。';

  @override
  String get breathFast => '深呼吸';

  @override
  String get breathHoldOut => '呼氣並屏住';

  @override
  String get breathRelease => '呼吸';

  @override
  String get breathRecover => '吸氣並屏住';

  @override
  String get bodyLoadSetting => '計入體重';

  @override
  String get bodyLoadSettingHint => '訓練量使用你當天的體重加上額外負重（輔助動作減去輔助）。紀錄仍按額外負重計算。';

  @override
  String get lengthUnitsLabel => '身體圍度';

  @override
  String get workoutFullView => '完整檢視';

  @override
  String routineRepeatTag(int n, int total) {
    return '第 $n 塊，共 $total 塊';
  }

  @override
  String get routineAddAgain => '再次新增';

  @override
  String get routineAddAgainHint => '在本次訓練稍後再做一次，有自己的組';

  @override
  String get routineAddedAgain => '已再次新增到最後';

  @override
  String get routineAddedAgainHint => '拖到你做它的位置';

  @override
  String get restGlowSetting => '休息結束時亮光';

  @override
  String get restGlowHint => '休息結束時螢幕邊緣會發光，即使聽不到提示音也能注意到';

  @override
  String bodyweightRatio(String x) {
    return '你的預估 1RM 是體重的 $x×';
  }

  @override
  String get healthAddReading => '新增讀數';

  @override
  String get healthFromYours => '來自 Health Connect 和你自己的讀數 · 最近 30 天';

  @override
  String get reportKindSummary => '概覽';

  @override
  String get reportKindSummaryHint => '一眼看清這段時間：總計、紀錄和平均值';

  @override
  String get reportKindTraining => '訓練';

  @override
  String get reportKindTrainingHint => '給教練：每次訓練及其組數、RPE 和備註';

  @override
  String get reportKindNutrition => '營養';

  @override
  String get reportKindNutritionHint => '給營養師：目標、每日總計和每一餐';

  @override
  String get reportKindFull => '全部';

  @override
  String get reportKindFullHint => '訓練、營養、身體和健康，逐日記錄';

  @override
  String get reportKindFullNoFoodHint => '訓練、身體和健康，逐日記錄';

  @override
  String get reportKickerTraining => '詳細訓練報告';

  @override
  String get reportKickerNutrition => '營養報告';

  @override
  String get reportKickerFull => '完整報告';

  @override
  String get reportWorkoutLog => '訓練日誌';

  @override
  String get reportFoodLog => '飲食日誌';

  @override
  String get reportDayByDay => '逐日';

  @override
  String get reportGoalsLabel => '每日目標';

  @override
  String get reportGoalsRest => '休息日目標';

  @override
  String get reportKcalOnTarget => '熱量在目標 10 % 以內的天數';

  @override
  String get reportProteinMet => '達到蛋白質目標的天數';

  @override
  String get reportDailyTotals => '每日總計';

  @override
  String get reportDateCol => '日期';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 次讀數',
      one: '1 次讀數',
    );
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => '健康 · 每日平均';

  @override
  String get reportBodyHealth => '身體與健康';

  @override
  String get reportCopyMarkdown => '複製為 Markdown';

  @override
  String reportDetailCap(int n) {
    return '詳細報告最多涵蓋 $n 天，截至你選擇的最後一天。';
  }

  @override
  String get nutritionCopyDay => '複製這一天';

  @override
  String get nutritionCopyFood => '僅飲食';

  @override
  String get nutritionCopyFoodHint => '餐次、食物、熱量和巨量營養素';

  @override
  String get nutritionCopyAll => '整天';

  @override
  String get nutritionCopyAllHint => '還包括訓練、體重和健康資料';

  @override
  String get routineGroupHint => '分組是整理訓練計畫的資料夾。動作仍保留在計畫中。';

  @override
  String get trendFullView => '完整檢視';

  @override
  String get trendTop => '最重的一組';

  @override
  String get trendTopAssisted => '輔助最少';

  @override
  String get trendReps => '次數最多';

  @override
  String get trendVolume => '訓練量';

  @override
  String get trendTotalReps => '總次數';

  @override
  String get trendSlope => '趨勢';

  @override
  String get trendFlat => '平穩';

  @override
  String trendUpMonth(String v) {
    return '每月約增加 $v';
  }

  @override
  String trendDownMonth(String v) {
    return '每月約減少 $v';
  }

  @override
  String trendUpWeek(String v) {
    return '每週約增加 $v';
  }

  @override
  String trendDownWeek(String v) {
    return '每週約減少 $v';
  }

  @override
  String get trendFlatLine => '這段時間保持平穩';

  @override
  String trendPerMonth(String v) {
    return '$v/月';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/週';
  }

  @override
  String get trendLineHint => '虛線是你的趨勢。在圖表上滑動可查看每一天。';

  @override
  String get trendNeedMore => '在這段時間再多記錄幾次才能看到趨勢。';

  @override
  String get muscleGoalsHint => '你希望每塊肌肉做多少個高強度組。先為所有肌肉選一個等級，再逐一微調。';

  @override
  String get muscleGoalsAll => '所有肌肉';

  @override
  String get muscleLevelKeep => '維持';

  @override
  String get muscleLevelLight => '輕量';

  @override
  String get muscleLevelStandard => '標準';

  @override
  String get muscleLevelHigh => '較高';

  @override
  String get muscleLevelMax => '很高';

  @override
  String get muscleGoalsWeek => '每週';

  @override
  String get muscleGoalsMonth => '每月';

  @override
  String get muscleGoalOff => '不練';

  @override
  String get muscleGoalReset => '與全部相同';

  @override
  String get muscleGoalsEdit => '目標';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$done/$goal';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$total 塊肌肉中 $n 塊達標';
  }

  @override
  String get addMusclesWidget => '新增各肌肉組數小工具';

  @override
  String get widgetHintMuscles => '本週每塊肌肉的組數，以清單顯示';

  @override
  String get bodyShareSetting => '體重占比';

  @override
  String get bodyShareHint => '你移動了多少體重。伏地挺身約 65 %，引體向上和深蹲 100 %。';

  @override
  String bodyShareCustom(int percent) {
    return '自訂值 · 點按恢復為 $percent %';
  }

  @override
  String get recoveryAdjust => '調整';

  @override
  String get recoverySpeedTitle => '你的恢復';

  @override
  String get recoverySpeedHint => '如果圖上顯示肌肉已恢復但仍然痠痛，請選擇慢。';

  @override
  String get recoverySpeedLabel => '你恢復得多快';

  @override
  String get recoverySpeedFast => '快';

  @override
  String get recoverySpeedNormal => '正常';

  @override
  String get recoverySpeedSlow => '慢';

  @override
  String get recoveryHowItWorks =>
      '它會計算每組的次數、這組對你有多重（與你該動作的最佳成績相比）以及你記錄的用力程度：做到力竭的一組比保留 3 次餘力的一組更累，長時間的訓練也需要更久才能恢復。';

  @override
  String get trendChange => '這段時間的變化';

  @override
  String get trendCount => '記錄數';

  @override
  String get trendLow => '最低';

  @override
  String get dayTapHint => '點按動作或時間即可修改。';

  @override
  String get forgotEndTitle => '忘記結束了？';

  @override
  String forgotEndBody(String time) {
    return '你的最後一組在 $time。如果你在那時就停了，請在那個時間結束訓練，這樣時長才正確。';
  }

  @override
  String forgotEndAction(String time) {
    return '在 $time 結束';
  }

  @override
  String get periodTracking => '月經週期追蹤';

  @override
  String get periodTrackingHint => '週期記錄為選用功能；未啟用時不會顯示或打擾你。';

  @override
  String get periodSlowDownHint => '如果你覺得有需要，可以選擇強度較低的訓練。';

  @override
  String get periodLogTitle => '月經記錄';

  @override
  String get periodEstimateDisclaimer => '這只是日曆估算，不是避孕方式或醫療建議。';

  @override
  String get periodCalendarIntro => '選擇一天記錄經期和可選的每日詳細資料。';

  @override
  String get periodLegendLogged => '已記錄的經期';

  @override
  String get periodLegendProjected => '預計經期';

  @override
  String get periodLegendFertile => '預計易孕期';

  @override
  String get periodLegendDetails => '已記錄當日詳細資料';

  @override
  String get periodShowPeriodForecast => '顯示預計經期';

  @override
  String get periodShowFertilityForecast => '顯示預計易孕期';

  @override
  String get periodForecastNeedsHistory => '尚無個人估算。請至少記錄兩次週期開始和兩次已結束的經期。';

  @override
  String get periodNextExpected => '預計下次經期';

  @override
  String get periodEstimatedPhase => '當日的預計階段';

  @override
  String get periodLearnPhases => '了解週期階段';

  @override
  String get periodPhasesTitle => '週期階段';

  @override
  String get periodPhasesIntro => '這僅是一般指南。階段時間因人和週期而異。';

  @override
  String get periodPhaseMenstrual => '月經期';

  @override
  String get periodPhaseFollicular => '濾泡期';

  @override
  String get periodPhaseOvulatory => '排卵期';

  @override
  String get periodPhaseLuteal => '黃體期';

  @override
  String get periodPhaseMenstrualInfo => '月經期間，子宮內膜會脫落。';

  @override
  String get periodPhaseFollicularInfo => '濾泡發育，子宮內膜可能再次增厚。';

  @override
  String get periodPhaseOvulatoryInfo => '排卵可能發生在此階段附近；日曆估算無法確認排卵。';

  @override
  String get periodPhaseLutealInfo => '此階段在排卵後，持續時間和症狀可能不同。';

  @override
  String get periodPhaseCaveat =>
      '這些說明僅供教育參考，不是診斷或判斷生育能力的方法。如有健康疑慮，請諮詢合格醫療專業人員。';

  @override
  String get periodSelectedDay => '所選日期';

  @override
  String get periodEndOnSelectedDay => '標記月經於當天結束';

  @override
  String get periodStartOnSelectedDay => '標記月經於當天開始';

  @override
  String get periodAlreadyRecorded => '當天已在記錄的經期範圍內。';

  @override
  String get periodDailyDetailsTitle => '每日詳細資料';

  @override
  String get periodFromHealthConnect => '來自 Health Connect';

  @override
  String get periodFlow => '經血量';

  @override
  String get periodFlowIntensity => '經血量強度';

  @override
  String get periodFlowSpotting => '點狀出血';

  @override
  String get periodFlowLight => '少';

  @override
  String get periodFlowMedium => '中';

  @override
  String get periodFlowHeavy => '多';

  @override
  String get periodClots => '觀察到血塊';

  @override
  String get periodClotsNone => '無';

  @override
  String get periodClotsSmall => '小';

  @override
  String get periodClotsMedium => '中';

  @override
  String get periodClotsLarge => '大';

  @override
  String get periodPainLevel => '疼痛或痙攣 (0–10)';

  @override
  String get periodNone => '無';

  @override
  String get periodSymptoms => '症狀';

  @override
  String get periodCervicalMucus => '子宮頸黏液';

  @override
  String get periodMucusDry => '乾燥';

  @override
  String get periodMucusSticky => '黏稠';

  @override
  String get periodMucusCreamy => '乳霜狀';

  @override
  String get periodMucusWatery => '水狀';

  @override
  String get periodMucusEggWhite => '蛋清狀';

  @override
  String get periodProduct => '經期用品';

  @override
  String get periodProductPad => '衛生棉';

  @override
  String get periodProductTampon => '棉條';

  @override
  String get periodProductCup => '月經杯';

  @override
  String get periodProductDisc => '月經碟';

  @override
  String get periodProductOther => '其他';

  @override
  String get periodCheckProduct => '檢查用品';

  @override
  String get periodChangeProduct => '更換 / 倒空';

  @override
  String get periodProductChecked => '已檢查';

  @override
  String get periodProductChanged => '已更換或倒空';

  @override
  String get periodPrivateNotes => '備註';

  @override
  String get periodHealthConnectHint =>
      '啟用後，支援的經血量和子宮頸黏液記錄可與 Health Connect 同步。備註和其他詳細資料會保留在 Jesselicious。';

  @override
  String get periodOptional => '選填';

  @override
  String get periodNotRecorded => '未記錄';

  @override
  String get periodDaySaved => '每日詳細資料已儲存。';

  @override
  String get periodCycleDetails => '週期詳細資料';

  @override
  String get periodCycleNotes => '週期備註';

  @override
  String get periodCycleLength => '週期長度';

  @override
  String periodDays(int days) {
    return '$days 天';
  }

  @override
  String get periodCycleRecord => '經期記錄';

  @override
  String get periodStarted => '開始';

  @override
  String get periodEnded => '結束';

  @override
  String get periodEditCycle => '編輯週期詳細資料';

  @override
  String get periodSymptomCramps => '痙攣';

  @override
  String get periodSymptomBloating => '腹脹';

  @override
  String get periodSymptomHeadache => '頭痛';

  @override
  String get periodSymptomFatigue => '疲勞';

  @override
  String get periodSymptomLowMood => '情緒低落';

  @override
  String get periodSymptomNausea => '噁心';

  @override
  String get periodSymptomBackPain => '背痛';

  @override
  String get periodSymptomBreastTenderness => '乳房脹痛';

  @override
  String get periodSymptomDiarrhea => '腹瀉';

  @override
  String get periodSymptomCravings => '食物渴望';

  @override
  String get periodSymptomInsomnia => '睡眠困難';

  @override
  String get periodSymptomDizziness => '頭暈';

  @override
  String get healthLinkReadPeriods => '讀取經期記錄';

  @override
  String get healthLinkReadPeriodsHint => '匯入其他健康應用程式記錄的經期。';

  @override
  String get healthLinkWritePeriods => '與 Health Connect 分享經期記錄';

  @override
  String get healthLinkWritePeriodsHint =>
      '將 Jesselicious 的經期記錄傳送到 Health Connect。';

  @override
  String get periodHealthPermissionDenied => '尚未授予 Health Connect 權限。';

  @override
  String get healthPeriodSources => 'Jesselicious 記錄 · Health Connect';

  @override
  String get periodMarkOngoing => '標記為目前經期';

  @override
  String get periodAverageCycle => '平均週期長度';

  @override
  String get periodOptionalDetails => '選填詳細資料';

  @override
  String get periodOngoing => '進行中';

  @override
  String get periodAddEntry => '新增記錄';

  @override
  String get periodAlreadyStarted => '當天已記錄月經開始。';
}
