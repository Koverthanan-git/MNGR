import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:csv/csv.dart';
import 'package:pdf_document/pdf_document.dart';
import 'package:pdf_graphics/pdf_graphics.dart';
import 'package:xml/xml.dart';

import '../../../core/money/money.dart';
import 'models.dart';

enum StatementFileFormat { csv, xlsx, pdf }

class StatementImportException implements Exception {
  const StatementImportException(this.message);
  final String message;

  @override
  String toString() => 'StatementImportException: $message';
}

class PdfPasswordRequiredException implements Exception {
  const PdfPasswordRequiredException(this.message);
  final String message;

  @override
  String toString() => 'PdfPasswordRequiredException: $message';
}

class RawStatementTable {
  const RawStatementTable({
    required this.format,
    required this.rows,
    this.warnings = const [],
  });

  final StatementFileFormat format;
  final List<List<String>> rows;
  final List<String> warnings;

  int get maxColumns =>
      rows.fold<int>(0, (best, row) => row.length > best ? row.length : best);
}

class StatementColumnMapping {
  const StatementColumnMapping({
    this.hasHeaderRow = true,
    this.dateColumn,
    this.payeeColumn,
    this.noteColumn,
    this.amountColumn,
    this.debitColumn,
    this.creditColumn,
    this.typeColumn,
    this.categoryColumn,
    this.paymentMethodColumn,
  });

  final bool hasHeaderRow;
  final int? dateColumn;
  final int? payeeColumn;
  final int? noteColumn;
  final int? amountColumn;
  final int? debitColumn;
  final int? creditColumn;
  final int? typeColumn;
  final int? categoryColumn;
  final int? paymentMethodColumn;

  StatementColumnMapping copyWith({
    bool? hasHeaderRow,
    int? dateColumn,
    bool clearDate = false,
    int? payeeColumn,
    bool clearPayee = false,
    int? noteColumn,
    bool clearNote = false,
    int? amountColumn,
    bool clearAmount = false,
    int? debitColumn,
    bool clearDebit = false,
    int? creditColumn,
    bool clearCredit = false,
    int? typeColumn,
    bool clearType = false,
    int? categoryColumn,
    bool clearCategory = false,
    int? paymentMethodColumn,
    bool clearMethod = false,
  }) {
    return StatementColumnMapping(
      hasHeaderRow: hasHeaderRow ?? this.hasHeaderRow,
      dateColumn: clearDate ? null : (dateColumn ?? this.dateColumn),
      payeeColumn: clearPayee ? null : (payeeColumn ?? this.payeeColumn),
      noteColumn: clearNote ? null : (noteColumn ?? this.noteColumn),
      amountColumn: clearAmount ? null : (amountColumn ?? this.amountColumn),
      debitColumn: clearDebit ? null : (debitColumn ?? this.debitColumn),
      creditColumn: clearCredit ? null : (creditColumn ?? this.creditColumn),
      typeColumn: clearType ? null : (typeColumn ?? this.typeColumn),
      categoryColumn: clearCategory ? null : (categoryColumn ?? this.categoryColumn),
      paymentMethodColumn: clearMethod ? null : (paymentMethodColumn ?? this.paymentMethodColumn),
    );
  }
}

class StatementDraftRow {
  StatementDraftRow({
    required this.sourceRowIndex,
    required this.include,
    required this.dateIso,
    required this.type,
    required this.accountId,
    this.toAccountId,
    this.categoryId,
    required this.amountPaise,
    this.payee = '',
    this.paymentMethod = PaymentMethod.bankTransfer,
    this.note = '',
    this.status = TransactionStatus.cleared,
    this.isDuplicate = false,
    this.duplicateReason,
  });

  final int sourceRowIndex;
  bool include;
  String dateIso;
  TransactionType type;
  String accountId;
  String? toAccountId;
  String? categoryId;
  int amountPaise;
  String payee;
  PaymentMethod paymentMethod;
  String note;
  TransactionStatus status;
  bool isDuplicate;
  String? duplicateReason;
}

