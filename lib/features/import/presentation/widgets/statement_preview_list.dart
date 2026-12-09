import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../l10n/app_localizations.dart';
import '../../domain/pair_statement_transfers.dart';
import '../../domain/statement_group.dart';
import '../../domain/statement_pairs.dart';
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
                  onTarget: (t) => cubit.setCardTarget(card, t),
                ),
              ),
              SliverOpacity(
                opacity: g.skipped ? 0.4 : 1,
                sliver: SliverList.separated(
                  itemCount: g.rows.length,
                  separatorBuilder: (_, _) => const Divider(height: 1),
                  itemBuilder: (BuildContext context, int i) =>
                      StatementRowTile(
                        row: g.rows[i],
                        categories: state.categories,
                        transferLabel: _transferLabel(context, card, i),
                        onIncluded: (bool v) => cubit.setIncluded(card, i, v),
                        onCategory: (int? id) => cubit.setCategory(card, i, id),
                      ),
                ),
              ),
            ],
          ),
      ],
    );
  }

  /// «на ••1707» / «с ••3799» у стороны действующего перевода; иначе `null`.
  String? _transferLabel(BuildContext context, int card, int row) {
    final StatementRowRef? partner = activePartner(state.groups, (
      card: card,
      row: row,
    ));
    if (partner == null) return null;
    final AppLocalizations l = AppLocalizations.of(context);
    final String other = state.groups[partner.card].card.digitsLabel ?? '';
    return state.groups[card].rows[row].entry.isExpense
        ? l.impTransferTo(other)
        : l.impTransferFrom(other);
  }
}
