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

  /// No description provided for @accDigits.
  ///
  /// In ru, this message translates to:
  /// **'Последние 4 цифры'**
  String get accDigits;

  /// No description provided for @accDigitsHint.
  ///
  /// In ru, this message translates to:
  /// **'карты или счёта'**
  String get accDigitsHint;

  /// No description provided for @accDigitsShort.
  ///
  /// In ru, this message translates to:
  /// **'Нужно 4 цифры — или оставьте поле пустым'**
  String get accDigitsShort;

  /// No description provided for @accDigitsTaken.
  ///
  /// In ru, this message translates to:
  /// **'Эти цифры уже у счёта «{name}»'**
  String accDigitsTaken(String name);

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
  /// **'Выгрузите PDF-выписку Kaspi, Halyk или Freedom и выберите её здесь'**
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

  /// No description provided for @impNoText.
  ///
  /// In ru, this message translates to:
  /// **'PDF не содержит читаемого текста — возможно, это скан или картинка'**
  String get impNoText;

  /// No description provided for @impFileError.
  ///
  /// In ru, this message translates to:
  /// **'Не получилось открыть файл. Попробуйте выбрать его ещё раз'**
  String get impFileError;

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

  /// No description provided for @impImportSplit.
  ///
  /// In ru, this message translates to:
  /// **'Импорт: операций {count}, переводов {transfers}'**
  String impImportSplit(int count, int transfers);

  /// No description provided for @impImportedTransfers.
  ///
  /// In ru, this message translates to:
  /// **'переводов: {count}'**
  String impImportedTransfers(int count);

  /// No description provided for @impCreatedAccounts.
  ///
  /// In ru, this message translates to:
  /// **'создано счетов: {count}'**
  String impCreatedAccounts(int count);

  /// No description provided for @impTransferTo.
  ///
  /// In ru, this message translates to:
  /// **'на {card}'**
  String impTransferTo(String card);

  /// No description provided for @impTransferFrom.
  ///
  /// In ru, this message translates to:
  /// **'с {card}'**
  String impTransferFrom(String card);

  /// No description provided for @impLinkedIncome.
  ///
  /// In ru, this message translates to:
  /// **'записан {date} доходом'**
  String impLinkedIncome(String date);

  /// No description provided for @impLinkedExpense.
  ///
  /// In ru, this message translates to:
  /// **'записан {date} расходом'**
  String impLinkedExpense(String date);

  /// No description provided for @impLinkTransfer.
  ///
  /// In ru, this message translates to:
  /// **'Записать переводом'**
  String get impLinkTransfer;

  /// No description provided for @impCreateAccount.
  ///
  /// In ru, this message translates to:
  /// **'+ Создать «{name}»'**
  String impCreateAccount(String name);

  /// No description provided for @impSkipCard.
  ///
  /// In ru, this message translates to:
  /// **'Не импортировать'**
  String get impSkipCard;

  /// No description provided for @impCardBalance.
  ///
  /// In ru, this message translates to:
  /// **'в банке {amount}'**
  String impCardBalance(String amount);

  /// No description provided for @impOpeningFix.
  ///
  /// In ru, this message translates to:
  /// **'Начальный остаток: {from} → {to}'**
  String impOpeningFix(String from, String to);

  /// No description provided for @impOpeningFixHint.
  ///
  /// In ru, this message translates to:
  /// **'чтобы на {date} было как в банке: {amount}'**
  String impOpeningFixHint(String date, String amount);

  /// No description provided for @impApplyOpening.
  ///
  /// In ru, this message translates to:
  /// **'Поправить остаток'**
  String get impApplyOpening;

  /// No description provided for @impOpeningsFixed.
  ///
  /// In ru, this message translates to:
  /// **'поправлен начальный остаток'**
  String get impOpeningsFixed;

  /// No description provided for @impOpeningFixed.
  ///
  /// In ru, this message translates to:
  /// **'Начальный остаток поправлен'**
  String get impOpeningFixed;

  /// No description provided for @impNewAccount.
  ///
  /// In ru, this message translates to:
  /// **'Новый счёт — создастся при импорте'**
  String get impNewAccount;

  /// No description provided for @impNewAccountHint.
  ///
  /// In ru, this message translates to:
  /// **'По последним 4 цифрам счёт найдётся сам в следующих выписках и уведомлениях банка.'**
  String get impNewAccountHint;

  /// No description provided for @impEditAccount.
  ///
  /// In ru, this message translates to:
  /// **'Изменить'**
  String get impEditAccount;

  /// No description provided for @impNoDigits.
  ///
  /// In ru, this message translates to:
  /// **'без цифр'**
  String get impNoDigits;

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

  /// No description provided for @skinQara.
  ///
  /// In ru, this message translates to:
  /// **'Қара'**
  String get skinQara;

  /// No description provided for @skinQaraHint.
  ///
  /// In ru, this message translates to:
  /// **'Чёрный и лайм: крупные цифры, кнопки-«таблетки». Всегда тёмный'**
  String get skinQaraHint;

  /// No description provided for @skinJanaJyl.
  ///
  /// In ru, this message translates to:
  /// **'Жаңа жыл'**
  String get skinJanaJyl;

  /// No description provided for @skinJanaJylHint.
  ///
  /// In ru, this message translates to:
  /// **'Ночное небо и золото: снег падает и копится на сумме'**
  String get skinJanaJylHint;

  /// No description provided for @skinTauelsizdik.
  ///
  /// In ru, this message translates to:
  /// **'Тәуелсіздік'**
  String get skinTauelsizdik;

  /// No description provided for @skinTauelsizdikHint.
  ///
  /// In ru, this message translates to:
  /// **'Небесно-голубой и золото: шаңырақ и личность дня с первых банкнот тенге'**
  String get skinTauelsizdikHint;

  /// No description provided for @skinFestive.
  ///
  /// In ru, this message translates to:
  /// **'Праздничные'**
  String get skinFestive;

  /// No description provided for @skinDarkOnly.
  ///
  /// In ru, this message translates to:
  /// **'Только тёмная'**
  String get skinDarkOnly;

  /// No description provided for @liveEffects.
  ///
  /// In ru, this message translates to:
  /// **'Живые эффекты'**
  String get liveEffects;

  /// No description provided for @liveEffectsHint.
  ///
  /// In ru, this message translates to:
  /// **'Снег, искры и экран «Записано». При «Уменьшить движение» всё замирает само'**
  String get liveEffectsHint;

  /// No description provided for @setCredits.
  ///
  /// In ru, this message translates to:
  /// **'Благодарности'**
  String get setCredits;

  /// No description provided for @setCreditsHint.
  ///
  /// In ru, this message translates to:
  /// **'Лицензии: шрифт Inter, картинки Fluent Emoji и пакеты'**
  String get setCreditsHint;

  /// No description provided for @festiveTauelsizdikTitle.
  ///
  /// In ru, this message translates to:
  /// **'35 лет Независимости'**
  String get festiveTauelsizdikTitle;

  /// No description provided for @festiveTauelsizdikBody.
  ///
  /// In ru, this message translates to:
  /// **'Включить праздничный стиль «Тәуелсіздік»? После праздника вернётся прежний.'**
  String get festiveTauelsizdikBody;

  /// No description provided for @festiveJanaJylTitle.
  ///
  /// In ru, this message translates to:
  /// **'Скоро Новый год'**
  String get festiveJanaJylTitle;

  /// No description provided for @festiveJanaJylBody.
  ///
  /// In ru, this message translates to:
  /// **'Включить стиль «Жаңа жыл» со снегом? После праздников вернётся прежний.'**
  String get festiveJanaJylBody;

  /// No description provided for @festiveTurnOn.
  ///
  /// In ru, this message translates to:
  /// **'Включить'**
  String get festiveTurnOn;

  /// No description provided for @festiveLater.
  ///
  /// In ru, this message translates to:
  /// **'Не сейчас'**
  String get festiveLater;

  /// No description provided for @savedTitle.
  ///
  /// In ru, this message translates to:
  /// **'Записано'**
  String get savedTitle;

  /// No description provided for @savedClose.
  ///
  /// In ru, this message translates to:
  /// **'Закрыть'**
  String get savedClose;

  /// No description provided for @snowShakeHint.
  ///
  /// In ru, this message translates to:
  /// **'Нажмите, чтобы стряхнуть снег'**
  String get snowShakeHint;

  /// No description provided for @qaraAddExpense.
  ///
  /// In ru, this message translates to:
  /// **'Записать трату'**
  String get qaraAddExpense;

  /// «−12 %» — траты против темпа на сегодня
  ///
  /// In ru, this message translates to:
  /// **'{percent} к темпу'**
  String qaraPacePercent(String percent);

  /// No description provided for @garlandLabel.
  ///
  /// In ru, this message translates to:
  /// **'Гирлянда дней месяца: горят прошедшие дни, красные — траты выше темпа дня'**
  String get garlandLabel;

  /// Сколько лет Независимости: «35 жыл»
  ///
  /// In ru, this message translates to:
  /// **'{years} жыл'**
  String independenceYears(int years);

  /// No description provided for @personOfDay.
  ///
  /// In ru, this message translates to:
  /// **'Личность дня'**
  String get personOfDay;

  /// No description provided for @personBanknote.
  ///
  /// In ru, this message translates to:
  /// **'{amount} · банкнота 1993 года'**
  String personBanknote(String amount);

  /// No description provided for @personPrev.
  ///
  /// In ru, this message translates to:
  /// **'Предыдущая личность'**
  String get personPrev;

  /// No description provided for @personNext.
  ///
  /// In ru, this message translates to:
  /// **'Следующая личность'**
  String get personNext;

  /// No description provided for @person1Name.
  ///
  /// In ru, this message translates to:
  /// **'Аль-Фараби'**
  String get person1Name;

  /// No description provided for @person1Years.
  ///
  /// In ru, this message translates to:
  /// **'ок. 870–950'**
  String get person1Years;

  /// No description provided for @person1Role.
  ///
  /// In ru, this message translates to:
  /// **'философ, учёный'**
  String get person1Role;

  /// No description provided for @person1Fact.
  ///
  /// In ru, this message translates to:
  /// **'Его называли «Вторым учителем» — после Аристотеля. Родился в Отраре на Сырдарье.'**
  String get person1Fact;

  /// No description provided for @person2Name.
  ///
  /// In ru, this message translates to:
  /// **'Суюнбай Аронулы'**
  String get person2Name;

  /// No description provided for @person2Years.
  ///
  /// In ru, this message translates to:
  /// **'1815–1898'**
  String get person2Years;

  /// No description provided for @person2Role.
  ///
  /// In ru, this message translates to:
  /// **'акын, импровизатор'**
  String get person2Role;

  /// No description provided for @person2Fact.
  ///
  /// In ru, this message translates to:
  /// **'Мастер айтыса. Джамбул Джабаев называл его своим учителем.'**
  String get person2Fact;

  /// No description provided for @person3Name.
  ///
  /// In ru, this message translates to:
  /// **'Курмангазы Сагырбайулы'**
  String get person3Name;

  /// No description provided for @person3Years.
  ///
  /// In ru, this message translates to:
  /// **'XIX век'**
  String get person3Years;

  /// No description provided for @person3Role.
  ///
  /// In ru, this message translates to:
  /// **'композитор, домбрист'**
  String get person3Role;

  /// No description provided for @person3Fact.
  ///
  /// In ru, this message translates to:
  /// **'Автор кюя «Сарыарқа». Его имя носит Казахская национальная консерватория.'**
  String get person3Fact;

  /// No description provided for @person4Name.
  ///
  /// In ru, this message translates to:
  /// **'Шокан Валиханов'**
  String get person4Name;

  /// No description provided for @person4Years.
  ///
  /// In ru, this message translates to:
  /// **'1835–1865'**
  String get person4Years;

  /// No description provided for @person4Role.
  ///
  /// In ru, this message translates to:
  /// **'учёный, путешественник'**
  String get person4Role;

  /// No description provided for @person4Fact.
  ///
  /// In ru, this message translates to:
  /// **'В 1858–1859 годах под видом купца побывал в Кашгаре и описал его.'**
  String get person4Fact;

  /// No description provided for @person5Name.
  ///
  /// In ru, this message translates to:
  /// **'Абай Кунанбаев'**
  String get person5Name;

  /// No description provided for @person5Years.
  ///
  /// In ru, this message translates to:
  /// **'1845–1904'**
  String get person5Years;

  /// No description provided for @person5Role.
  ///
  /// In ru, this message translates to:
  /// **'поэт, мыслитель'**
  String get person5Role;

  /// No description provided for @person5Fact.
  ///
  /// In ru, this message translates to:
  /// **'Автор «Слов назидания» — «Қара сөз». Переводил на казахский Пушкина и Лермонтова.'**
  String get person5Fact;

  /// No description provided for @person6Name.
  ///
  /// In ru, this message translates to:
  /// **'Абулхаир-хан'**
  String get person6Name;

  /// No description provided for @person6Years.
  ///
  /// In ru, this message translates to:
  /// **'1693–1748'**
  String get person6Years;

  /// No description provided for @person6Role.
  ///
  /// In ru, this message translates to:
  /// **'хан Младшего жуза'**
  String get person6Role;

  /// No description provided for @person6Fact.
  ///
  /// In ru, this message translates to:
  /// **'Один из предводителей казахского войска в войнах с джунгарами. В 1731 году принял российское подданство.'**
  String get person6Fact;

  /// No description provided for @person7Name.
  ///
  /// In ru, this message translates to:
  /// **'Абылай-хан'**
  String get person7Name;

  /// No description provided for @person7Years.
  ///
  /// In ru, this message translates to:
  /// **'1711–1781'**
  String get person7Years;

  /// No description provided for @person7Role.
  ///
  /// In ru, this message translates to:
  /// **'хан трёх жузов'**
  String get person7Role;

  /// No description provided for @person7Fact.
  ///
  /// In ru, this message translates to:
  /// **'В 1771 году в Туркестане провозглашён ханом трёх жузов.'**
  String get person7Fact;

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

  /// No description provided for @npOriginHalykPush.
  ///
  /// In ru, this message translates to:
  /// **'пуш Halyk'**
  String get npOriginHalykPush;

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
  /// **'Карта Kaspi Gold, Freedom или Halyk в Wallet'**
  String get wzNeedCard;

  /// No description provided for @wzNeedTime.
  ///
  /// In ru, this message translates to:
  /// **'Пара минут на настройку «Быстрых команд»'**
  String get wzNeedTime;

  /// No description provided for @wzNeedNote.
  ///
  /// In ru, this message translates to:
  /// **'Kaspi QR, переводы и онлайн-покупки «Wallet» не видит — их ловят только пуши банка (iOS 27).'**
  String get wzNeedNote;

  /// No description provided for @wzWalletTitle.
  ///
  /// In ru, this message translates to:
  /// **'Выберите «Wallet»'**
  String get wzWalletTitle;

  /// No description provided for @wzWalletBody.
  ///
  /// In ru, this message translates to:
  /// **'«Быстрые команды» → «Автоматизация» → «+». Затем отметьте карты Kaspi Gold, Freedom и Halyk.'**
  String get wzWalletBody;

  /// No description provided for @wzPathAutomation.
  ///
  /// In ru, this message translates to:
  /// **'Откройте «Быстрые команды» → «Автоматизация» → «+»'**
  String get wzPathAutomation;

  /// No description provided for @wzPathWallet.
  ///
  /// In ru, this message translates to:
  /// **'Выберите «Wallet»'**
  String get wzPathWallet;

  /// No description provided for @wzPathCards.
  ///
  /// In ru, this message translates to:
  /// **'Отметьте карты Kaspi Gold, Freedom и Halyk'**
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
  /// **'Wallet'**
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
  /// **'iOS 27: пуши Kaspi, Freedom и Halyk'**
  String get wzIos27Title;

  /// No description provided for @wzIos27Body.
  ///
  /// In ru, this message translates to:
  /// **'Ещё одна автоматизация: «Уведомление» → приложения Kaspi.kz, Freedom и Halyk → действие «Записать пуш банка в Aqsha». Так запишутся QR и переводы.'**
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
  /// **'Архив прячет счёт, ничего не удаляя: его не будет в списке счетов и при выборе счёта, а операции и остаток останутся в истории и отчётах. Удобно для закрытой карты. Вернуть — «Счета → Архив».'**
  String get accArchiveHint;

  /// No description provided for @ok.
  ///
  /// In ru, this message translates to:
  /// **'ОК'**
  String get ok;

  /// No description provided for @accDelete.
  ///
  /// In ru, this message translates to:
  /// **'Удалить счёт'**
  String get accDelete;

  /// No description provided for @accDeleteTitle.
  ///
  /// In ru, this message translates to:
  /// **'Удалить счёт «{name}»?'**
  String accDeleteTitle(String name);

  /// No description provided for @accDeleteEntries.
  ///
  /// In ru, this message translates to:
  /// **'Удалятся его операции: {count}.'**
  String accDeleteEntries(int count);

  /// No description provided for @accDeleteNoEntries.
  ///
  /// In ru, this message translates to:
  /// **'Операций у счёта нет.'**
  String get accDeleteNoEntries;

  /// No description provided for @accDeleteTransfers.
  ///
  /// In ru, this message translates to:
  /// **'Переводы с другими счетами ({count}) останутся у них обычными расходами и доходами — их остатки не изменятся.'**
  String accDeleteTransfers(int count);

  /// No description provided for @accDeletePayments.
  ///
  /// In ru, this message translates to:
  /// **'Регулярные платежи ({count}) перейдут на счёт «{name}».'**
  String accDeletePayments(int count, String name);

  /// No description provided for @accDeleteWarning.
  ///
  /// In ru, this message translates to:
  /// **'Отменить нельзя. Если операции нужны в истории — лучше «В архив».'**
  String get accDeleteWarning;

  /// No description provided for @accDeleteLast.
  ///
  /// In ru, this message translates to:
  /// **'Единственный счёт удалить нельзя — сначала добавьте другой.'**
  String get accDeleteLast;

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

  /// No description provided for @txAllAccounts.
  ///
  /// In ru, this message translates to:
  /// **'Все счета'**
  String get txAllAccounts;

  /// No description provided for @txAccountBalance.
  ///
  /// In ru, this message translates to:
  /// **'Остаток {amount}'**
  String txAccountBalance(String amount);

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

  /// No description provided for @payTitle.
  ///
  /// In ru, this message translates to:
  /// **'Платежи'**
  String get payTitle;

  /// No description provided for @paySettingsTitle.
  ///
  /// In ru, this message translates to:
  /// **'Обязательные платежи'**
  String get paySettingsTitle;

  /// No description provided for @payLeftThisMonth.
  ///
  /// In ru, this message translates to:
  /// **'Осталось оплатить в этом месяце'**
  String get payLeftThisMonth;

  /// No description provided for @payPaidOfCount.
  ///
  /// In ru, this message translates to:
  /// **'оплачено {paid} из {total}'**
  String payPaidOfCount(int paid, int total);

  /// No description provided for @payTotalMonth.
  ///
  /// In ru, this message translates to:
  /// **'всего {amount}'**
  String payTotalMonth(String amount);

  /// No description provided for @paySoon.
  ///
  /// In ru, this message translates to:
  /// **'Скоро'**
  String get paySoon;

  /// No description provided for @payPaidThisMonth.
  ///
  /// In ru, this message translates to:
  /// **'Оплачено в этом месяце'**
  String get payPaidThisMonth;

  /// No description provided for @payAll.
  ///
  /// In ru, this message translates to:
  /// **'Все платежи'**
  String get payAll;

  /// No description provided for @payArchive.
  ///
  /// In ru, this message translates to:
  /// **'Архив'**
  String get payArchive;

  /// No description provided for @payEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Добавьте рассрочки, кредиты, подписки и коммуналку — напомним заранее и посчитаем, сколько свободно до зарплаты.'**
  String get payEmpty;

  /// No description provided for @payAdd.
  ///
  /// In ru, this message translates to:
  /// **'Добавить платёж'**
  String get payAdd;

  /// No description provided for @payPay.
  ///
  /// In ru, this message translates to:
  /// **'Оплатить'**
  String get payPay;

  /// No description provided for @payPaidToast.
  ///
  /// In ru, this message translates to:
  /// **'Оплачено: {name}'**
  String payPaidToast(String name);

  /// No description provided for @payMatch.
  ///
  /// In ru, this message translates to:
  /// **'Нашли трату {title} · {date}'**
  String payMatch(String title, String date);

  /// No description provided for @payMatchConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Это она'**
  String get payMatchConfirm;

  /// No description provided for @payStatusPaid.
  ///
  /// In ru, this message translates to:
  /// **'оплачено'**
  String get payStatusPaid;

  /// No description provided for @payStatusOverdue.
  ///
  /// In ru, this message translates to:
  /// **'просрочено'**
  String get payStatusOverdue;

  /// No description provided for @payStatusToday.
  ///
  /// In ru, this message translates to:
  /// **'сегодня'**
  String get payStatusToday;

  /// No description provided for @payStatusInDays.
  ///
  /// In ru, this message translates to:
  /// **'через {days, plural, one{{days} день} few{{days} дня} many{{days} дней} other{{days} дня}}'**
  String payStatusInDays(int days);

  /// No description provided for @payProgress.
  ///
  /// In ru, this message translates to:
  /// **'{paid} из {total}'**
  String payProgress(int paid, int total);

  /// No description provided for @payNumberOf.
  ///
  /// In ru, this message translates to:
  /// **'{number}-й из {total}'**
  String payNumberOf(int number, int total);

  /// No description provided for @payFinished.
  ///
  /// In ru, this message translates to:
  /// **'погашено'**
  String get payFinished;

  /// No description provided for @payMonthly.
  ///
  /// In ru, this message translates to:
  /// **'каждое {day}-е'**
  String payMonthly(int day);

  /// No description provided for @payWeekly.
  ///
  /// In ru, this message translates to:
  /// **'каждую неделю, {weekday}'**
  String payWeekly(String weekday);

  /// No description provided for @payYearly.
  ///
  /// In ru, this message translates to:
  /// **'каждый год, {date}'**
  String payYearly(String date);

  /// No description provided for @payNew.
  ///
  /// In ru, this message translates to:
  /// **'Новый платёж'**
  String get payNew;

  /// No description provided for @payEdit.
  ///
  /// In ru, this message translates to:
  /// **'Платёж'**
  String get payEdit;

  /// No description provided for @payKind.
  ///
  /// In ru, this message translates to:
  /// **'Вид'**
  String get payKind;

  /// No description provided for @payKindInstallment.
  ///
  /// In ru, this message translates to:
  /// **'Рассрочка'**
  String get payKindInstallment;

  /// No description provided for @payKindLoan.
  ///
  /// In ru, this message translates to:
  /// **'Кредит'**
  String get payKindLoan;

  /// No description provided for @payKindSubscription.
  ///
  /// In ru, this message translates to:
  /// **'Подписка'**
  String get payKindSubscription;

  /// No description provided for @payKindUtility.
  ///
  /// In ru, this message translates to:
  /// **'Коммуналка'**
  String get payKindUtility;

  /// No description provided for @payKindOther.
  ///
  /// In ru, this message translates to:
  /// **'Другое'**
  String get payKindOther;

  /// No description provided for @payName.
  ///
  /// In ru, this message translates to:
  /// **'Название'**
  String get payName;

  /// No description provided for @payNameHint.
  ///
  /// In ru, this message translates to:
  /// **'Например, iPhone 15 · Kaspi'**
  String get payNameHint;

  /// No description provided for @payAmount.
  ///
  /// In ru, this message translates to:
  /// **'Сумма, ₸'**
  String get payAmount;

  /// No description provided for @payAccount.
  ///
  /// In ru, this message translates to:
  /// **'Счёт'**
  String get payAccount;

  /// No description provided for @payCategory.
  ///
  /// In ru, this message translates to:
  /// **'Категория'**
  String get payCategory;

  /// No description provided for @payNoCategory.
  ///
  /// In ru, this message translates to:
  /// **'Без категории'**
  String get payNoCategory;

  /// No description provided for @paySchedule.
  ///
  /// In ru, this message translates to:
  /// **'Когда платить'**
  String get paySchedule;

  /// No description provided for @payFrequencyMonthly.
  ///
  /// In ru, this message translates to:
  /// **'Каждый месяц'**
  String get payFrequencyMonthly;

  /// No description provided for @payFrequencyWeekly.
  ///
  /// In ru, this message translates to:
  /// **'Каждую неделю'**
  String get payFrequencyWeekly;

  /// No description provided for @payFrequencyYearly.
  ///
  /// In ru, this message translates to:
  /// **'Каждый год'**
  String get payFrequencyYearly;

  /// No description provided for @payDayOfMonth.
  ///
  /// In ru, this message translates to:
  /// **'День месяца'**
  String get payDayOfMonth;

  /// No description provided for @payWeekday.
  ///
  /// In ru, this message translates to:
  /// **'День недели'**
  String get payWeekday;

  /// No description provided for @payDate.
  ///
  /// In ru, this message translates to:
  /// **'Дата'**
  String get payDate;

  /// No description provided for @payStart.
  ///
  /// In ru, this message translates to:
  /// **'Учитывать с'**
  String get payStart;

  /// No description provided for @payCount.
  ///
  /// In ru, this message translates to:
  /// **'Сколько платежей'**
  String get payCount;

  /// No description provided for @payPaidBefore.
  ///
  /// In ru, this message translates to:
  /// **'Уже оплачено'**
  String get payPaidBefore;

  /// No description provided for @payRemainingSum.
  ///
  /// In ru, this message translates to:
  /// **'осталось {amount}'**
  String payRemainingSum(String amount);

  /// No description provided for @payReminder.
  ///
  /// In ru, this message translates to:
  /// **'Напомнить'**
  String get payReminder;

  /// No description provided for @payReminderOff.
  ///
  /// In ru, this message translates to:
  /// **'Не напоминать'**
  String get payReminderOff;

  /// No description provided for @payReminderSameDay.
  ///
  /// In ru, this message translates to:
  /// **'В день платежа'**
  String get payReminderSameDay;

  /// No description provided for @payReminderDayBefore.
  ///
  /// In ru, this message translates to:
  /// **'За 1 день'**
  String get payReminderDayBefore;

  /// No description provided for @payReminderThreeDays.
  ///
  /// In ru, this message translates to:
  /// **'За 3 дня'**
  String get payReminderThreeDays;

  /// No description provided for @payReminderHint.
  ///
  /// In ru, this message translates to:
  /// **'в 10:00 · пуш на телефоне'**
  String get payReminderHint;

  /// No description provided for @payLastDate.
  ///
  /// In ru, this message translates to:
  /// **'Последний платёж — {date}'**
  String payLastDate(String date);

  /// No description provided for @payNextDate.
  ///
  /// In ru, this message translates to:
  /// **'Ближайший платёж — {date}'**
  String payNextDate(String date);

  /// No description provided for @payEnterName.
  ///
  /// In ru, this message translates to:
  /// **'Введите название'**
  String get payEnterName;

  /// No description provided for @payEnterAmount.
  ///
  /// In ru, this message translates to:
  /// **'Введите сумму больше нуля'**
  String get payEnterAmount;

  /// No description provided for @payNeedAccount.
  ///
  /// In ru, this message translates to:
  /// **'Сначала добавьте счёт'**
  String get payNeedAccount;

  /// No description provided for @payArchiveHint.
  ///
  /// In ru, this message translates to:
  /// **'Платёж пропадёт из списка и напоминаний; отметки и операции останутся.'**
  String get payArchiveHint;

  /// No description provided for @payArchived.
  ///
  /// In ru, this message translates to:
  /// **'Платёж в архиве'**
  String get payArchived;

  /// No description provided for @payNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Платёж не найден'**
  String get payNotFound;

  /// No description provided for @payNotifTitle.
  ///
  /// In ru, this message translates to:
  /// **'Напоминания о платежах'**
  String get payNotifTitle;

  /// No description provided for @payNotifBody.
  ///
  /// In ru, this message translates to:
  /// **'Aqsha пришлёт пуш в 10:00 — в день платежа или заранее. Сейчас телефон спросит разрешение на уведомления.'**
  String get payNotifBody;

  /// No description provided for @payNotifAllow.
  ///
  /// In ru, this message translates to:
  /// **'Разрешить'**
  String get payNotifAllow;

  /// No description provided for @payNotifLater.
  ///
  /// In ru, this message translates to:
  /// **'Не сейчас'**
  String get payNotifLater;

  /// No description provided for @payNotifDenied.
  ///
  /// In ru, this message translates to:
  /// **'Уведомления выключены — включите их для Aqsha в настройках телефона.'**
  String get payNotifDenied;

  /// No description provided for @payRemindToday.
  ///
  /// In ru, this message translates to:
  /// **'Сегодня: {name} — {amount}'**
  String payRemindToday(String name, String amount);

  /// No description provided for @payRemindTomorrow.
  ///
  /// In ru, this message translates to:
  /// **'Завтра: {name} — {amount}'**
  String payRemindTomorrow(String name, String amount);

  /// No description provided for @payRemindInDays.
  ///
  /// In ru, this message translates to:
  /// **'Через {days, plural, one{{days} день} few{{days} дня} many{{days} дней} other{{days} дня}}: {name} — {amount}'**
  String payRemindInDays(int days, String name, String amount);

  /// No description provided for @payRemindBody.
  ///
  /// In ru, this message translates to:
  /// **'Нажмите, чтобы открыть платежи'**
  String get payRemindBody;

  /// No description provided for @payRemindChannel.
  ///
  /// In ru, this message translates to:
  /// **'Напоминания о платежах'**
  String get payRemindChannel;

  /// No description provided for @payDayPayments.
  ///
  /// In ru, this message translates to:
  /// **'Платежи по графику'**
  String get payDayPayments;

  /// No description provided for @freeUntilPayday.
  ///
  /// In ru, this message translates to:
  /// **'Свободно до зарплаты · {date}'**
  String freeUntilPayday(String date);

  /// No description provided for @freePerDay.
  ///
  /// In ru, this message translates to:
  /// **'≈ {amount} в день · {days, plural, one{{days} день} few{{days} дня} many{{days} дней} other{{days} дня}}'**
  String freePerDay(String amount, int days);

  /// No description provided for @freeOnAccounts.
  ///
  /// In ru, this message translates to:
  /// **'На счетах'**
  String get freeOnAccounts;

  /// No description provided for @freePaymentsUntil.
  ///
  /// In ru, this message translates to:
  /// **'Платежи до {day}-го'**
  String freePaymentsUntil(int day);

  /// No description provided for @freeUpcoming.
  ///
  /// In ru, this message translates to:
  /// **'Ближайшие платежи'**
  String get freeUpcoming;

  /// No description provided for @freeAll.
  ///
  /// In ru, this message translates to:
  /// **'Все'**
  String get freeAll;

  /// No description provided for @freeNoPayments.
  ///
  /// In ru, this message translates to:
  /// **'Добавьте обязательные платежи — вычтем их заранее'**
  String get freeNoPayments;

  /// No description provided for @setPayday.
  ///
  /// In ru, this message translates to:
  /// **'День зарплаты'**
  String get setPayday;

  /// No description provided for @setPaydayAuto.
  ///
  /// In ru, this message translates to:
  /// **'{day}-е · по доходам'**
  String setPaydayAuto(int day);

  /// No description provided for @setPaydayManual.
  ///
  /// In ru, this message translates to:
  /// **'{day}-е'**
  String setPaydayManual(int day);

  /// No description provided for @paydayAuto.
  ///
  /// In ru, this message translates to:
  /// **'Угадывать по доходам'**
  String get paydayAuto;

  /// No description provided for @paydayAutoHint.
  ///
  /// In ru, this message translates to:
  /// **'День самого крупного дохода за 3 месяца'**
  String get paydayAutoHint;

  /// No description provided for @lockSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Данные под защитой'**
  String get lockSubtitle;

  /// No description provided for @lockOpenFaceId.
  ///
  /// In ru, this message translates to:
  /// **'Открыть с Face ID'**
  String get lockOpenFaceId;

  /// No description provided for @lockOpenTouchId.
  ///
  /// In ru, this message translates to:
  /// **'Открыть с Touch ID'**
  String get lockOpenTouchId;

  /// No description provided for @lockOpen.
  ///
  /// In ru, this message translates to:
  /// **'Разблокировать'**
  String get lockOpen;

  /// No description provided for @lockLookAtScreen.
  ///
  /// In ru, this message translates to:
  /// **'Смотрите на экран…'**
  String get lockLookAtScreen;

  /// No description provided for @lockConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Подтвердите, что это вы'**
  String get lockConfirm;

  /// No description provided for @lockFootPasscode.
  ///
  /// In ru, this message translates to:
  /// **'Своего PIN нет — подойдёт и код телефона.'**
  String get lockFootPasscode;

  /// No description provided for @lockFootWhen.
  ///
  /// In ru, this message translates to:
  /// **'Блокируется при запуске и через 1 мин в фоне.'**
  String get lockFootWhen;

  /// No description provided for @lockReason.
  ///
  /// In ru, this message translates to:
  /// **'Откройте Aqsha'**
  String get lockReason;

  /// No description provided for @lockEnableReason.
  ///
  /// In ru, this message translates to:
  /// **'Подтвердите, чтобы включить блокировку'**
  String get lockEnableReason;

  /// No description provided for @setSecurity.
  ///
  /// In ru, this message translates to:
  /// **'Безопасность'**
  String get setSecurity;

  /// No description provided for @setAppLock.
  ///
  /// In ru, this message translates to:
  /// **'Блокировка приложения'**
  String get setAppLock;

  /// No description provided for @setAppLockFaceId.
  ///
  /// In ru, this message translates to:
  /// **'Face ID или код телефона'**
  String get setAppLockFaceId;

  /// No description provided for @setAppLockTouchId.
  ///
  /// In ru, this message translates to:
  /// **'Touch ID или код телефона'**
  String get setAppLockTouchId;

  /// No description provided for @setAppLockOther.
  ///
  /// In ru, this message translates to:
  /// **'Отпечаток, лицо или код телефона'**
  String get setAppLockOther;

  /// No description provided for @setAppLockUnavailable.
  ///
  /// In ru, this message translates to:
  /// **'На телефоне нет ни биометрии, ни кода блокировки — включите их в настройках телефона.'**
  String get setAppLockUnavailable;

  /// No description provided for @setAppLockFailed.
  ///
  /// In ru, this message translates to:
  /// **'Проверка не прошла — блокировка не включена.'**
  String get setAppLockFailed;

  /// No description provided for @setData.
  ///
  /// In ru, this message translates to:
  /// **'Данные'**
  String get setData;

  /// No description provided for @setDataHint.
  ///
  /// In ru, this message translates to:
  /// **'Экспорт и импорт Excel и CSV, резервная копия'**
  String get setDataHint;

  /// No description provided for @dataExportTitle.
  ///
  /// In ru, this message translates to:
  /// **'Экспорт'**
  String get dataExportTitle;

  /// No description provided for @dataExportHint.
  ///
  /// In ru, this message translates to:
  /// **'Расходы, доходы и переводы — отдельными листами; счета, категории, бюджеты, платежи'**
  String get dataExportHint;

  /// No description provided for @dataExportHintCsv.
  ///
  /// In ru, this message translates to:
  /// **'Только операции · UTF-8, разделитель «;»'**
  String get dataExportHintCsv;

  /// No description provided for @dataExportSave.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get dataExportSave;

  /// No description provided for @dataExportShare.
  ///
  /// In ru, this message translates to:
  /// **'Поделиться'**
  String get dataExportShare;

  /// No description provided for @dataPeriodTitle.
  ///
  /// In ru, this message translates to:
  /// **'Период выгрузки'**
  String get dataPeriodTitle;

  /// No description provided for @dataPeriodThisYear.
  ///
  /// In ru, this message translates to:
  /// **'Этот год'**
  String get dataPeriodThisYear;

  /// No description provided for @dataPeriodLastYear.
  ///
  /// In ru, this message translates to:
  /// **'Прошлый год'**
  String get dataPeriodLastYear;

  /// No description provided for @dataPeriodAll.
  ///
  /// In ru, this message translates to:
  /// **'Всё время'**
  String get dataPeriodAll;

  /// No description provided for @dataPeriodCustom.
  ///
  /// In ru, this message translates to:
  /// **'Свой период'**
  String get dataPeriodCustom;

  /// No description provided for @dataPeriodYear.
  ///
  /// In ru, this message translates to:
  /// **'{year} год'**
  String dataPeriodYear(int year);

  /// No description provided for @dataExported.
  ///
  /// In ru, this message translates to:
  /// **'Сохранено записей: {count}'**
  String dataExported(int count);

  /// No description provided for @dataExportEmpty.
  ///
  /// In ru, this message translates to:
  /// **'За этот период операций нет'**
  String get dataExportEmpty;

  /// No description provided for @dataExportFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить файл'**
  String get dataExportFailed;

  /// No description provided for @dataImportTitle.
  ///
  /// In ru, this message translates to:
  /// **'Импорт'**
  String get dataImportTitle;

  /// No description provided for @dataImportHint.
  ///
  /// In ru, this message translates to:
  /// **'из Excel, CSV, PDF-выписки банка и других приложений'**
  String get dataImportHint;

  /// No description provided for @dataImportPick.
  ///
  /// In ru, this message translates to:
  /// **'Выбрать файл'**
  String get dataImportPick;

  /// No description provided for @dataBackupHint.
  ///
  /// In ru, this message translates to:
  /// **'Все данные в одном файле (.json)'**
  String get dataBackupHint;

  /// No description provided for @csvDate.
  ///
  /// In ru, this message translates to:
  /// **'Дата'**
  String get csvDate;

  /// No description provided for @csvTime.
  ///
  /// In ru, this message translates to:
  /// **'Время'**
  String get csvTime;

  /// No description provided for @csvType.
  ///
  /// In ru, this message translates to:
  /// **'Тип'**
  String get csvType;

  /// No description provided for @csvAmount.
  ///
  /// In ru, this message translates to:
  /// **'Сумма'**
  String get csvAmount;

  /// No description provided for @csvCurrency.
  ///
  /// In ru, this message translates to:
  /// **'Валюта'**
  String get csvCurrency;

  /// No description provided for @csvAccount.
  ///
  /// In ru, this message translates to:
  /// **'Счёт'**
  String get csvAccount;

  /// No description provided for @csvTransferAccount.
  ///
  /// In ru, this message translates to:
  /// **'Счёт получателя'**
  String get csvTransferAccount;

  /// No description provided for @csvCategory.
  ///
  /// In ru, this message translates to:
  /// **'Категория'**
  String get csvCategory;

  /// No description provided for @csvNote.
  ///
  /// In ru, this message translates to:
  /// **'Заметка'**
  String get csvNote;

  /// No description provided for @csvMerchant.
  ///
  /// In ru, this message translates to:
  /// **'Место'**
  String get csvMerchant;

  /// No description provided for @csvSource.
  ///
  /// In ru, this message translates to:
  /// **'Источник'**
  String get csvSource;

  /// No description provided for @csvSkipField.
  ///
  /// In ru, this message translates to:
  /// **'Не импортировать'**
  String get csvSkipField;

  /// No description provided for @csvImpHint.
  ///
  /// In ru, this message translates to:
  /// **'Подойдёт файл Excel (.xlsx) или CSV из Aqsha, Monefy и других приложений — нужны хотя бы дата и сумма. PDF-выписку Kaspi, Halyk или Freedom тоже можно выбрать — её откроет импорт выписки.'**
  String get csvImpHint;

  /// No description provided for @csvImpUnreadable.
  ///
  /// In ru, this message translates to:
  /// **'Не получилось прочитать таблицу. Нужен файл Excel (.xlsx) или CSV с заголовками колонок.'**
  String get csvImpUnreadable;

  /// No description provided for @csvImpNoAccount.
  ///
  /// In ru, this message translates to:
  /// **'Сначала добавьте счёт'**
  String get csvImpNoAccount;

  /// No description provided for @csvImpColumn.
  ///
  /// In ru, this message translates to:
  /// **'Колонка'**
  String get csvImpColumn;

  /// No description provided for @csvImpField.
  ///
  /// In ru, this message translates to:
  /// **'Поле Aqsha'**
  String get csvImpField;

  /// No description provided for @csvImpColumns.
  ///
  /// In ru, this message translates to:
  /// **'Колонки'**
  String get csvImpColumns;

  /// No description provided for @csvImpDefaultAccount.
  ///
  /// In ru, this message translates to:
  /// **'Счёт по умолчанию'**
  String get csvImpDefaultAccount;

  /// No description provided for @csvImpPreview.
  ///
  /// In ru, this message translates to:
  /// **'Что получится'**
  String get csvImpPreview;

  /// No description provided for @csvImpRows.
  ///
  /// In ru, this message translates to:
  /// **'Строк в файле: {count}'**
  String csvImpRows(int count);

  /// No description provided for @csvImpNeedFields.
  ///
  /// In ru, this message translates to:
  /// **'Выберите колонки с датой и суммой'**
  String get csvImpNeedFields;

  /// No description provided for @csvImpRun.
  ///
  /// In ru, this message translates to:
  /// **'Импортировать {count, plural, one{{count} запись} few{{count} записи} many{{count} записей} other{{count} записи}}'**
  String csvImpRun(int count);

  /// No description provided for @csvImpNothing.
  ///
  /// In ru, this message translates to:
  /// **'Нечего импортировать'**
  String get csvImpNothing;

  /// No description provided for @csvImpSkipNoDate.
  ///
  /// In ru, this message translates to:
  /// **'без даты: {count}'**
  String csvImpSkipNoDate(int count);

  /// No description provided for @csvImpSkipNoAmount.
  ///
  /// In ru, this message translates to:
  /// **'без суммы: {count}'**
  String csvImpSkipNoAmount(int count);

  /// No description provided for @csvImpSkipNoTransfer.
  ///
  /// In ru, this message translates to:
  /// **'перевод без счёта получателя: {count}'**
  String csvImpSkipNoTransfer(int count);

  /// No description provided for @csvImpSkipDuplicate.
  ///
  /// In ru, this message translates to:
  /// **'уже есть в Aqsha: {count}'**
  String csvImpSkipDuplicate(int count);

  /// No description provided for @csvImpSkipped.
  ///
  /// In ru, this message translates to:
  /// **'Пропустим: {reasons}'**
  String csvImpSkipped(String reasons);

  /// No description provided for @csvImpNewCategories.
  ///
  /// In ru, this message translates to:
  /// **'Будут созданы категории: {names}'**
  String csvImpNewCategories(String names);

  /// No description provided for @csvImpCp1251.
  ///
  /// In ru, this message translates to:
  /// **'Файл в кодировке Windows-1251 — если пропали казахские буквы, сохраните его в UTF-8.'**
  String get csvImpCp1251;

  /// No description provided for @csvPresetGeneric.
  ///
  /// In ru, this message translates to:
  /// **'CSV'**
  String get csvPresetGeneric;

  /// No description provided for @impXlsLegacy.
  ///
  /// In ru, this message translates to:
  /// **'Это старый формат .xls. Откройте файл в Excel и сохраните как .xlsx.'**
  String get impXlsLegacy;

  /// No description provided for @impXlsxEncrypted.
  ///
  /// In ru, this message translates to:
  /// **'Файл защищён паролем. Снимите пароль в Excel и сохраните заново.'**
  String get impXlsxEncrypted;

  /// No description provided for @impXlsxTooLarge.
  ///
  /// In ru, this message translates to:
  /// **'Файл слишком большой: можно до 20 МБ и 100 000 строк.'**
  String get impXlsxTooLarge;

  /// No description provided for @impNewAccounts.
  ///
  /// In ru, this message translates to:
  /// **'Будут созданы счета: {names}'**
  String impNewAccounts(String names);

  /// No description provided for @impPeriodWarning.
  ///
  /// In ru, this message translates to:
  /// **'Файл не за всё время — на новом телефоне балансы счетов не сойдутся. Для переезда выгрузите «Всё время».'**
  String get impPeriodWarning;

  /// No description provided for @xlsxSheetOperations.
  ///
  /// In ru, this message translates to:
  /// **'Операции'**
  String get xlsxSheetOperations;

  /// No description provided for @xlsxSheetExpenses.
  ///
  /// In ru, this message translates to:
  /// **'Расходы'**
  String get xlsxSheetExpenses;

  /// No description provided for @xlsxSheetIncomes.
  ///
  /// In ru, this message translates to:
  /// **'Доходы'**
  String get xlsxSheetIncomes;

  /// No description provided for @xlsxSheetTransfers.
  ///
  /// In ru, this message translates to:
  /// **'Переводы'**
  String get xlsxSheetTransfers;

  /// No description provided for @xlsxSheetAccounts.
  ///
  /// In ru, this message translates to:
  /// **'Счета'**
  String get xlsxSheetAccounts;

  /// No description provided for @xlsxSheetCategories.
  ///
  /// In ru, this message translates to:
  /// **'Категории'**
  String get xlsxSheetCategories;

  /// No description provided for @xlsxSheetBudgets.
  ///
  /// In ru, this message translates to:
  /// **'Бюджеты'**
  String get xlsxSheetBudgets;

  /// No description provided for @xlsxSheetPayments.
  ///
  /// In ru, this message translates to:
  /// **'Платежи'**
  String get xlsxSheetPayments;

  /// No description provided for @xlsxName.
  ///
  /// In ru, this message translates to:
  /// **'Название'**
  String get xlsxName;

  /// No description provided for @xlsxInitialBalance.
  ///
  /// In ru, this message translates to:
  /// **'Начальный остаток'**
  String get xlsxInitialBalance;

  /// No description provided for @xlsxBalance.
  ///
  /// In ru, this message translates to:
  /// **'Баланс'**
  String get xlsxBalance;

  /// No description provided for @xlsxArchived.
  ///
  /// In ru, this message translates to:
  /// **'В архиве'**
  String get xlsxArchived;

  /// No description provided for @xlsxNameKk.
  ///
  /// In ru, this message translates to:
  /// **'Название (kk)'**
  String get xlsxNameKk;

  /// No description provided for @xlsxNameRu.
  ///
  /// In ru, this message translates to:
  /// **'Название (ru)'**
  String get xlsxNameRu;

  /// No description provided for @xlsxIcon.
  ///
  /// In ru, this message translates to:
  /// **'Значок (код)'**
  String get xlsxIcon;

  /// No description provided for @xlsxColor.
  ///
  /// In ru, this message translates to:
  /// **'Цвет'**
  String get xlsxColor;

  /// No description provided for @xlsxPeriod.
  ///
  /// In ru, this message translates to:
  /// **'Период'**
  String get xlsxPeriod;

  /// No description provided for @xlsxLimit.
  ///
  /// In ru, this message translates to:
  /// **'Лимит'**
  String get xlsxLimit;

  /// No description provided for @xlsxFrequency.
  ///
  /// In ru, this message translates to:
  /// **'Повтор'**
  String get xlsxFrequency;

  /// No description provided for @xlsxDay.
  ///
  /// In ru, this message translates to:
  /// **'День'**
  String get xlsxDay;

  /// No description provided for @xlsxMonth.
  ///
  /// In ru, this message translates to:
  /// **'Месяц'**
  String get xlsxMonth;

  /// No description provided for @xlsxStart.
  ///
  /// In ru, this message translates to:
  /// **'Начало'**
  String get xlsxStart;

  /// No description provided for @xlsxTotalCount.
  ///
  /// In ru, this message translates to:
  /// **'Всего платежей'**
  String get xlsxTotalCount;

  /// No description provided for @xlsxPaidBefore.
  ///
  /// In ru, this message translates to:
  /// **'Оплачено до учёта'**
  String get xlsxPaidBefore;

  /// No description provided for @xlsxReminder.
  ///
  /// In ru, this message translates to:
  /// **'Напоминание'**
  String get xlsxReminder;

  /// No description provided for @xlsxYes.
  ///
  /// In ru, this message translates to:
  /// **'да'**
  String get xlsxYes;

  /// No description provided for @xlsxNo.
  ///
  /// In ru, this message translates to:
  /// **'нет'**
  String get xlsxNo;

  /// No description provided for @xlsxOverallBudget.
  ///
  /// In ru, this message translates to:
  /// **'Все расходы'**
  String get xlsxOverallBudget;

  /// No description provided for @widgetToday.
  ///
  /// In ru, this message translates to:
  /// **'Сегодня'**
  String get widgetToday;

  /// No description provided for @widgetOfAllowance.
  ///
  /// In ru, this message translates to:
  /// **'из ≈ {amount}'**
  String widgetOfAllowance(String amount);

  /// No description provided for @widgetSpent.
  ///
  /// In ru, this message translates to:
  /// **'Потрачено'**
  String get widgetSpent;

  /// No description provided for @widgetLeft.
  ///
  /// In ru, this message translates to:
  /// **'Осталось'**
  String get widgetLeft;

  /// No description provided for @widgetOver.
  ///
  /// In ru, this message translates to:
  /// **'Перерасход'**
  String get widgetOver;

  /// No description provided for @widgetBudget.
  ///
  /// In ru, this message translates to:
  /// **'бюджет {amount}'**
  String widgetBudget(String amount);

  /// No description provided for @widgetPerDay.
  ///
  /// In ru, this message translates to:
  /// **'≈ {amount} в день'**
  String widgetPerDay(String amount);

  /// No description provided for @widgetAvgPerDay.
  ///
  /// In ru, this message translates to:
  /// **'в среднем {amount} в день'**
  String widgetAvgPerDay(String amount);

  /// No description provided for @widgetDayOfMonth.
  ///
  /// In ru, this message translates to:
  /// **'{day} из {days, plural, one{{days} дня} other{{days} дней}}'**
  String widgetDayOfMonth(int day, int days);

  /// No description provided for @widgetName.
  ///
  /// In ru, this message translates to:
  /// **'Aqsha: сегодня'**
  String get widgetName;

  /// No description provided for @setReset.
  ///
  /// In ru, this message translates to:
  /// **'Сброс'**
  String get setReset;

  /// No description provided for @resetTitle.
  ///
  /// In ru, this message translates to:
  /// **'Сбросить все данные'**
  String get resetTitle;

  /// No description provided for @resetHint.
  ///
  /// In ru, this message translates to:
  /// **'Начать с нуля: удалить счета, операции и бюджеты'**
  String get resetHint;

  /// No description provided for @resetConfirmTitle.
  ///
  /// In ru, this message translates to:
  /// **'Удалить все данные?'**
  String get resetConfirmTitle;

  /// No description provided for @resetConfirmBody.
  ///
  /// In ru, this message translates to:
  /// **'Счета, операции, категории, бюджеты, обязательные платежи и правила автозаписи удалятся навсегда. Тема, язык и блокировка останутся.\n\nЕсли данные могут понадобиться — сначала сделайте резервную копию.'**
  String get resetConfirmBody;

  /// No description provided for @resetConfirmAction.
  ///
  /// In ru, this message translates to:
  /// **'Удалить всё'**
  String get resetConfirmAction;

  /// No description provided for @resetFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось удалить данные. Попробуйте ещё раз'**
  String get resetFailed;

  /// No description provided for @fbTitle.
  ///
  /// In ru, this message translates to:
  /// **'Обратная связь'**
  String get fbTitle;

  /// No description provided for @fbTileHint.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка, идея или жалоба'**
  String get fbTileHint;

  /// No description provided for @fbIntro.
  ///
  /// In ru, this message translates to:
  /// **'Что неудобно, что сломалось, чего не хватает — напишите. Мы читаем каждое сообщение.'**
  String get fbIntro;

  /// No description provided for @fbKindBug.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка'**
  String get fbKindBug;

  /// No description provided for @fbKindIdea.
  ///
  /// In ru, this message translates to:
  /// **'Идея'**
  String get fbKindIdea;

  /// No description provided for @fbKindOther.
  ///
  /// In ru, this message translates to:
  /// **'Другое'**
  String get fbKindOther;

  /// No description provided for @fbTextHint.
  ///
  /// In ru, this message translates to:
  /// **'Опишите, что случилось или что хотите поменять'**
  String get fbTextHint;

  /// No description provided for @fbContactLabel.
  ///
  /// In ru, this message translates to:
  /// **'Как с вами связаться'**
  String get fbContactLabel;

  /// No description provided for @fbContactHint.
  ///
  /// In ru, this message translates to:
  /// **'Telegram или почта — по желанию'**
  String get fbContactHint;

  /// No description provided for @fbPrivacy.
  ///
  /// In ru, this message translates to:
  /// **'Вместе с текстом уйдут модель телефона, версия системы и приложения. Счета, траты и другие данные кошелька не отправляются.'**
  String get fbPrivacy;

  /// No description provided for @fbSend.
  ///
  /// In ru, this message translates to:
  /// **'Отправить'**
  String get fbSend;

  /// No description provided for @fbFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не отправилось. Проверьте интернет и попробуйте ещё раз'**
  String get fbFailed;

  /// No description provided for @fbThanksTitle.
  ///
  /// In ru, this message translates to:
  /// **'Спасибо!'**
  String get fbThanksTitle;

  /// No description provided for @fbThanksBody.
  ///
  /// In ru, this message translates to:
  /// **'Сообщение получили — обязательно прочитаем.'**
  String get fbThanksBody;

  /// No description provided for @fbThanksReply.
  ///
  /// In ru, this message translates to:
  /// **'Если оставили контакт, ответим туда.'**
  String get fbThanksReply;

  /// No description provided for @fbDone.
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get fbDone;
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