/// Pure Dart parser for historical CSV, Excel (.xlsx), and PDF statements
/// with strict size caps, formula-safe reading, and duplicate detection.
class StatementParser {
  const StatementParser._();

  static const int maxFileBytes = 15 * 1024 * 1024; // 15 MB
  static const int maxXlsxEntryBytes = 25 * 1024 * 1024; // 25 MB (zip-bomb guard)
  static const int maxRows = 5000;

  static StatementFileFormat? detectFormat(String fileName) {
    final lower = fileName.toLowerCase();
    if (lower.endsWith('.csv') || lower.endsWith('.tsv') || lower.endsWith('.txt')) {
      return StatementFileFormat.csv;
    }
    if (lower.endsWith('.xlsx')) {
      return StatementFileFormat.xlsx;
    }
    if (lower.endsWith('.pdf')) {
      return StatementFileFormat.pdf;
    }
    return null;
  }

  static RawStatementTable parseBytes({
    required Uint8List bytes,
    required StatementFileFormat format,
    String pdfPassword = '',
  }) {
    if (bytes.isEmpty) {
      throw const StatementImportException('Selected file is empty.');
    }
    if (bytes.length > maxFileBytes) {
      throw const StatementImportException('File exceeds the 15 MB safety limit.');
    }

    return switch (format) {
      StatementFileFormat.csv => parseCsv(bytes),
      StatementFileFormat.xlsx => parseXlsx(bytes),
      StatementFileFormat.pdf => parsePdf(bytes, password: pdfPassword),
    };
  }

  static RawStatementTable parseCsv(Uint8List bytes) {
    var text = utf8.decode(bytes, allowMalformed: true);
    if (text.startsWith('\uFEFF')) {
      text = text.substring(1);
    }
    final decoded = csv.decode(text);
    final rows = <List<String>>[];
    for (final rawRow in decoded) {
      if (rows.length >= maxRows) break;
      final row = rawRow.map((cell) => (cell ?? '').toString().trim()).toList();
      if (row.any((c) => c.isNotEmpty)) {
        rows.add(row);
      }
    }
    final warnings = <String>[];
    if (decoded.length > maxRows) {
      warnings.add('Only the first $maxRows rows were loaded.');
    }
    return RawStatementTable(format: StatementFileFormat.csv, rows: rows, warnings: warnings);
  }

