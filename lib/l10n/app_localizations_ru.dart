// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Aqsha';

  @override
  String get navDashboard => 'Главная';

  @override
  String get navTransactions => 'Операции';

  @override
  String get navSettings => 'Настройки';

  @override
  String get save => 'Сохранить';

  @override
  String get cancel => 'Отмена';

  @override
  String get delete => 'Удалить';

  @override
  String get soon => 'Скоро';

  @override
  String get dashTotalBalance => 'Общий баланс';

  @override
  String get dashIncome => 'Доходы';

  @override
  String get dashExpense => 'Расходы';

  @override
  String get dashExpenseByCategory => 'Расходы по категориям';

  @override
  String get dashNoExpenses => 'Нет расходов за период';

  @override
  String dashSpentInMonth(String month) {
    return '$month · потрачено';
  }

  @override
  String dashPaceBelow(String amount) {
    return 'на $amount меньше темпа';
  }

  @override
  String dashPaceAbove(String amount) {
    return 'на $amount больше темпа';
  }

  @override
  String get dashPaceChart => 'Траты месяца по дням и линия темпа';

  @override
  String get dashTodayMark => 'сегодня';

  @override
  String get dashGreetingMorning => 'Доброе утро';

  @override
  String get dashGreetingDay => 'Добрый день';

  @override
  String get dashGreetingEvening => 'Добрый вечер';

  @override
  String get dashGreetingNight => 'Доброй ночи';

  @override
  String get dashSpentThisMonth => 'потрачено в этом месяце';

  @override
  String dashPerDay(String amount) {
    return '≈ $amount в день';
  }

  @override
  String get dashSpendByDay => 'траты по дням';

  @override
  String get dashCanSpendToday => 'Можно потратить сегодня';

  @override
  String dashOfAmount(String amount) {
    return 'из $amount';
  }

  @override
  String get dashAllowanceNoBase =>
      'Добавьте доход или бюджет — посчитаем, сколько можно тратить в день';

  @override
  String get dashOverLimit => 'сверх лимита';

  @override
  String get periodDay => 'День';

  @override
  String get periodWeek => 'Неделя';

  @override
  String get periodMonth => 'Месяц';

  @override
  String get txTitle => 'Операции';

  @override
  String get txNew => 'Новая операция';

  @override
  String get txAmount => 'Сумма, ₸';

  @override
  String get txNote => 'Заметка (необязательно)';

  @override
  String get txNoCategoriesOfType => 'Нет категорий этого типа';

  @override
  String get txNeedAccount =>
      'Сначала нужен счёт.\nСоздайте его в «Настройки → Счета».';

  @override
  String get txCreateAccount => 'Создать счёт';

  @override
  String get txEnterAmount => 'Введите сумму больше нуля';

  @override
  String get entryExpense => 'Расход';

  @override
  String get entryIncome => 'Доход';

  @override
  String get fieldCategory => 'Категория';

  @override
  String get fieldAccount => 'Счёт';

  @override
  String get dayToday => 'Сегодня';

  @override
  String get dayYesterday => 'Вчера';

  @override
  String get accTitle => 'Счета';

  @override
  String get accEmpty => 'Пока нет счетов.\nНажмите + чтобы добавить первый.';

  @override
  String get accNew => 'Новый счёт';

  @override
  String get accName => 'Название';

  @override
  String get accNameHint => 'Например, Kaspi Gold';

  @override
  String get accType => 'Тип счёта';

  @override
  String get accInitialBalance => 'Начальный остаток, ₸';

  @override
  String get accDigits => 'Последние 4 цифры';

  @override
  String get accDigitsHint => 'карты или счёта';

  @override
  String get accDigitsShort => 'Нужно 4 цифры — или оставьте поле пустым';

  @override
  String accDigitsTaken(String name) {
    return 'Эти цифры уже у счёта «$name»';
  }

  @override
  String get accEnterName => 'Введите название счёта';

  @override
  String get accTypeCash => 'Наличные';

  @override
  String get accTypeCard => 'Карта';

  @override
  String get accTypeSavings => 'Накопления';

  @override
  String get catTitle => 'Категории';

  @override
  String get catExpenses => 'Расходы';

  @override
  String get catIncomes => 'Доходы';

  @override
  String get catEmpty => 'Пока нет категорий';

  @override
  String get catNew => 'Новая категория';

  @override
  String get catNameRu => 'Название (рус)';

  @override
  String get catNameKk => 'Атауы (қаз)';

  @override
  String get catIcon => 'Иконка';

  @override
  String get catColor => 'Цвет';

  @override
  String get catEnterName => 'Введите название категории';

  @override
  String get catDeleteTitle => 'Удалить категорию?';

  @override
  String get budTitle => 'Бюджеты';

  @override
  String get budEmpty =>
      'Бюджетов пока нет.\nЗадайте лимит по категории, нажав +.';

  @override
  String get budNew => 'Новый бюджет';

  @override
  String get budLimit => 'Лимит, ₸';

  @override
  String get budEnterLimit => 'Введите лимит больше нуля';

  @override
  String get budChooseCategory => 'Выберите категорию';

  @override
  String get budNoExpenseCategories => 'Нет категорий расходов';

  @override
  String get budPeriodWeek => 'неделя';

  @override
  String get budPeriodMonth => 'месяц';

  @override
  String budSpentOfLimit(String spent, String limit) {
    return '$spent из $limit';
  }

  @override
  String budRemaining(String amount) {
    return 'Осталось $amount';
  }

  @override
  String budOverBy(String amount) {
    return 'Превышен на $amount';
  }

  @override
  String get setLanguage => 'Язык';

  @override
  String get setBackup => 'Резервная копия';

  @override
  String get langKazakh => 'Қазақша';

  @override
  String get langRussian => 'Русский';

  @override
  String get langSystem => 'Системный';

  @override
  String get onbWelcome => 'Добро пожаловать в Aqsha';

  @override
  String get onbSubtitle => 'Учитывайте деньги просто и на родном языке';

  @override
  String get onbFirstAccount => 'Ваш первый счёт';

  @override
  String get onbStart => 'Начать';

  @override
  String get impTitle => 'Импорт выписки';

  @override
  String get impHint =>
      'Выгрузите PDF-выписку Kaspi, Halyk или Freedom и выберите её здесь';

  @override
  String get impPickFile => 'Выбрать PDF';

  @override
  String get impEmpty => 'Не удалось распознать операции в файле';

  @override
  String get impRawHint =>
      'Не распознали формат. Скопируйте текст ниже и пришлите разработчику для настройки парсера.';

  @override
  String get impCopyText => 'Скопировать текст';

  @override
  String get impCopied => 'Текст скопирован';

  @override
  String get impNoText =>
      'PDF не содержит читаемого текста — возможно, это скан или картинка';

  @override
  String get impFileError =>
      'Не получилось открыть файл. Попробуйте выбрать его ещё раз';

  @override
  String get impDuplicate => 'уже есть';

  @override
  String impImport(int count) {
    return 'Импортировать ($count)';
  }

  @override
  String impImported(int count) {
    return 'Импортировано операций: $count';
  }

  @override
  String impImportSplit(int count, int transfers) {
    return 'Импорт: операций $count, переводов $transfers';
  }

  @override
  String impImportedTransfers(int count) {
    return 'переводов: $count';
  }

  @override
  String impCreatedAccounts(int count) {
    return 'создано счетов: $count';
  }

  @override
  String impTransferTo(String card) {
    return 'на $card';
  }

  @override
  String impTransferFrom(String card) {
    return 'с $card';
  }

  @override
  String impLinkedIncome(String date) {
    return 'записан $date доходом';
  }

  @override
  String impLinkedExpense(String date) {
    return 'записан $date расходом';
  }

  @override
  String get impLinkTransfer => 'Записать переводом';

  @override
  String impCreateAccount(String name) {
    return '+ Создать «$name»';
  }

  @override
  String get impSkipCard => 'Не импортировать';

  @override
  String impCardBalance(String amount) {
    return 'в банке $amount';
  }

  @override
  String impOpeningFix(String from, String to) {
    return 'Начальный остаток: $from → $to';
  }

  @override
  String impOpeningFixHint(String date, String amount) {
    return 'чтобы на $date было как в банке: $amount';
  }

  @override
  String get impApplyOpening => 'Поправить остаток';

  @override
  String get impOpeningsFixed => 'поправлен начальный остаток';

  @override
  String get impOpeningFixed => 'Начальный остаток поправлен';

  @override
  String get impNewAccount => 'Новый счёт — создастся при импорте';

  @override
  String get impNewAccountHint =>
      'По последним 4 цифрам счёт найдётся сам в следующих выписках и уведомлениях банка.';

  @override
  String get impEditAccount => 'Изменить';

  @override
  String get impNoDigits => 'без цифр';

  @override
  String get bkTitle => 'Резервная копия';

  @override
  String get bkExport => 'Экспорт данных';

  @override
  String get bkExportHint => 'Сохранить все данные в файл (.json)';

  @override
  String get bkImport => 'Восстановить из файла';

  @override
  String get bkImportHint => 'Заменит текущие данные данными из файла';

  @override
  String get bkExported => 'Данные сохранены';

  @override
  String get bkRestore => 'Восстановить';

  @override
  String get bkRestoreConfirm =>
      'Восстановление заменит все текущие данные. Продолжить?';

  @override
  String bkRestored(int count) {
    return 'Восстановлено записей: $count';
  }

  @override
  String get acTitle => 'Автозахват трат';

  @override
  String get acPermissionHint =>
      'Разрешите доступ к уведомлениям, чтобы автоматически ловить траты из пушей Kaspi';

  @override
  String get acEnable => 'Включить';

  @override
  String get acEnabled => 'Доступ к уведомлениям включён';

  @override
  String get acBatteryNote =>
      'Чтобы не терять траты, отключите для приложения оптимизацию батареи (см. dontkillmyapp.com)';

  @override
  String get acConfirm => 'Подтвердить';

  @override
  String get acDisclosureTitle => 'Как работает автозахват';

  @override
  String get acDisclosureBody =>
      'Aqsha читает уведомления только банковских приложений (Kaspi, Halyk), чтобы доставать из них сумму, продавца и дату операции.\n\n• Уведомления обрабатываются на вашем устройстве и никуда не передаются.\n• Уведомления других приложений игнорируются и нигде не сохраняются.\n• Операция попадёт в статистику только после того, как вы подтвердите черновик.\n• Доступ можно отключить в любой момент в настройках Android.\n\nНа следующем экране выберите Aqsha в списке и разрешите доступ к уведомлениям.';

  @override
  String get acDisclosureAccept => 'Продолжить';

  @override
  String get acDisclosureDecline => 'Не сейчас';

  @override
  String get setTheme => 'Тема';

  @override
  String get themeSystem => 'Системная';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get setSkin => 'Стиль';

  @override
  String get skinTun => 'Түн';

  @override
  String get skinTunHint =>
      'Спокойный, премиальный: сине-чёрный ночью, холодный белый днём, небесный акцент';

  @override
  String get skinDala => 'Дала';

  @override
  String get skinDalaHint =>
      'Тёплый, «бумажный»: крем и терракота, цифры антиквой';

  @override
  String get skinPop => 'Pop';

  @override
  String get skinPopHint => 'Яркий и игровой: сочный зелёный, округлые формы';

  @override
  String get skinClassic => 'Классика';

  @override
  String get skinClassicHint => 'Как было до стилей';

  @override
  String get skinQara => 'Қара';

  @override
  String get skinQaraHint =>
      'Чёрный и лайм: крупные цифры, кнопки-«таблетки». Всегда тёмный';

  @override
  String get skinJanaJyl => 'Жаңа жыл';

  @override
  String get skinJanaJylHint =>
      'Ночное небо и золото: снег падает и копится на сумме';

  @override
  String get skinTauelsizdik => 'Тәуелсіздік';

  @override
  String get skinTauelsizdikHint =>
      'Небесно-голубой и золото: шаңырақ и личность дня с первых банкнот тенге';

  @override
  String get skinFestive => 'Праздничные';

  @override
  String get skinDarkOnly => 'Только тёмная';

  @override
  String get liveEffects => 'Живые эффекты';

  @override
  String get liveEffectsHint =>
      'Снег, искры и экран «Записано». При «Уменьшить движение» всё замирает само';

  @override
  String get setCredits => 'Благодарности';

  @override
  String get setCreditsHint =>
      'Лицензии: шрифт Inter, картинки Fluent Emoji и пакеты';

  @override
  String get festiveTauelsizdikTitle => '35 лет Независимости';

  @override
  String get festiveTauelsizdikBody =>
      'Включить праздничный стиль «Тәуелсіздік»? После праздника вернётся прежний.';

  @override
  String get festiveJanaJylTitle => 'Скоро Новый год';

  @override
  String get festiveJanaJylBody =>
      'Включить стиль «Жаңа жыл» со снегом? После праздников вернётся прежний.';

  @override
  String get festiveTurnOn => 'Включить';

  @override
  String get festiveLater => 'Не сейчас';

  @override
  String get savedTitle => 'Записано';

  @override
  String get savedClose => 'Закрыть';

  @override
  String get snowShakeHint => 'Нажмите, чтобы стряхнуть снег';

  @override
  String get qaraAddExpense => 'Записать трату';

  @override
  String qaraPacePercent(String percent) {
    return '$percent к темпу';
  }

  @override
  String get garlandLabel =>
      'Гирлянда дней месяца: горят прошедшие дни, красные — траты выше темпа дня';

  @override
  String independenceYears(int years) {
    return '$years жыл';
  }

  @override
  String get personOfDay => 'Личность дня';

  @override
  String personBanknote(String amount) {
    return '$amount · банкнота 1993 года';
  }

  @override
  String get personPrev => 'Предыдущая личность';

  @override
  String get personNext => 'Следующая личность';

  @override
  String get person1Name => 'Аль-Фараби';

  @override
  String get person1Years => 'ок. 870–950';

  @override
  String get person1Role => 'философ, учёный';

  @override
  String get person1Fact =>
      'Его называли «Вторым учителем» — после Аристотеля. Родился в Отраре на Сырдарье.';

  @override
  String get person2Name => 'Суюнбай Аронулы';

  @override
  String get person2Years => '1815–1898';

  @override
  String get person2Role => 'акын, импровизатор';

  @override
  String get person2Fact =>
      'Мастер айтыса. Джамбул Джабаев называл его своим учителем.';

  @override
  String get person3Name => 'Курмангазы Сагырбайулы';

  @override
  String get person3Years => 'XIX век';

  @override
  String get person3Role => 'композитор, домбрист';

  @override
  String get person3Fact =>
      'Автор кюя «Сарыарқа». Его имя носит Казахская национальная консерватория.';

  @override
  String get person4Name => 'Шокан Валиханов';

  @override
  String get person4Years => '1835–1865';

  @override
  String get person4Role => 'учёный, путешественник';

  @override
  String get person4Fact =>
      'В 1858–1859 годах под видом купца побывал в Кашгаре и описал его.';

  @override
  String get person5Name => 'Абай Кунанбаев';

  @override
  String get person5Years => '1845–1904';

  @override
  String get person5Role => 'поэт, мыслитель';

  @override
  String get person5Fact =>
      'Автор «Слов назидания» — «Қара сөз». Переводил на казахский Пушкина и Лермонтова.';

  @override
  String get person6Name => 'Абулхаир-хан';

  @override
  String get person6Years => '1693–1748';

  @override
  String get person6Role => 'хан Младшего жуза';

  @override
  String get person6Fact =>
      'Один из предводителей казахского войска в войнах с джунгарами. В 1731 году принял российское подданство.';

  @override
  String get person7Name => 'Абылай-хан';

  @override
  String get person7Years => '1711–1781';

  @override
  String get person7Role => 'хан трёх жузов';

  @override
  String get person7Fact =>
      'В 1771 году в Туркестане провозглашён ханом трёх жузов.';

  @override
  String get npTitle => 'Новые оплаты';

  @override
  String npWaiting(int count) {
    return 'Ждут категорию · $count';
  }

  @override
  String get npEmpty =>
      'Новых оплат нет. Они появятся после оплаты телефоном или пуша банка.';

  @override
  String npLiveRecent(String ago) {
    return 'Автозапись работает · последняя $ago';
  }

  @override
  String npLiveStale(String ago) {
    return 'Последняя автозапись $ago — проверьте автоматизацию';
  }

  @override
  String get npLiveNever => 'Автозаписей пока не было';

  @override
  String get agoJustNow => 'только что';

  @override
  String agoMinutes(int n) {
    return '$n мин назад';
  }

  @override
  String agoHours(int n) {
    return '$n ч назад';
  }

  @override
  String agoDays(int n) {
    return '$n дн. назад';
  }

  @override
  String get npOriginApplePay => 'Apple Pay';

  @override
  String get npOriginKaspiPush => 'пуш Kaspi';

  @override
  String get npOriginFreedomPush => 'пуш Freedom';

  @override
  String get npOriginHalykPush => 'пуш Halyk';

  @override
  String get npOriginPush => 'пуш';

  @override
  String get npMore => 'Ещё';

  @override
  String get npPickCategory => 'Выберите категорию';

  @override
  String npRecordedIn(String category) {
    return 'Записано в «$category»';
  }

  @override
  String get npUndo => 'Отменить';

  @override
  String get npMissingAmount => 'уточнить сумму';

  @override
  String get acSetupTitle => 'Настроить автозапись';

  @override
  String get acSetupSubtitle =>
      'Оплата телефоном → окошко Aqsha → тап по категории';

  @override
  String get acIosSection => 'Автозапись на iPhone';

  @override
  String get acPlaces => 'Мои места';

  @override
  String get acPlacesSubtitle => 'Aqsha спрашивает только про новые';

  @override
  String get acShowRecorded => 'Показывать «Записано»';

  @override
  String get acShowRecordedHint =>
      'Короткая карточка после оплаты в знакомом месте';

  @override
  String get acPopupMode => 'Окошко после оплаты';

  @override
  String get acPopupModeTest => 'для проверки';

  @override
  String get acPopupSnippet => 'Карточка с кнопками';

  @override
  String get acPopupChoice => 'Системный список';

  @override
  String get acPopupNone => 'Только черновик';

  @override
  String get wzTitle => 'Автозапись';

  @override
  String wzStepOf(int step, int total) {
    return 'Шаг $step из $total';
  }

  @override
  String get wzNext => 'Далее';

  @override
  String get wzBack => 'Назад';

  @override
  String get wzDone => 'Готово';

  @override
  String get wzOpenShortcuts => 'Открыть «Быстрые команды»';

  @override
  String get wzShortcutsFailed =>
      'Не удалось открыть «Быстрые команды». Откройте приложение вручную.';

  @override
  String get wzWhyTitle => 'Траты запишутся сами';

  @override
  String get wzWhyBody =>
      'Платите телефоном — Aqsha сразу предложит категорию. В знакомом месте трата запишется без вопросов.';

  @override
  String get wzNeedTitle => 'Что понадобится';

  @override
  String get wzNeedIos => 'iPhone с iOS 26 или новее';

  @override
  String get wzNeedCard => 'Карта Kaspi Gold, Freedom или Halyk в Wallet';

  @override
  String get wzNeedTime => 'Пара минут на настройку «Быстрых команд»';

  @override
  String get wzNeedNote =>
      'Kaspi QR, переводы и онлайн-покупки «Wallet» не видит — их ловят только пуши банка (iOS 27).';

  @override
  String get wzWalletTitle => 'Выберите «Wallet»';

  @override
  String get wzWalletBody =>
      '«Быстрые команды» → «Автоматизация» → «+». Затем отметьте карты Kaspi Gold, Freedom и Halyk.';

  @override
  String get wzPathAutomation =>
      'Откройте «Быстрые команды» → «Автоматизация» → «+»';

  @override
  String get wzPathWallet => 'Выберите «Wallet»';

  @override
  String get wzPathCards => 'Отметьте карты Kaspi Gold, Freedom и Halyk';

  @override
  String get wzPathRunNow => 'Включите «Выполнять сразу» и нажмите «Далее»';

  @override
  String get wzMockNewAutomation => 'Новая автоматизация';

  @override
  String get wzMockMessage => 'Сообщение';

  @override
  String get wzMockWallet => 'Wallet';

  @override
  String get wzMockNotification => 'Уведомление';

  @override
  String get wzActionTitle => 'Добавьте «Записать в Aqsha»';

  @override
  String get wzActionBody =>
      '«Новая пустая автоматизация» → найдите Aqsha → «Записать в Aqsha». Нажмите на каждое поле и выберите значение из «Ввода команды»:';

  @override
  String get wzShortcutInput => 'Ввод команды';

  @override
  String get wzFieldAmount => 'Сумма';

  @override
  String get wzFieldMerchant => 'Продавец';

  @override
  String get wzFieldCard => 'Карта';

  @override
  String get wzIos27Title => 'iOS 27: пуши Kaspi, Freedom и Halyk';

  @override
  String get wzIos27Body =>
      'Ещё одна автоматизация: «Уведомление» → приложения Kaspi.kz, Freedom и Halyk → действие «Записать пуш банка в Aqsha». Так запишутся QR и переводы.';

  @override
  String get wzFieldApp => 'Приложение';

  @override
  String get wzFieldTitle => 'Заголовок';

  @override
  String get wzFieldText => 'Текст';

  @override
  String get wzAccountsTitle => 'Какой счёт для какой карты';

  @override
  String get wzAccountsBody =>
      'Оплаты и пуши банка будут записываться на выбранный счёт.';

  @override
  String get wzAccountAuto => 'Определить автоматически';

  @override
  String get wzNoAccounts =>
      'Сначала добавьте счёт — оплатам нужно, куда записываться.';

  @override
  String get wzCheckTitle => 'Проверка';

  @override
  String get wzCheckBody =>
      'Сделайте тестовую оплату — она появится в «Новых оплатах».';

  @override
  String get mpSearch => 'Поиск места';

  @override
  String get mpEmpty =>
      'Запомненных мест пока нет. Они появятся, когда вы выберете категорию для оплаты.';

  @override
  String get mpNothingFound => 'Ничего не найдено';

  @override
  String mpHits(int count) {
    return '$count×';
  }

  @override
  String get mpNew => 'новое';

  @override
  String mpDeleted(String name) {
    return 'Место «$name» удалено';
  }

  @override
  String mpCategoryFor(String name) {
    return 'Категория для «$name»';
  }

  @override
  String get mpNoCategory => 'категория удалена';

  @override
  String get entryTransfer => 'Перевод';

  @override
  String get undo => 'Отменить';

  @override
  String get archive => 'В архив';

  @override
  String get restore => 'Восстановить';

  @override
  String get archiveSection => 'Архив';

  @override
  String get txEdit => 'Операция';

  @override
  String get txFromAccount => 'Со счёта';

  @override
  String get txToAccount => 'На счёт';

  @override
  String get txNeedSecondAccount => 'Для перевода нужен второй счёт';

  @override
  String get txSameAccounts => 'Выберите разные счета';

  @override
  String get txDate => 'Дата';

  @override
  String get txDeleteTitle => 'Удалить операцию?';

  @override
  String get txNotFound => 'Операция уже удалена';

  @override
  String txDeleted(int count) {
    return 'Удалено операций: $count';
  }

  @override
  String txSelected(int count) {
    return 'Выбрано: $count';
  }

  @override
  String get txSelectDay => 'Выбрать день';

  @override
  String txDeleteSelectedTitle(int count) {
    return 'Удалить операции ($count)?';
  }

  @override
  String txChanged(int count) {
    return 'Изменено операций: $count';
  }

  @override
  String get txMixedTypes =>
      'Чтобы сменить категорию, выберите только расходы или только доходы';

  @override
  String get txPickAccount => 'Выберите счёт';

  @override
  String get accEdit => 'Счёт';

  @override
  String get accArchived =>
      'Счёт в архиве: в формах его нет, старые операции остаются.';

  @override
  String get accNotFound => 'Счёт не найден';

  @override
  String get catEdit => 'Категория';

  @override
  String get catArchived =>
      'Категория в архиве: в формах её нет, старые операции остаются.';

  @override
  String get catNotFound => 'Категория не найдена';

  @override
  String get catTypeFixed => 'Тип сохранённой категории не меняется';

  @override
  String txSelectedSum(String amount) {
    return 'на сумму $amount';
  }

  @override
  String get txSelectAll => 'Все';

  @override
  String get txDeleteButton => 'Удалить операцию';

  @override
  String get txTransferHint =>
      'Перевод не входит в расходы и доходы — меняются только остатки счетов.';

  @override
  String txBalanceAfter(String amount) {
    return 'после: $amount';
  }

  @override
  String get txAutoRecorded => 'записано автоматически';

  @override
  String get txSwapAccounts => 'Поменять счета местами';

  @override
  String get accBalanceNow => 'Баланс сейчас';

  @override
  String get accArchiveHint =>
      'Архив прячет счёт, ничего не удаляя: его не будет в списке счетов и при выборе счёта, а операции и остаток останутся в истории и отчётах. Удобно для закрытой карты. Вернуть — «Счета → Архив».';

  @override
  String get ok => 'ОК';

  @override
  String get accDelete => 'Удалить счёт';

  @override
  String accDeleteTitle(String name) {
    return 'Удалить счёт «$name»?';
  }

  @override
  String accDeleteEntries(int count) {
    return 'Удалятся его операции: $count.';
  }

  @override
  String get accDeleteNoEntries => 'Операций у счёта нет.';

  @override
  String accDeleteTransfers(int count) {
    return 'Переводы с другими счетами ($count) останутся у них обычными расходами и доходами — их остатки не изменятся.';
  }

  @override
  String accDeletePayments(int count, String name) {
    return 'Регулярные платежи ($count) перейдут на счёт «$name».';
  }

  @override
  String get accDeleteWarning =>
      'Отменить нельзя. Если операции нужны в истории — лучше «В архив».';

  @override
  String get accDeleteLast =>
      'Единственный счёт удалить нельзя — сначала добавьте другой.';

  @override
  String get catArchiveHint =>
      'Категория исчезнет из выбора, а её операции останутся в истории и отчётах. Вернуть — «Категории → Архив».';

  @override
  String get txNoteLabel => 'Заметка';

  @override
  String get optional => 'необязательно';

  @override
  String get navReports => 'Отчёты';

  @override
  String get txMonthPick => 'Выбрать месяц';

  @override
  String get txMonthEmpty => 'В этом месяце записей нет';

  @override
  String get txMonthEmptyHint =>
      'Нажмите «+», чтобы добавить запись, или листайте к другому месяцу.';

  @override
  String get txSearch => 'Поиск';

  @override
  String get txCalendar => 'Календарь';

  @override
  String get txBalance => 'Баланс';

  @override
  String get txAllAccounts => 'Все счета';

  @override
  String txAccountBalance(String amount) {
    return 'Остаток $amount';
  }

  @override
  String get monthThis => 'Этот месяц';

  @override
  String get monthPrevYear => 'Прошлый год';

  @override
  String get monthNextYear => 'Следующий год';

  @override
  String get searchHint => 'Заметка, место, категория, сумма';

  @override
  String get searchClear => 'Очистить';

  @override
  String get searchIdle =>
      'Ищите по заметке, месту, категории или сумме — сразу во всех месяцах.';

  @override
  String get searchNothing => 'Ничего не нашлось';

  @override
  String searchFound(int count) {
    return 'Найдено $count · за все месяцы';
  }

  @override
  String get filterType => 'Тип';

  @override
  String get filterSource => 'Источник';

  @override
  String filterValue(String filter, String value) {
    return '$filter: $value';
  }

  @override
  String get filterClear => 'Убрать фильтр';

  @override
  String get filterDone => 'Готово';

  @override
  String get filterReset => 'Сбросить';

  @override
  String get srcApplePay => 'Apple Pay';

  @override
  String get srcPush => 'Пуш банка';

  @override
  String get srcImport => 'Выписка';

  @override
  String get srcManual => 'Вручную';

  @override
  String get entrySrcImport => 'выписка';

  @override
  String get entrySrcManual => 'вручную';

  @override
  String get calPlanned => 'платёж по графику';

  @override
  String dayEntriesTitle(String date) {
    return 'Записи за $date';
  }

  @override
  String get dayNoEntries => 'В этот день записей нет';

  @override
  String amountThousands(String value) {
    return '$valueк';
  }

  @override
  String amountMillions(String value) {
    return '$value млн';
  }

  @override
  String get reportsCharts => 'Графики';

  @override
  String get reportsStats => 'Статистика';

  @override
  String get periodYear => 'Год';

  @override
  String get periodCustom => 'Свой';

  @override
  String get chartsThisWeek => 'Эта неделя';

  @override
  String get chartsThisYear => 'Этот год';

  @override
  String get chartsPickRange => 'Свой период';

  @override
  String get chartsCenterExpense => 'расходы';

  @override
  String get chartsCenterIncome => 'доходы';

  @override
  String get chartsOther => 'Другое';

  @override
  String get chartsNoCategory => 'Без категории';

  @override
  String get chartsRanking => 'Рейтинг категорий';

  @override
  String get chartsEmptyExpense => 'За этот период расходов нет';

  @override
  String get chartsEmptyIncome => 'За этот период доходов нет';

  @override
  String get chartsStructure => 'Структура';

  @override
  String get chartsDynamics => 'Динамика';

  @override
  String chartsForRange(String range) {
    return 'за $range';
  }

  @override
  String chartsCompareMore(String percent, String previous) {
    return 'на $percent% больше, чем $previous';
  }

  @override
  String chartsCompareLess(String percent, String previous) {
    return 'на $percent% меньше, чем $previous';
  }

  @override
  String chartsCompareSame(String previous) {
    return 'столько же, сколько $previous';
  }

  @override
  String get chartsPrevWeek => 'на предыдущей неделе';

  @override
  String get chartsPrevMonth => 'в предыдущем месяце';

  @override
  String get chartsPrevYear => 'в предыдущем году';

  @override
  String get chartsPrevPeriod => 'в предыдущем периоде';

  @override
  String chartsSameDays(String range, String amount) {
    return 'те же дни: $range — $amount';
  }

  @override
  String chartsAverage(String amount) {
    return 'среднее $amount';
  }

  @override
  String chartsForecast(String amount) {
    return 'прогноз ≈ $amount';
  }

  @override
  String get chartsChanges => 'Что изменилось';

  @override
  String get chartsBars => 'Суммы по периодам, выбранный выделен';

  @override
  String get statsMonthShort => 'Мес.';

  @override
  String get statsHint => 'Нажмите на месяц — откроются его операции';

  @override
  String get budOverallTitle => 'Общий бюджет месяца';

  @override
  String get budOverallLeft => 'Осталось до конца месяца';

  @override
  String get budSpentShort => 'потрачено';

  @override
  String get budOverallEmpty =>
      'Задайте общий бюджет месяца — увидите, сколько можно тратить в день и успеваете ли по темпу.';

  @override
  String get budOverallSet => 'Задать общий бюджет';

  @override
  String get budByCategory => 'По категориям';

  @override
  String get budCategoryEmpty => 'Бюджетов по категориям пока нет';

  @override
  String get budAdd => 'Бюджет';

  @override
  String get budOverallForm => 'Общий бюджет';

  @override
  String get budOverallLimit => 'Лимит в месяц, ₸';

  @override
  String get budOverallHint =>
      'На все расходы месяца. Главная считает от него темп и «можно потратить сегодня».';

  @override
  String get budOverallRemove => 'Убрать общий бюджет';

  @override
  String get filterPeriod => 'Период';

  @override
  String searchFoundPeriod(int count) {
    return 'Найдено $count · за период';
  }

  @override
  String get payTitle => 'Платежи';

  @override
  String get paySettingsTitle => 'Обязательные платежи';

  @override
  String get payLeftThisMonth => 'Осталось оплатить в этом месяце';

  @override
  String payPaidOfCount(int paid, int total) {
    return 'оплачено $paid из $total';
  }

  @override
  String payTotalMonth(String amount) {
    return 'всего $amount';
  }

  @override
  String get paySoon => 'Скоро';

  @override
  String get payPaidThisMonth => 'Оплачено в этом месяце';

  @override
  String get payAll => 'Все платежи';

  @override
  String get payArchive => 'Архив';

  @override
  String get payEmpty =>
      'Добавьте рассрочки, кредиты, подписки и коммуналку — напомним заранее и посчитаем, сколько свободно до зарплаты.';

  @override
  String get payAdd => 'Добавить платёж';

  @override
  String get payPay => 'Оплатить';

  @override
  String payPaidToast(String name) {
    return 'Оплачено: $name';
  }

  @override
  String payMatch(String title, String date) {
    return 'Нашли трату $title · $date';
  }

  @override
  String get payMatchConfirm => 'Это она';

  @override
  String get payStatusPaid => 'оплачено';

  @override
  String get payStatusOverdue => 'просрочено';

  @override
  String get payStatusToday => 'сегодня';

  @override
  String payStatusInDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дня',
      many: '$days дней',
      few: '$days дня',
      one: '$days день',
    );
    return 'через $_temp0';
  }

  @override
  String payProgress(int paid, int total) {
    return '$paid из $total';
  }

  @override
  String payNumberOf(int number, int total) {
    return '$number-й из $total';
  }

  @override
  String get payFinished => 'погашено';

  @override
  String payMonthly(int day) {
    return 'каждое $day-е';
  }

  @override
  String payWeekly(String weekday) {
    return 'каждую неделю, $weekday';
  }

  @override
  String payYearly(String date) {
    return 'каждый год, $date';
  }

  @override
  String get payNew => 'Новый платёж';

  @override
  String get payEdit => 'Платёж';

  @override
  String get payKind => 'Вид';

  @override
  String get payKindInstallment => 'Рассрочка';

  @override
  String get payKindLoan => 'Кредит';

  @override
  String get payKindSubscription => 'Подписка';

  @override
  String get payKindUtility => 'Коммуналка';

  @override
  String get payKindOther => 'Другое';

  @override
  String get payName => 'Название';

  @override
  String get payNameHint => 'Например, iPhone 15 · Kaspi';

  @override
  String get payAmount => 'Сумма, ₸';

  @override
  String get payAccount => 'Счёт';

  @override
  String get payCategory => 'Категория';

  @override
  String get payNoCategory => 'Без категории';

  @override
  String get paySchedule => 'Когда платить';

  @override
  String get payFrequencyMonthly => 'Каждый месяц';

  @override
  String get payFrequencyWeekly => 'Каждую неделю';

  @override
  String get payFrequencyYearly => 'Каждый год';

  @override
  String get payDayOfMonth => 'День месяца';

  @override
  String get payWeekday => 'День недели';

  @override
  String get payDate => 'Дата';

  @override
  String get payStart => 'Учитывать с';

  @override
  String get payCount => 'Сколько платежей';

  @override
  String get payPaidBefore => 'Уже оплачено';

  @override
  String payRemainingSum(String amount) {
    return 'осталось $amount';
  }

  @override
  String get payReminder => 'Напомнить';

  @override
  String get payReminderOff => 'Не напоминать';

  @override
  String get payReminderSameDay => 'В день платежа';

  @override
  String get payReminderDayBefore => 'За 1 день';

  @override
  String get payReminderThreeDays => 'За 3 дня';

  @override
  String get payReminderHint => 'в 10:00 · пуш на телефоне';

  @override
  String payLastDate(String date) {
    return 'Последний платёж — $date';
  }

  @override
  String payNextDate(String date) {
    return 'Ближайший платёж — $date';
  }

  @override
  String get payEnterName => 'Введите название';

  @override
  String get payEnterAmount => 'Введите сумму больше нуля';

  @override
  String get payNeedAccount => 'Сначала добавьте счёт';

  @override
  String get payArchiveHint =>
      'Платёж пропадёт из списка и напоминаний; отметки и операции останутся.';

  @override
  String get payArchived => 'Платёж в архиве';

  @override
  String get payNotFound => 'Платёж не найден';

  @override
  String get payNotifTitle => 'Напоминания о платежах';

  @override
  String get payNotifBody =>
      'Aqsha пришлёт пуш в 10:00 — в день платежа или заранее. Сейчас телефон спросит разрешение на уведомления.';

  @override
  String get payNotifAllow => 'Разрешить';

  @override
  String get payNotifLater => 'Не сейчас';

  @override
  String get payNotifDenied =>
      'Уведомления выключены — включите их для Aqsha в настройках телефона.';

  @override
  String payRemindToday(String name, String amount) {
    return 'Сегодня: $name — $amount';
  }

  @override
  String payRemindTomorrow(String name, String amount) {
    return 'Завтра: $name — $amount';
  }

  @override
  String payRemindInDays(int days, String name, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дня',
      many: '$days дней',
      few: '$days дня',
      one: '$days день',
    );
    return 'Через $_temp0: $name — $amount';
  }

  @override
  String get payRemindBody => 'Нажмите, чтобы открыть платежи';

  @override
  String get payRemindChannel => 'Напоминания о платежах';

  @override
  String get payDayPayments => 'Платежи по графику';

  @override
  String freeUntilPayday(String date) {
    return 'Свободно до зарплаты · $date';
  }

  @override
  String freePerDay(String amount, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дня',
      many: '$days дней',
      few: '$days дня',
      one: '$days день',
    );
    return '≈ $amount в день · $_temp0';
  }

  @override
  String get freeOnAccounts => 'На счетах';

  @override
  String freePaymentsUntil(int day) {
    return 'Платежи до $day-го';
  }

  @override
  String get freeUpcoming => 'Ближайшие платежи';

  @override
  String get freeAll => 'Все';

  @override
  String get freeNoPayments =>
      'Добавьте обязательные платежи — вычтем их заранее';

  @override
  String get setPayday => 'День зарплаты';

  @override
  String setPaydayAuto(int day) {
    return '$day-е · по доходам';
  }

  @override
  String setPaydayManual(int day) {
    return '$day-е';
  }

  @override
  String get paydayAuto => 'Угадывать по доходам';

  @override
  String get paydayAutoHint => 'День самого крупного дохода за 3 месяца';

  @override
  String get lockSubtitle => 'Данные под защитой';

  @override
  String get lockOpenFaceId => 'Открыть с Face ID';

  @override
  String get lockOpenTouchId => 'Открыть с Touch ID';

  @override
  String get lockOpen => 'Разблокировать';

  @override
  String get lockLookAtScreen => 'Смотрите на экран…';

  @override
  String get lockConfirm => 'Подтвердите, что это вы';

  @override
  String get lockFootPasscode => 'Своего PIN нет — подойдёт и код телефона.';

  @override
  String get lockFootWhen => 'Блокируется при запуске и через 1 мин в фоне.';

  @override
  String get lockReason => 'Откройте Aqsha';

  @override
  String get lockEnableReason => 'Подтвердите, чтобы включить блокировку';

  @override
  String get setSecurity => 'Безопасность';

  @override
  String get setAppLock => 'Блокировка приложения';

  @override
  String get setAppLockFaceId => 'Face ID или код телефона';

  @override
  String get setAppLockTouchId => 'Touch ID или код телефона';

  @override
  String get setAppLockOther => 'Отпечаток, лицо или код телефона';

  @override
  String get setAppLockUnavailable =>
      'На телефоне нет ни биометрии, ни кода блокировки — включите их в настройках телефона.';

  @override
  String get setAppLockFailed => 'Проверка не прошла — блокировка не включена.';

  @override
  String get setData => 'Данные';

  @override
  String get setDataHint => 'Экспорт и импорт Excel и CSV, резервная копия';

  @override
  String get dataExportTitle => 'Экспорт';

  @override
  String get dataExportHint =>
      'Расходы, доходы и переводы — отдельными листами; счета, категории, бюджеты, платежи';

  @override
  String get dataExportHintCsv => 'Только операции · UTF-8, разделитель «;»';

  @override
  String get dataExportSave => 'Сохранить';

  @override
  String get dataExportShare => 'Поделиться';

  @override
  String get dataPeriodTitle => 'Период выгрузки';

  @override
  String get dataPeriodThisYear => 'Этот год';

  @override
  String get dataPeriodLastYear => 'Прошлый год';

  @override
  String get dataPeriodAll => 'Всё время';

  @override
  String get dataPeriodCustom => 'Свой период';

  @override
  String dataPeriodYear(int year) {
    return '$year год';
  }

  @override
  String dataExported(int count) {
    return 'Сохранено записей: $count';
  }

  @override
  String get dataExportEmpty => 'За этот период операций нет';

  @override
  String get dataExportFailed => 'Не удалось сохранить файл';

  @override
  String get dataImportTitle => 'Импорт';

  @override
  String get dataImportHint =>
      'из Excel, CSV, PDF-выписки банка и других приложений';

  @override
  String get dataImportPick => 'Выбрать файл';

  @override
  String get dataBackupHint => 'Все данные в одном файле (.json)';

  @override
  String get csvDate => 'Дата';

  @override
  String get csvTime => 'Время';

  @override
  String get csvType => 'Тип';

  @override
  String get csvAmount => 'Сумма';

  @override
  String get csvCurrency => 'Валюта';

  @override
  String get csvAccount => 'Счёт';

  @override
  String get csvTransferAccount => 'Счёт получателя';

  @override
  String get csvCategory => 'Категория';

  @override
  String get csvNote => 'Заметка';

  @override
  String get csvMerchant => 'Место';

  @override
  String get csvSource => 'Источник';

  @override
  String get csvSkipField => 'Не импортировать';

  @override
  String get csvImpHint =>
      'Подойдёт файл Excel (.xlsx) или CSV из Aqsha, Monefy и других приложений — нужны хотя бы дата и сумма. PDF-выписку Kaspi, Halyk или Freedom тоже можно выбрать — её откроет импорт выписки.';

  @override
  String get csvImpUnreadable =>
      'Не получилось прочитать таблицу. Нужен файл Excel (.xlsx) или CSV с заголовками колонок.';

  @override
  String get csvImpNoAccount => 'Сначала добавьте счёт';

  @override
  String get csvImpColumn => 'Колонка';

  @override
  String get csvImpField => 'Поле Aqsha';

  @override
  String get csvImpColumns => 'Колонки';

  @override
  String get csvImpDefaultAccount => 'Счёт по умолчанию';

  @override
  String get csvImpPreview => 'Что получится';

  @override
  String csvImpRows(int count) {
    return 'Строк в файле: $count';
  }

  @override
  String get csvImpNeedFields => 'Выберите колонки с датой и суммой';

  @override
  String csvImpRun(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записи',
      many: '$count записей',
      few: '$count записи',
      one: '$count запись',
    );
    return 'Импортировать $_temp0';
  }

  @override
  String get csvImpNothing => 'Нечего импортировать';

  @override
  String csvImpSkipNoDate(int count) {
    return 'без даты: $count';
  }

  @override
  String csvImpSkipNoAmount(int count) {
    return 'без суммы: $count';
  }

  @override
  String csvImpSkipNoTransfer(int count) {
    return 'перевод без счёта получателя: $count';
  }

  @override
  String csvImpSkipDuplicate(int count) {
    return 'уже есть в Aqsha: $count';
  }

  @override
  String csvImpSkipped(String reasons) {
    return 'Пропустим: $reasons';
  }

  @override
  String csvImpNewCategories(String names) {
    return 'Будут созданы категории: $names';
  }

  @override
  String get csvImpCp1251 =>
      'Файл в кодировке Windows-1251 — если пропали казахские буквы, сохраните его в UTF-8.';

  @override
  String get csvPresetGeneric => 'CSV';

  @override
  String get impXlsLegacy =>
      'Это старый формат .xls. Откройте файл в Excel и сохраните как .xlsx.';

  @override
  String get impXlsxEncrypted =>
      'Файл защищён паролем. Снимите пароль в Excel и сохраните заново.';

  @override
  String get impXlsxTooLarge =>
      'Файл слишком большой: можно до 20 МБ и 100 000 строк.';

  @override
  String impNewAccounts(String names) {
    return 'Будут созданы счета: $names';
  }

  @override
  String get impPeriodWarning =>
      'Файл не за всё время — на новом телефоне балансы счетов не сойдутся. Для переезда выгрузите «Всё время».';

  @override
  String get xlsxSheetOperations => 'Операции';

  @override
  String get xlsxSheetExpenses => 'Расходы';

  @override
  String get xlsxSheetIncomes => 'Доходы';

  @override
  String get xlsxSheetTransfers => 'Переводы';

  @override
  String get xlsxSheetAccounts => 'Счета';

  @override
  String get xlsxSheetCategories => 'Категории';

  @override
  String get xlsxSheetBudgets => 'Бюджеты';

  @override
  String get xlsxSheetPayments => 'Платежи';

  @override
  String get xlsxName => 'Название';

  @override
  String get xlsxInitialBalance => 'Начальный остаток';

  @override
  String get xlsxBalance => 'Баланс';

  @override
  String get xlsxArchived => 'В архиве';

  @override
  String get xlsxNameKk => 'Название (kk)';

  @override
  String get xlsxNameRu => 'Название (ru)';

  @override
  String get xlsxIcon => 'Значок (код)';

  @override
  String get xlsxColor => 'Цвет';

  @override
  String get xlsxPeriod => 'Период';

  @override
  String get xlsxLimit => 'Лимит';

  @override
  String get xlsxFrequency => 'Повтор';

  @override
  String get xlsxDay => 'День';

  @override
  String get xlsxMonth => 'Месяц';

  @override
  String get xlsxStart => 'Начало';

  @override
  String get xlsxTotalCount => 'Всего платежей';

  @override
  String get xlsxPaidBefore => 'Оплачено до учёта';

  @override
  String get xlsxReminder => 'Напоминание';

  @override
  String get xlsxYes => 'да';

  @override
  String get xlsxNo => 'нет';

  @override
  String get xlsxOverallBudget => 'Все расходы';

  @override
  String get widgetToday => 'Сегодня';

  @override
  String widgetOfAllowance(String amount) {
    return 'из ≈ $amount';
  }

  @override
  String get widgetSpent => 'Потрачено';

  @override
  String get widgetLeft => 'Осталось';

  @override
  String get widgetOver => 'Перерасход';

  @override
  String widgetBudget(String amount) {
    return 'бюджет $amount';
  }

  @override
  String widgetPerDay(String amount) {
    return '≈ $amount в день';
  }

  @override
  String widgetAvgPerDay(String amount) {
    return 'в среднем $amount в день';
  }

  @override
  String widgetDayOfMonth(int day, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дней',
      one: '$days дня',
    );
    return '$day из $_temp0';
  }

  @override
  String get widgetName => 'Aqsha: сегодня';

  @override
  String get setReset => 'Сброс';

  @override
  String get resetTitle => 'Сбросить все данные';

  @override
  String get resetHint => 'Начать с нуля: удалить счета, операции и бюджеты';

  @override
  String get resetConfirmTitle => 'Удалить все данные?';

  @override
  String get resetConfirmBody =>
      'Счета, операции, категории, бюджеты, обязательные платежи и правила автозаписи удалятся навсегда. Тема, язык и блокировка останутся.\n\nЕсли данные могут понадобиться — сначала сделайте резервную копию.';

  @override
  String get resetConfirmAction => 'Удалить всё';

  @override
  String get resetFailed => 'Не удалось удалить данные. Попробуйте ещё раз';

  @override
  String get fbTitle => 'Обратная связь';

  @override
  String get fbTileHint => 'Ошибка, идея или жалоба';

  @override
  String get fbIntro =>
      'Что неудобно, что сломалось, чего не хватает — напишите. Мы читаем каждое сообщение.';

  @override
  String get fbKindBug => 'Ошибка';

  @override
  String get fbKindIdea => 'Идея';

  @override
  String get fbKindOther => 'Другое';

  @override
  String get fbTextHint => 'Опишите, что случилось или что хотите поменять';

  @override
  String get fbContactLabel => 'Как с вами связаться';

  @override
  String get fbContactHint => 'Telegram или почта — по желанию';

  @override
  String get fbPrivacy =>
      'Вместе с текстом уйдут модель телефона, версия системы и приложения. Счета, траты и другие данные кошелька не отправляются.';

  @override
  String get fbSend => 'Отправить';

  @override
  String get fbFailed =>
      'Не отправилось. Проверьте интернет и попробуйте ещё раз';

  @override
  String get fbThanksTitle => 'Спасибо!';

  @override
  String get fbThanksBody => 'Сообщение получили — обязательно прочитаем.';

  @override
  String get fbThanksReply => 'Если оставили контакт, ответим туда.';

  @override
  String get fbDone => 'Готово';
}
