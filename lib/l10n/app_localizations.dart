import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_kk.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('kk'),
    Locale('ru'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ru, this message translates to:
  /// **'Aqsha'**
  String get appTitle;

  /// No description provided for @navDashboard.
  ///
  /// In ru, this message translates to:
  /// **'Главная'**
  String get navDashboard;

  /// No description provided for @navTransactions.
  ///
  /// In ru, this message translates to:
  /// **'Операции'**
  String get navTransactions;

  /// No description provided for @navSettings.
  ///
  /// In ru, this message translates to:
  /// **'Настройки'**
  String get navSettings;

  /// No description provided for @save.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get delete;

  /// No description provided for @soon.
  ///
  /// In ru, this message translates to:
  /// **'Скоро'**
  String get soon;

  /// No description provided for @dashTotalBalance.
  ///
  /// In ru, this message translates to:
  /// **'Общий баланс'**
  String get dashTotalBalance;

  /// No description provided for @dashIncome.
  ///
  /// In ru, this message translates to:
  /// **'Доходы'**
  String get dashIncome;

  /// No description provided for @dashExpense.
  ///
  /// In ru, this message translates to:
  /// **'Расходы'**
  String get dashExpense;

  /// No description provided for @dashExpenseByCategory.
  ///
  /// In ru, this message translates to:
  /// **'Расходы по категориям'**
  String get dashExpenseByCategory;

  /// No description provided for @dashNoExpenses.
  ///
  /// In ru, this message translates to:
  /// **'Нет расходов за период'**
  String get dashNoExpenses;

  /// No description provided for @dashSpentInMonth.
  ///
  /// In ru, this message translates to:
  /// **'{month} · потрачено'**
  String dashSpentInMonth(String month);

  /// No description provided for @dashPaceBelow.
  ///
  /// In ru, this message translates to:
  /// **'на {amount} меньше темпа'**
  String dashPaceBelow(String amount);

  /// No description provided for @dashPaceAbove.
  ///
  /// In ru, this message translates to:
  /// **'на {amount} больше темпа'**
  String dashPaceAbove(String amount);

  /// No description provided for @dashPaceChart.
  ///
  /// In ru, this message translates to:
  /// **'Траты месяца по дням и линия темпа'**
  String get dashPaceChart;

  /// No description provided for @dashTodayMark.
  ///
  /// In ru, this message translates to:
  /// **'сегодня'**
  String get dashTodayMark;

  /// No description provided for @dashGreetingMorning.
  ///
  /// In ru, this message translates to:
  /// **'Доброе утро'**
  String get dashGreetingMorning;

  /// No description provided for @dashGreetingDay.
  ///
  /// In ru, this message translates to:
  /// **'Добрый день'**
  String get dashGreetingDay;

  /// No description provided for @dashGreetingEvening.
  ///
  /// In ru, this message translates to:
  /// **'Добрый вечер'**
  String get dashGreetingEvening;

  /// No description provided for @dashGreetingNight.
  ///
  /// In ru, this message translates to:
  /// **'Доброй ночи'**
  String get dashGreetingNight;

  /// No description provided for @dashSpentThisMonth.
  ///
  /// In ru, this message translates to:
  /// **'потрачено в этом месяце'**
  String get dashSpentThisMonth;

  /// No description provided for @dashLeftInMonth.
  ///
  /// In ru, this message translates to:
  /// **'Осталось в месяце · {days, plural, one{{days} день} few{{days} дня} many{{days} дней} other{{days} дня}}'**
  String dashLeftInMonth(int days);

  /// No description provided for @dashPerDay.
  ///
  /// In ru, this message translates to:
  /// **'≈ {amount} в день'**
  String dashPerDay(String amount);

  /// No description provided for @dashSpendByDay.
  ///
  /// In ru, this message translates to:
  /// **'траты по дням'**
  String get dashSpendByDay;

  /// No description provided for @dashCanSpendToday.
  ///
  /// In ru, this message translates to:
  /// **'Можно потратить сегодня'**
  String get dashCanSpendToday;

  /// No description provided for @dashOfAmount.
  ///
  /// In ru, this message translates to:
  /// **'из {amount}'**
  String dashOfAmount(String amount);

  /// No description provided for @dashAllowanceNoBase.
  ///
  /// In ru, this message translates to:
  /// **'Добавьте доход или бюджет — посчитаем, сколько можно тратить в день'**
  String get dashAllowanceNoBase;

  /// No description provided for @dashOverLimit.
  ///
  /// In ru, this message translates to:
  /// **'сверх лимита'**
  String get dashOverLimit;

  /// No description provided for @periodDay.
  ///
  /// In ru, this message translates to:
  /// **'День'**
  String get periodDay;

  /// No description provided for @periodWeek.
  ///
  /// In ru, this message translates to:
  /// **'Неделя'**
  String get periodWeek;

  /// No description provided for @periodMonth.
  ///
  /// In ru, this message translates to:
  /// **'Месяц'**
  String get periodMonth;

  /// No description provided for @txTitle.
  ///
  /// In ru, this message translates to:
  /// **'Операции'**
  String get txTitle;

  /// No description provided for @txNew.
  ///
  /// In ru, this message translates to:
  /// **'Новая операция'**
  String get txNew;

  /// No description provided for @txAmount.
  ///
  /// In ru, this message translates to:
  /// **'Сумма, ₸'**
  String get txAmount;

  /// No description provided for @txNote.
  ///
  /// In ru, this message translates to:
  /// **'Заметка (необязательно)'**
  String get txNote;

  /// No description provided for @txNoCategoriesOfType.
  ///
  /// In ru, this message translates to:
  /// **'Нет категорий этого типа'**
  String get txNoCategoriesOfType;

  /// No description provided for @txNeedAccount.
  ///
  /// In ru, this message translates to:
  /// **'Сначала нужен счёт.\nСоздайте его в «Настройки → Счета».'**
  String get txNeedAccount;

  /// No description provided for @txCreateAccount.
  ///
  /// In ru, this message translates to:
  /// **'Создать счёт'**
  String get txCreateAccount;

  /// No description provided for @txEnterAmount.
  ///
  /// In ru, this message translates to:
  /// **'Введите сумму больше нуля'**
  String get txEnterAmount;

  /// No description provided for @entryExpense.
  ///
  /// In ru, this message translates to:
  /// **'Расход'**
  String get entryExpense;

  /// No description provided for @entryIncome.
  ///
  /// In ru, this message translates to:
  /// **'Доход'**
  String get entryIncome;

  /// No description provided for @fieldCategory.
  ///
  /// In ru, this message translates to:
  /// **'Категория'**
  String get fieldCategory;

  /// No description provided for @fieldAccount.
  ///
  /// In ru, this message translates to:
  /// **'Счёт'**
  String get fieldAccount;

  /// No description provided for @dayToday.
  ///
  /// In ru, this message translates to:
  /// **'Сегодня'**
  String get dayToday;

  /// No description provided for @dayYesterday.
  ///
  /// In ru, this message translates to:
  /// **'Вчера'**
  String get dayYesterday;

  /// No description provided for @accTitle.
  ///
  /// In ru, this message translates to:
  /// **'Счета'**
  String get accTitle;

  /// No description provided for @accEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Пока нет счетов.\nНажмите + чтобы добавить первый.'**
  String get accEmpty;

  /// No description provided for @accNew.
  ///
  /// In ru, this message translates to:
  /// **'Новый счёт'**
  String get accNew;

  /// No description provided for @accName.
  ///
  /// In ru, this message translates to:
  /// **'Название'**
  String get accName;

  /// No description provided for @accNameHint.
  ///
  /// In ru, this message translates to:
  /// **'Например, Kaspi Gold'**
  String get accNameHint;

  /// No description provided for @accType.
  ///
  /// In ru, this message translates to:
  /// **'Тип счёта'**
  String get accType;

  /// No description provided for @accInitialBalance.
  ///
  /// In ru, this message translates to:
  /// **'Начальный остаток, ₸'**
  String get accInitialBalance;

  /// No description provided for @accEnterName.
  ///
  /// In ru, this message translates to:
  /// **'Введите название счёта'**
  String get accEnterName;

  /// No description provided for @accTypeCash.
  ///
  /// In ru, this message translates to:
  /// **'Наличные'**
  String get accTypeCash;

  /// No description provided for @accTypeCard.
  ///
  /// In ru, this message translates to:
  /// **'Карта'**
  String get accTypeCard;

  /// No description provided for @accTypeSavings.
  ///
  /// In ru, this message translates to:
  /// **'Накопления'**
  String get accTypeSavings;

  /// No description provided for @catTitle.
  ///
  /// In ru, this message translates to:
  /// **'Категории'**
  String get catTitle;

  /// No description provided for @catExpenses.
  ///
  /// In ru, this message translates to:
  /// **'Расходы'**
  String get catExpenses;

  /// No description provided for @catIncomes.
  ///
  /// In ru, this message translates to:
  /// **'Доходы'**
  String get catIncomes;

  /// No description provided for @catEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Пока нет категорий'**
  String get catEmpty;

  /// No description provided for @catNew.
  ///
  /// In ru, this message translates to:
  /// **'Новая категория'**
  String get catNew;

  /// No description provided for @catNameRu.
  ///
  /// In ru, this message translates to:
  /// **'Название (рус)'**
  String get catNameRu;

  /// No description provided for @catNameKk.
  ///
  /// In ru, this message translates to:
  /// **'Атауы (қаз)'**
  String get catNameKk;

  /// No description provided for @catIcon.
  ///
  /// In ru, this message translates to:
  /// **'Иконка'**
  String get catIcon;

  /// No description provided for @catColor.
  ///
  /// In ru, this message translates to:
  /// **'Цвет'**
  String get catColor;

  /// No description provided for @catEnterName.
  ///
  /// In ru, this message translates to:
  /// **'Введите название категории'**
  String get catEnterName;

  /// No description provided for @catDeleteTitle.
  ///
  /// In ru, this message translates to:
  /// **'Удалить категорию?'**
  String get catDeleteTitle;

  /// No description provided for @budTitle.
  ///
  /// In ru, this message translates to:
  /// **'Бюджеты'**
  String get budTitle;

  /// No description provided for @budEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Бюджетов пока нет.\nЗадайте лимит по категории, нажав +.'**
  String get budEmpty;

  /// No description provided for @budNew.
  ///
  /// In ru, this message translates to:
  /// **'Новый бюджет'**
  String get budNew;

  /// No description provided for @budLimit.
  ///
  /// In ru, this message translates to:
  /// **'Лимит, ₸'**
  String get budLimit;

  /// No description provided for @budEnterLimit.
  ///
  /// In ru, this message translates to:
  /// **'Введите лимит больше нуля'**
  String get budEnterLimit;

  /// No description provided for @budChooseCategory.
  ///
  /// In ru, this message translates to:
  /// **'Выберите категорию'**
  String get budChooseCategory;

  /// No description provided for @budNoExpenseCategories.
  ///
  /// In ru, this message translates to:
  /// **'Нет категорий расходов'**
  String get budNoExpenseCategories;

  /// No description provided for @budPeriodWeek.
  ///
  /// In ru, this message translates to:
  /// **'неделя'**
  String get budPeriodWeek;

  /// No description provided for @budPeriodMonth.
  ///
  /// In ru, this message translates to:
  /// **'месяц'**
  String get budPeriodMonth;

  /// No description provided for @budSpentOfLimit.
  ///
  /// In ru, this message translates to:
  /// **'{spent} из {limit}'**
  String budSpentOfLimit(String spent, String limit);

  /// No description provided for @budRemaining.
  ///
  /// In ru, this message translates to:
  /// **'Осталось {amount}'**
  String budRemaining(String amount);

  /// No description provided for @budOverBy.
  ///
  /// In ru, this message translates to:
  /// **'Превышен на {amount}'**
  String budOverBy(String amount);

  /// No description provided for @setLanguage.
  ///
  /// In ru, this message translates to:
  /// **'Язык'**
  String get setLanguage;

  /// No description provided for @setBackup.
  ///
  /// In ru, this message translates to:
  /// **'Резервная копия'**
  String get setBackup;

  /// No description provided for @langKazakh.
  ///
  /// In ru, this message translates to:
  /// **'Қазақша'**
  String get langKazakh;

  /// No description provided for @langRussian.
  ///
  /// In ru, this message translates to:
  /// **'Русский'**
  String get langRussian;

  /// No description provided for @langSystem.
  ///
  /// In ru, this message translates to:
  /// **'Системный'**
  String get langSystem;

  /// No description provided for @onbWelcome.
  ///
  /// In ru, this message translates to:
  /// **'Добро пожаловать в Aqsha'**
  String get onbWelcome;

  /// No description provided for @onbSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Учитывайте деньги просто и на родном языке'**
  String get onbSubtitle;

  /// No description provided for @onbFirstAccount.
  ///
  /// In ru, this message translates to:
  /// **'Ваш первый счёт'**
  String get onbFirstAccount;

  /// No description provided for @onbStart.
  ///
  /// In ru, this message translates to:
  /// **'Начать'**
  String get onbStart;

  /// No description provided for @impTitle.
  ///
  /// In ru, this message translates to:
  /// **'Импорт выписки'**
  String get impTitle;

  /// No description provided for @impHint.
  ///
  /// In ru, this message translates to:
  /// **'Выгрузите PDF-выписку из Kaspi и выберите её здесь'**
  String get impHint;

  /// No description provided for @impPickFile.
  ///
  /// In ru, this message translates to:
  /// **'Выбрать PDF'**
  String get impPickFile;

  /// No description provided for @impEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось распознать операции в файле'**
  String get impEmpty;

  /// No description provided for @impRawHint.
  ///
  /// In ru, this message translates to:
  /// **'Не распознали формат. Скопируйте текст ниже и пришлите разработчику для настройки парсера.'**
  String get impRawHint;

  /// No description provided for @impCopyText.
  ///
  /// In ru, this message translates to:
  /// **'Скопировать текст'**
  String get impCopyText;

  /// No description provided for @impCopied.
  ///
  /// In ru, this message translates to:
  /// **'Текст скопирован'**
  String get impCopied;

  /// No description provided for @impDuplicate.
  ///
  /// In ru, this message translates to:
  /// **'уже есть'**
  String get impDuplicate;

  /// No description provided for @impImport.
  ///
  /// In ru, this message translates to:
  /// **'Импортировать ({count})'**
  String impImport(int count);

  /// No description provided for @impImported.
  ///
  /// In ru, this message translates to:
  /// **'Импортировано операций: {count}'**
  String impImported(int count);

  /// No description provided for @bkTitle.
  ///
  /// In ru, this message translates to:
  /// **'Резервная копия'**
  String get bkTitle;

  /// No description provided for @bkExport.
  ///
  /// In ru, this message translates to:
  /// **'Экспорт данных'**
  String get bkExport;

  /// No description provided for @bkExportHint.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить все данные в файл (.json)'**
  String get bkExportHint;

  /// No description provided for @bkImport.
  ///
  /// In ru, this message translates to:
  /// **'Восстановить из файла'**
  String get bkImport;

  /// No description provided for @bkImportHint.
  ///
  /// In ru, this message translates to:
  /// **'Заменит текущие данные данными из файла'**
  String get bkImportHint;

  /// No description provided for @bkExported.
  ///
  /// In ru, this message translates to:
  /// **'Данные сохранены'**
  String get bkExported;

  /// No description provided for @bkRestore.
  ///
  /// In ru, this message translates to:
  /// **'Восстановить'**
  String get bkRestore;

  /// No description provided for @bkRestoreConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Восстановление заменит все текущие данные. Продолжить?'**
  String get bkRestoreConfirm;

  /// No description provided for @bkRestored.
  ///
  /// In ru, this message translates to:
  /// **'Восстановлено записей: {count}'**
  String bkRestored(int count);

  /// No description provided for @acTitle.
  ///
  /// In ru, this message translates to:
  /// **'Автозахват трат'**
  String get acTitle;

  /// No description provided for @acPermissionHint.
  ///
  /// In ru, this message translates to:
  /// **'Разрешите доступ к уведомлениям, чтобы автоматически ловить траты из пушей Kaspi'**
  String get acPermissionHint;

  /// No description provided for @acEnable.
  ///
  /// In ru, this message translates to:
  /// **'Включить'**
  String get acEnable;

  /// No description provided for @acEnabled.
  ///
  /// In ru, this message translates to:
  /// **'Доступ к уведомлениям включён'**
  String get acEnabled;

  /// No description provided for @acBatteryNote.
  ///
  /// In ru, this message translates to:
  /// **'Чтобы не терять траты, отключите для приложения оптимизацию батареи (см. dontkillmyapp.com)'**
  String get acBatteryNote;

  /// No description provided for @acConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Подтвердить'**
  String get acConfirm;

  /// No description provided for @acDisclosureTitle.
  ///
  /// In ru, this message translates to:
  /// **'Как работает автозахват'**
  String get acDisclosureTitle;

  /// No description provided for @acDisclosureBody.
  ///
  /// In ru, this message translates to:
  /// **'Aqsha читает уведомления только банковских приложений (Kaspi, Halyk), чтобы доставать из них сумму, продавца и дату операции.\n\n• Уведомления обрабатываются на вашем устройстве и никуда не передаются.\n• Уведомления других приложений игнорируются и нигде не сохраняются.\n• Операция попадёт в статистику только после того, как вы подтвердите черновик.\n• Доступ можно отключить в любой момент в настройках Android.\n\nНа следующем экране выберите Aqsha в списке и разрешите доступ к уведомлениям.'**
  String get acDisclosureBody;

  /// No description provided for @acDisclosureAccept.
  ///
  /// In ru, this message translates to:
  /// **'Продолжить'**
  String get acDisclosureAccept;

  /// No description provided for @acDisclosureDecline.
  ///
  /// In ru, this message translates to:
  /// **'Не сейчас'**
  String get acDisclosureDecline;

  /// No description provided for @setTheme.
  ///
  /// In ru, this message translates to:
  /// **'Тема'**
  String get setTheme;

  /// No description provided for @themeSystem.
  ///
  /// In ru, this message translates to:
  /// **'Системная'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In ru, this message translates to:
  /// **'Светлая'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In ru, this message translates to:
  /// **'Тёмная'**
  String get themeDark;

  /// No description provided for @setSkin.
  ///
  /// In ru, this message translates to:
  /// **'Стиль'**
  String get setSkin;

  /// No description provided for @skinTun.
  ///
  /// In ru, this message translates to:
  /// **'Түн'**
  String get skinTun;

  /// No description provided for @skinTunHint.
  ///
  /// In ru, this message translates to:
  /// **'Спокойный, премиальный: сине-чёрный ночью, холодный белый днём, небесный акцент'**
  String get skinTunHint;

  /// No description provided for @skinDala.
  ///
  /// In ru, this message translates to:
  /// **'Дала'**
  String get skinDala;

  /// No description provided for @skinDalaHint.
  ///
  /// In ru, this message translates to:
  /// **'Тёплый, «бумажный»: крем и терракота, цифры антиквой'**
  String get skinDalaHint;

  /// No description provided for @skinPop.
  ///
  /// In ru, this message translates to:
  /// **'Pop'**
  String get skinPop;

  /// No description provided for @skinPopHint.
  ///
  /// In ru, this message translates to:
  /// **'Яркий и игровой: сочный зелёный, округлые формы'**
  String get skinPopHint;

  /// No description provided for @skinClassic.
  ///
  /// In ru, this message translates to:
  /// **'Классика'**
  String get skinClassic;

  /// No description provided for @skinClassicHint.
  ///
  /// In ru, this message translates to:
  /// **'Как было до стилей'**
  String get skinClassicHint;

  /// No description provided for @npTitle.
  ///
  /// In ru, this message translates to:
  /// **'Новые оплаты'**
  String get npTitle;

  /// No description provided for @npWaiting.
  ///
  /// In ru, this message translates to:
  /// **'Ждут категорию · {count}'**
  String npWaiting(int count);

  /// No description provided for @npEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Новых оплат нет. Они появятся после оплаты телефоном или пуша банка.'**
  String get npEmpty;

  /// No description provided for @npLiveRecent.
  ///
  /// In ru, this message translates to:
  /// **'Автозапись работает · последняя {ago}'**
  String npLiveRecent(String ago);

  /// No description provided for @npLiveStale.
  ///
  /// In ru, this message translates to:
  /// **'Последняя автозапись {ago} — проверьте автоматизацию'**
  String npLiveStale(String ago);

  /// No description provided for @npLiveNever.
  ///
  /// In ru, this message translates to:
  /// **'Автозаписей пока не было'**
  String get npLiveNever;

  /// No description provided for @agoJustNow.
  ///
  /// In ru, this message translates to:
  /// **'только что'**
  String get agoJustNow;

  /// No description provided for @agoMinutes.
  ///
  /// In ru, this message translates to:
  /// **'{n} мин назад'**
  String agoMinutes(int n);

  /// No description provided for @agoHours.
  ///
  /// In ru, this message translates to:
  /// **'{n} ч назад'**
  String agoHours(int n);

  /// No description provided for @agoDays.
  ///
  /// In ru, this message translates to:
  /// **'{n} дн. назад'**
  String agoDays(int n);

  /// No description provided for @npOriginApplePay.
  ///
  /// In ru, this message translates to:
  /// **'Apple Pay'**
  String get npOriginApplePay;

  /// No description provided for @npOriginKaspiPush.
  ///
  /// In ru, this message translates to:
  /// **'пуш Kaspi'**
  String get npOriginKaspiPush;

  /// No description provided for @npOriginFreedomPush.
  ///
  /// In ru, this message translates to:
  /// **'пуш Freedom'**
  String get npOriginFreedomPush;

  /// No description provided for @npOriginPush.
  ///
  /// In ru, this message translates to:
  /// **'пуш'**
  String get npOriginPush;

  /// No description provided for @npMore.
  ///
  /// In ru, this message translates to:
  /// **'Ещё'**
  String get npMore;

  /// No description provided for @npPickCategory.
  ///
  /// In ru, this message translates to:
  /// **'Выберите категорию'**
  String get npPickCategory;

  /// No description provided for @npRecordedIn.
  ///
  /// In ru, this message translates to:
  /// **'Записано в «{category}»'**
  String npRecordedIn(String category);

  /// No description provided for @npUndo.
  ///
  /// In ru, this message translates to:
  /// **'Отменить'**
  String get npUndo;

  /// No description provided for @npMissingAmount.
  ///
  /// In ru, this message translates to:
  /// **'уточнить сумму'**
  String get npMissingAmount;

  /// No description provided for @acSetupTitle.
  ///
  /// In ru, this message translates to:
  /// **'Настроить автозапись'**
  String get acSetupTitle;

  /// No description provided for @acSetupSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Оплата телефоном → окошко Aqsha → тап по категории'**
  String get acSetupSubtitle;

  /// No description provided for @acIosSection.
  ///
  /// In ru, this message translates to:
  /// **'Автозапись на iPhone'**
  String get acIosSection;

  /// No description provided for @acPlaces.
  ///
  /// In ru, this message translates to:
  /// **'Мои места'**
  String get acPlaces;

  /// No description provided for @acPlacesSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Aqsha спрашивает только про новые'**
  String get acPlacesSubtitle;

  /// No description provided for @acShowRecorded.
  ///
  /// In ru, this message translates to:
  /// **'Показывать «Записано»'**
  String get acShowRecorded;

  /// No description provided for @acShowRecordedHint.
  ///
  /// In ru, this message translates to:
  /// **'Короткая карточка после оплаты в знакомом месте'**
  String get acShowRecordedHint;

  /// No description provided for @acPopupMode.
  ///
  /// In ru, this message translates to:
  /// **'Окошко после оплаты'**
  String get acPopupMode;

  /// No description provided for @acPopupModeTest.
  ///
  /// In ru, this message translates to:
  /// **'для проверки'**
  String get acPopupModeTest;

  /// No description provided for @acPopupSnippet.
  ///
  /// In ru, this message translates to:
  /// **'Карточка с кнопками'**
  String get acPopupSnippet;

  /// No description provided for @acPopupChoice.
  ///
  /// In ru, this message translates to:
  /// **'Системный список'**
  String get acPopupChoice;

  /// No description provided for @acPopupNone.
  ///
  /// In ru, this message translates to:
  /// **'Только черновик'**
  String get acPopupNone;

  /// No description provided for @wzTitle.
  ///
  /// In ru, this message translates to:
  /// **'Автозапись'**
  String get wzTitle;

  /// No description provided for @wzStepOf.
  ///
  /// In ru, this message translates to:
  /// **'Шаг {step} из {total}'**
  String wzStepOf(int step, int total);

  /// No description provided for @wzNext.
  ///
  /// In ru, this message translates to:
  /// **'Далее'**
  String get wzNext;

  /// No description provided for @wzBack.
  ///
  /// In ru, this message translates to:
  /// **'Назад'**
  String get wzBack;

  /// No description provided for @wzDone.
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get wzDone;

  /// No description provided for @wzOpenShortcuts.
  ///
  /// In ru, this message translates to:
  /// **'Открыть «Быстрые команды»'**
  String get wzOpenShortcuts;

  /// No description provided for @wzShortcutsFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось открыть «Быстрые команды». Откройте приложение вручную.'**
  String get wzShortcutsFailed;

  /// No description provided for @wzWhyTitle.
  ///
  /// In ru, this message translates to:
  /// **'Траты запишутся сами'**
  String get wzWhyTitle;

  /// No description provided for @wzWhyBody.
  ///
  /// In ru, this message translates to:
  /// **'Платите телефоном — Aqsha сразу предложит категорию. В знакомом месте трата запишется без вопросов.'**
  String get wzWhyBody;

  /// No description provided for @wzNeedTitle.
  ///
  /// In ru, this message translates to:
  /// **'Что понадобится'**
  String get wzNeedTitle;

  /// No description provided for @wzNeedIos.
  ///
  /// In ru, this message translates to:
  /// **'iPhone с iOS 26 или новее'**
  String get wzNeedIos;

  /// No description provided for @wzNeedCard.
  ///
  /// In ru, this message translates to:
  /// **'Карта Kaspi Gold или Freedom в Wallet'**
  String get wzNeedCard;

  /// No description provided for @wzNeedTime.
  ///
  /// In ru, this message translates to:
  /// **'Пара минут на настройку «Быстрых команд»'**
  String get wzNeedTime;

  /// No description provided for @wzNeedNote.
  ///
  /// In ru, this message translates to:
  /// **'Kaspi QR, переводы и онлайн-покупки «Кошелёк» не видит — их ловят только пуши банка (iOS 27).'**
  String get wzNeedNote;

  /// No description provided for @wzWalletTitle.
  ///
  /// In ru, this message translates to:
  /// **'Выберите «Кошелёк»'**
  String get wzWalletTitle;

  /// No description provided for @wzWalletBody.
  ///
  /// In ru, this message translates to:
  /// **'«Быстрые команды» → «Автоматизация» → «+». Затем отметьте карты Kaspi Gold и Freedom.'**
  String get wzWalletBody;

  /// No description provided for @wzPathAutomation.
  ///
  /// In ru, this message translates to:
  /// **'Откройте «Быстрые команды» → «Автоматизация» → «+»'**
  String get wzPathAutomation;

  /// No description provided for @wzPathWallet.
  ///
  /// In ru, this message translates to:
  /// **'Выберите «Кошелёк»'**
  String get wzPathWallet;

  /// No description provided for @wzPathCards.
  ///
  /// In ru, this message translates to:
  /// **'Отметьте карты Kaspi Gold и Freedom'**
  String get wzPathCards;

  /// No description provided for @wzPathRunNow.
  ///
  /// In ru, this message translates to:
  /// **'Включите «Выполнять сразу» и нажмите «Далее»'**
  String get wzPathRunNow;

  /// No description provided for @wzMockNewAutomation.
  ///
  /// In ru, this message translates to:
  /// **'Новая автоматизация'**
  String get wzMockNewAutomation;

  /// No description provided for @wzMockMessage.
  ///
  /// In ru, this message translates to:
  /// **'Сообщение'**
  String get wzMockMessage;

  /// No description provided for @wzMockWallet.
  ///
  /// In ru, this message translates to:
  /// **'Кошелёк'**
  String get wzMockWallet;

  /// No description provided for @wzMockNotification.
  ///
  /// In ru, this message translates to:
  /// **'Уведомление'**
  String get wzMockNotification;

  /// No description provided for @wzActionTitle.
  ///
  /// In ru, this message translates to:
  /// **'Добавьте «Записать в Aqsha»'**
  String get wzActionTitle;

  /// No description provided for @wzActionBody.
  ///
  /// In ru, this message translates to:
  /// **'«Новая пустая автоматизация» → найдите Aqsha → «Записать в Aqsha». Нажмите на каждое поле и выберите значение из «Ввода команды»:'**
  String get wzActionBody;

  /// No description provided for @wzShortcutInput.
  ///
  /// In ru, this message translates to:
  /// **'Ввод команды'**
  String get wzShortcutInput;

  /// No description provided for @wzFieldAmount.
  ///
  /// In ru, this message translates to:
  /// **'Сумма'**
  String get wzFieldAmount;

  /// No description provided for @wzFieldMerchant.
  ///
  /// In ru, this message translates to:
  /// **'Продавец'**
  String get wzFieldMerchant;

  /// No description provided for @wzFieldCard.
  ///
  /// In ru, this message translates to:
  /// **'Карта'**
  String get wzFieldCard;

  /// No description provided for @wzIos27Title.
  ///
  /// In ru, this message translates to:
  /// **'iOS 27: пуши Kaspi и Freedom'**
  String get wzIos27Title;

  /// No description provided for @wzIos27Body.
  ///
  /// In ru, this message translates to:
  /// **'Ещё одна автоматизация: «Уведомление» → приложения Kaspi.kz и Freedom → действие «Записать пуш банка в Aqsha». Так запишутся QR и переводы.'**
  String get wzIos27Body;

  /// No description provided for @wzFieldApp.
  ///
  /// In ru, this message translates to:
  /// **'Приложение'**
  String get wzFieldApp;

  /// No description provided for @wzFieldTitle.
  ///
  /// In ru, this message translates to:
  /// **'Заголовок'**
  String get wzFieldTitle;

  /// No description provided for @wzFieldText.
  ///
  /// In ru, this message translates to:
  /// **'Текст'**
  String get wzFieldText;

  /// No description provided for @wzAccountsTitle.
  ///
  /// In ru, this message translates to:
  /// **'Какой счёт для какой карты'**
  String get wzAccountsTitle;

  /// No description provided for @wzAccountsBody.
  ///
  /// In ru, this message translates to:
  /// **'Оплаты и пуши банка будут записываться на выбранный счёт.'**
  String get wzAccountsBody;

  /// No description provided for @wzAccountAuto.
  ///
  /// In ru, this message translates to:
  /// **'Определить автоматически'**
  String get wzAccountAuto;

  /// No description provided for @wzNoAccounts.
  ///
  /// In ru, this message translates to:
  /// **'Сначала добавьте счёт — оплатам нужно, куда записываться.'**
  String get wzNoAccounts;

  /// No description provided for @wzCheckTitle.
  ///
  /// In ru, this message translates to:
  /// **'Проверка'**
  String get wzCheckTitle;

  /// No description provided for @wzCheckBody.
  ///
  /// In ru, this message translates to:
  /// **'Сделайте тестовую оплату — она появится в «Новых оплатах».'**
  String get wzCheckBody;

  /// No description provided for @mpSearch.
  ///
  /// In ru, this message translates to:
  /// **'Поиск места'**
  String get mpSearch;

  /// No description provided for @mpEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Запомненных мест пока нет. Они появятся, когда вы выберете категорию для оплаты.'**
  String get mpEmpty;

  /// No description provided for @mpNothingFound.
  ///
  /// In ru, this message translates to:
  /// **'Ничего не найдено'**
  String get mpNothingFound;

  /// No description provided for @mpHits.
  ///
  /// In ru, this message translates to:
  /// **'{count}×'**
  String mpHits(int count);

  /// No description provided for @mpNew.
  ///
  /// In ru, this message translates to:
  /// **'новое'**
  String get mpNew;

  /// No description provided for @mpDeleted.
  ///
  /// In ru, this message translates to:
  /// **'Место «{name}» удалено'**
  String mpDeleted(String name);

  /// No description provided for @mpCategoryFor.
  ///
  /// In ru, this message translates to:
  /// **'Категория для «{name}»'**
  String mpCategoryFor(String name);

  /// No description provided for @mpNoCategory.
  ///
  /// In ru, this message translates to:
  /// **'категория удалена'**
  String get mpNoCategory;

  /// No description provided for @entryTransfer.
  ///
  /// In ru, this message translates to:
  /// **'Перевод'**
  String get entryTransfer;

  /// No description provided for @undo.
  ///
  /// In ru, this message translates to:
  /// **'Отменить'**
  String get undo;

  /// No description provided for @archive.
  ///
  /// In ru, this message translates to:
  /// **'В архив'**
  String get archive;

  /// No description provided for @restore.
  ///
  /// In ru, this message translates to:
  /// **'Восстановить'**
  String get restore;

  /// No description provided for @archiveSection.
  ///
  /// In ru, this message translates to:
  /// **'Архив'**
  String get archiveSection;

  /// No description provided for @txEdit.
  ///
  /// In ru, this message translates to:
  /// **'Операция'**
  String get txEdit;

  /// No description provided for @txFromAccount.
  ///
  /// In ru, this message translates to:
  /// **'Со счёта'**
  String get txFromAccount;

  /// No description provided for @txToAccount.
  ///
  /// In ru, this message translates to:
  /// **'На счёт'**
  String get txToAccount;

  /// No description provided for @txNeedSecondAccount.
  ///
  /// In ru, this message translates to:
  /// **'Для перевода нужен второй счёт'**
  String get txNeedSecondAccount;

  /// No description provided for @txSameAccounts.
  ///
  /// In ru, this message translates to:
  /// **'Выберите разные счета'**
  String get txSameAccounts;

  /// No description provided for @txDate.
  ///
  /// In ru, this message translates to:
  /// **'Дата'**
  String get txDate;

  /// No description provided for @txDeleteTitle.
  ///
  /// In ru, this message translates to:
  /// **'Удалить операцию?'**
  String get txDeleteTitle;

  /// No description provided for @txNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Операция уже удалена'**
  String get txNotFound;

  /// No description provided for @txDeleted.
  ///
  /// In ru, this message translates to:
  /// **'Удалено операций: {count}'**
  String txDeleted(int count);

  /// No description provided for @txSelected.
  ///
  /// In ru, this message translates to:
  /// **'Выбрано: {count}'**
  String txSelected(int count);

  /// No description provided for @txSelectDay.
  ///
  /// In ru, this message translates to:
  /// **'Выбрать день'**
  String get txSelectDay;

  /// No description provided for @txDeleteSelectedTitle.
  ///
  /// In ru, this message translates to:
  /// **'Удалить операции ({count})?'**
  String txDeleteSelectedTitle(int count);

  /// No description provided for @txChanged.
  ///
  /// In ru, this message translates to:
  /// **'Изменено операций: {count}'**
  String txChanged(int count);

  /// No description provided for @txMixedTypes.
  ///
  /// In ru, this message translates to:
  /// **'Чтобы сменить категорию, выберите только расходы или только доходы'**
  String get txMixedTypes;

  /// No description provided for @txPickAccount.
  ///
  /// In ru, this message translates to:
  /// **'Выберите счёт'**
  String get txPickAccount;

  /// No description provided for @accEdit.
  ///
  /// In ru, this message translates to:
  /// **'Счёт'**
  String get accEdit;

  /// No description provided for @accArchived.
  ///
  /// In ru, this message translates to:
  /// **'Счёт в архиве: в формах его нет, старые операции остаются.'**
  String get accArchived;

  /// No description provided for @accNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Счёт не найден'**
  String get accNotFound;

  /// No description provided for @catEdit.
  ///
  /// In ru, this message translates to:
  /// **'Категория'**
  String get catEdit;

  /// No description provided for @catArchived.
  ///
  /// In ru, this message translates to:
  /// **'Категория в архиве: в формах её нет, старые операции остаются.'**
  String get catArchived;

  /// No description provided for @catNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Категория не найдена'**
  String get catNotFound;

  /// No description provided for @catTypeFixed.
  ///
  /// In ru, this message translates to:
  /// **'Тип сохранённой категории не меняется'**
  String get catTypeFixed;

  /// No description provided for @txSelectedSum.
  ///
  /// In ru, this message translates to:
  /// **'на сумму {amount}'**
  String txSelectedSum(String amount);

  /// No description provided for @txSelectAll.
  ///
  /// In ru, this message translates to:
  /// **'Все'**
  String get txSelectAll;

  /// No description provided for @txDeleteButton.
  ///
  /// In ru, this message translates to:
  /// **'Удалить операцию'**
  String get txDeleteButton;

  /// No description provided for @txTransferHint.
  ///
  /// In ru, this message translates to:
  /// **'Перевод не входит в расходы и доходы — меняются только остатки счетов.'**
  String get txTransferHint;

  /// No description provided for @txBalanceAfter.
  ///
  /// In ru, this message translates to:
  /// **'после: {amount}'**
  String txBalanceAfter(String amount);

  /// No description provided for @txAutoRecorded.
  ///
  /// In ru, this message translates to:
  /// **'записано автоматически'**
  String get txAutoRecorded;

  /// No description provided for @txSwapAccounts.
  ///
  /// In ru, this message translates to:
  /// **'Поменять счета местами'**
  String get txSwapAccounts;

  /// No description provided for @accBalanceNow.
  ///
  /// In ru, this message translates to:
  /// **'Баланс сейчас'**
  String get accBalanceNow;

  /// No description provided for @accArchiveHint.
  ///
  /// In ru, this message translates to:
  /// **'Счёт исчезнет из выбора, а его операции останутся в истории и отчётах. Вернуть — «Счета → Архив».'**
  String get accArchiveHint;

  /// No description provided for @catArchiveHint.
  ///
  /// In ru, this message translates to:
  /// **'Категория исчезнет из выбора, а её операции останутся в истории и отчётах. Вернуть — «Категории → Архив».'**
  String get catArchiveHint;

  /// No description provided for @txNoteLabel.
  ///
  /// In ru, this message translates to:
  /// **'Заметка'**
  String get txNoteLabel;

  /// No description provided for @optional.
  ///
  /// In ru, this message translates to:
  /// **'необязательно'**
  String get optional;

  /// No description provided for @navReports.
  ///
  /// In ru, this message translates to:
  /// **'Отчёты'**
  String get navReports;

  /// No description provided for @txMonthPick.
  ///
  /// In ru, this message translates to:
  /// **'Выбрать месяц'**
  String get txMonthPick;

  /// No description provided for @txMonthEmpty.
  ///
  /// In ru, this message translates to:
  /// **'В этом месяце записей нет'**
  String get txMonthEmpty;

  /// No description provided for @txMonthEmptyHint.
  ///
  /// In ru, this message translates to:
  /// **'Нажмите «+», чтобы добавить запись, или листайте к другому месяцу.'**
  String get txMonthEmptyHint;

  /// No description provided for @txSearch.
  ///
  /// In ru, this message translates to:
  /// **'Поиск'**
  String get txSearch;

  /// No description provided for @txCalendar.
  ///
  /// In ru, this message translates to:
  /// **'Календарь'**
  String get txCalendar;

  /// No description provided for @txBalance.
  ///
  /// In ru, this message translates to:
  /// **'Баланс'**
  String get txBalance;

  /// No description provided for @monthThis.
  ///
  /// In ru, this message translates to:
  /// **'Этот месяц'**
  String get monthThis;

  /// No description provided for @monthPrevYear.
  ///
  /// In ru, this message translates to:
  /// **'Прошлый год'**
  String get monthPrevYear;

  /// No description provided for @monthNextYear.
  ///
  /// In ru, this message translates to:
  /// **'Следующий год'**
  String get monthNextYear;

  /// No description provided for @searchHint.
  ///
  /// In ru, this message translates to:
  /// **'Заметка, место, категория, сумма'**
  String get searchHint;

  /// No description provided for @searchClear.
  ///
  /// In ru, this message translates to:
  /// **'Очистить'**
  String get searchClear;

  /// No description provided for @searchIdle.
  ///
  /// In ru, this message translates to:
  /// **'Ищите по заметке, месту, категории или сумме — сразу во всех месяцах.'**
  String get searchIdle;

  /// No description provided for @searchNothing.
  ///
  /// In ru, this message translates to:
  /// **'Ничего не нашлось'**
  String get searchNothing;

  /// No description provided for @searchFound.
  ///
  /// In ru, this message translates to:
  /// **'Найдено {count} · за все месяцы'**
  String searchFound(int count);

  /// No description provided for @filterType.
  ///
  /// In ru, this message translates to:
  /// **'Тип'**
  String get filterType;

  /// No description provided for @filterSource.
  ///
  /// In ru, this message translates to:
  /// **'Источник'**
  String get filterSource;

  /// No description provided for @filterValue.
  ///
  /// In ru, this message translates to:
  /// **'{filter}: {value}'**
  String filterValue(String filter, String value);

  /// No description provided for @filterClear.
  ///
  /// In ru, this message translates to:
  /// **'Убрать фильтр'**
  String get filterClear;

  /// No description provided for @filterDone.
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get filterDone;

  /// No description provided for @filterReset.
  ///
  /// In ru, this message translates to:
  /// **'Сбросить'**
  String get filterReset;

  /// No description provided for @srcApplePay.
  ///
  /// In ru, this message translates to:
  /// **'Apple Pay'**
  String get srcApplePay;

  /// No description provided for @srcPush.
  ///
  /// In ru, this message translates to:
  /// **'Пуш банка'**
  String get srcPush;

  /// No description provided for @srcImport.
  ///
  /// In ru, this message translates to:
  /// **'Выписка'**
  String get srcImport;

  /// No description provided for @srcManual.
  ///
  /// In ru, this message translates to:
  /// **'Вручную'**
  String get srcManual;

  /// No description provided for @entrySrcImport.
  ///
  /// In ru, this message translates to:
  /// **'выписка'**
  String get entrySrcImport;

  /// No description provided for @entrySrcManual.
  ///
  /// In ru, this message translates to:
  /// **'вручную'**
  String get entrySrcManual;

  /// No description provided for @calPlanned.
  ///
  /// In ru, this message translates to:
  /// **'платёж по графику'**
  String get calPlanned;

  /// No description provided for @dayEntriesTitle.
  ///
  /// In ru, this message translates to:
  /// **'Записи за {date}'**
  String dayEntriesTitle(String date);

  /// No description provided for @dayNoEntries.
  ///
  /// In ru, this message translates to:
  /// **'В этот день записей нет'**
  String get dayNoEntries;

  /// No description provided for @amountThousands.
  ///
  /// In ru, this message translates to:
  /// **'{value}к'**
  String amountThousands(String value);

  /// No description provided for @amountMillions.
  ///
  /// In ru, this message translates to:
  /// **'{value} млн'**
  String amountMillions(String value);

  /// No description provided for @reportsCharts.
  ///
  /// In ru, this message translates to:
  /// **'Графики'**
  String get reportsCharts;

  /// No description provided for @reportsStats.
  ///
  /// In ru, this message translates to:
  /// **'Статистика'**
  String get reportsStats;

  /// No description provided for @periodYear.
  ///
  /// In ru, this message translates to:
  /// **'Год'**
  String get periodYear;

  /// No description provided for @periodCustom.
  ///
  /// In ru, this message translates to:
  /// **'Свой'**
  String get periodCustom;

  /// No description provided for @chartsThisWeek.
  ///
  /// In ru, this message translates to:
  /// **'Эта неделя'**
  String get chartsThisWeek;

  /// No description provided for @chartsThisYear.
  ///
  /// In ru, this message translates to:
  /// **'Этот год'**
  String get chartsThisYear;

  /// No description provided for @chartsPickRange.
  ///
  /// In ru, this message translates to:
  /// **'Свой период'**
  String get chartsPickRange;

  /// No description provided for @chartsCenterExpense.
  ///
  /// In ru, this message translates to:
  /// **'расходы'**
  String get chartsCenterExpense;

  /// No description provided for @chartsCenterIncome.
  ///
  /// In ru, this message translates to:
  /// **'доходы'**
  String get chartsCenterIncome;

  /// No description provided for @chartsOther.
  ///
  /// In ru, this message translates to:
  /// **'Другое'**
  String get chartsOther;

  /// No description provided for @chartsNoCategory.
  ///
  /// In ru, this message translates to:
  /// **'Без категории'**
  String get chartsNoCategory;

  /// No description provided for @chartsRanking.
  ///
  /// In ru, this message translates to:
  /// **'Рейтинг категорий'**
  String get chartsRanking;

  /// No description provided for @chartsEmptyExpense.
  ///
  /// In ru, this message translates to:
  /// **'За этот период расходов нет'**
  String get chartsEmptyExpense;

  /// No description provided for @chartsEmptyIncome.
  ///
  /// In ru, this message translates to:
  /// **'За этот период доходов нет'**
  String get chartsEmptyIncome;

  /// No description provided for @chartsStructure.
  ///
  /// In ru, this message translates to:
  /// **'Структура'**
  String get chartsStructure;

  /// No description provided for @chartsDynamics.
  ///
  /// In ru, this message translates to:
  /// **'Динамика'**
  String get chartsDynamics;

  /// No description provided for @chartsForRange.
  ///
  /// In ru, this message translates to:
  /// **'за {range}'**
  String chartsForRange(String range);

  /// No description provided for @chartsCompareMore.
  ///
  /// In ru, this message translates to:
  /// **'на {percent}% больше, чем {previous}'**
  String chartsCompareMore(String percent, String previous);

  /// No description provided for @chartsCompareLess.
  ///
  /// In ru, this message translates to:
  /// **'на {percent}% меньше, чем {previous}'**
  String chartsCompareLess(String percent, String previous);

  /// No description provided for @chartsCompareSame.
  ///
  /// In ru, this message translates to:
  /// **'столько же, сколько {previous}'**
  String chartsCompareSame(String previous);

  /// No description provided for @chartsPrevWeek.
  ///
  /// In ru, this message translates to:
  /// **'на предыдущей неделе'**
  String get chartsPrevWeek;

  /// No description provided for @chartsPrevMonth.
  ///
  /// In ru, this message translates to:
  /// **'в предыдущем месяце'**
  String get chartsPrevMonth;

  /// No description provided for @chartsPrevYear.
  ///
  /// In ru, this message translates to:
  /// **'в предыдущем году'**
  String get chartsPrevYear;

  /// No description provided for @chartsPrevPeriod.
  ///
  /// In ru, this message translates to:
  /// **'в предыдущем периоде'**
  String get chartsPrevPeriod;

  /// No description provided for @chartsSameDays.
  ///
  /// In ru, this message translates to:
  /// **'те же дни: {range} — {amount}'**
  String chartsSameDays(String range, String amount);

  /// No description provided for @chartsAverage.
  ///
  /// In ru, this message translates to:
  /// **'среднее {amount}'**
  String chartsAverage(String amount);

  /// No description provided for @chartsForecast.
  ///
  /// In ru, this message translates to:
  /// **'прогноз ≈ {amount}'**
  String chartsForecast(String amount);

  /// No description provided for @chartsChanges.
  ///
  /// In ru, this message translates to:
  /// **'Что изменилось'**
  String get chartsChanges;

  /// No description provided for @chartsBars.
  ///
  /// In ru, this message translates to:
  /// **'Суммы по периодам, выбранный выделен'**
  String get chartsBars;

  /// No description provided for @statsMonthShort.
  ///
  /// In ru, this message translates to:
  /// **'Мес.'**
  String get statsMonthShort;

  /// No description provided for @statsHint.
  ///
  /// In ru, this message translates to:
  /// **'Нажмите на месяц — откроются его операции'**
  String get statsHint;

  /// No description provided for @budOverallTitle.
  ///
  /// In ru, this message translates to:
  /// **'Общий бюджет месяца'**
  String get budOverallTitle;

  /// No description provided for @budOverallLeft.
  ///
  /// In ru, this message translates to:
  /// **'Осталось до конца месяца'**
  String get budOverallLeft;

  /// No description provided for @budSpentShort.
  ///
  /// In ru, this message translates to:
  /// **'потрачено'**
  String get budSpentShort;

  /// No description provided for @budOverallEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Задайте общий бюджет месяца — увидите, сколько можно тратить в день и успеваете ли по темпу.'**
  String get budOverallEmpty;

  /// No description provided for @budOverallSet.
  ///
  /// In ru, this message translates to:
  /// **'Задать общий бюджет'**
  String get budOverallSet;

  /// No description provided for @budByCategory.
  ///
  /// In ru, this message translates to:
  /// **'По категориям'**
  String get budByCategory;

  /// No description provided for @budCategoryEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Бюджетов по категориям пока нет'**
  String get budCategoryEmpty;

  /// No description provided for @budAdd.
  ///
  /// In ru, this message translates to:
  /// **'Бюджет'**
  String get budAdd;

  /// No description provided for @budOverallForm.
  ///
  /// In ru, this message translates to:
  /// **'Общий бюджет'**
  String get budOverallForm;

  /// No description provided for @budOverallLimit.
  ///
  /// In ru, this message translates to:
  /// **'Лимит в месяц, ₸'**
  String get budOverallLimit;

  /// No description provided for @budOverallHint.
  ///
  /// In ru, this message translates to:
  /// **'На все расходы месяца. Главная считает от него темп и «можно потратить сегодня».'**
  String get budOverallHint;

  /// No description provided for @budOverallRemove.
  ///
  /// In ru, this message translates to:
  /// **'Убрать общий бюджет'**
  String get budOverallRemove;

  /// No description provided for @filterPeriod.
  ///
  /// In ru, this message translates to:
  /// **'Период'**
  String get filterPeriod;

  /// No description provided for @searchFoundPeriod.
  ///
  /// In ru, this message translates to:
  /// **'Найдено {count} · за период'**
  String searchFoundPeriod(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['kk', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'kk':
      return AppLocalizationsKk();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