  static RawStatementTable parseXlsx(Uint8List bytes) {
    final Archive archive;
    try {
      archive = ZipDecoder().decodeBytes(bytes, verify: true);
    } on Object {
      throw const StatementImportException('Invalid or corrupted .xlsx Excel file.');
    }

    ArchiveFile? findEntry(String path) {
      final lower = path.toLowerCase();
      for (final file in archive.files) {
        if (file.isFile && file.name.toLowerCase() == lower) return file;
      }
      return null;
    }

    List<int> safeRead(ArchiveFile entry) {
      if (entry.size > maxXlsxEntryBytes) {
        throw const StatementImportException(
          'Excel sheet exceeds the safe decompression size limit.',
        );
      }
      final content = entry.content;
      if (content.length > maxXlsxEntryBytes) {
        throw const StatementImportException(
          'Excel sheet exceeds the safe decompression size limit.',
        );
      }
      return content;
    }

    // 1. Load shared strings table if present.
    final sharedStrings = <String>[];
    final sstEntry = findEntry('xl/sharedStrings.xml');
    if (sstEntry != null) {
      final sstDoc = XmlDocument.parse(utf8.decode(safeRead(sstEntry), allowMalformed: true));
      for (final si in sstDoc.findAllElements('si')) {
        final buf = StringBuffer();
        for (final t in si.findAllElements('t')) {
          buf.write(t.innerText);
        }
        sharedStrings.add(buf.toString().trim());
      }
    }

    // 2. Locate first worksheet.
    ArchiveFile? sheetEntry = findEntry('xl/worksheets/sheet1.xml');
    if (sheetEntry == null) {
      final candidates = archive.files
          .where((f) => f.isFile && f.name.toLowerCase().startsWith('xl/worksheets/sheet') && f.name.toLowerCase().endsWith('.xml'))
          .toList()
        ..sort((a, b) => a.name.compareTo(b.name));
      if (candidates.isNotEmpty) sheetEntry = candidates.first;
    }
    if (sheetEntry == null) {
      throw const StatementImportException('No worksheet found inside .xlsx file.');
    }

    final sheetDoc = XmlDocument.parse(utf8.decode(safeRead(sheetEntry), allowMalformed: true));
    final rows = <List<String>>[];
    final warnings = <String>[];

    for (final rowElem in sheetDoc.findAllElements('row')) {
      if (rows.length >= maxRows) {
        warnings.add('Only the first $maxRows rows were loaded.');
        break;
      }
      final cellsByIndex = <int, String>{};
      var maxIdx = -1;
      for (final c in rowElem.findElements('c')) {
        final ref = c.getAttribute('r') ?? '';
        final colIdx = _excelColRefToIndex(ref);
        final targetIdx = colIdx >= 0 ? colIdx : (maxIdx + 1);
        final type = c.getAttribute('t');
        String value = '';
        if (type == 's') {
          final vText = c.findElements('v').firstOrNull?.innerText.trim();
          final sIdx = int.tryParse(vText ?? '');
          if (sIdx != null && sIdx >= 0 && sIdx < sharedStrings.length) {
            value = sharedStrings[sIdx];
          }
        } else if (type == 'inlineStr') {
          final buf = StringBuffer();
          for (final t in c.findAllElements('t')) {
            buf.write(t.innerText);
          }
          value = buf.toString().trim();
        } else if (type == 'b') {
          final vText = c.findElements('v').firstOrNull?.innerText.trim();
          value = vText == '1' ? 'true' : 'false';
        } else {
          // Read cached value only — never evaluate Excel formulas.
          value = c.findElements('v').firstOrNull?.innerText.trim() ?? '';
        }
        cellsByIndex[targetIdx] = value;
        if (targetIdx > maxIdx) maxIdx = targetIdx;
      }
      if (maxIdx < 0) continue;
      final denseRow = List<String>.generate(maxIdx + 1, (i) => cellsByIndex[i] ?? '');
      if (denseRow.any((cell) => cell.isNotEmpty)) {
        rows.add(denseRow);
      }
    }

    return RawStatementTable(format: StatementFileFormat.xlsx, rows: rows, warnings: warnings);
  }

  static RawStatementTable parsePdf(Uint8List bytes, {String password = ''}) {
    final PdfDocument doc;
    try {
      doc = PdfDocument.open(bytes, password: password);
    } on Object catch (e) {
      if (e.runtimeType.toString().contains('Password') ||
          e.toString().toLowerCase().contains('password')) {
        throw const PdfPasswordRequiredException(
          'This PDF statement is password-protected. Please enter its password.',
        );
      }
      throw StatementImportException('Could not open PDF file: $e');
    }

    final rows = <List<String>>[];
    final warnings = <String>[];
    final totalPages = doc.pageCount;
    for (var pageIdx = 0; pageIdx < totalPages; pageIdx++) {
      if (rows.length >= maxRows) {
        warnings.add('Stopped after $maxRows lines.');
        break;
      }
      final pageText = PdfTextExtractor.extract(doc, pageIdx);
      final lineGroups = _groupRunsByLine(pageText.runs);
      for (final line in lineGroups) {
        final parsedCells = _splitPdfLineIntoCells(line);
        if (parsedCells.any((c) => c.isNotEmpty)) {
          rows.add(parsedCells);
        }
      }
    }

    if (rows.isEmpty) {
      warnings.add(
        'No selectable text found in this PDF. Scanned image PDFs require OCR or exporting as CSV/Excel.',
      );
    }
    return RawStatementTable(format: StatementFileFormat.pdf, rows: rows, warnings: warnings);
  }

