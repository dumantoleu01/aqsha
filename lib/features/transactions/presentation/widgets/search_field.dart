import 'package:flutter/material.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/theme/skin_tokens.dart';
import '../../../../l10n/app_localizations.dart';

/// Строка поиска с автофокусом и «✕» — очистить.
class SearchField extends StatefulWidget {
  const SearchField({
    super.key,
    required this.onChanged,
    this.autofocus = true,
  });

  final ValueChanged<String> onChanged;

  /// Сразу поднять клавиатуру (нет, если поиск открыт с готовым фильтром).
  final bool autofocus;

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  final TextEditingController _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _changed(String text) {
    setState(() {}); // показать или спрятать «✕»
    widget.onChanged(text);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final SkinTokens skin = context.skin;
    final OutlineInputBorder border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(skin.controlRadius),
      borderSide: BorderSide.none,
    );
    return TextField(
      controller: _text,
      autofocus: widget.autofocus,
      textInputAction: TextInputAction.search,
      onChanged: _changed,
      decoration: InputDecoration(
        isDense: true,
        filled: true,
        fillColor: skin.surface2,
        hintText: l.searchHint,
        prefixIcon: Icon(Icons.search_rounded, color: skin.muted),
        suffixIcon: _text.text.isEmpty
            ? null
            : IconButton(
                tooltip: l.searchClear,
                icon: Icon(Icons.cancel_rounded, color: skin.muted, size: 20),
                onPressed: () {
                  _text.clear();
                  _changed('');
                },
              ),
        border: border,
        enabledBorder: border,
        focusedBorder: border,
        contentPadding: const EdgeInsets.symmetric(vertical: 10),
      ),
    );
  }
}
