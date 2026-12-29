import 'package:csv/csv.dart';

import '../../../core/money/money.dart';
import 'models.dart';
import 'statement_parser.dart';

class CsvExporter {
  const CsvExporter._();

  static String exportTransactions({
    required List<TransactionRecord> transactions,
    required Map<String, AccountRecord> accountsById,
    required Map<String, CategoryRecord> categoriesById,
  }) {
    final rows = <List<dynamic>>[
      [
        'Date',
        'Type',
        'Account',
        'ToAccount',
        'Category',
        'Amount',
        'Payee',
        'Method',
        'Status',
        'Note',
      ],
    ];

    for (final t in transactions) {
      if (t.isDeleted) continue;
      final acc = accountsById[t.accountId]?.name ?? t.accountId;
      final toAcc = t.toAccountId == null ? '' : (accountsById[t.toAccountId!]?.name ?? '');
      final cat = t.isSplit
          ? t.splits
              .where((s) => !s.isDeleted)
              .map((s) => '${categoriesById[s.categoryId]?.name ?? s.categoryId}:${IndianMoneyFormatter.formatInputPaise(s.amountPaise)}')
              .join(' | ')
          : (t.categoryId == null ? '' : (categoriesById[t.categoryId!]?.name ?? ''));

      rows.add([
        t.dateIso,
        t.type.storageValue,
        StatementParser.sanitizeCsvCell(acc),
        StatementParser.sanitizeCsvCell(toAcc),
        StatementParser.sanitizeCsvCell(cat),
        IndianMoneyFormatter.formatInputPaise(t.amountPaise),
        StatementParser.sanitizeCsvCell(t.payee),
        t.paymentMethod.storageValue,
        t.status.storageValue,
        StatementParser.sanitizeCsvCell(t.note),
      ]);
    }

    return csv.encode(rows);
  }
}