  static List<List<PdfExtractedRun>> _groupRunsByLine(List<PdfExtractedRun> runs) {
    final nonEmpty = runs.where((r) => r.text.trim().isNotEmpty).toList();
    // Sort top-to-bottom (higher Y first in PDF space), then left-to-right.
    nonEmpty.sort((a, b) {
      final yDiff = b.bounds.bottom.compareTo(a.bounds.bottom);
      if (yDiff != 0) return yDiff;
      return a.bounds.left.compareTo(b.bounds.left);
    });

    const yTolerance = 4.0;
    final lines = <List<PdfExtractedRun>>[];
    for (final run in nonEmpty) {
      if (lines.isEmpty) {
        lines.add([run]);
        continue;
      }
      final currentLine = lines.last;
      final avgY = currentLine.first.bounds.bottom;
      if ((run.bounds.bottom - avgY).abs() <= yTolerance) {
        currentLine.add(run);
      } else {
        lines.add([run]);
      }
    }
    for (final line in lines) {
      line.sort((a, b) => a.bounds.left.compareTo(b.bounds.left));
    }
    return lines;
  }

  static List<String> _splitPdfLineIntoCells(List<PdfExtractedRun> line) {
    if (line.isEmpty) return const [];
    final cells = <String>[];
    final buf = StringBuffer(line.first.text.trim());
    var prevRight = line.first.bounds.right;

    for (var i = 1; i < line.length; i++) {
      final run = line[i];
      final gap = run.bounds.left - prevRight;
      if (gap > 10.0) {
        cells.add(buf.toString().trim());
        buf
          ..clear()
          ..write(run.text.trim());
      } else {
        if (gap > 1.5 && !buf.toString().endsWith(' ') && !run.text.startsWith(' ')) {
          buf.write(' ');
        }
        buf.write(run.text.trim());
      }
      prevRight = math.max(prevRight, run.bounds.right);
    }
    cells.add(buf.toString().trim());
    // Also split space-padded single-run rows (common in exported bank PDFs).
    final expanded = <String>[];
    for (final c in cells) {
      for (final part in c.split(RegExp(r'\s{2,}'))) {
        final trimmed = part.trim();
        if (trimmed.isNotEmpty) expanded.add(trimmed);
      }
    }
    return expanded;
  }

  static int _excelColRefToIndex(String cellRef) {
    final match = RegExp(r'^([A-Za-z]+)').firstMatch(cellRef);
    if (match == null) return -1;
    final letters = match.group(1)!.toUpperCase();
    var idx = 0;
    for (final code in letters.codeUnits) {
      idx = idx * 26 + (code - 64);
    }
    return idx - 1;
  }

  static StatementColumnMapping guessMapping(RawStatementTable table) {
    if (table.rows.isEmpty) return const StatementColumnMapping();
    final header = table.rows.first;
    int? dateCol, payeeCol, noteCol, amountCol, debitCol, creditCol, typeCol, catCol, methodCol;

    for (var i = 0; i < header.length; i++) {
      final h = header[i].toLowerCase().trim();
      if (dateCol == null && (h.contains('date') || h == 'dt')) {
        dateCol = i;
      } else if (debitCol == null &&
          (h.contains('debit') || h.contains('withdrawal') || h == 'dr' || h.contains('out'))) {
        debitCol = i;
      } else if (creditCol == null &&
          (h.contains('credit') || h.contains('deposit') || h == 'cr' || h.contains('in'))) {
        creditCol = i;
      } else if (amountCol == null && (h.contains('amount') || h.contains('amt'))) {
        amountCol = i;
      } else if (payeeCol == null &&
          (h.contains('payee') ||
              h.contains('narration') ||
              h.contains('description') ||
              h.contains('particulars') ||
              h.contains('merchant') ||
              h.contains('details'))) {
        payeeCol = i;
      } else if (noteCol == null && (h.contains('note') || h.contains('remark') || h.contains('ref'))) {
        noteCol = i;
      } else if (typeCol == null && (h.contains('type') || h.contains('dr/cr'))) {
        typeCol = i;
      } else if (catCol == null && h.contains('category')) {
        catCol = i;
      } else if (methodCol == null && (h.contains('method') || h.contains('mode'))) {
        methodCol = i;
      }
    }

    // If no headers matched at all (common in PDFs), treat rows heuristically as headerless.
    final foundAnyHeader = dateCol != null ||
        debitCol != null ||
        creditCol != null ||
        amountCol != null ||
        payeeCol != null;

    if (!foundAnyHeader && table.format == StatementFileFormat.pdf) {
      return const StatementColumnMapping(hasHeaderRow: false);
    }

    return StatementColumnMapping(
      hasHeaderRow: foundAnyHeader,
      dateColumn: dateCol,
      payeeColumn: payeeCol,
      noteColumn: noteCol,
      amountColumn: amountCol,
      debitColumn: debitCol,
      creditColumn: creditCol,
      typeColumn: typeCol,
      categoryColumn: catCol,
      paymentMethodColumn: methodCol,
    );
  }

