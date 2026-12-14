import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/skin_context.dart';
import '../../../../core/ui/form_rows.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/feedback_cubit.dart';
import '../cubit/feedback_state.dart';
import 'feedback_kind_picker.dart';

/// Форма отзыва: тип, текст, контакт для ответа и что именно уйдёт.
class FeedbackForm extends StatelessWidget {
  const FeedbackForm({
    super.key,
    required this.state,
    required this.text,
    required this.contact,
  });

  final FeedbackState state;
  final TextEditingController text;
  final TextEditingController contact;

  bool get _sending => state.status == FeedbackStatus.sending;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    final TextStyle? muted = Theme.of(
      context,
    ).textTheme.bodyMedium?.copyWith(color: context.skin.muted);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      children: <Widget>[
        Text(l.fbIntro, style: muted),
        const SizedBox(height: 16),
        FeedbackKindPicker(
          selected: state.kind,
          onChanged: _sending ? null : context.read<FeedbackCubit>().pickKind,
        ),
        const SizedBox(height: 12),
        _FieldCard(
          child: TextField(
            controller: text,
            enabled: !_sending,
            minLines: 6,
            maxLines: 12,
            maxLength: 2000,
            textCapitalization: TextCapitalization.sentences,
            decoration: inlineFieldDecoration(l.fbTextHint),
          ),
        ),
        FormSectionLabel(l.fbContactLabel),
        _FieldCard(
          child: TextField(
            controller: contact,
            enabled: !_sending,
            maxLength: 100,
            keyboardType: TextInputType.emailAddress,
            autocorrect: false,
            decoration: inlineFieldDecoration(
              l.fbContactHint,
            ).copyWith(counterText: ''),
          ),
        ),
        const SizedBox(height: 12),
        Text(l.fbPrivacy, style: muted),
        const SizedBox(height: 20),
        _SendButton(sending: _sending, text: text, onSend: () => _send(context)),
      ],
    );
  }

  void _send(BuildContext context) {
    FocusScope.of(context).unfocus();
    context.read<FeedbackCubit>().send(
      text: text.text,
      contact: contact.text,
      language: Localizations.localeOf(context).languageCode,
    );
  }
}

class _FieldCard extends StatelessWidget {
  const _FieldCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 4),
      child: child,
    ),
  );
}

/// «Отправить»: неактивна без текста; во время отправки — кружок.
class _SendButton extends StatelessWidget {
  const _SendButton({
    required this.sending,
    required this.text,
    required this.onSend,
  });

  final bool sending;
  final TextEditingController text;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: text,
      builder: (BuildContext context, TextEditingValue value, _) =>
          FilledButton(
            onPressed: sending || value.text.trim().isEmpty ? null : onSend,
            child: sending
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(AppLocalizations.of(context).fbSend),
          ),
    );
  }
}
