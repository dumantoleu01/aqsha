import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';

/// «Благодарности»: лицензии пакетов, шрифта Inter и картинок Fluent Emoji.
class CreditsTile extends StatelessWidget {
  const CreditsTile({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l = AppLocalizations.of(context);
    return ListTile(
      leading: const Icon(Icons.favorite_border_rounded),
      title: Text(l.setCredits),
      subtitle: Text(l.setCreditsHint),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => showLicensePage(context: context, applicationName: 'Aqsha'),
    );
  }
}
