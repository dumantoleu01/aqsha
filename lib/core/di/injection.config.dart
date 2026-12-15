// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:aqsha/core/crypto/family_crypto.dart' as _i1035;
import 'package:aqsha/core/database/app_database.dart' as _i633;
import 'package:aqsha/features/accounts/data/accounts_repository_impl.dart'
    as _i361;
import 'package:aqsha/features/accounts/domain/accounts_repository.dart'
    as _i1043;
import 'package:aqsha/features/accounts/presentation/cubit/account_form_cubit.dart'
    as _i938;
import 'package:aqsha/features/accounts/presentation/cubit/accounts_cubit.dart'
    as _i980;
import 'package:aqsha/features/app_lock/data/app_lock_settings_repository_impl.dart'
    as _i907;
import 'package:aqsha/features/app_lock/data/local_device_authenticator.dart'
    as _i571;
import 'package:aqsha/features/app_lock/domain/app_lock_settings_repository.dart'
    as _i372;
import 'package:aqsha/features/app_lock/domain/device_authenticator.dart'
    as _i463;
import 'package:aqsha/features/app_lock/presentation/cubit/app_lock_cubit.dart'
    as _i714;
import 'package:aqsha/features/backup/data/backup_service.dart' as _i107;
import 'package:aqsha/features/budgets/data/budgets_repository_impl.dart'
    as _i365;
import 'package:aqsha/features/budgets/domain/budgets_repository.dart' as _i194;
import 'package:aqsha/features/budgets/presentation/cubit/budgets_cubit.dart'
    as _i1040;
import 'package:aqsha/features/budgets/presentation/cubit/overall_budget_form_cubit.dart'
    as _i858;
import 'package:aqsha/features/capture/data/capture_directory.dart' as _i733;
import 'package:aqsha/features/capture/data/capture_inbox_source.dart' as _i553;
import 'package:aqsha/features/capture/data/capture_module.dart' as _i555;
import 'package:aqsha/features/capture/data/capture_settings_repository_impl.dart'
    as _i741;
import 'package:aqsha/features/capture/data/capture_snapshot_writer.dart'
    as _i476;
import 'package:aqsha/features/capture/data/freedom_push_parser.dart' as _i111;
import 'package:aqsha/features/capture/data/ios_capture_sync.dart' as _i624;
import 'package:aqsha/features/capture/data/kaspi_push_parser.dart' as _i626;
import 'package:aqsha/features/capture/data/notification_capture_service.dart'
    as _i987;
import 'package:aqsha/features/capture/data/shortcuts_launcher.dart' as _i488;
import 'package:aqsha/features/capture/data/source_accounts_repository_impl.dart'
    as _i519;
import 'package:aqsha/features/capture/domain/bank_push_parser.dart' as _i596;
import 'package:aqsha/features/capture/domain/build_capture_snapshot.dart'
    as _i990;
import 'package:aqsha/features/capture/domain/capture_account_resolver.dart'
    as _i626;
import 'package:aqsha/features/capture/domain/capture_category_resolver.dart'
    as _i340;
import 'package:aqsha/features/capture/domain/capture_settings_repository.dart'
    as _i1046;
import 'package:aqsha/features/capture/domain/captured_entry_parser.dart'
    as _i882;
import 'package:aqsha/features/capture/domain/save_captured_payment.dart'
    as _i778;
import 'package:aqsha/features/capture/domain/source_accounts_repository.dart'
    as _i508;
import 'package:aqsha/features/capture/presentation/cubit/capture_settings_cubit.dart'
    as _i474;
import 'package:aqsha/features/capture/presentation/cubit/capture_sources_cubit.dart'
    as _i287;
import 'package:aqsha/features/capture/presentation/cubit/new_payments_cubit.dart'
    as _i464;
import 'package:aqsha/features/categories/data/categories_repository_impl.dart'
    as _i1029;
import 'package:aqsha/features/categories/domain/categories_repository.dart'
    as _i1041;
import 'package:aqsha/features/categories/presentation/cubit/categories_cubit.dart'
    as _i226;
