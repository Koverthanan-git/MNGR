import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/money/money.dart';
import '../domain/models.dart';
import '../domain/statement_parser.dart';
import 'ui_helpers.dart';

Future<void> showStatementImportDialog(
  BuildContext context,
  WidgetRef ref,
  HomeBookSnapshot snap,
) async {
  if (snap.accounts.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Create an account first before importing statements.')),
    );
    return;
  }
  await showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _StatementImportDialog(ref: ref, snap: snap),
  );
}

class _StatementImportDialog extends StatefulWidget {
  const _StatementImportDialog({required this.ref, required this.snap});

  final WidgetRef ref;
  final HomeBookSnapshot snap;

  @override
  State<_StatementImportDialog> createState() => _StatementImportDialogState();
}

class _StatementImportDialogState extends State<_StatementImportDialog> {
  String? _fileName;
  Uint8List? _fileBytes;
  StatementFileFormat? _format;
  RawStatementTable? _table;
  StatementColumnMapping _mapping = const StatementColumnMapping();
  late String _defaultAccountId;
  TransactionStatus _defaultStatus = TransactionStatus.cleared;
  final PaymentMethod _defaultMethod = PaymentMethod.bankTransfer;
  List<StatementDraftRow> _drafts = [];
  bool _preserveCurrentBalances = true;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _defaultAccountId = widget.snap.accounts.first.id;
  }

  Future<void> _pickFile() async {
    setState(() {
      _error = null;
      _busy = true;
    });
    try {
      final picked = await FilePicker.pickFile(
        dialogTitle: 'Select CSV, Excel (.xlsx), or PDF Statement',
        type: FileType.custom,
        allowedExtensions: const ['csv', 'tsv', 'txt', 'xlsx', 'pdf'],
      );
      if (picked == null) {
        if (mounted) setState(() => _busy = false);
        return;
      }
      final format = StatementParser.detectFormat(picked.name);
      if (format == null) {
        setState(() {
          _busy = false;
          _error = 'Unsupported file type. Choose a .csv, .xlsx, or .pdf file.';
        });
        return;
      }
      final bytes = await picked.readAsBytes();
      _fileName = picked.name;
      _fileBytes = bytes;
      _format = format;
      await _parseCurrentFile(pdfPassword: '');
    } on Object catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = e.toString();
        });
      }
    }
  }

  Future<void> _parseCurrentFile({required String pdfPassword}) async {
    if (_fileBytes == null || _format == null) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final table = StatementParser.parseBytes(
        bytes: _fileBytes!,
        format: _format!,
        pdfPassword: pdfPassword,
      );
      final guessed = StatementParser.guessMapping(table);
      setState(() {
        _table = table;
        _mapping = guessed;
        _busy = false;
      });
      _rebuildDrafts();
    } on PdfPasswordRequiredException catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      final pwd = await _promptPdfPassword(e.message);
      if (pwd != null) {
        await _parseCurrentFile(pdfPassword: pwd);
      }
    } on Object catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = e.toString();
        });
      }
    }
  }

  Future<String?> _promptPdfPassword(String message) async {
    final ctrl = TextEditingController();
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('PDF Password Required'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(message),
            const SizedBox(height: 8),
            TextField(
              controller: ctrl,
              obscureText: true,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'PDF Password',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (v) => Navigator.pop(ctx, v),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, ctrl.text),
            child: const Text('Open PDF'),
          ),
        ],
      ),
    );
  }

  void _rebuildDrafts() {
    final table = _table;
    if (table == null) return;
    final built = StatementParser.buildDraftRows(
      table: table,
      mapping: _mapping,
      defaultAccountId: _defaultAccountId,
      categories: widget.snap.categories,
      existingTransactions: widget.snap.transactions,
      defaultStatus: _defaultStatus,
      defaultPaymentMethod: _defaultMethod,
    );
    setState(() => _drafts = built);
  }

  Future<void> _editRow(int index) async {
    final row = _drafts[index];
    final dateCtrl = TextEditingController(text: row.dateIso);
    final amtCtrl = TextEditingController(text: IndianMoneyFormatter.formatInputPaise(row.amountPaise));
    final payeeCtrl = TextEditingController(text: row.payee);
    final noteCtrl = TextEditingController(text: row.note);

    var type = row.type;
    var accountId = row.accountId;
    var toAccountId = row.toAccountId ??
        widget.snap.accounts
            .firstWhere((a) => a.id != accountId, orElse: () => widget.snap.accounts.first)
            .id;
    var categoryId = row.categoryId;
    var method = row.paymentMethod;
    var status = row.status;
    String? rowError;

    List<CategoryRecord> catsFor(TransactionType t) => widget.snap.categories
        .where((c) => !c.isSystem && c.kind == (t == TransactionType.income ? CategoryKind.income : CategoryKind.expense))
        .toList();

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) {
          final cats = catsFor(type);
          if (type != TransactionType.transfer && !cats.any((c) => c.id == categoryId)) {
            categoryId = cats.isNotEmpty ? cats.first.id : null;
          }
          return AlertDialog(
            title: const Text('Edit Imported Row'),
            content: SizedBox(
              width: 420,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SegmentedButton<TransactionType>(
                      segments: const [
                        ButtonSegment(value: TransactionType.expense, label: Text('Expense')),
                        ButtonSegment(value: TransactionType.income, label: Text('Income')),
                        ButtonSegment(value: TransactionType.transfer, label: Text('Transfer')),
                      ],
                      selected: {type},
                      onSelectionChanged: (s) => setLocal(() => type = s.first),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: dateCtrl,
                            decoration: const InputDecoration(
                              labelText: 'Date (YYYY-MM-DD)',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: amtCtrl,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            decoration: const InputDecoration(
                              labelText: 'Amount (₹)',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      initialValue: accountId,
                      isDense: true,
                      decoration: InputDecoration(
                        labelText: type == TransactionType.transfer ? 'From Account' : 'Account',
                        border: const OutlineInputBorder(),
                      ),
                      items: widget.snap.accounts
                          .map((a) => DropdownMenuItem(value: a.id, child: Text(a.name)))
                          .toList(),
                      onChanged: (v) => setLocal(() => accountId = v ?? accountId),
                    ),
                    const SizedBox(height: 8),
                    if (type == TransactionType.transfer)
                      DropdownButtonFormField<String>(
                        initialValue: toAccountId,
                        isDense: true,
                        decoration: const InputDecoration(
                          labelText: 'To Account',
                          border: OutlineInputBorder(),
                        ),
                        items: widget.snap.accounts
                            .map((a) => DropdownMenuItem(value: a.id, child: Text(a.name)))
                            .toList(),
                        onChanged: (v) => setLocal(() => toAccountId = v ?? toAccountId),
                      )
                    else
                      DropdownButtonFormField<String>(
                        initialValue: categoryId,
                        isDense: true,
                        decoration: const InputDecoration(
                          labelText: 'Category',
                          border: OutlineInputBorder(),
                        ),
                        items: cats
                            .map((c) => DropdownMenuItem(value: c.id, child: Text(c.name)))
                            .toList(),
                        onChanged: (v) => setLocal(() => categoryId = v),
                      ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<PaymentMethod>(
                            initialValue: method,
                            isDense: true,
                            decoration: const InputDecoration(
                              labelText: 'Method',
                              border: OutlineInputBorder(),
                            ),
                            items: PaymentMethod.values
                                .map((m) => DropdownMenuItem(value: m, child: Text(m.label)))
                                .toList(),
                            onChanged: (v) => setLocal(() => method = v ?? method),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: DropdownButtonFormField<TransactionStatus>(
                            initialValue: status,
                            isDense: true,
                            decoration: const InputDecoration(
                              labelText: 'Status',
                              border: OutlineInputBorder(),
                            ),
                            items: TransactionStatus.values
                                .map((s) => DropdownMenuItem(value: s, child: Text(s.label)))
                                .toList(),
                            onChanged: (v) => setLocal(() => status = v ?? status),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: payeeCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Payee / Description',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: noteCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Note',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    if (rowError != null) ...[
                      const SizedBox(height: 6),
                      Text(rowError!, style: TextStyle(color: Theme.of(ctx).colorScheme.error)),
                    ],
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
              FilledButton(
                onPressed: () {
                  final parsedDate = StatementParser.parseFlexibleDate(dateCtrl.text);
                  final parsedAmt = Money.tryParse(amtCtrl.text);
                  if (parsedDate == null) {
                    setLocal(() => rowError = 'Enter a valid date (YYYY-MM-DD or DD/MM/YYYY).');
                    return;
                  }
                  if (parsedAmt == null || parsedAmt.paise <= 0) {
                    setLocal(() => rowError = 'Enter a valid positive amount.');
                    return;
                  }
                  if (type == TransactionType.transfer && toAccountId == accountId) {
                    setLocal(() => rowError = 'Choose two different accounts for transfer.');
                    return;
                  }
                  row
                    ..dateIso = parsedDate
                    ..type = type
                    ..accountId = accountId
                    ..toAccountId = type == TransactionType.transfer ? toAccountId : null
                    ..categoryId = type == TransactionType.transfer ? null : categoryId
                    ..amountPaise = parsedAmt.paise
                    ..paymentMethod = method
                    ..status = status
                    ..payee = payeeCtrl.text.trim()
                    ..note = noteCtrl.text.trim();
                  Navigator.pop(ctx, true);
                },
                child: const Text('Apply'),
              ),
            ],
          );
        },
      ),
    );
    if (saved == true && mounted) setState(() {});
  }

  Future<void> _applyCategoryToSelected() async {
    final cats = widget.snap.categories.where((c) => !c.isSystem).toList();
    if (cats.isEmpty) return;
    var chosen = cats.first.id;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Set Category on Selected Rows'),
          content: DropdownButtonFormField<String>(
            initialValue: chosen,
            items: cats
                .map((c) => DropdownMenuItem(value: c.id, child: Text('${c.name} (${c.kind.storageValue})')))
                .toList(),
            onChanged: (v) => setLocal(() => chosen = v ?? chosen),
            decoration: const InputDecoration(border: OutlineInputBorder()),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Apply')),
          ],
        ),
      ),
    );
    if (ok == true) {
      final cat = widget.snap.categoryById(chosen);
      if (cat == null) return;
      setState(() {
        for (final r in _drafts) {
          if (!r.include || r.type == TransactionType.transfer) continue;
          if ((cat.kind == CategoryKind.income && r.type == TransactionType.income) ||
              (cat.kind == CategoryKind.expense && r.type == TransactionType.expense)) {
            r.categoryId = cat.id;
          }
        }
      });
    }
  }

  Future<void> _importNow() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final result = await widget.ref.read(homeBookControllerProvider.notifier).importTransactions(
            rows: _drafts,
            preserveCurrentBalances: _preserveCurrentBalances,
          );
      if (!mounted) return;
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _preserveCurrentBalances
                ? 'Imported ${result.importedCount} past entries (current balances kept unchanged).'
                : 'Imported ${result.importedCount} entries (balances recalculated).',
          ),
          duration: const Duration(seconds: 4),
        ),
      );
    } on Object catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = e.toString();
        });
      }
    }
  }

  int _selectedNetDeltaPaise() {
    var net = 0;
    for (final r in _drafts) {
      if (!r.include || r.status == TransactionStatus.voided) continue;
      if (r.type == TransactionType.income) net += r.amountPaise;
      if (r.type == TransactionType.expense) net -= r.amountPaise;
    }
    return net;
  }

  @override
  Widget build(BuildContext context) {
    final selectedCount = _drafts.where((r) => r.include).length;
    final duplicateCount = _drafts.where((r) => r.isDuplicate).length;
    final netDelta = _selectedNetDeltaPaise();
    final table = _table;
    final maxCols = table?.maxColumns ?? 0;

    return AlertDialog(
      title: const Text('Import Past Statement (CSV / Excel / PDF)'),
      content: SizedBox(
        width: 820,
        height: 580,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                FilledButton.tonalIcon(
                  icon: const Icon(Icons.upload_file, size: 18),
                  label: Text(_fileName ?? 'Choose CSV / XLSX / PDF'),
                  onPressed: _busy ? null : _pickFile,
                ),
                SizedBox(
                  width: 210,
                  child: DropdownButtonFormField<String>(
                    initialValue: _defaultAccountId,
                    isDense: true,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Default Account',
                      border: OutlineInputBorder(),
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    ),
                    items: widget.snap.accounts
                        .map(
                          (a) => DropdownMenuItem(
                            value: a.id,
                            child: Text(a.name, overflow: TextOverflow.ellipsis),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v == null) return;
                      setState(() {
                        _defaultAccountId = v;
                        for (final r in _drafts) {
                          r.accountId = v;
                        }
                      });
                    },
                  ),
                ),
                SizedBox(
                  width: 155,
                  child: DropdownButtonFormField<TransactionStatus>(
                    initialValue: _defaultStatus,
                    isDense: true,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Default Status',
                      border: OutlineInputBorder(),
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    ),
                    items: TransactionStatus.values
                        .map(
                          (s) => DropdownMenuItem(
                            value: s,
                            child: Text(s.label, overflow: TextOverflow.ellipsis),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v == null) return;
                      setState(() {
                        _defaultStatus = v;
                        for (final r in _drafts) {
                          r.status = v;
                        }
                      });
                    },
                  ),
                ),
                if (table != null)
                  CheckboxMenuButton(
                    value: _mapping.hasHeaderRow,
                    onChanged: (v) {
                      setState(() => _mapping = _mapping.copyWith(hasHeaderRow: v ?? true));
                      _rebuildDrafts();
                    },
                    child: const Text('First row is header'),
                  ),
              ],
            ),
            if (table != null && maxCols > 0) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  _colDropdown('Date Col', _mapping.dateColumn, table, maxCols, (v) {
                    setState(() => _mapping = _mapping.copyWith(dateColumn: v, clearDate: v == null));
                    _rebuildDrafts();
                  }),
                  _colDropdown('Payee Col', _mapping.payeeColumn, table, maxCols, (v) {
                    setState(() => _mapping = _mapping.copyWith(payeeColumn: v, clearPayee: v == null));
                    _rebuildDrafts();
                  }),
                  _colDropdown('Amount Col', _mapping.amountColumn, table, maxCols, (v) {
                    setState(() => _mapping = _mapping.copyWith(amountColumn: v, clearAmount: v == null));
                    _rebuildDrafts();
                  }),
                  _colDropdown('Debit Col', _mapping.debitColumn, table, maxCols, (v) {
                    setState(() => _mapping = _mapping.copyWith(debitColumn: v, clearDebit: v == null));
                    _rebuildDrafts();
                  }),
                  _colDropdown('Credit Col', _mapping.creditColumn, table, maxCols, (v) {
                    setState(() => _mapping = _mapping.copyWith(creditColumn: v, clearCredit: v == null));
                    _rebuildDrafts();
                  }),
                  _colDropdown('Category Col', _mapping.categoryColumn, table, maxCols, (v) {
                    setState(() => _mapping = _mapping.copyWith(categoryColumn: v, clearCategory: v == null));
                    _rebuildDrafts();
                  }),
                  _colDropdown('Note Col', _mapping.noteColumn, table, maxCols, (v) {
                    setState(() => _mapping = _mapping.copyWith(noteColumn: v, clearNote: v == null));
                    _rebuildDrafts();
                  }),
                ],
              ),
              if (table.warnings.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  table.warnings.join(' '),
                  style: TextStyle(color: Theme.of(context).colorScheme.error, fontSize: 12),
                ),
              ],
            ],
            if (_error != null) ...[
              const SizedBox(height: 6),
              Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ],
            const SizedBox(height: 8),
            if (_drafts.isNotEmpty)
              Wrap(
                spacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text('Parsed: ${_drafts.length} · Selected: $selectedCount · Duplicates: $duplicateCount'),
                  TextButton(
                    onPressed: () => setState(() {
                      for (final r in _drafts) {
                        r.include = !r.isDuplicate;
                      }
                    }),
                    child: const Text('Select Non-Duplicates'),
                  ),
                  TextButton(
                    onPressed: () => setState(() {
                      for (final r in _drafts) {
                        r.include = false;
                      }
                    }),
                    child: const Text('Unselect All'),
                  ),
                  TextButton(
                    onPressed: _applyCategoryToSelected,
                    child: const Text('Bulk Set Category'),
                  ),
                ],
              ),
            const Divider(height: 8),
            Expanded(
              child: _busy
                  ? const Center(child: CircularProgressIndicator())
                  : _drafts.isEmpty
                      ? Center(
                          child: Text(
                            _table == null
                                ? 'Choose a bank statement (.csv, .xlsx, or .pdf) to preview and edit entries before importing.'
                                : 'No transaction rows detected yet. Adjust the column mapping above.',
                          ),
                        )
                      : ListView.separated(
                          itemCount: _drafts.length,
                          separatorBuilder: (_, _) => const Divider(height: 1),
                          itemBuilder: (ctx, i) {
                            final r = _drafts[i];
                            final acc = widget.snap.accountById(r.accountId)?.name ?? '?';
                            final cat = r.type == TransactionType.transfer
                                ? '-> ${widget.snap.accountById(r.toAccountId ?? '')?.name ?? '?'}'
                                : (widget.snap.categoryById(r.categoryId ?? '')?.name ?? 'Uncategorized');
                            final sign = r.type == TransactionType.expense
                                ? '-'
                                : r.type == TransactionType.income
                                    ? '+'
                                    : '';

                            return CheckboxListTile(
                              dense: true,
                              controlAffinity: ListTileControlAffinity.leading,
                              value: r.include,
                              onChanged: (v) => setState(() => r.include = v ?? false),
                              title: Row(
                                children: [
                                  SizedBox(width: 82, child: Text(r.dateIso, style: const TextStyle(fontSize: 12))),
                                  Expanded(
                                    child: Text(
                                      r.payee.isNotEmpty ? r.payee : cat,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                  if (r.isDuplicate)
                                    Padding(
                                      padding: const EdgeInsets.only(right: 6),
                                      child: Chip(
                                        label: Text(r.duplicateReason ?? 'Duplicate', style: const TextStyle(fontSize: 10)),
                                        visualDensity: VisualDensity.compact,
                                        padding: EdgeInsets.zero,
                                      ),
                                    ),
                                  TabularText(
                                    '$sign${IndianMoneyFormatter.formatPaise(r.amountPaise)}',
                                    style: const TextStyle(fontWeight: FontWeight.w700),
                                  ),
                                ],
                              ),
                              subtitle: Text('$acc · $cat · ${r.paymentMethod.label} · ${r.status.label}${r.note.isNotEmpty ? ' · ${r.note}' : ''}'),
                              secondary: IconButton(
                                tooltip: 'Edit all fields',
                                icon: const Icon(Icons.edit, size: 18),
                                onPressed: () => _editRow(i),
                              ),
                            );
                          },
                        ),
            ),
            const Divider(height: 8),
            CheckboxListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              value: _preserveCurrentBalances,
              onChanged: (v) => setState(() => _preserveCurrentBalances = v ?? true),
              title: const Text('Keep current account balances unchanged (adjust opening balance)'),
              subtitle: Text(
                'Net impact of selected entries: ${IndianMoneyFormatter.formatPaise(netDelta)}. '
                '${_preserveCurrentBalances ? 'Opening balances will shift so today\'s balances stay untouched.' : 'Current account balances will recalculate from these entries.'}',
                style: const TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: _busy ? null : () => Navigator.pop(context), child: const Text('Cancel')),
        FilledButton(
          onPressed: (_busy || selectedCount == 0) ? null : _importNow,
          child: Text('Import $selectedCount Entries'),
        ),
      ],
    );
  }

  Widget _colDropdown(
    String label,
    int? value,
    RawStatementTable table,
    int maxCols,
    ValueChanged<int?> onChanged,
  ) {
    final headers = _mapping.hasHeaderRow && table.rows.isNotEmpty ? table.rows.first : const <String>[];
    return SizedBox(
      width: 112,
      child: DropdownButtonFormField<int?>(
        initialValue: value != null && value < maxCols ? value : null,
        isDense: true,
        isExpanded: true,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        ),
        items: [
          const DropdownMenuItem<int?>(value: null, child: Text('None', style: TextStyle(fontSize: 11))),
          for (var i = 0; i < maxCols; i++)
            DropdownMenuItem<int?>(
              value: i,
              child: Text(
                i < headers.length && headers[i].isNotEmpty ? '${i + 1}: ${headers[i]}' : 'Col ${i + 1}',
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11),
              ),
            ),
        ],
        onChanged: onChanged,
      ),
    );
  }
}
