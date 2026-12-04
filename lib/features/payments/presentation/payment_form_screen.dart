import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/di/injection.dart';
import '../../../core/router/app_routes.dart';
import '../../../l10n/app_localizations.dart';
import 'cubit/payment_form_cubit.dart';
import 'cubit/payment_form_state.dart';
import 'widgets/notifications_dialog.dart';
import 'widgets/payment_form_body.dart';

/// Новый платёж или правка [paymentId] (D2). Перед первым напоминанием —
/// пояснение, потом системный запрос уведомлений.
class PaymentFormScreen extends StatelessWidget {
  const PaymentFormScreen({super.key, this.paymentId});

  /// `null` — новый платёж.
  final int? paymentId;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return BlocProvider<PaymentFormCubit>(
      key: ValueKey<int?>(paymentId),
      create: (_) => getIt<PaymentFormCubit>()..load(paymentId: paymentId),
      child: MultiBlocListener(
        listeners: <BlocListener<PaymentFormCubit, PaymentFormState>>[
          BlocListener<PaymentFormCubit, PaymentFormState>(
            listenWhen: (PaymentFormState a, PaymentFormState b) =>
                b is PaymentFormDone || b is PaymentFormNotFound,
            listener: _close,
          ),
          BlocListener<PaymentFormCubit, PaymentFormState>(
            listenWhen: (PaymentFormState a, PaymentFormState b) =>
                b is PaymentFormReady &&
                b.askPermission &&
                !(a is PaymentFormReady && a.askPermission),
            listener: _askPermission,
          ),
        ],
        child: BlocBuilder<PaymentFormCubit, PaymentFormState>(
          buildWhen: (PaymentFormState a, PaymentFormState b) =>
              a.runtimeType != b.runtimeType,
          builder: (BuildContext context, PaymentFormState state) => Scaffold(
            appBar: AppBar(
              title: Text(paymentId == null ? l.payNew : l.payEdit),
            ),
            body: switch (state) {
              final PaymentFormReady ready => PaymentFormBody(initial: ready),
              PaymentFormLoading() => const SizedBox.expand(),
              PaymentFormDone() ||
              PaymentFormNotFound() => const SizedBox.shrink(),
            },
          ),
        ),
      ),
    );
  }

  Future<void> _askPermission(BuildContext context, PaymentFormState _) async {
    final PaymentFormCubit cubit = context.read<PaymentFormCubit>();
    final bool allow = await showNotificationsDialog(context);
    await cubit.answerPermission(allow: allow);
  }

  void _close(BuildContext context, PaymentFormState state) {
    if (state is PaymentFormNotFound) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).payNotFound)),
      );
    }
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.payments);
    }
  }
}