import 'package:aqsha/features/categories/presentation/cubit/category_form_cubit.dart'
    as _i988;
import 'package:aqsha/features/dashboard/data/analytics_repository_impl.dart'
    as _i808;
import 'package:aqsha/features/dashboard/domain/analytics_repository.dart'
    as _i494;
import 'package:aqsha/features/dashboard/presentation/cubit/dashboard_cubit.dart'
    as _i593;
import 'package:aqsha/features/dashboard/presentation/cubit/month_overview_cubit.dart'
    as _i390;
import 'package:aqsha/features/data_reset/data/local_data_reset.dart' as _i532;
import 'package:aqsha/features/data_reset/domain/data_reset.dart' as _i227;
import 'package:aqsha/features/data_reset/presentation/cubit/data_reset_cubit.dart'
    as _i1005;
import 'package:aqsha/features/data_transfer/data/drift_table_import_store.dart'
    as _i482;
import 'package:aqsha/features/data_transfer/data/file_picker_table_gateway.dart'
    as _i384;
import 'package:aqsha/features/data_transfer/domain/export_transactions_csv.dart'
    as _i1028;
import 'package:aqsha/features/data_transfer/domain/export_workbook.dart'
    as _i458;
import 'package:aqsha/features/data_transfer/domain/find_table_duplicates.dart'
    as _i62;
import 'package:aqsha/features/data_transfer/domain/import_table_entries.dart'
    as _i827;
import 'package:aqsha/features/data_transfer/domain/preview_table_import.dart'
    as _i401;
import 'package:aqsha/features/data_transfer/domain/table_file_gateway.dart'
    as _i186;
import 'package:aqsha/features/data_transfer/domain/table_import_store.dart'
    as _i246;
import 'package:aqsha/features/data_transfer/presentation/cubit/table_export_cubit.dart'
    as _i526;
import 'package:aqsha/features/data_transfer/presentation/cubit/table_import_cubit.dart'
    as _i722;
import 'package:aqsha/features/feedback/data/feedback_server.dart' as _i858;
import 'package:aqsha/features/feedback/data/plugin_device_details_source.dart'
    as _i616;
import 'package:aqsha/features/feedback/data/worker_feedback_repository.dart'
    as _i539;
import 'package:aqsha/features/feedback/domain/device_details.dart' as _i175;
import 'package:aqsha/features/feedback/domain/feedback_repository.dart'
    as _i1054;
import 'package:aqsha/features/feedback/presentation/cubit/feedback_cubit.dart'
    as _i440;
import 'package:aqsha/features/home_widget/data/home_widget_sync.dart' as _i536;
import 'package:aqsha/features/home_widget/data/plugin_home_widget_gateway.dart'
    as _i486;
import 'package:aqsha/features/home_widget/domain/home_widget_gateway.dart'
    as _i430;
import 'package:aqsha/features/import/data/bank_statement_parser.dart' as _i382;
import 'package:aqsha/features/import/data/drift_statement_import_store.dart'
    as _i670;
import 'package:aqsha/features/import/data/file_picker_statement_gateway.dart'
    as _i755;
import 'package:aqsha/features/import/data/statement_text_extractor.dart'
    as _i333;
import 'package:aqsha/features/import/domain/find_import_duplicates.dart'
    as _i425;
import 'package:aqsha/features/import/domain/find_opening_fix.dart' as _i83;
import 'package:aqsha/features/import/domain/find_transfer_counterparts.dart'
    as _i632;
import 'package:aqsha/features/import/domain/preview_statement_import.dart'
    as _i178;
import 'package:aqsha/features/import/domain/statement_file_gateway.dart'
    as _i898;
import 'package:aqsha/features/import/domain/statement_import_store.dart'
    as _i152;
import 'package:aqsha/features/import/domain/statement_parser.dart' as _i896;
import 'package:aqsha/features/import/domain/statement_text_reader.dart'
    as _i1069;
import 'package:aqsha/features/import/presentation/cubit/statement_import_cubit.dart'
    as _i841;
import 'package:aqsha/features/merchant_rules/data/merchant_rules_repository_impl.dart'
    as _i600;
