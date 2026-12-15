// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kazakh (`kk`).
class AppLocalizationsKk extends AppLocalizations {
  AppLocalizationsKk([String locale = 'kk']) : super(locale);

  @override
  String get appTitle => 'Aqsha';

  @override
  String get navDashboard => 'Басты бет';

  @override
  String get navTransactions => 'Операциялар';

  @override
  String get navSettings => 'Баптаулар';

  @override
  String get save => 'Сақтау';

  @override
  String get cancel => 'Болдырмау';

  @override
  String get delete => 'Жою';

  @override
  String get soon => 'Жақында';

  @override
  String get dashTotalBalance => 'Жалпы баланс';

  @override
  String get dashIncome => 'Кірістер';

  @override
  String get dashExpense => 'Шығыстар';

  @override
  String get dashExpenseByCategory => 'Санаттар бойынша шығыстар';

  @override
  String get dashNoExpenses => 'Кезеңде шығыс жоқ';

  @override
  String dashSpentInMonth(String month) {
    return '$month · жұмсалды';
  }

  @override
  String dashPaceBelow(String amount) {
    return 'қарқыннан $amount аз';
  }

  @override
  String dashPaceAbove(String amount) {
    return 'қарқыннан $amount көп';
  }

  @override
  String get dashPaceChart => 'Айдағы шығын күндер бойынша және қарқын сызығы';

  @override
  String get dashTodayMark => 'бүгін';

  @override
  String get dashGreetingMorning => 'Қайырлы таң';

  @override
  String get dashGreetingDay => 'Қайырлы күн';

  @override
  String get dashGreetingEvening => 'Қайырлы кеш';

  @override
  String get dashGreetingNight => 'Қайырлы түн';

  @override
  String get dashSpentThisMonth => 'осы айда жұмсалды';

  @override
  String dashPerDay(String amount) {
    return 'күніне ≈ $amount';
  }

  @override
  String get dashSpendByDay => 'күндер бойынша шығын';

  @override
  String get dashCanSpendToday => 'Бүгін жұмсауға болады';

  @override
  String dashOfAmount(String amount) {
    return '$amount ішінен';
  }

  @override
  String get dashAllowanceNoBase =>
      'Табыс не бюджет қосыңыз — күніне қанша жұмсауға болатынын есептейміз';

  @override
  String get dashOverLimit => 'лимиттен асты';

  @override
  String get periodDay => 'Күн';

  @override
  String get periodWeek => 'Апта';

  @override
  String get periodMonth => 'Ай';

  @override
  String get txTitle => 'Операциялар';

  @override
  String get txNew => 'Жаңа операция';

  @override
  String get txAmount => 'Сома, ₸';

  @override
  String get txNote => 'Ескертпе (міндетті емес)';

  @override
  String get txNoCategoriesOfType => 'Бұл түрдегі санат жоқ';

  @override
  String get txNeedAccount =>
      'Алдымен шот қажет.\n«Баптаулар → Шоттар» бөлімінде құрыңыз.';

  @override
  String get txCreateAccount => 'Шот құру';

  @override
  String get txEnterAmount => 'Нөлден үлкен сома енгізіңіз';

  @override
  String get entryExpense => 'Шығыс';

  @override
  String get entryIncome => 'Кіріс';

  @override
  String get fieldCategory => 'Санат';

  @override
  String get fieldAccount => 'Шот';

  @override
  String get dayToday => 'Бүгін';

  @override
  String get dayYesterday => 'Кеше';

  @override
  String get accTitle => 'Шоттар';

  @override
  String get accEmpty => 'Әзірге шот жоқ.\nБіріншісін қосу үшін + басыңыз.';

  @override
  String get accNew => 'Жаңа шот';

  @override
  String get accName => 'Атауы';

  @override
  String get accNameHint => 'Мысалы, Kaspi Gold';

  @override
  String get accType => 'Шот түрі';

  @override
  String get accInitialBalance => 'Бастапқы қалдық, ₸';

  @override
  String get accDigits => 'Соңғы 4 сан';

  @override
  String get accDigitsHint => 'карта не шот';

  @override
  String get accDigitsShort => '4 сан керек — немесе бос қалдырыңыз';

  @override
  String accDigitsTaken(String name) {
    return 'Бұл сандар «$name» шотында бар';
  }

  @override
  String get accEnterName => 'Шот атауын енгізіңіз';

  @override
  String get accTypeCash => 'Қолма-қол';

  @override
  String get accTypeCard => 'Карта';

  @override
  String get accTypeSavings => 'Жинақ';

  @override
  String get catTitle => 'Санаттар';

  @override
  String get catExpenses => 'Шығыстар';

  @override
  String get catIncomes => 'Кірістер';

  @override
  String get catEmpty => 'Әзірге санат жоқ';

  @override
  String get catNew => 'Жаңа санат';

  @override
  String get catNameRu => 'Атауы (орыс)';

  @override
  String get catNameKk => 'Атауы (қаз)';

  @override
  String get catIcon => 'Белгіше';

  @override
  String get catColor => 'Түс';

  @override
  String get catEnterName => 'Санат атауын енгізіңіз';

  @override
  String get catDeleteTitle => 'Санатты жою керек пе?';

  @override
  String get budTitle => 'Бюджеттер';

  @override
  String get budEmpty => 'Әзірге бюджет жоқ.\n+ басып, санатқа лимит қойыңыз.';

  @override
  String get budNew => 'Жаңа бюджет';

  @override
  String get budLimit => 'Лимит, ₸';

  @override
  String get budEnterLimit => 'Нөлден үлкен лимит енгізіңіз';

  @override
  String get budChooseCategory => 'Санатты таңдаңыз';

  @override
  String get budNoExpenseCategories => 'Шығыс санаттары жоқ';

  @override
  String get budPeriodWeek => 'апта';

  @override
  String get budPeriodMonth => 'ай';

  @override
  String budSpentOfLimit(String spent, String limit) {
    return '$limit ішінен $spent';
  }

  @override
  String budRemaining(String amount) {
    return 'Қалды $amount';
  }

  @override
  String budOverBy(String amount) {
    return '$amount асып кетті';
  }

  @override
  String get setLanguage => 'Тіл';

  @override
  String get setBackup => 'Сақтық көшірме';

  @override
  String get langKazakh => 'Қазақша';

  @override
  String get langRussian => 'Русский';

  @override
  String get langSystem => 'Жүйелік';

  @override
  String get onbWelcome => 'Aqsha-ға қош келдіңіз';

  @override
  String get onbSubtitle => 'Ақшаңызды оңай әрі ана тіліңізде есептеңіз';

  @override
  String get onbFirstAccount => 'Алғашқы шотыңыз';

  @override
  String get onbStart => 'Бастау';

  @override
  String get impTitle => 'Үзінді импорты';