  /// Builds editable draft rows from [table] using [mapping] (or smart PDF line extraction),
  /// marking duplicates against [existingTransactions] and within the batch itself.
  static List<StatementDraftRow> buildDraftRows({
    required RawStatementTable table,
    required StatementColumnMapping mapping,
    required String defaultAccountId,
    required List<CategoryRecord> categories,
    required List<TransactionRecord> existingTransactions,
    TransactionStatus defaultStatus = TransactionStatus.cleared,
    PaymentMethod defaultPaymentMethod = PaymentMethod.bankTransfer,
  }) {
    final fallbackExpenseCat = categories
        .where((c) => !c.isSystem && c.kind == CategoryKind.expense)
        .firstOrNull
        ?.id;
    final fallbackIncomeCat = categories
        .where((c) => !c.isSystem && c.kind == CategoryKind.income)
        .firstOrNull
        ?.id;

    final drafts = <StatementDraftRow>[];
    final startIdx = mapping.hasHeaderRow ? 1 : 0;

    final useHeuristicPdf = table.format == StatementFileFormat.pdf &&
        mapping.dateColumn == null &&
        mapping.amountColumn == null &&
        mapping.debitColumn == null &&
        mapping.creditColumn == null;

    for (var r = startIdx; r < table.rows.length; r++) {
      final row = table.rows[r];
      StatementDraftRow? draft;
      if (useHeuristicPdf) {
        draft = _extractPdfRowHeuristically(
          rowIndex: r,
          cells: row,
          defaultAccountId: defaultAccountId,
          defaultStatus: defaultStatus,
          defaultPaymentMethod: defaultPaymentMethod,
          fallbackExpenseCat: fallbackExpenseCat,
          fallbackIncomeCat: fallbackIncomeCat,
        );
      } else {
        draft = _extractMappedRow(
          rowIndex: r,
          cells: row,
          mapping: mapping,
          defaultAccountId: defaultAccountId,
          categories: categories,
          defaultStatus: defaultStatus,
          defaultPaymentMethod: defaultPaymentMethod,
          fallbackExpenseCat: fallbackExpenseCat,
          fallbackIncomeCat: fallbackIncomeCat,
        );
      }
      if (draft != null) {
        drafts.add(draft);
      }
    }

    // Duplicate detection against existing ledger + intra-file duplicates.
    final seenExisting = <String>{
      for (final t in existingTransactions)
        if (!t.isDeleted) _txnFingerprint(t.dateIso, t.type, t.amountPaise, t.payee, t.note),
    };
    final seenBatch = <String>{};

    for (final d in drafts) {
      final key = _txnFingerprint(d.dateIso, d.type, d.amountPaise, d.payee, d.note);
      if (seenExisting.contains(key)) {
        d.isDuplicate = true;
        d.include = false;
        d.duplicateReason = 'Matches existing ledger entry';
      } else if (seenBatch.contains(key)) {
        d.isDuplicate = true;
        d.include = false;
        d.duplicateReason = 'Duplicate row inside file';
      } else {
        seenBatch.add(key);
      }
    }

    return drafts;
  }

