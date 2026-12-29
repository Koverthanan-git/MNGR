import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/money/money.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/models.dart';
import 'ui_helpers.dart';

Future<void> showTransactionFormDialog(
  BuildContext context,
  WidgetRef ref,
  HomeBookSnapshot snap, {
  TransactionRecord? existing,
}) async {
  await showDialog<void>(
    context: context,
    builder: (_) => _TransactionFormDialog(ref: ref, snap: snap, existing: existing),
  );
}

class _EditableSplitLine {
  _EditableSplitLine({required this.categoryId, required this.amountText, this.note = ''});
  String categoryId;
  String amountText;
  String note;
}

class _TransactionFormDialog extends StatefulWidget {
  const _TransactionFormDialog({
    required this.ref,
    required this.snap,
    this.existing,
  });

  final WidgetRef ref;
  final HomeBookSnapshot snap;
  final TransactionRecord? existing;

  @override
  State<_TransactionFormDialog> createState() => _TransactionFormDialogState();
}

class _TransactionFormDialogState extends State<_TransactionFormDialog> {
  late TransactionType _type;
  late String _accountId;
  String? _toAccountId;
  String? _categoryId;
  late PaymentMethod _paymentMethod;
  late TransactionStatus _status;
  late TextEditingController _amountCtrl;
  late TextEditingController _dateCtrl;
  late TextEditingController _payeeCtrl;
  late TextEditingController _noteCtrl;
  bool _useSplits = false;
  final List<_EditableSplitLine> _splits = [];
  String? _error;

  @override
  void initState() {
    super.initState();
    final ex = widget.existing;
    _type = ex?.type ?? TransactionType.expense;
    _paymentMethod = ex?.paymentMethod ?? PaymentMethod.cash;
    _status = ex?.status ?? TransactionStatus.none;
    _amountCtrl = TextEditingController(
      text: ex == null ? '' : IndianMoneyFormatter.formatInputPaise(ex.amountPaise),
    );
    _dateCtrl = TextEditingController(text: ex?.dateIso ?? TodayHelper.todayIso());
    _payeeCtrl = TextEditingController(text: ex?.payee ?? '');
    _noteCtrl = TextEditingController(text: ex?.note ?? '');

    final accounts = widget.snap.accounts;
    final remembered = widget.snap.defaultsByType[_type];
    _accountId = ex?.accountId ??
        (accounts.any((a) => a.id == remembered?.accountId)
            ? remembered!.accountId!
            : (accounts.isNotEmpty ? accounts.first.id : ''));
    _toAccountId = ex?.toAccountId ??
        (accounts.length > 1
            ? accounts.firstWhere((a) => a.id != _accountId, orElse: () => accounts.first).id
            : null);

    if (ex != null && ex.isSplit) {
      _useSplits = true;
      for (final s in ex.splits.where((s) => !s.isDeleted)) {
        _splits.add(
          _EditableSplitLine(
            categoryId: s.categoryId,
            amountText: IndianMoneyFormatter.formatInputPaise(s.amountPaise),
            note: s.note,
          ),
        );
      }
    } else {
      _applyCategoryDefaultForType(ex?.categoryId);
    }
  }

  void _applyCategoryDefaultForType(String? explicitCategoryId) {
    final cats = _categoriesFor(_type);
    final rememberedCat = widget.snap.defaultsByType[_type]?.categoryId;
    if (explicitCategoryId != null && cats.any((c) => c.id == explicitCategoryId)) {
      _categoryId = explicitCategoryId;
    } else if (rememberedCat != null && cats.any((c) => c.id == rememberedCat)) {
      _categoryId = rememberedCat;
    } else {
      _categoryId = cats.isNotEmpty ? cats.first.id : null;
    }
  }

  List<CategoryRecord> _categoriesFor(TransactionType type) {
    final kind = type == TransactionType.income ? CategoryKind.income : CategoryKind.expense;
    return widget.snap.categories
        .where((c) => !c.isSystem && c.kind == kind)
        .toList(growable: false);
  }

