import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/enums.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../accounts/domain/account.dart';
import '../../domain/find_transfer_counterparts.dart';
import '../../domain/new_account_check.dart';
import '../../domain/pair_statement_transfers.dart';
import '../../domain/statement_group.dart';
import '../../domain/statement_pairs.dart';
import '../../domain/statement_row.dart';
import '../cubit/statement_import_cubit.dart';
import '../cubit/statement_import_state.dart';
import 'statement_card_header.dart';
import 'statement_row_tile.dart';

/// Предпросмотр выписки группами по картам: заголовок карты с выбором
/// счёта закреплён, пока видны её строки.
class StatementPreviewList extends StatelessWidget {
  const StatementPreviewList({super.key, required this.state});

  final StatementImportPreview state;

  @override
  Widget build(BuildContext context) {
    final StatementImportCubit cubit = context.read<StatementImportCubit>();
    return CustomScrollView(
      slivers: <Widget>[
        for (final (int card, StatementGroup g) in state.groups.indexed)
          SliverMainAxisGroup(
            slivers: <Widget>[
              PinnedHeaderSliver(
                child: StatementCardHeader(
                  key: ValueKey<int>(card),
                  group: g,
                  bank: state.bank,
                  accounts: state.accounts,
                  taken: takenDigits(state.groups, card, state.accounts),
                  onTarget: (t) => cubit.setCardTarget(card, t),
                  onOpeningFix: (bool v) => cubit.setOpeningFix(card, v),
                ),
              ),
              SliverOpacity(
                opacity: g.skipped ? 0.4 : 1,
                sliver: SliverList.separated(
                  itemCount: g.rows.length,
                  separatorBuilder: (_, _) => const Divider(height: 1),
                  itemBuilder: (BuildContext context, int i) =>
                      _row(context, cubit, card, i),
                ),
              ),
            ],
          ),
      ],
    );
  }

  Widget _row(
    BuildContext context,
    StatementImportCubit cubit,
    int card,
    int row,
  ) {
    final StatementRow r = state.groups[card].rows[row];
    final StatementCounterpart? other = r.counterpart;
    final bool linked = other != null && r.linked;
    return StatementRowTile(
      row: r,
      categories: state.categories,
      transferLabel: linked
          ? _direction(context, r, _accountName(other.accountId))
          : _pairLabel(context, card, row),
      transferNote: linked ? _linkedNote(context, other) : null,
      onLinked: linked ? (bool v) => cubit.setLinked(card, row, v) : null,
      onRelink: other != null && !linked
          ? () => cubit.setLinked(card, row, true)
          : null,
      onIncluded: (bool v) => cubit.setIncluded(card, row, v),
      onCategory: (int? id) => cubit.setCategory(card, row, id),
    );
  }

  /// «на ••1707» / «с ••3799» у стороны действующего перевода; иначе `null`.
  String? _pairLabel(BuildContext context, int card, int row) {
    final StatementRowRef? partner = activePartner(state.groups, (
      card: card,
      row: row,
    ));
    if (partner == null) return null;
    return _direction(
      context,
      state.groups[card].rows[row],
      state.groups[partner.card].card.digitsLabel ?? '',
    );
  }

  String _direction(BuildContext context, StatementRow r, String other) {
    final AppLocalizations l = AppLocalizations.of(context);
    return r.entry.isExpense
        ? l.impTransferTo(other)
        : l.impTransferFrom(other);
  }

  /// «записан 08.12 доходом».
  String _linkedNote(BuildContext context, StatementCounterpart other) {
    final AppLocalizations l = AppLocalizations.of(context);
    final String date = DateFormat('dd.MM').format(other.date);
    return other.type == EntryType.income
        ? l.impLinkedIncome(date)
        : l.impLinkedExpense(date);
  }

  String _accountName(int id) =>
      state.accounts.where((Account a) => a.id == id).firstOrNull?.name ?? '';
}