  @override
  String get impHint =>
      'Kaspi, Halyk не Freedom PDF үзіндісін жүктеп, осында таңдаңыз';

  @override
  String get impPickFile => 'PDF таңдау';

  @override
  String get impEmpty => 'Файлдан операциялар табылмады';

  @override
  String get impRawHint =>
      'Формат танылмады. Төмендегі мәтінді көшіріп, парсерді баптау үшін әзірлеушіге жіберіңіз.';

  @override
  String get impCopyText => 'Мәтінді көшіру';

  @override
  String get impCopied => 'Мәтін көшірілді';

  @override
  String get impNoText =>
      'PDF-те оқылатын мәтін жоқ — бұл скан немесе сурет болуы мүмкін';

  @override
  String get impFileError =>
      'Файлды ашу мүмкін болмады. Оны қайта таңдап көріңіз';

  @override
  String get impDuplicate => 'бар';

  @override
  String impImport(int count) {
    return 'Импорттау ($count)';
  }

  @override
  String impImported(int count) {
    return 'Импортталған операциялар: $count';
  }

  @override
  String impImportSplit(int count, int transfers) {
    return 'Импорт: операциялар $count, аударымдар $transfers';
  }

  @override
  String impImportedTransfers(int count) {
    return 'аударымдар: $count';
  }

  @override
  String impCreatedAccounts(int count) {
    return 'ашылған шоттар: $count';
  }

  @override
  String impTransferTo(String card) {
    return '$card картасына';
  }

  @override
  String impTransferFrom(String card) {
    return '$card картасынан';
  }

  @override
  String impLinkedIncome(String date) {
    return '$date кіріс ретінде жазылған';
  }

  @override
  String impLinkedExpense(String date) {
    return '$date шығыс ретінде жазылған';
  }

  @override
  String get impLinkTransfer => 'Аударым ретінде жазу';

  @override
  String impCreateAccount(String name) {
    return '+ «$name» шотын ашу';
  }

  @override
  String get impSkipCard => 'Импорттамау';

  @override
  String impCardBalance(String amount) {
    return 'банкте $amount';
  }

  @override
  String impOpeningFix(String from, String to) {
    return 'Бастапқы қалдық: $from → $to';
  }

  @override
  String impOpeningFixHint(String date, String amount) {
    return '$date күні банктегідей болсын: $amount';
  }

  @override
  String get impApplyOpening => 'Қалдықты түзету';

  @override
  String get impOpeningsFixed => 'бастапқы қалдық түзетілді';

  @override
  String get impOpeningFixed => 'Бастапқы қалдық түзетілді';

  @override
  String get impNewAccount => 'Жаңа шот — импорт кезінде ашылады';

  @override
  String get impNewAccountHint =>
      'Келесі үзінділер мен банк хабарламаларында шот соңғы 4 цифры бойынша өзі табылады.';

  @override
  String get impEditAccount => 'Өзгерту';

  @override
  String get impNoDigits => 'цифрсыз';

  @override
  String get bkTitle => 'Сақтық көшірме';

  @override
  String get bkExport => 'Деректерді экспорттау';

  @override
  String get bkExportHint => 'Барлық деректерді файлға (.json) сақтау';

  @override
  String get bkImport => 'Файлдан қалпына келтіру';

  @override
  String get bkImportHint => 'Ағымдағы деректерді файлдағыға ауыстырады';

  @override
  String get bkExported => 'Деректер сақталды';

  @override
  String get bkRestore => 'Қалпына келтіру';

  @override
  String get bkRestoreConfirm =>
      'Қалпына келтіру барлық ағымдағы деректерді ауыстырады. Жалғастырамыз ба?';

  @override
  String bkRestored(int count) {
    return 'Қалпына келтірілді: $count';
  }

  @override
  String get acTitle => 'Шығысты автоматты түсіру';

  @override
  String get acPermissionHint =>
      'Kaspi push-хабарландыруларынан шығыстарды автоматты түсіру үшін хабарландыруларға рұқсат беріңіз';

  @override
  String get acEnable => 'Қосу';

  @override
  String get acEnabled => 'Хабарландыруларға рұқсат қосылған';

  @override
  String get acBatteryNote =>
      'Шығыстарды жоғалтпау үшін қолданба үшін батарея оптимизациясын өшіріңіз (dontkillmyapp.com)';

  @override
  String get acConfirm => 'Растау';

  @override
  String get acDisclosureTitle => 'Автотүсіру қалай жұмыс істейді';

  @override
  String get acDisclosureBody =>
      'Aqsha тек банк қосымшаларының (Kaspi, Halyk) хабарландыруларын оқиды — олардан операция сомасын, сатушыны және күнін алу үшін.\n\n• Хабарландырулар құрылғыңызда өңделеді, ешқайда жіберілмейді.\n• Басқа қосымшалардың хабарландырулары еленбейді және сақталмайды.\n• Операция сіз жобаны растағаннан кейін ғана статистикаға кіреді.\n• Рұқсатты Android параметрлерінде кез келген уақытта өшіруге болады.\n\nКелесі экранда тізімнен Aqsha-ны таңдап, хабарландыруларға рұқсат беріңіз.';

  @override
  String get acDisclosureAccept => 'Жалғастыру';

  @override
  String get acDisclosureDecline => 'Қазір емес';

  @override
  String get setTheme => 'Тақырып';

  @override
  String get themeSystem => 'Жүйелік';

  @override
  String get themeLight => 'Жарық';

  @override
  String get themeDark => 'Қараңғы';

  @override
  String get setSkin => 'Стиль';

  @override
  String get skinTun => 'Түн';

  @override
  String get skinTunHint =>
      'Байсалды, премиум: түнде көкшіл-қара, күндіз салқын ақ, аспан түсі';

  @override
  String get skinDala => 'Дала';

  @override
  String get skinDalaHint =>
      'Жылы, «қағаз» сияқты: кілегей мен терракота, сандар антиквамен';

  @override
  String get skinPop => 'Pop';

  @override
  String get skinPopHint => 'Ашық әрі ойнақы: шырынды жасыл, дөңгелек пішіндер';

  @override
  String get skinClassic => 'Классика';

  @override
  String get skinClassicHint => 'Стильдерге дейінгідей';

  @override
  String get skinQara => 'Қара';

  @override
  String get skinQaraHint =>
      'Қара мен лайм: ірі сандар, «таблетка» түймелер. Әрдайым қараңғы';

  @override
  String get skinJanaJyl => 'Жаңа жыл';

  @override
  String get skinJanaJylHint =>
      'Түнгі аспан мен алтын: қар жауып, сомаға жиналады';

  @override
  String get skinTauelsizdik => 'Тәуелсіздік';

  @override
  String get skinTauelsizdikHint =>
      'Көгілдір мен алтын: шаңырақ және алғашқы теңге банкноттарындағы күн тұлғасы';

  @override
  String get skinFestive => 'Мерекелік';

