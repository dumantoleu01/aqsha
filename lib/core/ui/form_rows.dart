import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/skin_context.dart';
import '../theme/skin_tokens.dart';

/// Карточка строк формы: строки через тонкий разделитель.
class FormRowsCard extends StatelessWidget {
  const FormRowsCard({super.key, required this.rows});

  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        children: <Widget>[
          for (final (int i, Widget row) in rows.indexed) ...<Widget>[
            if (i > 0) const Divider(indent: 14, endIndent: 14),
            row,
          ],
        ],
      ),
    );
  }
}

/// Строка формы: подпись слева, значение справа; с [onTap] — шеврон.
/// Вместо текста значения можно передать [child] (например, поле ввода).
class FormRow extends StatelessWidget {
  const FormRow({
    super.key,
    required this.label,
    this.value,
    this.child,
    this.onTap,
  }) : assert(value != null || child != null, 'Нужно value или child');

  final String label;
  final String? value;
  final Widget? child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final SkinTokens skin = context.skin;
    final TextTheme text = Theme.of(context).textTheme;
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            children: <Widget>[
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 168),
                child: Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodyMedium?.copyWith(color: skin.muted),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child:
                    child ??
                    Text(
                      value!,
                      textAlign: TextAlign.end,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodyMedium?.copyWith(
                        color: skin.ink,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
              ),
              if (onTap != null) ...<Widget>[
                const SizedBox(width: 4),
                Icon(Icons.chevron_right, size: 20, color: skin.muted),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Подпись секции формы: мелко, заглавными, приглушённо.
class FormSectionLabel extends StatelessWidget {
  const FormSectionLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 14, 4, 8),
      child: Text(
        text.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: context.skin.muted,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

/// Поле внутри строки формы: без заливки и рамок темы стиля.
InputDecoration inlineFieldDecoration(String hint) => InputDecoration(
  hintText: hint,
  filled: false,
  isDense: true,
  contentPadding: EdgeInsets.zero,
  border: InputBorder.none,
  enabledBorder: InputBorder.none,
  focusedBorder: InputBorder.none,
);

/// Поле без рамки, выровненное вправо, — внутри строки формы. [number] —
/// клавиатура суммы.
class InlineTextField extends StatelessWidget {
  const InlineTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.number = false,
    this.digits,
  });

  final TextEditingController controller;
  final String hint;
  final bool number;

  /// Только цифры, не больше [digits] штук (цифровая клавиатура).
  final int? digits;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      textAlign: TextAlign.end,
      textCapitalization: TextCapitalization.sentences,
      keyboardType: digits != null
          ? TextInputType.number
          : number
          ? const TextInputType.numberWithOptions(decimal: true)
          : TextInputType.text,
      inputFormatters: digits == null
          ? null
          : <TextInputFormatter>[
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(digits),
            ],
      style: const TextStyle(fontWeight: FontWeight.w600),
      decoration: inlineFieldDecoration(hint),
    );
  }
}