  static StatementDraftRow? _extractMappedRow({
    required int rowIndex,
    required List<String> cells,
    required StatementColumnMapping mapping,
    required String defaultAccountId,
    required List<CategoryRecord> categories,
    required TransactionStatus defaultStatus,
    required PaymentMethod defaultPaymentMethod,
    required String? fallbackExpenseCat,
    required String? fallbackIncomeCat,
  }) {
    String cell(int? idx) =>
        (idx != null && idx >= 0 && idx < cells.length) ? cells[idx].trim() : '';

    final dateIso = parseFlexibleDate(cell(mapping.dateColumn));
    if (dateIso == null) return null;

    TransactionType type = TransactionType.expense;
    int amountPaise = 0;

    final debitRaw = cell(mapping.debitColumn);
    final creditRaw = cell(mapping.creditColumn);
    final amtRaw = cell(mapping.amountColumn);

    if (mapping.debitColumn != null || mapping.creditColumn != null) {
      final debitPaise = _parseStatementAmountPaise(debitRaw)?.abs() ?? 0;
      final creditPaise = _parseStatementAmountPaise(creditRaw)?.abs() ?? 0;
      if (debitPaise > 0) {
        type = TransactionType.expense;
        amountPaise = debitPaise;
      } else if (creditPaise > 0) {
        type = TransactionType.income;
        amountPaise = creditPaise;
      } else {
        return null;
      }
    } else if (amtRaw.isNotEmpty) {
      final lower = amtRaw.toLowerCase();
      final isCr = lower.contains('cr');
      final isDr = lower.contains('dr');
      final parsed = _parseStatementAmountPaise(amtRaw);
      if (parsed == null || parsed == 0) return null;

      final typeRaw = cell(mapping.typeColumn).toLowerCase();
      if (typeRaw.contains('transfer')) {
        type = TransactionType.transfer;
      } else if (typeRaw.contains('income') ||
          typeRaw.contains('credit') ||
          typeRaw == 'cr' ||
          typeRaw.contains('deposit') ||
          isCr ||
          (!isDr && parsed > 0 && typeRaw.isEmpty && mapping.typeColumn != null)) {
        type = TransactionType.income;
      } else if (parsed < 0 || isDr || typeRaw.contains('debit') || typeRaw.contains('expense')) {
        type = TransactionType.expense;
      } else if (parsed > 0 && typeRaw.isEmpty) {
        // Default single unsigned amount without type column to expense unless labeled Cr.
        type = TransactionType.expense;
      }
      amountPaise = parsed.abs();
    } else {
      return null;
    }

    final catName = cell(mapping.categoryColumn).toLowerCase();
    String? catId;
    if (type != TransactionType.transfer) {
      if (catName.isNotEmpty) {
        catId = categories
            .where((c) => !c.isSystem && c.name.toLowerCase() == catName)
            .firstOrNull
            ?.id;
      }
      catId ??= type == TransactionType.income ? fallbackIncomeCat : fallbackExpenseCat;
    }

    final methodRaw = cell(mapping.paymentMethodColumn).toLowerCase();
    final method = _parsePaymentMethod(methodRaw, fallback: defaultPaymentMethod);
    final payee = cell(mapping.payeeColumn);
    final note = cell(mapping.noteColumn);

    return StatementDraftRow(
      sourceRowIndex: rowIndex,
      include: true,
      dateIso: dateIso,
      type: type,
      accountId: defaultAccountId,
      categoryId: catId,
      amountPaise: amountPaise,
      payee: payee,
      paymentMethod: method,
      note: note,
      status: defaultStatus,
    );
  }

