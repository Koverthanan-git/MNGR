import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:home_book/core/database/app_database.dart';
import 'package:home_book/core/security/app_lock_service.dart';
import 'package:home_book/core/security/backup_crypto.dart';
import 'package:home_book/core/security/backup_service.dart';
import 'package:home_book/core/sync/hlc.dart';
import 'package:home_book/modules/finance/data/finance_repository.dart';
import 'package:home_book/modules/finance/domain/models.dart';
import 'package:home_book/modules/finance/domain/statement_parser.dart';
import 'package:test/test.dart';

Uint8List _buildMinimalXlsx() {
  final archive = Archive();
  const contentTypes = '''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
  <Default Extension="xml" ContentType="application/xml"/>
</Types>''';
  const sharedStrings = '''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<sst xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" count="5" uniqueCount="5">
  <si><t>Date</t></si>
  <si><t>Particulars</t></si>
  <si><t>Debit</t></si>
  <si><t>Credit</t></si>
  <si><t>Aavin Milk</t></si>
</sst>''';
  const sheet1 = '''<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">
  <sheetData>
    <row r="1">
      <c r="A1" t="s"><v>0</v></c>
      <c r="B1" t="s"><v>1</v></c>
      <c r="C1" t="s"><v>2</v></c>
      <c r="D1" t="s"><v>3</v></c>
    </row>
    <row r="2">
      <c r="A2" t="inlineStr"><is><t>15/11/2026</t></is></c>
      <c r="B2" t="s"><v>4</v></c>
      <c r="C2"><v>60.50</v></c>
    </row>
    <row r="3">
      <c r="A3" t="inlineStr"><is><t>01/12/2026</t></is></c>
      <c r="B3" t="inlineStr"><is><t>Salary Credit</t></is></c>
      <c r="D3"><v>50000</v></c>
    </row>
  </sheetData>
</worksheet>''';

  for (final entry in [
    ('[Content_Types].xml', contentTypes),
    ('xl/sharedStrings.xml', sharedStrings),
    ('xl/worksheets/sheet1.xml', sheet1),
  ]) {
    final bytes = utf8.encode(entry.$2);
    archive.addFile(ArchiveFile(entry.$1, bytes.length, bytes));
  }
  return Uint8List.fromList(ZipEncoder().encode(archive));
}