  @override
  String get skinDarkOnly => 'Тек қараңғы';

  @override
  String get liveEffects => 'Жанды эффектілер';

  @override
  String get liveEffectsHint =>
      'Қар, ұшқындар және «Жазылды» экраны. «Қозғалысты азайту» қосулы болса, бәрі өзі тоқтайды';

  @override
  String get setCredits => 'Алғыс';

  @override
  String get setCreditsHint =>
      'Лицензиялар: Inter қаріпі, Fluent Emoji суреттері және пакеттер';

  @override
  String get festiveTauelsizdikTitle => 'Тәуелсіздікке 35 жыл';

  @override
  String get festiveTauelsizdikBody =>
      '«Тәуелсіздік» мерекелік стилін қосасыз ба? Мерекеден кейін бұрынғы стиль қайтады.';

  @override
  String get festiveJanaJylTitle => 'Жаңа жыл жақын';

  @override
  String get festiveJanaJylBody =>
      'Қары бар «Жаңа жыл» стилін қосасыз ба? Мерекеден кейін бұрынғы стиль қайтады.';

  @override
  String get festiveTurnOn => 'Қосу';

  @override
  String get festiveLater => 'Қазір емес';

  @override
  String get savedTitle => 'Жазылды';

  @override
  String get savedClose => 'Жабу';

  @override
  String get snowShakeHint => 'Қарды қағу үшін басыңыз';

  @override
  String get qaraAddExpense => 'Шығынды жазу';

  @override
  String qaraPacePercent(String percent) {
    return 'қарқынға $percent';
  }

  @override
  String get garlandLabel =>
      'Ай күндерінің гирляндасы: өткен күндер жанады, қызылы — күндік қарқыннан көп жұмсалған күндер';

  @override
  String independenceYears(int years) {
    return '$years жыл';
  }

  @override
  String get personOfDay => 'Күн тұлғасы';

  @override
  String personBanknote(String amount) {
    return '$amount · 1993 жылғы банкнот';
  }

  @override
  String get personPrev => 'Алдыңғы тұлға';

  @override
  String get personNext => 'Келесі тұлға';

  @override
  String get person1Name => 'Әл-Фараби';

  @override
  String get person1Years => 'шамамен 870–950';

  @override
  String get person1Role => 'философ, ғалым';

  @override
  String get person1Fact =>
      'Оны Аристотельден кейінгі «Екінші ұстаз» атаған. Сырдария бойындағы Отырарда туған.';

  @override
  String get person2Name => 'Сүйінбай Аронұлы';

  @override
  String get person2Years => '1815–1898';

  @override
  String get person2Role => 'ақын, суырыпсалма';

  @override
  String get person2Fact =>
      'Айтыстың шебері. Жамбыл Жабаев оны өзінің ұстазы деп атаған.';

  @override
  String get person3Name => 'Құрманғазы Сағырбайұлы';

  @override
  String get person3Years => 'XIX ғасыр';

  @override
  String get person3Role => 'күйші, композитор';

  @override
  String get person3Fact =>
      '«Сарыарқа» күйінің авторы. Қазақ ұлттық консерваториясы оның есімімен аталған.';

  @override
  String get person4Name => 'Шоқан Уәлиханов';

  @override
  String get person4Years => '1835–1865';

  @override
  String get person4Role => 'ғалым, саяхатшы';

  @override
  String get person4Fact =>
      '1858–1859 жылдары көпес кейпінде Қашғарға барып, оны сипаттап жазды.';

  @override
  String get person5Name => 'Абай Құнанбайұлы';

  @override
  String get person5Years => '1845–1904';

  @override
  String get person5Role => 'ақын, ойшыл';

  @override
  String get person5Fact =>
      '«Қара сөздердің» авторы. Пушкин мен Лермонтовты қазақ тіліне аударған.';

  @override
  String get person6Name => 'Әбілқайыр хан';

  @override
  String get person6Years => '1693–1748';

  @override
  String get person6Role => 'Кіші жүздің ханы';

  @override
  String get person6Fact =>
      'Жоңғарларға қарсы соғыстардағы қазақ әскерінің қолбасшыларының бірі. 1731 жылы Ресей бодандығын қабылдады.';

  @override
  String get person7Name => 'Абылай хан';

  @override
  String get person7Years => '1711–1781';

  @override
  String get person7Role => 'үш жүздің ханы';

  @override
  String get person7Fact =>
      '1771 жылы Түркістанда үш жүздің ханы болып жарияланды.';

  @override
  String get npTitle => 'Жаңа төлемдер';

  @override
  String npWaiting(int count) {
    return 'Санат таңдауды күтуде · $count';
  }

  @override
  String get npEmpty =>
      'Жаңа төлемдер жоқ. Олар телефонмен төлегеннен немесе банк хабарламасынан кейін пайда болады.';

  @override
  String npLiveRecent(String ago) {
    return 'Автожазба жұмыс істеп тұр · соңғысы $ago';
  }

  @override
  String npLiveStale(String ago) {
    return 'Соңғы автожазба $ago болды — автоматтандыруды тексеріңіз';
  }

  @override
  String get npLiveNever => 'Әзірге автожазба болған жоқ';

  @override
  String get agoJustNow => 'жаңа ғана';

  @override
  String agoMinutes(int n) {
    return '$n мин бұрын';
  }

  @override
  String agoHours(int n) {
    return '$n сағ бұрын';
  }

  @override
  String agoDays(int n) {
    return '$n күн бұрын';
  }

  @override
  String get npOriginApplePay => 'Apple Pay';

  @override
  String get npOriginKaspiPush => 'Kaspi хабарламасы';

  @override
  String get npOriginFreedomPush => 'Freedom хабарламасы';

  @override
  String get npOriginHalykPush => 'Halyk хабарламасы';

  @override
  String get npOriginPush => 'хабарлама';

  @override
  String get npMore => 'Тағы';

  @override
  String get npPickCategory => 'Санатты таңдаңыз';

  @override
  String npRecordedIn(String category) {
    return '«$category» санатына жазылды';
  }

  @override
  String get npUndo => 'Болдырмау';

  @override
  String get npMissingAmount => 'соманы нақтылаңыз';

  @override
  String get acSetupTitle => 'Автожазбаны баптау';

  @override
  String get acSetupSubtitle =>
      'Телефонмен төлем → Aqsha терезесі → санатты түрту';

  @override
  String get acIosSection => 'iPhone-дағы автожазба';

  @override
  String get acPlaces => 'Менің орындарым';

  @override
  String get acPlacesSubtitle => 'Aqsha тек жаңа орындар туралы сұрайды';

  @override
  String get acShowRecorded => '«Жазылды» хабарын көрсету';

  @override
  String get acShowRecordedHint =>
      'Таныс жерде төлегеннен кейінгі қысқа карточка';

  @override
  String get acPopupMode => 'Төлемнен кейінгі терезе';

