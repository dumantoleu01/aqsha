import 'package:aqsha/core/enums.dart';
import 'package:aqsha/features/data_transfer/domain/csv_columns.dart';
import 'package:aqsha/features/data_transfer/domain/csv_export.dart';

/// Подписи экспорта как в ARB — для тестов домена без локализации.
const CsvExportLabels csvLabelsRu = CsvExportLabels(
  languageCode: 'ru',
  headers: <AqshaCsvColumn, String>{
    AqshaCsvColumn.date: 'Дата',
    AqshaCsvColumn.time: 'Время',
    AqshaCsvColumn.type: 'Тип',
    AqshaCsvColumn.amount: 'Сумма',
    AqshaCsvColumn.currency: 'Валюта',
    AqshaCsvColumn.account: 'Счёт',
    AqshaCsvColumn.transferAccount: 'Счёт получателя',
    AqshaCsvColumn.category: 'Категория',
    AqshaCsvColumn.note: 'Заметка',
    AqshaCsvColumn.merchant: 'Место',
    AqshaCsvColumn.source: 'Источник',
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

const CsvExportLabels csvLabelsKk = CsvExportLabels(
  languageCode: 'kk',
  headers: <AqshaCsvColumn, String>{
    AqshaCsvColumn.date: 'Күні',
    AqshaCsvColumn.time: 'Уақыты',
    AqshaCsvColumn.type: 'Түрі',
    AqshaCsvColumn.amount: 'Сомасы',
    AqshaCsvColumn.currency: 'Валюта',
    AqshaCsvColumn.account: 'Шот',
    AqshaCsvColumn.transferAccount: 'Алушы шот',
    AqshaCsvColumn.category: 'Санат',
    AqshaCsvColumn.note: 'Ескертпе',
    AqshaCsvColumn.merchant: 'Орны',
    AqshaCsvColumn.source: 'Көзі',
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