Uint8List _buildMinimalTextPdf(List<String> lines) {
  final contentBuf = StringBuffer('BT /F1 10 Tf ');
  var y = 760;
  for (final line in lines) {
    final escaped = line.replaceAll('\\', '\\\\').replaceAll('(', '\\(').replaceAll(')', '\\)');
    contentBuf.writeln('1 0 0 1 40 $y Tm ($escaped) Tj');
    y -= 18;
  }
  contentBuf.write('ET');
  final streamBytes = utf8.encode(contentBuf.toString());

  final objects = <String>[
    '1 0 obj << /Type /Catalog /Pages 2 0 R >> endobj\n',
    '2 0 obj << /Type /Pages /Kids [3 0 R] /Count 1 >> endobj\n',
    '3 0 obj << /Type /Page /Parent 2 0 R /MediaBox [0 0 612 792] /Contents 4 0 R /Resources << /Font << /F1 5 0 R >> >> >> endobj\n',
    '4 0 obj << /Length ${streamBytes.length} >> stream\n${contentBuf.toString()}\nendstream endobj\n',
    '5 0 obj << /Type /Font /Subtype /Type1 /BaseFont /Helvetica >> endobj\n',
  ];

  final pdf = StringBuffer('%PDF-1.4\n');
  final offsets = <int>[0];
  for (final obj in objects) {
    offsets.add(pdf.length);
    pdf.write(obj);
  }
  final xrefOffset = pdf.length;
  pdf.writeln('xref');
  pdf.writeln('0 ${objects.length + 1}');
  pdf.writeln('0000000000 65535 f ');
  for (var i = 1; i <= objects.length; i++) {
    pdf.writeln('${offsets[i].toString().padLeft(10, '0')} 00000 n ');
  }
  pdf.writeln('trailer << /Size ${objects.length + 1} /Root 1 0 R >>');
  pdf.writeln('startxref');
  pdf.writeln('$xrefOffset');
  pdf.writeln('%%EOF');
  return Uint8List.fromList(utf8.encode(pdf.toString()));
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  group('StatementParser (CSV, XLSX, PDF) & Duplicate Detection', () {
    test('parses CSV bank statement with BOM, Indian dates, Debit/Credit, and duplicates', () async {
      final db = AppDatabase.inMemory();
      final repo = FinanceRepository(db: db, clock: HlcClock(deviceId: 'dev_imp'));
      final owner = await repo.getActiveMember();
      final bank = await repo.saveAccount(
        actor: owner,
        name: 'SBI',
        type: AccountType.bank,
        openingBalancePaise: 1000000, // ₹10,000
      );
      final cats = await repo.getCategories();

      // Existing entry that should trigger duplicate detection
      await repo.saveTransaction(
        actor: owner,
        type: TransactionType.expense,
        accountId: bank.id,
        categoryId: 'cat_grocery',
        amountPaise: 50000,
        dateIso: '2026-11-10',
        payee: 'Nilgiris',
      );

      final csvText = '\uFEFFDate,Narration,Debit,Credit,Category\n'
          '10/11/2026,Nilgiris,500.00,,Grocery\n'
          '12/11/2026,TNEB Bill,"1,250.50",,Electricity\n'
          '12/11/2026,TNEB Bill,"1,250.50",,Electricity\n'
          '15/11/2026,Rent Received,,"12,000.00",Rental Income\n';

      final table = StatementParser.parseBytes(
        bytes: Uint8List.fromList(utf8.encode(csvText)),
        format: StatementFileFormat.csv,
      );
      final mapping = StatementParser.guessMapping(table);
      final drafts = StatementParser.buildDraftRows(
        table: table,
        mapping: mapping,
        defaultAccountId: bank.id,
        categories: cats,
        existingTransactions: await repo.getTransactions(),
      );

      expect(drafts.length, 4);
      expect(drafts[0].isDuplicate, isTrue);
      expect(drafts[0].include, isFalse);
      expect(drafts[1].isDuplicate, isFalse);
      expect(drafts[1].amountPaise, 125050);
      expect(drafts[1].categoryId, 'cat_electricity');
      expect(drafts[2].isDuplicate, isTrue); // intra-file duplicate
      expect(drafts[3].type, TransactionType.income);
      expect(drafts[3].amountPaise, 1200000);

      // Import with preserveCurrentBalances: true -> live balance MUST remain ₹9,500!
      final beforeBal = (await repo.computeNetWorth()).accountBalancesPaise[bank.id];
      expect(beforeBal, 950000);

      final res = await repo.importTransactions(
        actor: owner,
        rows: drafts,
        preserveCurrentBalances: true,
      );
      expect(res.importedCount, 2);

      final afterBal = (await repo.computeNetWorth()).accountBalancesPaise[bank.id];
      expect(afterBal, 950000);
      expect((await repo.getTransactions()).length, 3); // 1 existing + 2 imported
      await db.close();
    });

    test('parses real .xlsx Excel zip workbook with shared and inline strings', () {
      final bytes = _buildMinimalXlsx();
      final table = StatementParser.parseBytes(bytes: bytes, format: StatementFileFormat.xlsx);
      final mapping = StatementParser.guessMapping(table);
      expect(mapping.dateColumn, 0);
      expect(mapping.debitColumn, 2);
      expect(mapping.creditColumn, 3);

      final drafts = StatementParser.buildDraftRows(
        table: table,
        mapping: mapping,
        defaultAccountId: 'acc1',
        categories: const [],
        existingTransactions: const [],
      );
      expect(drafts.length, 2);
      expect(drafts[0].dateIso, '2026-11-15');
      expect(drafts[0].payee, 'Aavin Milk');
      expect(drafts[0].type, TransactionType.expense);
      expect(drafts[0].amountPaise, 6050);
      expect(drafts[1].dateIso, '2026-12-01');
      expect(drafts[1].type, TransactionType.income);
      expect(drafts[1].amountPaise, 5000000);
    });

    test('extracts transaction rows from text-based PDF statements', () {
      final pdfBytes = _buildMinimalTextPdf([
        'Statement of Account',
        '18/11/2026   UPI/Swiggy Food       345.00 DR   9655.00',
        '20/11/2026   NEFT Interest       120.00 CR   9775.00',
      ]);
      final table = StatementParser.parseBytes(bytes: pdfBytes, format: StatementFileFormat.pdf);
      expect(table.rows, isNotEmpty);

      final drafts = StatementParser.buildDraftRows(
        table: table,
        mapping: StatementParser.guessMapping(table),
        defaultAccountId: 'acc1',
        categories: const [],
        existingTransactions: const [],
      );
      expect(drafts.length, 2);
      expect(drafts[0].dateIso, '2026-11-18');
      expect(drafts[0].paymentMethod, PaymentMethod.upi);
      expect(drafts[0].amountPaise, 34500);
      expect(drafts[0].type, TransactionType.expense);
      expect(drafts[1].dateIso, '2026-11-20');
      expect(drafts[1].type, TransactionType.income);
      expect(drafts[1].amountPaise, 12000);
    });

    test('neutralizes CSV formula injection characters', () {
      expect(StatementParser.sanitizeCsvCell('=HYPERLINK("http://x")'), "'=HYPERLINK(\"http://x\")");
      expect(StatementParser.sanitizeCsvCell('+1+2'), "'+1+2");
      expect(StatementParser.sanitizeCsvCell('Tea Shop'), 'Tea Shop');
    });
  });

  group('Security Hardening: PIN Backoff & Backup Integrity Check', () {
    test('enforces exponential lockout after 5 wrong PIN attempts', () async {
      var now = 1000000;
      final lock = AppLockService(
        secretStore: InMemorySecretStore(),
        pbkdf2Iterations: 1000,
        nowMs: () => now,
      );
      await lock.setPin('2468');

      for (var i = 0; i < 4; i++) {
        expect(await lock.verifyPin('0000'), isFalse);
        expect(await lock.getLockoutRemainingSeconds(), 0);
      }

      // 5th failure locks out for 30s
      expect(await lock.verifyPin('0000'), isFalse);
      expect(await lock.getLockoutRemainingSeconds(), 30);

      // Even the correct PIN is rejected while locked out
      expect(await lock.verifyPin('2468'), isFalse);

      // After 31 seconds cooldown expires, correct PIN unlocks and resets attempts
      now += 31000;
      expect(await lock.getLockoutRemainingSeconds(), 0);
      expect(await lock.verifyPin('2468'), isTrue);
      expect(await lock.getFailedAttempts(), 0);
    });

    test('verifyBackup checks integrity and returns counts without modifying DB', () async {
      final db = AppDatabase.inMemory();
      final repo = FinanceRepository(db: db, clock: HlcClock(deviceId: 'dev_sec'));
      final owner = await repo.getActiveMember();
      final cash = await repo.saveAccount(
        actor: owner,
        name: 'Wallet',
        type: AccountType.cash,
        openingBalancePaise: 50000,
      );
      await repo.saveTransaction(
        actor: owner,
        type: TransactionType.expense,
        accountId: cash.id,
        categoryId: 'cat_tea_coffee',
        amountPaise: 1500,
        dateIso: '2026-12-29',
      );

      final svc = BackupService(db: db, crypto: BackupCrypto(pbkdf2Iterations: 1000));
      final enc = await svc.createEncryptedBackup(actor: owner, passphrase: 'strong-pass-123');
      final info = await svc.verifyBackup(encryptedEnvelope: enc, passphrase: 'strong-pass-123');
      expect(info.accounts, 1);
      expect(info.transactions, 1);
      await db.close();
    });
  });
}