  @override
  String get acPopupModeTest => 'тексеру үшін';

  @override
  String get acPopupSnippet => 'Түймелері бар карточка';

  @override
  String get acPopupChoice => 'Жүйелік тізім';

  @override
  String get acPopupNone => 'Тек жоба';

  @override
  String get wzTitle => 'Автожазба';

  @override
  String wzStepOf(int step, int total) {
    return 'Қадам $step/$total';
  }

  @override
  String get wzNext => 'Әрі қарай';

  @override
  String get wzBack => 'Артқа';

  @override
  String get wzDone => 'Дайын';

  @override
  String get wzOpenShortcuts => '«Быстрые команды» қолданбасын ашу';

  @override
  String get wzShortcutsFailed =>
      '«Быстрые команды» ашылмады. Қолданбаны өзіңіз ашыңыз.';

  @override
  String get wzWhyTitle => 'Шығындар өздігінен жазылады';

  @override
  String get wzWhyBody =>
      'Телефонмен төлеңіз — Aqsha бірден санат ұсынады. Таныс жерде шығын сұрақсыз жазылады.';

  @override
  String get wzNeedTitle => 'Не қажет болады';

  @override
  String get wzNeedIos => 'iOS 26 не одан жаңа нұсқасы бар iPhone';

  @override
  String get wzNeedCard => 'Wallet-те Kaspi Gold, Freedom не Halyk картасы';

  @override
  String get wzNeedTime =>
      '«Быстрые команды» қолданбасын баптауға бір-екі минут';

  @override
  String get wzNeedNote =>
      'Kaspi QR, аударымдар мен онлайн-сатып алуларды «Wallet» көрмейді — оларды тек банк хабарламалары арқылы ұстауға болады (iOS 27).';

  @override
  String get wzWalletTitle => '«Wallet» триггерін таңдаңыз';

  @override
  String get wzWalletBody =>
      '«Быстрые команды» → «Автоматизация» → «+». Содан кейін Kaspi Gold, Freedom және Halyk карталарын белгілеңіз.';

  @override
  String get wzPathAutomation =>
      '«Быстрые команды» → «Автоматизация» → «+» басыңыз';

  @override
  String get wzPathWallet => '«Wallet» тармағын таңдаңыз';

  @override
  String get wzPathCards =>
      'Kaspi Gold, Freedom және Halyk карталарын белгілеңіз';

  @override
  String get wzPathRunNow => '«Выполнять сразу» қосып, «Далее» басыңыз';

  @override
  String get wzMockNewAutomation => 'Новая автоматизация';

  @override
  String get wzMockMessage => 'Сообщение';

  @override
  String get wzMockWallet => 'Wallet';

  @override
  String get wzMockNotification => 'Уведомление';

  @override
  String get wzActionTitle => '«Записать в Aqsha» әрекетін қосыңыз';

  @override
  String get wzActionBody =>
      '«Новая пустая автоматизация» → Aqsha-ны іздеңіз → «Записать в Aqsha». Әр өрісті басып, «Ввод команды» ішінен мәнін таңдаңыз:';

  @override
  String get wzShortcutInput => 'Ввод команды';

  @override
  String get wzFieldAmount => 'Сумма';

  @override
  String get wzFieldMerchant => 'Продавец';

  @override
  String get wzFieldCard => 'Карта';

  @override
  String get wzIos27Title => 'iOS 27: Kaspi, Freedom және Halyk хабарламалары';

  @override
  String get wzIos27Body =>
      'Тағы бір автоматтандыру: «Уведомление» → Kaspi.kz, Freedom және Halyk қолданбалары → «Записать пуш банка в Aqsha» әрекеті. Осылай QR мен аударымдар да жазылады.';

  @override
  String get wzFieldApp => 'Приложение';

  @override
  String get wzFieldTitle => 'Заголовок';

  @override
  String get wzFieldText => 'Текст';

  @override
  String get wzAccountsTitle => 'Қай картаға қай шот';

  @override
  String get wzAccountsBody =>
      'Төлемдер мен банк хабарламалары таңдалған шотқа жазылады.';

  @override
  String get wzAccountAuto => 'Автоматты түрде анықтау';

  @override
  String get wzNoAccounts =>
      'Алдымен шот қосыңыз — төлемдерді жазатын орын керек.';

  @override
  String get wzCheckTitle => 'Тексеру';

  @override
  String get wzCheckBody =>
      'Сынақ төлем жасаңыз — ол «Жаңа төлемдер» бөлімінде пайда болады.';

  @override
  String get mpSearch => 'Орынды іздеу';

  @override
  String get mpEmpty =>
      'Сақталған орындар әзірге жоқ. Төлемге санат таңдағанда пайда болады.';

  @override
  String get mpNothingFound => 'Ештеңе табылмады';

  @override
  String mpHits(int count) {
    return '$count×';
  }

  @override
  String get mpNew => 'жаңа';

  @override
  String mpDeleted(String name) {
    return '«$name» орны жойылды';
  }

  @override
  String mpCategoryFor(String name) {
    return '«$name» үшін санат';
  }

  @override
  String get mpNoCategory => 'санат жойылған';

  @override
  String get entryTransfer => 'Аударым';

  @override
  String get undo => 'Болдырмау';

  @override
  String get archive => 'Мұрағатқа';

  @override
  String get restore => 'Қалпына келтіру';

  @override
  String get archiveSection => 'Мұрағат';

  @override
  String get txEdit => 'Операция';

  @override
  String get txFromAccount => 'Қай шоттан';

  @override
  String get txToAccount => 'Қай шотқа';

  @override
  String get txNeedSecondAccount => 'Аударым үшін екінші шот керек';

  @override
  String get txSameAccounts => 'Әртүрлі шоттарды таңдаңыз';

  @override
  String get txDate => 'Күні';

  @override
  String get txDeleteTitle => 'Операцияны жою керек пе?';

  @override
  String get txNotFound => 'Операция жойылған';

  @override
  String txDeleted(int count) {
    return 'Жойылған операциялар: $count';
  }

  @override
  String txSelected(int count) {
    return 'Таңдалды: $count';
  }

  @override
  String get txSelectDay => 'Күнді таңдау';

  @override
  String txDeleteSelectedTitle(int count) {
    return 'Операцияларды ($count) жою керек пе?';
  }

  @override
  String txChanged(int count) {
    return 'Өзгертілген операциялар: $count';
  }

  @override
  String get txMixedTypes =>
      'Санатты ауыстыру үшін тек шығыстарды немесе тек кірістерді таңдаңыз';

  @override
  String get txPickAccount => 'Шотты таңдаңыз';

  @override
  String get accEdit => 'Шот';

  @override
  String get accArchived =>
      'Шот мұрағатта: формаларда жоқ, бұрынғы операциялары сақталады.';

  @override
  String get accNotFound => 'Шот табылмады';

