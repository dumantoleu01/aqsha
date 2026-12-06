import '../../l10n/app_localizations.dart';
import '../enums.dart';
import '../theme/app_skin.dart';

String accountTypeLabel(AppLocalizations l, AccountType type) => switch (type) {
      AccountType.cash => l.accTypeCash,
      AccountType.card => l.accTypeCard,
      AccountType.savings => l.accTypeSavings,
    };

String entryTypeLabel(AppLocalizations l, EntryType type) => switch (type) {
      EntryType.expense => l.entryExpense,
      EntryType.income => l.entryIncome,
      EntryType.transfer => l.entryTransfer,
    };

String budgetPeriodLabel(AppLocalizations l, BudgetPeriod period) =>
    period == BudgetPeriod.week ? l.budPeriodWeek : l.budPeriodMonth;

String skinLabel(AppLocalizations l, AppSkin skin) => switch (skin) {
      AppSkin.tun => l.skinTun,
      AppSkin.dala => l.skinDala,
      AppSkin.pop => l.skinPop,
      AppSkin.qara => l.skinQara,
      AppSkin.classic => l.skinClassic,
      AppSkin.janaJyl => l.skinJanaJyl,
      AppSkin.tauelsizdik => l.skinTauelsizdik,
    };

String skinHint(AppLocalizations l, AppSkin skin) => switch (skin) {
      AppSkin.tun => l.skinTunHint,
      AppSkin.dala => l.skinDalaHint,
      AppSkin.pop => l.skinPopHint,
      AppSkin.qara => l.skinQaraHint,
      AppSkin.classic => l.skinClassicHint,
      AppSkin.janaJyl => l.skinJanaJylHint,
      AppSkin.tauelsizdik => l.skinTauelsizdikHint,
    };
