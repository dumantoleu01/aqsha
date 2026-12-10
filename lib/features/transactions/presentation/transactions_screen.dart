import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/calendar/calendar_month.dart';
import '../../../core/di/injection.dart';
import '../../../core/router/app_routes.dart';
import '../../../core/router/hide_nav_bar_notification.dart';
import 'cubit/transactions_cubit.dart';
import 'cubit/transactions_state.dart';
import 'widgets/ledger_account_bar.dart';
import 'widgets/month_app_bar.dart';
import 'widgets/month_ledger_page.dart';
import 'widgets/month_picker_sheet.dart';
import 'widgets/selection_action_bar.dart';
import 'widgets/selection_app_bar.dart';

/// «Операции» за месяц: шапка с месяцем, «Все счета ▾» (или выбранные
/// счета с остатком), итоги месяца, записи по дням. Свайп влево-вправо — соседний месяц (будущих нет). Долгий тап — режим
/// выбора: своя шапка и панель действий, нижняя панель приложения
/// прячется. [openRequest] — открыть месяц по переходу с другой вкладки
/// («Отчёты → Статистика»).
class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key, this.openRequest});

  final LedgerMonthRequest? openRequest;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TransactionsCubit>(
      create: (_) => getIt<TransactionsCubit>(),
      child: _MonthsView(openRequest: openRequest),
    );
  }
}

class _MonthsView extends StatefulWidget {
  const _MonthsView({required this.openRequest});

  final LedgerMonthRequest? openRequest;

  @override
  State<_MonthsView> createState() => _MonthsViewState();
}

class _MonthsViewState extends State<_MonthsView> {
  late final TransactionsCubit _cubit = context.read<TransactionsCubit>();

  @override
  void initState() {
    super.initState();
    _open(widget.openRequest);
  }

  /// Новый переход «открыть месяц» — даже на тот же адрес.
  @override
  void didUpdateWidget(_MonthsView old) {
    super.didUpdateWidget(old);
    if (!identical(old.openRequest, widget.openRequest)) {
      _open(widget.openRequest);
    }
  }

  void _open(LedgerMonthRequest? request) {
    if (request != null) _cubit.showMonth(request.month);
  }

  /// Страница 0 — текущий месяц, 1 — прошлый и т. д. (PageView с
  /// `reverse`: свайп вправо уводит в прошлое).
  late final PageController _pages = PageController(
    initialPage: _pageOf(_cubit.state.month),
  );

  int _pageOf(CalendarMonth month) => month.monthsUntil(_cubit.currentMonth);

  CalendarMonth _monthAt(int page) => _cubit.currentMonth.plus(-page);

  static bool _selecting(TransactionsState s) =>
      s is TransactionsLoaded && s.isSelecting;

  /// Месяц сменили не свайпом (выбор месяца) — листаем к нему.
  void _followMonth(BuildContext context, TransactionsState s) {
    final int page = _pageOf(s.month);
    if (_pages.hasClients && _pages.page?.round() != page) {
      _pages.jumpToPage(page);
    }
  }

  Future<void> _pickMonth() async {
    final CalendarMonth? month = await showMonthPicker(
      context,
      selected: _cubit.state.month,
    );
    if (month != null) _cubit.showMonth(month);
  }

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: <BlocListener<TransactionsCubit, TransactionsState>>[
        BlocListener<TransactionsCubit, TransactionsState>(
          listenWhen: (TransactionsState a, TransactionsState b) =>
              a.month != b.month,
          listener: _followMonth,
        ),
        BlocListener<TransactionsCubit, TransactionsState>(
          listenWhen: (TransactionsState a, TransactionsState b) =>
              _selecting(a) != _selecting(b),
          listener: (BuildContext context, TransactionsState s) =>
              HideNavBarNotification(hidden: _selecting(s)).dispatch(context),
        ),
      ],
      child: BlocBuilder<TransactionsCubit, TransactionsState>(
        builder: (BuildContext context, TransactionsState state) =>
            state is TransactionsLoaded && state.isSelecting
            ? _selection(state)
            : _months(state),
      ),
    );
  }

  Widget _months(TransactionsState state) => Scaffold(
    appBar: MonthAppBar(
      month: state.month,
      accountIds: state.accountIds,
      onPick: _pickMonth,
    ),
    body: _body(state, selecting: false),
  );

  Widget _selection(TransactionsLoaded state) => PopScope(
    canPop: false,
    onPopInvokedWithResult: (bool didPop, Object? _) {
      if (!didPop) _cubit.clearSelection();
    },
    child: Scaffold(
      appBar: SelectionAppBar(state: state, cubit: _cubit),
      bottomNavigationBar: SelectionActionBar(
        cubit: _cubit,
        count: state.selected.length,
      ),
      body: _body(state, selecting: true),
    ),
  );

  /// Строка счёта не листается вместе с месяцами.
  Widget _body(TransactionsState state, {required bool selecting}) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      LedgerAccountBar(state: state, cubit: _cubit),
      Expanded(child: _pager(state, selecting: selecting)),
    ],
  );

  Widget _pager(TransactionsState state, {required bool selecting}) =>
      PageView.builder(
        controller: _pages,
        reverse: true,
        physics: selecting ? const NeverScrollableScrollPhysics() : null,
        onPageChanged: (int page) => _cubit.showMonth(_monthAt(page)),
        itemBuilder: (BuildContext context, int page) =>
            state is TransactionsLoaded && state.month == _monthAt(page)
            ? MonthLedgerPage(state: state, today: _cubit.today)
            : const SizedBox.shrink(),
      );
}
