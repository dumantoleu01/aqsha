import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// Вариант в шторке мультивыбора.
class MultiSelectOption<T> {
  const MultiSelectOption({
    required this.value,
    required this.label,
    this.subtitle,
    this.leading,
  });

  final T value;
  final String label;
  final String? subtitle;
  final Widget? leading;
}

/// Шторка мультивыбора с «Сбросить» и «Готово». Возвращает выбранное;
/// закрыли без «Готово» — `null`.
Future<Set<T>?> showMultiSelectSheet<T>(
  BuildContext context, {
  required String title,
  required List<MultiSelectOption<T>> options,
  required Set<T> selected,
}) => showModalBottomSheet<Set<T>>(
  context: context,
  useRootNavigator: true,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (_) =>
      _MultiSelect<T>(title: title, options: options, initial: selected),
);

class _MultiSelect<T> extends StatefulWidget {
  const _MultiSelect({
    required this.title,
    required this.options,
    required this.initial,
  });

  final String title;
  final List<MultiSelectOption<T>> options;
  final Set<T> initial;

  @override
  State<_MultiSelect<T>> createState() => _MultiSelectState<T>();
}

class _MultiSelectState<T> extends State<_MultiSelect<T>> {
  /// Выбор внутри шторки — до «Готово» (локальное состояние вида).
  late Set<T> _selected = <T>{...widget.initial};

  void _toggle(T value) => setState(() {
    _selected = <T>{..._selected};
    if (!_selected.remove(value)) _selected.add(value);
  });

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.75,
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 8, 4),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      widget.title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  TextButton(
                    onPressed: _selected.isEmpty
                        ? null
                        : () => setState(() => _selected = <T>{}),
                    child: Text(l.filterReset),
                  ),
                ],
              ),
            ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: <Widget>[
                  for (final MultiSelectOption<T> o in widget.options)
                    CheckboxListTile(
                      value: _selected.contains(o.value),
                      onChanged: (_) => _toggle(o.value),
                      secondary: o.leading,
                      title: Text(o.label),
                      subtitle: o.subtitle == null ? null : Text(o.subtitle!),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(_selected),
                child: Text(l.filterDone),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