  void _onTypeChanged(TransactionType next) {
    setState(() {
      _type = next;
      _error = null;
      if (next == TransactionType.transfer) {
        _useSplits = false;
        _splits.clear();
      } else {
        final remembered = widget.snap.defaultsByType[next];
        if (remembered?.accountId != null &&
            widget.snap.accounts.any((a) => a.id == remembered!.accountId)) {
          _accountId = remembered!.accountId!;
        }
        _applyCategoryDefaultForType(null);
      }
    });
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _dateCtrl.dispose();
    _payeeCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit({required bool addAnother}) async {
    final parsed = Money.tryParse(_amountCtrl.text);
    if (parsed == null || parsed.paise <= 0) {
      setState(() => _error = 'Enter a valid positive amount.');
      return;
    }

    final splitPayload = <({String categoryId, int amountPaise, String note})>[];
    if (_useSplits && _type != TransactionType.transfer) {
      for (final line in _splits) {
        final lp = Money.tryParse(line.amountText);
        if (lp == null || lp.paise <= 0) {
          setState(() => _error = 'Each split line must have a valid positive amount.');
          return;
        }
        splitPayload.add((categoryId: line.categoryId, amountPaise: lp.paise, note: line.note));
      }
    }

    try {
      await widget.ref.read(homeBookControllerProvider.notifier).saveTransaction(
            id: widget.existing?.id,
            type: _type,
            accountId: _accountId,
            toAccountId: _type == TransactionType.transfer ? _toAccountId : null,
            categoryId: (_type == TransactionType.transfer || _useSplits) ? null : _categoryId,
            amountPaise: parsed.paise,
            dateIso: _dateCtrl.text.trim(),
            payee: _payeeCtrl.text,
            paymentMethod: _paymentMethod,
            note: _noteCtrl.text,
            status: _status,
            splits: splitPayload,
          );
      if (!mounted) return;
      if (addAnother) {
        setState(() {
          _amountCtrl.clear();
          _payeeCtrl.clear();
          _noteCtrl.clear();
          _splits.clear();
          _useSplits = false;
          _error = null;
        });
      } else {
        Navigator.pop(context);
      }
    } on Object catch (e) {
      setState(() => _error = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accounts = widget.snap.accounts;
    final cats = _categoriesFor(_type);

    final totalPaise = Money.tryParse(_amountCtrl.text)?.paise ?? 0;
    final splitSum = _splits.fold<int>(
      0,
      (sum, l) => sum + (Money.tryParse(l.amountText)?.paise ?? 0),
    );

    return AlertDialog(
      title: Text(widget.existing == null ? l10n.newTransaction : l10n.editTransaction),
      content: SizedBox(
        width: 440,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SegmentedButton<TransactionType>(
                segments: [
                  ButtonSegment(value: TransactionType.expense, label: Text(l10n.expense)),
                  ButtonSegment(value: TransactionType.income, label: Text(l10n.income)),
                  ButtonSegment(value: TransactionType.transfer, label: Text(l10n.transfer)),
                ],
                selected: {_type},
                onSelectionChanged: (s) => _onTypeChanged(s.first),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _amountCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      onChanged: (_) => setState(() {}),
                      decoration: InputDecoration(
                        labelText: '${l10n.amount} (₹)',
                        border: const OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _dateCtrl,
                      decoration: InputDecoration(
                        labelText: '${l10n.date} (YYYY-MM-DD)',
                        border: const OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: accounts.any((a) => a.id == _accountId) ? _accountId : null,
                isDense: true,
                decoration: InputDecoration(
                  labelText: _type == TransactionType.transfer ? l10n.fromAccount : l10n.account,
                  border: const OutlineInputBorder(),
                ),
                items: accounts
                    .map((a) => DropdownMenuItem(value: a.id, child: Text(a.name)))
                    .toList(),
                onChanged: (v) => setState(() => _accountId = v ?? _accountId),
              ),
              if (_type == TransactionType.transfer) ...[
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: accounts.any((a) => a.id == _toAccountId) ? _toAccountId : null,
                  isDense: true,
                  decoration: InputDecoration(
                    labelText: l10n.toAccount,
                    border: const OutlineInputBorder(),
                  ),
                  items: accounts
                      .map((a) => DropdownMenuItem(value: a.id, child: Text(a.name)))
                      .toList(),
                  onChanged: (v) => setState(() => _toAccountId = v),
                ),
              ] else ...[
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: SwitchListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(l10n.splits),
                        value: _useSplits,
                        onChanged: (val) {
                          setState(() {
                            _useSplits = val;
                            if (val && _splits.isEmpty && cats.isNotEmpty) {
                              _splits.add(
                                _EditableSplitLine(
                                  categoryId: _categoryId ?? cats.first.id,
                                  amountText: _amountCtrl.text,
                                ),
                              );
                            }
                          });
                        },
                      ),
                    ),
                  ],
                ),
                if (!_useSplits)
                  DropdownButtonFormField<String>(
                    initialValue: cats.any((c) => c.id == _categoryId) ? _categoryId : null,
                    isDense: true,
                    decoration: InputDecoration(
                      labelText: l10n.category,
                      border: const OutlineInputBorder(),
                    ),
                    items: cats
                        .map((c) => DropdownMenuItem(value: c.id, child: Text(c.name)))
                        .toList(),
                    onChanged: (v) => setState(() => _categoryId = v),
                  )
                else ...[
                  for (var i = 0; i < _splits.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: DropdownButtonFormField<String>(
                              initialValue: _splits[i].categoryId,
                              isDense: true,
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                                isDense: true,
                              ),
                              items: cats
                                  .map((c) => DropdownMenuItem(value: c.id, child: Text(c.name)))
                                  .toList(),
                              onChanged: (v) => setState(() => _splits[i].categoryId = v!),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: TextFormField(
                              initialValue: _splits[i].amountText,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                                isDense: true,
                                labelText: '₹',
                              ),
                              onChanged: (v) => setState(() => _splits[i].amountText = v),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close, size: 18),
                            onPressed: () => setState(() => _splits.removeAt(i)),
                          ),
                        ],
                      ),
                    ),
                  Row(
                    children: [
                      TextButton.icon(
                        icon: const Icon(Icons.add, size: 16),
                        label: Text(l10n.addSplit),
                        onPressed: cats.isEmpty
                            ? null
                            : () => setState(
                                  () => _splits.add(
                                    _EditableSplitLine(categoryId: cats.first.id, amountText: ''),
                                  ),
                                ),
                      ),
                      const Spacer(),
                      Text(
                        'Diff: ${IndianMoneyFormatter.formatPaise(totalPaise - splitSum)}',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: totalPaise == splitSum
                              ? Theme.of(context).colorScheme.primary
                              : Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<PaymentMethod>(
                      initialValue: _paymentMethod,
                      isDense: true,
                      decoration: InputDecoration(
                        labelText: l10n.paymentMethod,
                        border: const OutlineInputBorder(),
                      ),
                      items: PaymentMethod.values
                          .map((m) => DropdownMenuItem(value: m, child: Text(m.label)))
                          .toList(),
                      onChanged: (v) => setState(() => _paymentMethod = v ?? PaymentMethod.cash),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButtonFormField<TransactionStatus>(
                      initialValue: _status,
                      isDense: true,
                      decoration: InputDecoration(
                        labelText: l10n.status,
                        border: const OutlineInputBorder(),
                      ),
                      items: TransactionStatus.values
                          .map((s) => DropdownMenuItem(value: s, child: Text(s.label)))
                          .toList(),
                      onChanged: (v) => setState(() => _status = v ?? TransactionStatus.none),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _payeeCtrl,
                decoration: InputDecoration(
                  labelText: l10n.payee,
                  border: const OutlineInputBorder(),
                  isDense: true,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _noteCtrl,
                decoration: InputDecoration(
                  labelText: l10n.note,
                  border: const OutlineInputBorder(),
                  isDense: true,
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        if (widget.existing == null)
          OutlinedButton(
            onPressed: () => _submit(addAnother: true),
            child: Text(l10n.saveAndAddAnother),
          ),
        FilledButton(
          onPressed: () => _submit(addAnother: false),
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