  @override
  String get catEdit => 'Санат';

  @override
  String get catArchived =>
      'Санат мұрағатта: формаларда жоқ, бұрынғы операциялары сақталады.';

  @override
  String get catNotFound => 'Санат табылмады';

  @override
  String get catTypeFixed => 'Сақталған санаттың түрі өзгермейді';

  @override
  String txSelectedSum(String amount) {
    return 'сомасы $amount';
  }

  @override
  String get txSelectAll => 'Барлығы';

  @override
  String get txDeleteButton => 'Операцияны жою';

  @override
  String get txTransferHint =>
      'Аударым шығыс пен кіріске кірмейді — тек шоттардың қалдығы өзгереді.';

  @override
  String txBalanceAfter(String amount) {
    return 'кейін: $amount';
  }

  @override
  String get txAutoRecorded => 'автоматты түрде жазылды';

  @override
  String get txSwapAccounts => 'Шоттардың орнын ауыстыру';

  @override
  String get accBalanceNow => 'Қазіргі қалдық';

  @override
  String get accArchiveHint =>
      'Мұрағат шотты ештеңе жоймай жасырады: ол шоттар тізімінде де, шот таңдағанда да болмайды, ал операциялары мен қалдығы тарихта және есептерде қалады. Жабылған картаға ыңғайлы. Қайтару — «Шоттар → Мұрағат».';

  @override
  String get ok => 'Жарайды';

  @override
  String get accDelete => 'Шотты жою';

  @override
  String accDeleteTitle(String name) {
    return '«$name» шотын жою керек пе?';
  }

  @override
  String accDeleteEntries(int count) {
    return 'Оның операциялары жойылады: $count.';
  }

  @override
  String get accDeleteNoEntries => 'Шотта операция жоқ.';

  @override
  String accDeleteTransfers(int count) {
    return 'Басқа шоттармен аударымдар ($count) оларда кәдімгі шығыс пен кіріс болып қалады — қалдықтары өзгермейді.';
  }

  @override
  String accDeletePayments(int count, String name) {
    return 'Тұрақты төлемдер ($count) «$name» шотына ауысады.';
  }

  @override
  String get accDeleteWarning =>
      'Қайтару мүмкін емес. Операциялар тарихта керек болса — «Мұрағатқа» деген дұрыс.';

  @override
  String get accDeleteLast =>
      'Жалғыз шотты жою мүмкін емес — алдымен басқасын қосыңыз.';

  @override
  String get catArchiveHint =>
      'Санат таңдаудан жоғалады, ал оның операциялары тарихта және есептерде қалады. Қайтару — «Санаттар → Мұрағат».';

  @override
  String get txNoteLabel => 'Ескертпе';

  @override
  String get optional => 'міндетті емес';

  @override
  String get navReports => 'Есептер';

  @override
  String get txMonthPick => 'Айды таңдау';

  @override
  String get txMonthEmpty => 'Бұл айда жазба жоқ';

  @override
  String get txMonthEmptyHint =>
      'Жазба қосу үшін «+» басыңыз немесе басқа айға парақтаңыз.';

  @override
  String get txSearch => 'Іздеу';

  @override
  String get txCalendar => 'Күнтізбе';

  @override
  String get txBalance => 'Баланс';

  @override
  String get txAllAccounts => 'Барлық шоттар';

  @override
  String txAccountBalance(String amount) {
    return 'Қалдық $amount';
  }

  @override
  String get monthThis => 'Осы ай';

  @override
  String get monthPrevYear => 'Өткен жыл';

  @override
  String get monthNextYear => 'Келесі жыл';

  @override
  String get searchHint => 'Ескертпе, орын, санат, сома';

  @override
  String get searchClear => 'Тазалау';

  @override
  String get searchIdle =>
      'Ескертпе, орын, санат немесе сома бойынша — барлық айлардан бірден іздеңіз.';

  @override
  String get searchNothing => 'Ештеңе табылмады';

  @override
  String searchFound(int count) {
    return 'Табылды: $count · барлық айлар';
  }

  @override
  String get filterType => 'Түрі';

  @override
  String get filterSource => 'Көзі';

  @override
  String filterValue(String filter, String value) {
    return '$filter: $value';
  }

  @override
  String get filterClear => 'Сүзгіні алып тастау';

  @override
  String get filterDone => 'Дайын';

  @override
  String get filterReset => 'Тазалау';

  @override
  String get srcApplePay => 'Apple Pay';

  @override
  String get srcPush => 'Банк хабарламасы';

  @override
  String get srcImport => 'Үзінді көшірме';

  @override
  String get srcManual => 'Қолмен';

  @override
  String get entrySrcImport => 'үзінді көшірме';

  @override
  String get entrySrcManual => 'қолмен';

  @override
  String get calPlanned => 'кесте бойынша төлем';

  @override
  String dayEntriesTitle(String date) {
    return '$date жазбалары';
  }

  @override
  String get dayNoEntries => 'Бұл күні жазба жоқ';

  @override
  String amountThousands(String value) {
    return '$value мың';
  }

  @override
  String amountMillions(String value) {
    return '$value млн';
  }

  @override
  String get reportsCharts => 'Графиктер';

  @override
  String get reportsStats => 'Статистика';

  @override
  String get periodYear => 'Жыл';

  @override
  String get periodCustom => 'Аралық';

  @override
  String get chartsThisWeek => 'Осы апта';

  @override
  String get chartsThisYear => 'Осы жыл';

  @override
  String get chartsPickRange => 'Өз аралығыңыз';

  @override
  String get chartsCenterExpense => 'шығыс';

  @override
  String get chartsCenterIncome => 'кіріс';

  @override
  String get chartsOther => 'Басқасы';

  @override
  String get chartsNoCategory => 'Санатсыз';

  @override
  String get chartsRanking => 'Санаттар рейтингі';

  @override
  String get chartsEmptyExpense => 'Бұл кезеңде шығыс жоқ';

  @override
  String get chartsEmptyIncome => 'Бұл кезеңде кіріс жоқ';

  @override
  String get chartsStructure => 'Құрылым';

  @override
  String get chartsDynamics => 'Динамика';

  @override
  String chartsForRange(String range) {
    return '$range аралығында';
  }

  @override
  String chartsCompareMore(String percent, String previous) {
    return '$previous салыстырғанда $percent% көп';
  }

  @override
  String chartsCompareLess(String percent, String previous) {
    return '$previous салыстырғанда $percent% аз';
  }

  @override
  String chartsCompareSame(String previous) {
    return '$previous бірдей';
  }

  @override
  String get chartsPrevWeek => 'алдыңғы аптамен';

  @override
  String get chartsPrevMonth => 'алдыңғы аймен';

  @override
  String get chartsPrevYear => 'алдыңғы жылмен';

  @override
  String get chartsPrevPeriod => 'алдыңғы кезеңмен';