  static StatementDraftRow? _extractPdfRowHeuristically({
    required int rowIndex,
    required List<String> cells,
    required String defaultAccountId,
    required TransactionStatus defaultStatus,
    required PaymentMethod defaultPaymentMethod,
    required String? fallbackExpenseCat,
    required String? fallbackIncomeCat,
  }) {
    if (cells.length < 2) return null;
    final joined = cells.join(' | ');
    final dateMatch = RegExp(
      r'\b(\d{4}-\d{2}-\d{2}|\d{1,2}[/\-.]\d{1,2}[/\-.]\d{2,4}|\d{1,2}[\s\-][A-Za-z]{3}[\s\-]\d{2,4})\b',
    ).firstMatch(joined);
    if (dateMatch == null) return null;

    final dateIso = parseFlexibleDate(dateMatch.group(1)!);
    if (dateIso == null) return null;

    // Look for amount tokens from the right (ignoring running balance if >=2 numeric amounts exist).
    final amountCandidates = <({int index, int paise, String raw})>[];
    for (var i = 0; i < cells.length; i++) {
      final cell = cells[i].trim();
      if (cell == dateMatch.group(1)) continue;
      final p = _parseStatementAmountPaise(cell);
      if (p != null && p != 0 && RegExp(r'[.,]\d{2}|\d{2,}').hasMatch(cell)) {
        amountCandidates.add((index: i, paise: p, raw: cell));
      }
    }
    if (amountCandidates.isEmpty) return null;

    // Common bank PDF row: Date | Description | Txn Amount | Running Balance
    final chosen = amountCandidates.length >= 2
        ? amountCandidates[amountCandidates.length - 2]
        : amountCandidates.last;

    final rawLower = joined.toLowerCase();
    final isCredit = chosen.raw.toLowerCase().contains('cr') ||
        rawLower.contains(' cr ') ||
        rawLower.contains('credit') ||
        rawLower.contains('deposit') ||
        chosen.paise > 0 && chosen.raw.startsWith('+');

    final type = isCredit ? TransactionType.income : TransactionType.expense;
    final descParts = <String>[];
    for (var i = 0; i < cells.length; i++) {
      if (i == chosen.index) continue;
      if (amountCandidates.length >= 2 && i == amountCandidates.last.index) continue;
      final text = cells[i].replaceAll(dateMatch.group(1)!, '').trim();
      if (text.isNotEmpty) descParts.add(text);
    }

    return StatementDraftRow(
      sourceRowIndex: rowIndex,
      include: true,
      dateIso: dateIso,
      type: type,
      accountId: defaultAccountId,
      categoryId: type == TransactionType.income ? fallbackIncomeCat : fallbackExpenseCat,
      amountPaise: chosen.paise.abs(),
      payee: descParts.join(' '),
      paymentMethod: _parsePaymentMethod(rawLower, fallback: defaultPaymentMethod),
      note: 'Imported from PDF',
      status: defaultStatus,
    );
  }

  static PaymentMethod _parsePaymentMethod(String raw, {required PaymentMethod fallback}) {
    if (raw.contains('upi') || raw.contains('gpay') || raw.contains('phonepe') || raw.contains('paytm')) {
      return PaymentMethod.upi;
    }
    if (raw.contains('card') || raw.contains('pos') || raw.contains('visa') || raw.contains('mastercard')) {
      return PaymentMethod.card;
    }
    if (raw.contains('cash') || raw.contains('atm')) return PaymentMethod.cash;
    if (raw.contains('cheque') || raw.contains('chq')) return PaymentMethod.cheque;
    if (raw.contains('neft') || raw.contains('rtgs') || raw.contains('imps') || raw.contains('bank')) {
      return PaymentMethod.bankTransfer;
    }
    return fallback;
  }

