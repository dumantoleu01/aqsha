import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/festive_cubit.dart';

/// При возвращении в приложение проверяет праздники заново: за ночь могло
/// начаться или кончиться окно праздника.
class FestiveResumeCheck extends StatefulWidget {
  const FestiveResumeCheck({super.key, required this.child});

  final Widget child;

  @override
  State<FestiveResumeCheck> createState() => _FestiveResumeCheckState();
}

class _FestiveResumeCheckState extends State<FestiveResumeCheck> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () => context.read<FestiveCubit?>()?.check(),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
