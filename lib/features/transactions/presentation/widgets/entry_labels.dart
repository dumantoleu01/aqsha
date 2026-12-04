import '../../../../core/enums.dart';
import '../../../../core/ui/date_labels.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../capture/domain/payment_origin.dart';
import '../../../capture/presentation/widgets/capture_labels.dart';
import '../../domain/transaction_list_item.dart';

/// Откуда запись: «Apple Pay», «пуш Kaspi», «выписка», «вручную».
String entrySourceLabel(AppLocalizations l, TransactionListItem item) =>
    switch (item.source) {
      TransactionSource.manual => l.entrySrcManual,
      TransactionSource.import => l.entrySrcImport,
      TransactionSource.walletPay || TransactionSource.autoPush =>
        paymentOriginLabel(
              l,
              PaymentOrigin.of(
                source: item.source,
                merchant: item.merchant,
                note: item.note,
                accountName: item.accountName,
              ),
            ) ??
            l.srcPush,
    };

/// Подпись записи: категория · счёт · источник (категория — если она не
/// заголовок). У перевода — «со счёта → на счёт» (или «Перевод», если
/// маршрут уже в заголовке) · источник. [withDate] — с числом впереди
/// (результаты поиска).
String entrySubtitle(
  AppLocalizations l,
  TransactionListItem item,
  String lang, {
  bool withDate = false,
}) {
  final String title = item.title(lang);
  final String? category = item.categoryName(lang);
  return <String?>[
    if (withDate) shortDayMonth(item.date, lang),
    if (item.isTransfer)
      item.note == null ? l.entryTransfer : item.transferRoute
    else ...<String?>[if (category != title) category, item.accountName],
    entrySourceLabel(l, item),
  ].whereType<String>().join(' · ');
}
