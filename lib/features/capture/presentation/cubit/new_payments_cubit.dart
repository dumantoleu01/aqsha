import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/enums.dart';
import '../../../categories/domain/categories_repository.dart';
import '../../../categories/domain/category.dart';
import '../../../merchant_rules/domain/merchant_key.dart';
import '../../../merchant_rules/domain/merchant_rules_repository.dart';
import '../../../transactions/domain/transaction_list_item.dart';
import '../../../transactions/domain/transactions_repository.dart';
import '../../domain/build_capture_snapshot.dart';
import 'new_payments_state.dart';

export 'new_payments_state.dart' show ConfirmedPayment;

/// «Новые оплаты»: черновики автозаписи, выбор категории чипами,
/// подтверждение с запоминанием места и отмена.
@injectable
class NewPaymentsCubit extends Cubit<NewPaymentsState> {
  NewPaymentsCubit(this._transactions, this._categories, this._rules)
    : super(const NewPaymentsState.loading()) {
    _subscriptions.addAll(<StreamSubscription<Object?>>[
      _transactions.watchDrafts().listen(_onDrafts),
      _categories.watchCategories().listen((List<Category> c) {
        _allCategories = c;
        _publish();
      }),
      _transactions.watchLatestAutoCaptureAt().listen((DateTime? at) {
        _latest = (at,);
        _publish();
      }),
    ]);
    _loadUsage();
  }

  final TransactionsRepository _transactions;
  final CategoriesRepository _categories;
  final MerchantRulesRepository _rules;
  final List<StreamSubscription<Object?>> _subscriptions =
      <StreamSubscription<Object?>>[];

  List<TransactionListItem>? _drafts;
  List<Category>? _allCategories;
  Map<int, int>? _usage;

  /// Запись, чтобы отличить «ещё не загружено» от «автозаписей не было».
  (DateTime?,)? _latest;
  Map<int, int> _selected = <int, int>{};

  void select(int draftId, int categoryId) {
    _selected = <int, int>{..._selected, draftId: categoryId};
    _publish();
  }

  /// Подтверждает выбранную (или подсказанную) категорию и запоминает место.
  /// `null` — категории нет, подтверждать нечего.
  Future<ConfirmedPayment?> confirm(int draftId) async {
    final TransactionListItem? draft = _drafts
        ?.where((TransactionListItem d) => d.id == draftId)
        .firstOrNull;
    if (draft == null) return null;
    final int? categoryId = _selected[draftId] ?? draft.categoryId;
    if (categoryId == null) return null;

    await _transactions.confirmDraft(draftId, categoryId: categoryId);
    final String key = MerchantKey.normalize(draft.merchant ?? '');
    if (key.isNotEmpty) {
      await _rules.remember(key: key, categoryId: categoryId);
    }
    return ConfirmedPayment(
      draftId: draftId,
      categoryId: categoryId,
      previousCategoryId: draft.categoryId,
    );
  }

  /// «Отменить» в снекбаре: оплата снова ждёт категорию.
  Future<void> undo(ConfirmedPayment done) => _transactions.revertToDraft(
    done.draftId,
    categoryId: done.previousCategoryId,
  );

  Future<void> discard(int draftId) => _transactions.deleteTransaction(draftId);

  void _onDrafts(List<TransactionListItem> drafts) {
    _drafts = drafts;
    final Set<int> ids = drafts.map((TransactionListItem d) => d.id).toSet();
    _selected = <int, int>{
      for (final MapEntry<int, int> e in _selected.entries)
        if (ids.contains(e.key)) e.key: e.value,
    };
    _publish();
  }

  Future<void> _loadUsage() async {
    final DateTime since = DateTime.now().subtract(
      BuildCaptureSnapshot.usageWindow,
    );
    final Map<int, int> usage = <int, int>{};
    for (final EntryType type in <EntryType>[
      EntryType.expense,
      EntryType.income,
    ]) {
      usage.addAll(
        await _transactions.countConfirmedByCategory(since: since, type: type),
      );
    }
    _usage = usage;
    _publish();
  }

  /// Состояние появляется, только когда загружено всё сразу.
  void _publish() {
    final List<TransactionListItem>? drafts = _drafts;
    final List<Category>? categories = _allCategories;
    final Map<int, int>? usage = _usage;
    final (DateTime?,)? latest = _latest;
    if (isClosed || drafts == null || categories == null) return;
    if (usage == null || latest == null) return;
    emit(
      NewPaymentsState.loaded(
        drafts: drafts,
        categories: categories,
        usage: usage,
        lastCapturedAt: latest.$1,
        selected: _selected,
      ),
    );
  }

  @override
  Future<void> close() async {
    for (final StreamSubscription<Object?> s in _subscriptions) {
      await s.cancel();
    }
    return super.close();
  }
}
