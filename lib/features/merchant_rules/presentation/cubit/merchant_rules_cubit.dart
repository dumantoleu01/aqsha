import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../categories/domain/categories_repository.dart';
import '../../../categories/domain/category.dart';
import '../../domain/merchant_key.dart';
import '../../domain/merchant_rule.dart';
import '../../domain/merchant_rules_repository.dart';
import 'merchant_rules_state.dart';

/// «Мои места»: список правил, поиск, правка категории и удаление.
@injectable
class MerchantRulesCubit extends Cubit<MerchantRulesState> {
  MerchantRulesCubit(this._rules, this._categories)
    : super(const MerchantRulesState.loading()) {
    _subscriptions.addAll(<StreamSubscription<Object?>>[
      _rules.watchRules().listen(_onRules),
      _categories.watchCategories().listen((List<Category> c) {
        _byId = <int, Category>{for (final Category x in c) x.id: x};
        _publish();
      }),
    ]);
  }

  final MerchantRulesRepository _rules;
  final CategoriesRepository _categories;
  final List<StreamSubscription<Object?>> _subscriptions =
      <StreamSubscription<Object?>>[];

  List<MerchantRule>? _all;
  Map<int, Category>? _byId;
  Set<int>? _known;
  Set<int> _fresh = <int>{};
  String _query = '';

  void search(String query) {
    _query = query;
    _publish();
  }

  Future<void> changeCategory(int ruleId, int categoryId) =>
      _rules.changeCategory(ruleId, categoryId);

  Future<void> delete(int ruleId) => _rules.deleteRule(ruleId);

  void _onRules(List<MerchantRule> rules) {
    final Set<int> ids = rules.map((MerchantRule r) => r.id).toSet();
    final Set<int>? known = _known;
    if (known != null) _fresh = <int>{..._fresh, ...ids.difference(known)};
    _known = <int>{...?known, ...ids};
    _all = rules;
    _publish();
  }

  void _publish() {
    final List<MerchantRule>? all = _all;
    final Map<int, Category>? byId = _byId;
    if (isClosed || all == null || byId == null) return;
    final String needle = MerchantKey.normalize(_query);
    emit(
      MerchantRulesState.loaded(
        rules: needle.isEmpty
            ? all
            : all.where((MerchantRule r) => r.key.contains(needle)).toList(),
        categories: byId,
        query: _query,
        fresh: _fresh,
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