  @override
  String chartsSameDays(String range, String amount) {
    return 'сол күндер: $range — $amount';
  }

  @override
  String chartsAverage(String amount) {
    return 'орташа $amount';
  }

  @override
  String chartsForecast(String amount) {
    return 'болжам ≈ $amount';
  }

  @override
  String get chartsChanges => 'Не өзгерді';

  @override
  String get chartsBars => 'Кезеңдер бойынша сомалар, таңдалғаны белгіленген';

  @override
  String get statsMonthShort => 'Ай';

  @override
  String get statsHint => 'Айды басыңыз — оның операциялары ашылады';

  @override
  String get budOverallTitle => 'Айдың жалпы бюджеті';

  @override
  String get budOverallLeft => 'Ай соңына дейін қалды';

  @override
  String get budSpentShort => 'жұмсалды';

  @override
  String get budOverallEmpty =>
      'Айдың жалпы бюджетін белгілеңіз — күніне қанша жұмсауға болатынын және қарқынға үлгеретініңізді көресіз.';

  @override
  String get budOverallSet => 'Жалпы бюджетті белгілеу';

  @override
  String get budByCategory => 'Санаттар бойынша';

  @override
  String get budCategoryEmpty => 'Санаттар бойынша бюджет әзірге жоқ';

  @override
  String get budAdd => 'Бюджет';

  @override
  String get budOverallForm => 'Жалпы бюджет';

  @override
  String get budOverallLimit => 'Айлық лимит, ₸';

  @override
  String get budOverallHint =>
      'Айдың барлық шығысына. Басты бет қарқынды және «бүгін жұмсауға болады» сомасын осыдан есептейді.';

  @override
  String get budOverallRemove => 'Жалпы бюджетті алып тастау';

  @override
  String get filterPeriod => 'Кезең';

  @override
  String searchFoundPeriod(int count) {
    return 'Табылды: $count · кезеңде';
  }

  @override
  String get payTitle => 'Төлемдер';

  @override
  String get paySettingsTitle => 'Міндетті төлемдер';

  @override
  String get payLeftThisMonth => 'Осы айда төлеу керек';

  @override
  String payPaidOfCount(int paid, int total) {
    return 'төленді: $paid / $total';
  }

  @override
  String payTotalMonth(String amount) {
    return 'барлығы $amount';
  }

  @override
  String get paySoon => 'Жақында';

  @override
  String get payPaidThisMonth => 'Осы айда төленді';

  @override
  String get payAll => 'Барлық төлемдер';

  @override
  String get payArchive => 'Мұрағат';

  @override
  String get payEmpty =>
      'Бөліп төлеу, несие, жазылым мен коммуналдық төлемдерді қосыңыз — алдын ала еске саламыз және жалақыға дейін қанша ақша бос екенін есептейміз.';

  @override
  String get payAdd => 'Төлем қосу';

  @override
  String get payPay => 'Төлеу';

  @override
  String payPaidToast(String name) {
    return 'Төленді: $name';
  }

  @override
  String payMatch(String title, String date) {
    return 'Шығын табылды: $title · $date';
  }

  @override
  String get payMatchConfirm => 'Дәл осы';

  @override
  String get payStatusPaid => 'төленді';

  @override
  String get payStatusOverdue => 'мерзімі өтті';

  @override
  String get payStatusToday => 'бүгін';

  @override
  String payStatusInDays(int days) {
    return '$days күннен кейін';
  }

  @override
  String payProgress(int paid, int total) {
    return '$paid / $total';
  }

  @override
  String payNumberOf(int number, int total) {
    return '$number-төлем / $total';
  }

  @override
  String get payFinished => 'өтелді';

  @override
  String payMonthly(int day) {
    return 'ай сайын $day-күні';
  }

  @override
  String payWeekly(String weekday) {
    return 'апта сайын, $weekday';
  }

  @override
  String payYearly(String date) {
    return 'жыл сайын, $date';
  }

  @override
  String get payNew => 'Жаңа төлем';

  @override
  String get payEdit => 'Төлем';

  @override
  String get payKind => 'Түрі';

  @override
  String get payKindInstallment => 'Бөліп төлеу';

  @override
  String get payKindLoan => 'Несие';

  @override
  String get payKindSubscription => 'Жазылым';

  @override
  String get payKindUtility => 'Коммуналдық';

  @override
  String get payKindOther => 'Басқа';

  @override
  String get payName => 'Атауы';

  @override
  String get payNameHint => 'Мысалы, iPhone 15 · Kaspi';

  @override
  String get payAmount => 'Сомасы, ₸';

  @override
  String get payAccount => 'Шот';

  @override
  String get payCategory => 'Санат';

  @override
  String get payNoCategory => 'Санатсыз';

  @override
  String get paySchedule => 'Қашан төлеу';

  @override
  String get payFrequencyMonthly => 'Ай сайын';

  @override
  String get payFrequencyWeekly => 'Апта сайын';

  @override
  String get payFrequencyYearly => 'Жыл сайын';

  @override
  String get payDayOfMonth => 'Айдың күні';

  @override
  String get payWeekday => 'Апта күні';

  @override
  String get payDate => 'Күні';

  @override
  String get payStart => 'Есепке алу басы';

  @override
  String get payCount => 'Төлем саны';

  @override
  String get payPaidBefore => 'Төленіп қойды';

  @override
  String payRemainingSum(String amount) {
    return 'қалғаны $amount';
  }

  @override
  String get payReminder => 'Еске салу';

  @override
  String get payReminderOff => 'Еске салмау';

  @override
  String get payReminderSameDay => 'Төлем күні';

  @override
  String get payReminderDayBefore => '1 күн бұрын';

  @override
  String get payReminderThreeDays => '3 күн бұрын';

  @override
  String get payReminderHint => '10:00-де · телефонға хабарлама';

  @override
  String payLastDate(String date) {
    return 'Соңғы төлем — $date';
  }

  @override
  String payNextDate(String date) {
    return 'Келесі төлем — $date';
  }

  @override
  String get payEnterName => 'Атауын енгізіңіз';

  @override
  String get payEnterAmount => 'Нөлден үлкен соманы енгізіңіз';

  @override
  String get payNeedAccount => 'Алдымен шот қосыңыз';

  @override
  String get payArchiveHint =>
      'Төлем тізімнен және еске салулардан жоғалады; белгілер мен операциялар сақталады.';

  @override
  String get payArchived => 'Төлем мұрағатта';

  @override
  String get payNotFound => 'Төлем табылмады';

  @override
  String get payNotifTitle => 'Төлем туралы еске салу';

  @override
  String get payNotifBody =>
      'Aqsha сағат 10:00-де хабарлама жібереді — төлем күні немесе алдын ала. Қазір телефон хабарламаларға рұқсат сұрайды.';

  @override
  String get payNotifAllow => 'Рұқсат беру';