  /// Parses common Indian/ISO/Excel-serial date formats to `YYYY-MM-DD`.
  static String? parseFlexibleDate(String raw) {
    final s = raw.trim();
    if (s.isEmpty) return null;

    // 1. ISO YYYY-MM-DD
    final iso = RegExp(r'^(\d{4})[/\-](\d{1,2})[/\-](\d{1,2})$').firstMatch(s);
    if (iso != null) {
      return _buildIso(int.parse(iso.group(1)!), int.parse(iso.group(2)!), int.parse(iso.group(3)!));
    }

    // 2. Indian DD/MM/YYYY or DD-MM-YY
    final dmy = RegExp(r'^(\d{1,2})[/\-.](\d{1,2})[/\-.](\d{2,4})$').firstMatch(s);
    if (dmy != null) {
      var year = int.parse(dmy.group(3)!);
      if (year < 100) year += 2000;
      return _buildIso(year, int.parse(dmy.group(2)!), int.parse(dmy.group(1)!));
    }

    // 3. DD MMM YYYY (e.g. 29 Dec 2026 or 05-Jan-26)
    final dMonY = RegExp(r'^(\d{1,2})[\s\-/]([A-Za-z]{3,9})[\s\-/](\d{2,4})$').firstMatch(s);
    if (dMonY != null) {
      final month = _monthNameToNum(dMonY.group(2)!);
      if (month != null) {
        var year = int.parse(dMonY.group(3)!);
        if (year < 100) year += 2000;
        return _buildIso(year, month, int.parse(dMonY.group(1)!));
      }
    }

    // 4. Excel serial date number (e.g. 46000)
    final serial = num.tryParse(s);
    if (serial != null && serial >= 25000 && serial <= 80000) {
      final base = DateTime.utc(1899, 12, 30);
      final dt = base.add(Duration(days: serial.floor()));
      return _buildIso(dt.year, dt.month, dt.day);
    }

    return null;
  }

  static String? _buildIso(int y, int m, int d) {
    if (y < 1970 || y > 2100 || m < 1 || m > 12 || d < 1 || d > 31) return null;
    final dt = DateTime.utc(y, m, d);
    if (dt.year != y || dt.month != m || dt.day != d) return null;
    return '${y.toString().padLeft(4, '0')}-${m.toString().padLeft(2, '0')}-${d.toString().padLeft(2, '0')}';
  }

  static int? _monthNameToNum(String name) {
    const months = {
      'jan': 1, 'feb': 2, 'mar': 3, 'apr': 4, 'may': 5, 'jun': 6,
      'jul': 7, 'aug': 8, 'sep': 9, 'oct': 10, 'nov': 11, 'dec': 12,
    };
    final key = name.toLowerCase().substring(0, math.min(3, name.length));
    return months[key];
  }

  static int? _parseStatementAmountPaise(String raw) {
    var cleaned = raw.trim();
    if (cleaned.isEmpty || cleaned == '-' || cleaned == '--') return null;

    var negative = false;
    if (cleaned.startsWith('(') && cleaned.endsWith(')')) {
      negative = true;
      cleaned = cleaned.substring(1, cleaned.length - 1);
    }
    cleaned = cleaned
        .replaceAll(RegExp(r'\b(CR|DR|INR|Rs\.?)\b', caseSensitive: false), '')
        .replaceAll('₹', '')
        .replaceAll(',', '')
        .replaceAll(' ', '')
        .trim();

    if (cleaned.isEmpty) return null;
    final parsed = Money.tryParse(cleaned);
    if (parsed == null) return null;
    return negative ? -parsed.paise.abs() : parsed.paise;
  }

  static String _txnFingerprint(
    String dateIso,
    TransactionType type,
    int amountPaise,
    String payee,
    String note,
  ) {
    final norm = '$payee $note'.toLowerCase().replaceAll(RegExp(r'\s+'), ' ').trim();
    return '$dateIso|${type.storageValue}|$amountPaise|$norm';
  }

  /// Neutralizes spreadsheet formula injection when exporting text fields to CSV.
  static String sanitizeCsvCell(String value) {
    if (value.isEmpty) return value;
    final first = value[0];
    if (first == '=' || first == '+' || first == '-' || first == '@' || first == '\t' || first == '\r') {
      return "'$value";
    }
    return value;
  }
}
