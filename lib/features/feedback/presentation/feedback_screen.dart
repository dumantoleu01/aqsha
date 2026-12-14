import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/injection.dart';
import '../../../l10n/app_localizations.dart';
import 'cubit/feedback_cubit.dart';
import 'cubit/feedback_state.dart';
import 'widgets/feedback_form.dart';
import 'widgets/feedback_sent_view.dart';

/// «Настройки → Обратная связь»: ошибка, идея или жалоба — уходит
/// разработчику в Telegram и таблицу отзывов.
class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  final TextEditingController _text = TextEditingController();
  final TextEditingController _contact = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    _contact.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<FeedbackCubit>(
      create: (_) => getIt<FeedbackCubit>(),
      child: Scaffold(
        appBar: AppBar(title: Text(AppLocalizations.of(context).fbTitle)),
        body: BlocConsumer<FeedbackCubit, FeedbackState>(
          listenWhen: (FeedbackState a, FeedbackState b) =>
              a.status != b.status,
          listener: _onStatus,
          builder: (BuildContext context, FeedbackState state) =>
              state.status == FeedbackStatus.sent
              ? FeedbackSentView(withReply: _contact.text.trim().isNotEmpty)
              : FeedbackForm(state: state, text: _text, contact: _contact),
        ),
      ),
    );
  }

  void _onStatus(BuildContext context, FeedbackState state) {
    if (state.status != FeedbackStatus.failed) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).fbFailed)),
    );
  }
}
