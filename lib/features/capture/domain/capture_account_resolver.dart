import 'package:injectable/injectable.dart';

import '../../../core/enums.dart';
import '../../accounts/domain/account.dart';
import '../../accounts/domain/accounts_repository.dart';
import '../../merchant_rules/domain/merchant_key.dart';
import 'captured_payment.dart';
import 'source_accounts_repository.dart';

/// Выбирает счёт для автозаписи по карте Wallet или приложению банка.
///
/// Порядок: сохранённая привязка источника → счёт с именем банка
/// → первый счёт-карта → первый счёт. Найденное эвристикой запоминается.
@lazySingleton
class CaptureAccountResolver {
  CaptureAccountResolver(this._accounts, this._sources);

  final AccountsRepository _accounts;
  final SourceAccountsRepository _sources;

  /// Банк (как он встречается в ключе источника) → как его пишут в имени счёта.
  static const Map<String, List<String>> _bankAliases = <String, List<String>>{
    'kaspi': <String>['kaspi', 'каспи'],
    'freedom': <String>['freedom', 'фридом'],
    'halyk': <String>['halyk', 'халык', 'халық'],
    // Пакет Halyk на Android — `kz.kkb.homebank`, слова «halyk» в нём нет.
    'homebank': <String>['halyk', 'халык', 'халық'],
  };

  /// `null` — у пользователя нет ни одного активного счёта.
  Future<int?> resolve(CapturedPayment payment) async {
    final List<Account> accounts = await _accounts.watchAccounts().first;
    if (accounts.isEmpty) return null;

    final String key = MerchantKey.normalize(payment.card ?? payment.app ?? '');
    if (key.isNotEmpty) {
      final int? mapped = await _sources.findAccountId(key);
      if (accounts.any((Account a) => a.id == mapped)) return mapped;
    }

    final Account found =
        _byBank(key, accounts) ??
        _firstOfType(accounts, AccountType.card) ??
        accounts.first;
    if (key.isNotEmpty) {
      await _sources.save(sourceKey: key, accountId: found.id);
    }
    return found.id;
  }

  Account? _byBank(String sourceKey, List<Account> accounts) {
    for (final MapEntry<String, List<String>> bank in _bankAliases.entries) {
      if (!sourceKey.contains(bank.key)) continue;
      for (final Account a in accounts) {
        final String name = a.name.toLowerCase();
        if (bank.value.any(name.contains)) return a;
      }
    }
    return null;
  }

  Account? _firstOfType(List<Account> accounts, AccountType type) {
    for (final Account a in accounts) {
      if (a.type == type) return a;
    }
    return null;
  }
}
