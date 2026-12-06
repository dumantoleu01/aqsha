import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/data_transfer/domain/table_columns.dart';
import 'package:aqsha/features/data_transfer/domain/table_export_labels.dart';

/// Подписи экспорта как в ARB — для тестов домена без локализации.
const TableExportLabels tableLabelsRu = TableExportLabels(
  languageCode: 'ru',
  headers: <AqshaColumn, String>{
    AqshaColumn.date: 'Дата',
    AqshaColumn.time: 'Время',
    AqshaColumn.type: 'Тип',
    AqshaColumn.amount: 'Сумма',
    AqshaColumn.currency: 'Валюта',
    AqshaColumn.account: 'Счёт',
    AqshaColumn.transferAccount: 'Счёт получателя',
    AqshaColumn.category: 'Категория',
    AqshaColumn.note: 'Заметка',
    AqshaColumn.merchant: 'Место',
    AqshaColumn.source: 'Источник',
  },
  types: <EntryType, String>{
    EntryType.expense: 'Расход',
    EntryType.income: 'Доход',
    EntryType.transfer: 'Перевод',
  },
  sources: <TransactionSource, String>{
    TransactionSource.manual: 'Вручную',
    TransactionSource.autoPush: 'Пуш банка',
    TransactionSource.import: 'Выписка',
    TransactionSource.walletPay: 'Apple Pay',
  },
);

const TableExportLabels tableLabelsKk = TableExportLabels(
  languageCode: 'kk',
  headers: <AqshaColumn, String>{
    AqshaColumn.date: 'Күні',
    AqshaColumn.time: 'Уақыты',
    AqshaColumn.type: 'Түрі',
    AqshaColumn.amount: 'Сомасы',
    AqshaColumn.currency: 'Валюта',
    AqshaColumn.account: 'Шот',
    AqshaColumn.transferAccount: 'Алушы шот',
    AqshaColumn.category: 'Санат',
    AqshaColumn.note: 'Ескертпе',
    AqshaColumn.merchant: 'Орны',
    AqshaColumn.source: 'Көзі',
  },
  types: <EntryType, String>{
    EntryType.expense: 'Шығыс',
    EntryType.income: 'Кіріс',
    EntryType.transfer: 'Аударым',
  },
  sources: <TransactionSource, String>{
    TransactionSource.manual: 'Қолмен',
    TransactionSource.autoPush: 'Банк хабарламасы',
    TransactionSource.import: 'Үзінді көшірме',
    TransactionSource.walletPay: 'Apple Pay',
  },
);
