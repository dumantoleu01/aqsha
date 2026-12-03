import 'package:flutter/widgets.dart';

/// Сообщает действующий язык приложения (с учётом «как в системе») —
/// при первом построении и при каждой смене. Сам ничего не рисует.
class AppLanguageListener extends StatefulWidget {
  const AppLanguageListener({
    super.key,
    required this.onChanged,
    required this.child,
  });

  final ValueChanged<String> onChanged;
  final Widget child;

  @override
  State<AppLanguageListener> createState() => _AppLanguageListenerState();
}

class _AppLanguageListenerState extends State<AppLanguageListener> {
  String? _reported;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final String code = Localizations.localeOf(context).languageCode;
    if (code == _reported) return;
    _reported = code;
    widget.onChanged(code);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