import 'package:aqsha/features/merchant_rules/domain/merchant_rules_repository.dart'
    as _i1031;
import 'package:aqsha/features/merchant_rules/presentation/cubit/merchant_rules_cubit.dart'
    as _i473;
import 'package:aqsha/features/payments/data/local_reminder_scheduler.dart'
    as _i686;
import 'package:aqsha/features/payments/data/payday_settings_repository_impl.dart'
    as _i187;
import 'package:aqsha/features/payments/data/payment_reminders_sync.dart'
    as _i555;
import 'package:aqsha/features/payments/data/payments_module.dart' as _i274;
import 'package:aqsha/features/payments/data/payments_repository_impl.dart'
    as _i473;
import 'package:aqsha/features/payments/domain/payday_settings_repository.dart'
    as _i709;
import 'package:aqsha/features/payments/domain/payments_repository.dart'
    as _i264;
import 'package:aqsha/features/payments/domain/reminder_scheduler.dart'
    as _i677;
import 'package:aqsha/features/payments/presentation/cubit/day_payments_cubit.dart'
    as _i371;
import 'package:aqsha/features/payments/presentation/cubit/free_money_cubit.dart'
    as _i21;
import 'package:aqsha/features/payments/presentation/cubit/payday_cubit.dart'
    as _i846;
import 'package:aqsha/features/payments/presentation/cubit/payment_form_cubit.dart'
    as _i165;
import 'package:aqsha/features/payments/presentation/cubit/payments_cubit.dart'
    as _i237;
import 'package:aqsha/features/reports/presentation/cubit/charts_cubit.dart'
    as _i885;
import 'package:aqsha/features/reports/presentation/cubit/year_stats_cubit.dart'
    as _i548;
import 'package:aqsha/features/sync/data/in_memory_sync_service.dart' as _i13;
import 'package:aqsha/features/sync/domain/sync_service.dart' as _i561;
import 'package:aqsha/features/transactions/data/transactions_repository_impl.dart'
    as _i537;
import 'package:aqsha/features/transactions/domain/bulk_edit_transactions.dart'
    as _i930;
import 'package:aqsha/features/transactions/domain/transactions_repository.dart'
    as _i1058;
import 'package:aqsha/features/transactions/presentation/cubit/day_entries_cubit.dart'
    as _i327;
import 'package:aqsha/features/transactions/presentation/cubit/month_calendar_cubit.dart'
    as _i640;
import 'package:aqsha/features/transactions/presentation/cubit/month_picker_cubit.dart'
    as _i824;
import 'package:aqsha/features/transactions/presentation/cubit/transaction_form_cubit.dart'
    as _i746;
import 'package:aqsha/features/transactions/presentation/cubit/transaction_search_cubit.dart'
    as _i371;
