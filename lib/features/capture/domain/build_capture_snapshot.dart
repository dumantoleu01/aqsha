import 'dart:ui' show Brightness;

import 'package:injectable/injectable.dart';

import '../../../core/enums.dart';
import '../../../core/theme/app_skin.dart';
import '../../../core/theme/skin_category_palette.dart';
import '../../../core/theme/skin_tokens.dart';
import '../../../core/ui/category_visuals.dart';
import '../../categories/domain/categories_repository.dart';
import '../../categories/domain/category.dart';
import '../../import/domain/category_matcher.dart';
import '../../merchant_rules/domain/merchant_key.dart';
import '../../merchant_rules/domain/merchant_rule.dart';
import '../../merchant_rules/domain/merchant_rules_repository.dart';
import '../../transactions/domain/transactions_repository.dart';
import 'capture_settings.dart';
import 'capture_settings_repository.dart';
import 'capture_snapshot.dart';

/// Собирает снимок для Swift: расходные категории по популярности,
/// запомненные места, ключевые слова, настройки окошка и цвета стиля.
@lazySingleton
class BuildCaptureSnapshot {
  BuildCaptureSnapshot(
    this._categories,
    this._transactions,
    this._rules,
    this._settings,
  );

  final CategoriesRepository _categories;
  final TransactionsRepository _transactions;
  final MerchantRulesRepository _rules;
  final CaptureSettingsRepository _settings;

  /// За какой период считается популярность категории (`usage`).
  static const Duration usageWindow = Duration(days: 90);

  /// Цвет категории без своего цвета (серый «Другое»).
  static const int fallbackColor = 0xFF607D8B;

  Future<CaptureSnapshot> call({
    required String lang,
    String theme = 'system',
    AppSkin skin = AppSkin.fallback,
    DateTime? now,
  }) async {
    final List<Category> expense = await _categories
        .watchCategories(type: EntryType.expense)
        .first;
    final Map<int, int> usage = await _transactions.countConfirmedByCategory(
      since: (now ?? DateTime.now()).subtract(usageWindow),
      type: EntryType.expense,
    );
    final Set<int> ids = expense.map((Category c) => c.id).toSet();
    final List<MerchantRule> rules = await _rules.watchRules().first;
    final CaptureSettings settings = _settings.current;

    return CaptureSnapshot(
      lang: lang,
      popupMode: settings.popupMode,
      showRecordedToast: settings.showRecordedToast,
      theme: theme,
      skin: skin.name,
      palette: SnapshotPalette(
        light: _colors(SkinTokens.of(skin, Brightness.light)),
        dark: _colors(SkinTokens.of(skin, Brightness.dark)),
      ),
      categories: _byUsage(expense, usage, lang, skin),
      rules: <SnapshotKey>[
        for (final MerchantRule r in rules)
          if (ids.contains(r.categoryId))
            SnapshotKey(key: r.key, categoryId: r.categoryId),
      ],
      keywords: <SnapshotKey>[
        for (final MapEntry<String, int> k in keywordCategoryIds(
          expense,
        ).entries)
          SnapshotKey(key: MerchantKey.normalize(k.key), categoryId: k.value),
      ],
    );
  }

  static SnapshotColors _colors(SkinTokens t) => SnapshotColors(
    surface: t.surface.toARGB32(),
    ink: t.ink.toARGB32(),
    muted: t.muted.toARGB32(),
    accent: t.accent.toARGB32(),
    accentContainer: t.accentContainer.toARGB32(),
    onAccentContainer: t.onAccentContainer.toARGB32(),
  );

  /// По убыванию usage; при равенстве — исходный порядок категорий.
  /// Цвета — уже в оттенках стиля [skin].
  List<SnapshotCategory> _byUsage(
    List<Category> categories,
    Map<int, int> usage,
    String lang,
    AppSkin skin,
  ) {
    int color(Category c, Brightness b) =>
        SkinCategoryPalette.resolve(c.colorValue ?? fallbackColor, skin, b);
    final List<SnapshotCategory> result = <SnapshotCategory>[
      for (final Category c in categories)
        SnapshotCategory(
          id: c.id,
          name: c.localizedName(lang),
          symbol: CategoryVisuals.sfSymbolFor(c.iconCodePoint),
          color: color(c, Brightness.light),
          colorDark: color(c, Brightness.dark),
          usage: usage[c.id] ?? 0,
        ),
    ];
    final Map<int, int> order = <int, int>{
      for (int i = 0; i < result.length; i++) result[i].id: i,
    };
    result.sort((SnapshotCategory a, SnapshotCategory b) {
      final int byUsage = b.usage.compareTo(a.usage);
      return byUsage != 0 ? byUsage : order[a.id]!.compareTo(order[b.id]!);
    });
    return result;
  }
}