  @override
  String get payNotifLater => 'Кейін';

  @override
  String get payNotifDenied =>
      'Хабарламалар өшірулі — телефон баптауларында Aqsha үшін қосыңыз.';

  @override
  String payRemindToday(String name, String amount) {
    return 'Бүгін: $name — $amount';
  }

  @override
  String payRemindTomorrow(String name, String amount) {
    return 'Ертең: $name — $amount';
  }

  @override
  String payRemindInDays(int days, String name, String amount) {
    return '$days күннен кейін: $name — $amount';
  }

  @override
  String get payRemindBody => 'Төлемдерді ашу үшін басыңыз';

  @override
  String get payRemindChannel => 'Төлем туралы еске салу';

  @override
  String get payDayPayments => 'Кесте бойынша төлемдер';

  @override
  String freeUntilPayday(String date) {
    return 'Жалақыға дейін бос · $date';
  }

  @override
  String freePerDay(String amount, int days) {
    return 'күніне ≈ $amount · $days күн';
  }

  @override
  String get freeOnAccounts => 'Шоттарда';

  @override
  String freePaymentsUntil(int day) {
    return '$day-күнге дейінгі төлемдер';
  }

  @override
  String get freeUpcoming => 'Жақын төлемдер';

  @override
  String get freeAll => 'Барлығы';

  @override
  String get freeNoPayments =>
      'Міндетті төлемдерді қосыңыз — оларды алдын ала шегереміз';

  @override
  String get setPayday => 'Жалақы күні';

  @override
  String setPaydayAuto(int day) {
    return '$day-күні · кіріс бойынша';
  }

  @override
  String setPaydayManual(int day) {
    return '$day-күні';
  }

  @override
  String get paydayAuto => 'Кіріс бойынша анықтау';

  @override
  String get paydayAutoHint => 'Соңғы 3 айдағы ең ірі кіріс күні';

  @override
  String get lockSubtitle => 'Деректер қорғалған';

  @override
  String get lockOpenFaceId => 'Face ID арқылы ашу';

  @override
  String get lockOpenTouchId => 'Touch ID арқылы ашу';

  @override
  String get lockOpen => 'Құлыпты ашу';

  @override
  String get lockLookAtScreen => 'Экранға қараңыз…';

  @override
  String get lockConfirm => 'Бұл сіз екеніңізді растаңыз';

  @override
  String get lockFootPasscode => 'Жеке PIN жоқ — телефон коды да жарайды.';

  @override
  String get lockFootWhen =>
      'Іске қосқанда және фонда 1 минуттан соң құлыпталады.';

  @override
  String get lockReason => 'Aqsha-ны ашыңыз';

  @override
  String get lockEnableReason => 'Құлыпты қосу үшін растаңыз';

  @override
  String get setSecurity => 'Қауіпсіздік';

  @override
  String get setAppLock => 'Қолданбаны құлыптау';

  @override
  String get setAppLockFaceId => 'Face ID немесе телефон коды';

  @override
  String get setAppLockTouchId => 'Touch ID немесе телефон коды';

  @override
  String get setAppLockOther => 'Саусақ ізі, бет немесе телефон коды';

  @override
  String get setAppLockUnavailable =>
      'Телефонда биометрия да, құлып коды да жоқ — оларды телефон баптауларында қосыңыз.';

  @override
  String get setAppLockFailed => 'Тексеруден өтпеді — құлып қосылмады.';

  @override
  String get setData => 'Деректер';

  @override
  String get setDataHint =>
      'Excel және CSV экспорты мен импорты, сақтық көшірме';

  @override
  String get dataExportTitle => 'Экспорттау';

  @override
  String get dataExportHint =>
      'Шығыстар, кірістер, аударымдар — бөлек парақтарда; шоттар, санаттар, бюджеттер, төлемдер';

  @override
  String get dataExportHintCsv => 'Тек операциялар · UTF-8, бөлгіш «;»';

  @override
  String get dataExportSave => 'Сақтау';

  @override
  String get dataExportShare => 'Бөлісу';

  @override
  String get dataPeriodTitle => 'Экспорт кезеңі';

  @override
  String get dataPeriodThisYear => 'Биылғы жыл';

  @override
  String get dataPeriodLastYear => 'Былтырғы жыл';

  @override
  String get dataPeriodAll => 'Барлық уақыт';

  @override
  String get dataPeriodCustom => 'Өз кезеңі';

  @override
  String dataPeriodYear(int year) {
    return '$year жыл';
  }

  @override
  String dataExported(int count) {
    return 'Сақталған жазбалар: $count';
  }

  @override
  String get dataExportEmpty => 'Бұл кезеңде операциялар жоқ';

  @override
  String get dataExportFailed => 'Файлды сақтау мүмкін болмады';

  @override
  String get dataImportTitle => 'Импорттау';

  @override
  String get dataImportHint =>
      'Excel, CSV, банктің PDF үзіндісі және басқа қолданбалардан';

  @override
  String get dataImportPick => 'Файл таңдау';

  @override
  String get dataBackupHint => 'Барлық деректер бір файлда (.json)';

  @override
  String get csvDate => 'Күні';

  @override
  String get csvTime => 'Уақыты';

  @override
  String get csvType => 'Түрі';

  @override
  String get csvAmount => 'Сомасы';

  @override
  String get csvCurrency => 'Валюта';

  @override
  String get csvAccount => 'Шот';

  @override
  String get csvTransferAccount => 'Алушы шот';

  @override
  String get csvCategory => 'Санат';

  @override
  String get csvNote => 'Ескертпе';

  @override
  String get csvMerchant => 'Орны';

  @override
  String get csvSource => 'Көзі';

  @override
  String get csvSkipField => 'Импорттамау';

  @override
  String get csvImpHint =>
      'Aqsha, Monefy және басқа қолданбалардың Excel (.xlsx) немесе CSV файлы жарайды — кемінде күні мен сомасы керек. Kaspi, Halyk не Freedom PDF үзіндісін де таңдауға болады — оны үзінді импорты ашады.';

  @override
  String get csvImpUnreadable =>
      'Кестені оқу мүмкін болмады. Баған атаулары бар Excel (.xlsx) немесе CSV файлы керек.';

  @override
  String get csvImpNoAccount => 'Алдымен шот қосыңыз';

  @override
  String get csvImpColumn => 'Баған';

  @override
  String get csvImpField => 'Aqsha өрісі';

  @override
  String get csvImpColumns => 'Бағандар';

  @override
  String get csvImpDefaultAccount => 'Әдепкі шот';

  @override
  String get csvImpPreview => 'Алдын ала қарау';

  @override
  String csvImpRows(int count) {
    return 'Файлдағы жолдар: $count';
  }

  @override
  String get csvImpNeedFields => 'Күні мен сомасы бар бағандарды таңдаңыз';