import 'package:aqsha/features/transactions/presentation/cubit/transactions_cubit.dart'
    as _i715;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final feedbackServerModule = _$FeedbackServerModule();
    final captureModule = _$CaptureModule();
    final paymentsModule = _$PaymentsModule();
    gh.lazySingleton<_i1035.FamilyCrypto>(() => _i1035.FamilyCrypto());
    gh.lazySingleton<_i633.AppDatabase>(() => _i633.AppDatabase());
    gh.lazySingleton<_i733.CaptureDirectory>(() => _i733.CaptureDirectory());
    gh.lazySingleton<_i111.FreedomPushParser>(
      () => const _i111.FreedomPushParser(),
    );
    gh.lazySingleton<_i626.KaspiPushParser>(
      () => const _i626.KaspiPushParser(),
    );
    gh.lazySingleton<_i488.ShortcutsLauncher>(() => _i488.ShortcutsLauncher());
    gh.lazySingleton<_i561.SyncService>(() => _i13.InMemorySyncService());
    gh.lazySingleton<_i463.DeviceAuthenticator>(
      () => _i571.LocalDeviceAuthenticator(),
    );
    gh.lazySingleton<_i175.DeviceDetailsSource>(
      () => _i616.PluginDeviceDetailsSource(),
    );
    gh.lazySingleton<_i1069.StatementTextReader>(
      () => _i333.StatementTextExtractor(),
    );
    gh.lazySingleton<_i361.Dio>(
      () => feedbackServerModule.dio,
      instanceName: 'feedback',
    );
    gh.lazySingleton<_i896.StatementParser>(() => _i382.BankStatementParser());
    gh.lazySingleton<_i186.TableFileGateway>(
      () => _i384.FilePickerTableGateway(),
    );
    gh.lazySingleton<_i430.HomeWidgetGateway>(
      () => _i486.PluginHomeWidgetGateway(),
    );
    gh.lazySingleton<_i898.StatementFileGateway>(
      () => _i755.FilePickerStatementGateway(),
    );
    gh.lazySingleton<_i1058.TransactionsRepository>(
      () => _i537.TransactionsRepositoryImpl(gh<_i633.AppDatabase>()),
    );
    gh.lazySingleton<_i686.LocalReminderScheduler>(
      () => _i686.LocalReminderScheduler(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i107.BackupService>(
      () => _i107.BackupService(gh<_i633.AppDatabase>()),
    );
    gh.lazySingleton<_i264.PaymentsRepository>(
      () => _i473.PaymentsRepositoryImpl(gh<_i633.AppDatabase>()),
    );
    gh.lazySingleton<_i152.StatementImportStore>(
      () => _i670.DriftStatementImportStore(gh<_i633.AppDatabase>()),
    );
    gh.lazySingleton<_i1041.CategoriesRepository>(
      () => _i1029.CategoriesRepositoryImpl(gh<_i633.AppDatabase>()),
    );
    gh.lazySingleton<_i494.AnalyticsRepository>(
      () => _i808.AnalyticsRepositoryImpl(gh<_i633.AppDatabase>()),
    );
    gh.lazySingleton<_i1031.MerchantRulesRepository>(
      () => _i600.MerchantRulesRepositoryImpl(gh<_i633.AppDatabase>()),
    );
    gh.lazySingleton<_i508.SourceAccountsRepository>(
      () => _i519.SourceAccountsRepositoryImpl(gh<_i633.AppDatabase>()),
    );
    gh.factory<_i226.CategoriesCubit>(
      () => _i226.CategoriesCubit(gh<_i1041.CategoriesRepository>()),
    );
    gh.factory<_i988.CategoryFormCubit>(
      () => _i988.CategoryFormCubit(gh<_i1041.CategoriesRepository>()),
    );
    gh.lazySingleton<_i1054.FeedbackRepository>(
      () => _i539.WorkerFeedbackRepository(
        gh<_i361.Dio>(instanceName: 'feedback'),
        gh<_i175.DeviceDetailsSource>(),
      ),
    );
    gh.lazySingleton<_i246.TableImportStore>(
      () => _i482.DriftTableImportStore(gh<_i633.AppDatabase>()),
    );
    gh.lazySingleton<_i553.CaptureInboxSource>(
      () => _i553.CaptureInboxSource(gh<_i733.CaptureDirectory>()),
    );
    gh.lazySingleton<_i476.CaptureSnapshotWriter>(
      () => _i476.CaptureSnapshotWriter(gh<_i733.CaptureDirectory>()),
    );
    gh.lazySingleton<_i1046.CaptureSettingsRepository>(
      () => _i741.CaptureSettingsRepositoryImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<List<_i596.BankPushParser>>(
      () => captureModule.bankPushParsers(
        gh<_i626.KaspiPushParser>(),
        gh<_i111.FreedomPushParser>(),
      ),
    );
    gh.lazySingleton<_i1028.ExportTransactionsCsv>(
      () => _i1028.ExportTransactionsCsv(gh<_i1058.TransactionsRepository>()),
    );
    gh.lazySingleton<_i62.FindTableDuplicates>(
      () => _i62.FindTableDuplicates(gh<_i1058.TransactionsRepository>()),
    );
    gh.lazySingleton<_i425.FindImportDuplicates>(
      () => _i425.FindImportDuplicates(gh<_i1058.TransactionsRepository>()),
    );
    gh.lazySingleton<_i632.FindTransferCounterparts>(
      () => _i632.FindTransferCounterparts(gh<_i1058.TransactionsRepository>()),
    );
    gh.lazySingleton<_i930.BulkEditTransactions>(
      () => _i930.BulkEditTransactions(gh<_i1058.TransactionsRepository>()),
    );
    gh.lazySingleton<_i194.BudgetsRepository>(
      () => _i365.BudgetsRepositoryImpl(gh<_i633.AppDatabase>()),
    );
    gh.lazySingleton<_i709.PaydaySettingsRepository>(
      () => _i187.PaydaySettingsRepositoryImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i372.AppLockSettingsRepository>(
      () => _i907.AppLockSettingsRepositoryImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i227.DataReset>(
      () => _i532.LocalDataReset(
        gh<_i633.AppDatabase>(),
        gh<_i733.CaptureDirectory>(),
        gh<_i709.PaydaySettingsRepository>(),
        gh<_i460.SharedPreferences>(),
      ),
    );
    gh.lazySingleton<_i1043.AccountsRepository>(
      () => _i361.AccountsRepositoryImpl(gh<_i633.AppDatabase>()),
    );
    gh.lazySingleton<_i458.ExportWorkbook>(
      () => _i458.ExportWorkbook(
        gh<_i1058.TransactionsRepository>(),
        gh<_i1043.AccountsRepository>(),
        gh<_i1041.CategoriesRepository>(),
        gh<_i194.BudgetsRepository>(),
        gh<_i264.PaymentsRepository>(),
      ),
    );
    gh.factory<_i390.MonthOverviewCubit>(
      () => _i390.MonthOverviewCubit(
        gh<_i494.AnalyticsRepository>(),
        gh<_i194.BudgetsRepository>(),
      ),
    );
    gh.lazySingleton<_i536.HomeWidgetSync>(
      () => _i536.HomeWidgetSync(
        gh<_i494.AnalyticsRepository>(),
        gh<_i194.BudgetsRepository>(),
        gh<_i430.HomeWidgetGateway>(),
      ),
    );
    gh.factory<_i1040.BudgetsCubit>(
      () => _i1040.BudgetsCubit(gh<_i194.BudgetsRepository>()),
    );
    gh.factory<_i858.OverallBudgetFormCubit>(
      () => _i858.OverallBudgetFormCubit(gh<_i194.BudgetsRepository>()),
    );
    gh.factory<_i640.MonthCalendarCubit>(
      () => _i640.MonthCalendarCubit(
        gh<_i1058.TransactionsRepository>(),
        gh<_i264.PaymentsRepository>(),
      ),
    );
    gh.factory<_i371.DayPaymentsCubit>(
      () => _i371.DayPaymentsCubit(gh<_i264.PaymentsRepository>()),
    );
    gh.factory<_i440.FeedbackCubit>(
      () => _i440.FeedbackCubit(gh<_i1054.FeedbackRepository>()),
    );
    gh.factory<_i474.CaptureSettingsCubit>(
      () => _i474.CaptureSettingsCubit(gh<_i1046.CaptureSettingsRepository>()),
    );
    gh.lazySingleton<_i882.CapturedEntryParser>(
      () => _i882.CapturedEntryParser(gh<List<_i596.BankPushParser>>()),
    );
    gh.factory<_i287.CaptureSourcesCubit>(
      () => _i287.CaptureSourcesCubit(
        gh<_i1043.AccountsRepository>(),
        gh<_i508.SourceAccountsRepository>(),
      ),
    );
    gh.lazySingleton<_i626.CaptureAccountResolver>(
      () => _i626.CaptureAccountResolver(
        gh<_i1043.AccountsRepository>(),
        gh<_i508.SourceAccountsRepository>(),
      ),
    );
    gh.factory<_i473.MerchantRulesCubit>(
      () => _i473.MerchantRulesCubit(
        gh<_i1031.MerchantRulesRepository>(),
        gh<_i1041.CategoriesRepository>(),
      ),
    );
    gh.lazySingleton<_i677.ReminderScheduler>(
      () =>
          paymentsModule.reminderScheduler(gh<_i686.LocalReminderScheduler>()),
    );
    gh.factory<_i593.DashboardCubit>(
      () => _i593.DashboardCubit(
        gh<_i494.AnalyticsRepository>(),
        gh<_i1043.AccountsRepository>(),
      ),
    );
    gh.factory<_i371.TransactionSearchCubit>(
      () => _i371.TransactionSearchCubit(
        gh<_i1058.TransactionsRepository>(),
        gh<_i1043.AccountsRepository>(),
        gh<_i1041.CategoriesRepository>(),
      ),
    );
    gh.factory<_i464.NewPaymentsCubit>(
      () => _i464.NewPaymentsCubit(
        gh<_i1058.TransactionsRepository>(),
        gh<_i1041.CategoriesRepository>(),
        gh<_i1031.MerchantRulesRepository>(),
      ),
    );
    gh.lazySingleton<_i340.CaptureCategoryResolver>(
      () => _i340.CaptureCategoryResolver(
        gh<_i1041.CategoriesRepository>(),
        gh<_i1031.MerchantRulesRepository>(),
      ),
    );
    gh.factory<_i846.PaydayCubit>(
      () => _i846.PaydayCubit(
        gh<_i709.PaydaySettingsRepository>(),
        gh<_i1058.TransactionsRepository>(),
      ),
    );
    gh.lazySingleton<_i827.ImportTableEntries>(
      () => _i827.ImportTableEntries(gh<_i246.TableImportStore>()),
    );
    gh.factory<_i165.PaymentFormCubit>(
      () => _i165.PaymentFormCubit(
        gh<_i264.PaymentsRepository>(),
        gh<_i1043.AccountsRepository>(),
        gh<_i1041.CategoriesRepository>(),
        gh<_i677.ReminderScheduler>(),
      ),
    );
    gh.factory<_i237.PaymentsCubit>(
      () => _i237.PaymentsCubit(
        gh<_i264.PaymentsRepository>(),
        gh<_i1058.TransactionsRepository>(),
        gh<_i1041.CategoriesRepository>(),
      ),
    );
    gh.factory<_i885.ChartsCubit>(
      () => _i885.ChartsCubit(gh<_i1058.TransactionsRepository>()),
    );
    gh.factory<_i548.YearStatsCubit>(
      () => _i548.YearStatsCubit(gh<_i1058.TransactionsRepository>()),
    );
    gh.factory<_i327.DayEntriesCubit>(
      () => _i327.DayEntriesCubit(gh<_i1058.TransactionsRepository>()),
    );
    gh.factory<_i824.MonthPickerCubit>(
      () => _i824.MonthPickerCubit(gh<_i1058.TransactionsRepository>()),
    );
    gh.lazySingleton<_i555.PaymentRemindersSync>(
      () => _i555.PaymentRemindersSync(
        gh<_i264.PaymentsRepository>(),
        gh<_i677.ReminderScheduler>(),
      ),
    );
    gh.lazySingleton<_i778.SaveCapturedPayment>(
      () => _i778.SaveCapturedPayment(
        gh<_i1058.TransactionsRepository>(),
        gh<_i882.CapturedEntryParser>(),
        gh<_i626.CaptureAccountResolver>(),
        gh<_i340.CaptureCategoryResolver>(),
        gh<_i1031.MerchantRulesRepository>(),
      ),
    );
    gh.lazySingleton<_i987.NotificationCaptureService>(
      () => _i987.NotificationCaptureService(gh<_i778.SaveCapturedPayment>()),
    );
    gh.factory<_i746.TransactionFormCubit>(
      () => _i746.TransactionFormCubit(
        gh<_i1058.TransactionsRepository>(),
        gh<_i1043.AccountsRepository>(),
        gh<_i1041.CategoriesRepository>(),
        gh<_i1031.MerchantRulesRepository>(),
      ),
    );
    gh.lazySingleton<_i990.BuildCaptureSnapshot>(
      () => _i990.BuildCaptureSnapshot(
        gh<_i1041.CategoriesRepository>(),
        gh<_i1058.TransactionsRepository>(),
        gh<_i1031.MerchantRulesRepository>(),
        gh<_i1046.CaptureSettingsRepository>(),
      ),
    );
    gh.lazySingleton<_i714.AppLockCubit>(
      () => _i714.AppLockCubit(
        gh<_i463.DeviceAuthenticator>(),
        gh<_i372.AppLockSettingsRepository>(),
      ),
    );
    gh.lazySingleton<_i83.FindOpeningFix>(
      () => _i83.FindOpeningFix(gh<_i1043.AccountsRepository>()),
    );
    gh.factory<_i1005.DataResetCubit>(
      () => _i1005.DataResetCubit(gh<_i227.DataReset>()),
    );
    gh.lazySingleton<_i401.PreviewTableImport>(
      () => _i401.PreviewTableImport(
        gh<_i1043.AccountsRepository>(),
        gh<_i1041.CategoriesRepository>(),
        gh<_i62.FindTableDuplicates>(),
      ),
    );
    gh.factory<_i21.FreeMoneyCubit>(
      () => _i21.FreeMoneyCubit(
        gh<_i1043.AccountsRepository>(),
        gh<_i264.PaymentsRepository>(),
        gh<_i1058.TransactionsRepository>(),
        gh<_i1041.CategoriesRepository>(),
        gh<_i709.PaydaySettingsRepository>(),
      ),
    );
    gh.factory<_i526.TableExportCubit>(
      () => _i526.TableExportCubit(
        gh<_i1028.ExportTransactionsCsv>(),
        gh<_i458.ExportWorkbook>(),
        gh<_i186.TableFileGateway>(),
      ),
    );
    gh.factory<_i938.AccountFormCubit>(
      () => _i938.AccountFormCubit(gh<_i1043.AccountsRepository>()),
    );
    gh.factory<_i980.AccountsCubit>(
      () => _i980.AccountsCubit(gh<_i1043.AccountsRepository>()),
    );
    gh.factory<_i715.TransactionsCubit>(
      () => _i715.TransactionsCubit(
        gh<_i1058.TransactionsRepository>(),
        gh<_i930.BulkEditTransactions>(),
        gh<_i1043.AccountsRepository>(),
        gh<_i1041.CategoriesRepository>(),
      ),
    );
    gh.lazySingleton<_i624.IosCaptureSync>(
      () => _i624.IosCaptureSync(
        gh<_i553.CaptureInboxSource>(),
        gh<_i778.SaveCapturedPayment>(),
        gh<_i990.BuildCaptureSnapshot>(),
        gh<_i476.CaptureSnapshotWriter>(),
        gh<_i1041.CategoriesRepository>(),
        gh<_i1031.MerchantRulesRepository>(),
        gh<_i1046.CaptureSettingsRepository>(),
      ),
    );
    gh.lazySingleton<_i178.PreviewStatementImport>(
      () => _i178.PreviewStatementImport(
        gh<_i896.StatementParser>(),
        gh<_i425.FindImportDuplicates>(),
        gh<_i632.FindTransferCounterparts>(),
        gh<_i83.FindOpeningFix>(),
        gh<_i1031.MerchantRulesRepository>(),
      ),
    );
    gh.factory<_i722.TableImportCubit>(
      () => _i722.TableImportCubit(
        gh<_i186.TableFileGateway>(),
        gh<_i1043.AccountsRepository>(),
        gh<_i401.PreviewTableImport>(),
        gh<_i827.ImportTableEntries>(),
      ),
    );
    gh.factory<_i841.StatementImportCubit>(
      () => _i841.StatementImportCubit(
        gh<_i898.StatementFileGateway>(),
        gh<_i1069.StatementTextReader>(),
        gh<_i178.PreviewStatementImport>(),
        gh<_i1043.AccountsRepository>(),
        gh<_i1041.CategoriesRepository>(),
        gh<_i152.StatementImportStore>(),
      ),
    );
    return this;
  }
}

class _$FeedbackServerModule extends _i858.FeedbackServerModule {}

class _$CaptureModule extends _i555.CaptureModule {}

class _$PaymentsModule extends _i274.PaymentsModule {}