  @override
  String csvImpRun(int count) {
    return '$count жазбаны импорттау';
  }

  @override
  String get csvImpNothing => 'Импорттайтын ештеңе жоқ';

  @override
  String csvImpSkipNoDate(int count) {
    return 'күні жоқ: $count';
  }

  @override
  String csvImpSkipNoAmount(int count) {
    return 'сомасы жоқ: $count';
  }

  @override
  String csvImpSkipNoTransfer(int count) {
    return 'алушы шоты жоқ аударым: $count';
  }

  @override
  String csvImpSkipDuplicate(int count) {
    return 'Aqsha-да бар: $count';
  }

  @override
  String csvImpSkipped(String reasons) {
    return 'Өткізіп жібереміз: $reasons';
  }

  @override
  String csvImpNewCategories(String names) {
    return 'Жаңа санаттар қосылады: $names';
  }

  @override
  String get csvImpCp1251 =>
      'Файл Windows-1251 кодтауында — қазақ әріптері жоғалса, оны UTF-8-пен сақтаңыз.';

  @override
  String get csvPresetGeneric => 'CSV';

  @override
  String get impXlsLegacy =>
      'Бұл ескі .xls пішімі. Файлды Excel-де ашып, .xlsx ретінде сақтаңыз.';

  @override
  String get impXlsxEncrypted =>
      'Файл құпиясөзбен қорғалған. Excel-де құпиясөзді алып, қайта сақтаңыз.';

  @override
  String get impXlsxTooLarge =>
      'Файл тым үлкен: 20 МБ және 100 000 жолға дейін болады.';

  @override
  String impNewAccounts(String names) {
    return 'Жаңа шоттар қосылады: $names';
  }

  @override
  String get impPeriodWarning =>
      'Файл барлық уақытқа емес — жаңа телефонда шот қалдықтары сәйкес келмейді. Көшу үшін «Барлық уақыт» бойынша экспорттаңыз.';

  @override
  String get xlsxSheetOperations => 'Операциялар';

  @override
  String get xlsxSheetExpenses => 'Шығыстар';

  @override
  String get xlsxSheetIncomes => 'Кірістер';

  @override
  String get xlsxSheetTransfers => 'Аударымдар';

  @override
  String get xlsxSheetAccounts => 'Шоттар';

  @override
  String get xlsxSheetCategories => 'Санаттар';

  @override
  String get xlsxSheetBudgets => 'Бюджеттер';

  @override
  String get xlsxSheetPayments => 'Төлемдер';

  @override
  String get xlsxName => 'Атауы';

  @override
  String get xlsxInitialBalance => 'Бастапқы қалдық';

  @override
  String get xlsxBalance => 'Баланс';

  @override
  String get xlsxArchived => 'Мұрағатта';

  @override
  String get xlsxNameKk => 'Атауы (kk)';

  @override
  String get xlsxNameRu => 'Атауы (ru)';

  @override
  String get xlsxIcon => 'Белгіше (коды)';

  @override
  String get xlsxColor => 'Түсі';

  @override
  String get xlsxPeriod => 'Кезең';

  @override
  String get xlsxLimit => 'Лимит';

  @override
  String get xlsxFrequency => 'Қайталану';

  @override
  String get xlsxDay => 'Күні';

  @override
  String get xlsxMonth => 'Айы';

  @override
  String get xlsxStart => 'Басталуы';

  @override
  String get xlsxTotalCount => 'Барлық төлем саны';

  @override
  String get xlsxPaidBefore => 'Есепке дейін төленген';

  @override
  String get xlsxReminder => 'Еске салу';

  @override
  String get xlsxYes => 'иә';

  @override
  String get xlsxNo => 'жоқ';

  @override
  String get xlsxOverallBudget => 'Барлық шығыс';

  @override
  String get widgetToday => 'Бүгін';

  @override
  String widgetOfAllowance(String amount) {
    return '≈ $amount ішінен';
  }

  @override
  String get widgetSpent => 'Жұмсалды';

  @override
  String get widgetLeft => 'Қалды';

  @override
  String get widgetOver => 'Артық жұмсалды';

  @override
  String widgetBudget(String amount) {
    return 'бюджет $amount';
  }

  @override
  String widgetPerDay(String amount) {
    return 'күніне ≈ $amount';
  }

  @override
  String widgetAvgPerDay(String amount) {
    return 'орташа күніне $amount';
  }

  @override
  String widgetDayOfMonth(int day, int days) {
    return '$day/$days күн';
  }

  @override
  String get widgetName => 'Aqsha: бүгін';

  @override
  String get setReset => 'Тазарту';

  @override
  String get resetTitle => 'Барлық деректерді өшіру';

  @override
  String get resetHint =>
      'Басынан бастау: шоттарды, операцияларды және бюджеттерді өшіру';

  @override
  String get resetConfirmTitle => 'Барлық деректерді өшіресіз бе?';

  @override
  String get resetConfirmBody =>
      'Шоттар, операциялар, санаттар, бюджеттер, міндетті төлемдер және автожазба ережелері біржола өшіріледі. Тақырып, тіл және құлып сақталады.\n\nДеректер керек болуы мүмкін болса, алдымен сақтық көшірме жасаңыз.';

  @override
  String get resetConfirmAction => 'Бәрін өшіру';

  @override
  String get resetFailed => 'Деректерді өшіру мүмкін болмады. Қайталап көріңіз';

  @override
  String get fbTitle => 'Кері байланыс';

  @override
  String get fbTileHint => 'Қате, ұсыныс немесе шағым';

  @override
  String get fbIntro =>
      'Не ыңғайсыз, не бұзылды, не жетіспейді — жазыңыз. Әр хатты оқимыз.';

  @override
  String get fbKindBug => 'Қате';

  @override
  String get fbKindIdea => 'Ұсыныс';

  @override
  String get fbKindOther => 'Басқа';

  @override
  String get fbTextHint =>
      'Не болғанын немесе нені өзгерткіңіз келетінін жазыңыз';

  @override
  String get fbContactLabel => 'Сізбен қалай байланысамыз';

  @override
  String get fbContactHint => 'Telegram немесе пошта — қаласаңыз';

  @override
  String get fbPrivacy =>
      'Мәтінмен бірге телефон моделі, жүйе мен қолданба нұсқасы жіберіледі. Шоттар, шығындар және әмияндағы басқа деректер жіберілмейді.';

  @override
  String get fbSend => 'Жіберу';

  @override
  String get fbFailed => 'Жіберілмеді. Интернетті тексеріп, қайталап көріңіз';

  @override
  String get fbThanksTitle => 'Рақмет!';

  @override
  String get fbThanksBody => 'Хатыңызды алдық — міндетті түрде оқимыз.';

  @override
  String get fbThanksReply => 'Байланыс қалдырсаңыз, сол жерге жауап береміз.';

  @override
  String get fbDone => 'Дайын';
}
