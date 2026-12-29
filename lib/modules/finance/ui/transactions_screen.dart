import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/auth/role.dart';
import '../../../core/money/money.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/csv_exporter.dart';
import '../domain/models.dart';
import 'statement_import_dialog.dart';
import 'transaction_form_dialog.dart';
import 'ui_helpers.dart';

class TransactionsScreen extends ConsumerStatefulWidget {
  const TransactionsScreen({super.key});

  @override
  ConsumerState<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends ConsumerState<TransactionsScreen> {
  String _search = '';
  String? _accountFilter;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final asyncSnap = ref.watch(homeBookControllerProvider);

    return asyncSnap.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text('Error: $err')),
      data: (snap) {
        final canCreate = RoleGuard.isAllowed(
          actor: snap.activeMember,
          action: DomainAction.createTransaction,
        );

        final filtered = snap.transactions.where((t) {
          if (_accountFilter != null &&
              t.accountId != _accountFilter &&
              t.toAccountId != _accountFilter) {
            return false;
          }
          if (_search.isNotEmpty) {
            final q = _search.toLowerCase();
            final hay = '${t.payee} ${t.note} ${t.dateIso}'.toLowerCase();
            if (!hay.contains(q)) return false;
          }
          return true;
        }).toList();

        return Scaffold(
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    SizedBox(
                      width: 220,
                      child: TextField(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.search, size: 18),
                          hintText: 'Search payee / note / date',
                          isDense: true,
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (v) => setState(() => _search = v.trim()),
                      ),
                    ),
                    SizedBox(
                      width: 200,
                      child: DropdownButtonFormField<String?>(
                        initialValue: _accountFilter,
                        isDense: true,
                        decoration: const InputDecoration(
                          isDense: true,
                          border: OutlineInputBorder(),
                        ),
                        items: [
                          const DropdownMenuItem(value: null, child: Text('All Accounts')),
                          ...snap.accounts.map(
                            (a) => DropdownMenuItem(value: a.id, child: Text(a.name)),
                          ),
                        ],
                        onChanged: (v) => setState(() => _accountFilter = v),
                      ),
                    ),
                    if (canCreate && snap.accounts.isNotEmpty) ...[
                      FilledButton.icon(
                        icon: const Icon(Icons.add, size: 16),
                        label: Text(l10n.newTransaction),
                        onPressed: () => showTransactionFormDialog(context, ref, snap),
                      ),
                      OutlinedButton.icon(
                        icon: const Icon(Icons.upload_file, size: 16),
                        label: const Text('Import CSV/XLSX/PDF'),
                        onPressed: () => showStatementImportDialog(context, ref, snap),
                      ),
                    ],
                    if (snap.transactions.isNotEmpty)
                      OutlinedButton.icon(
                        icon: const Icon(Icons.download, size: 16),
                        label: const Text('Export CSV'),
                        onPressed: () async {
                          final csvData = CsvExporter.exportTransactions(
                            transactions: snap.transactions,
                            accountsById: {for (final a in snap.accounts) a.id: a},
                            categoriesById: {for (final c in snap.categories) c.id: c},
                          );
                          await FilePicker.saveFile(
                            dialogTitle: 'Export Ledger CSV',
                            fileName: 'home-book-ledger.csv',
                            bytes: Uint8List.fromList(utf8.encode(csvData)),
                          );
                        },
                      ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: filtered.isEmpty
                    ? const Center(child: Text('No matching transactions.'))
                    : ListView.separated(
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (ctx, idx) {
                          final txn = filtered[idx];
                          final acc = snap.accountById(txn.accountId)?.name ?? '?';
                          final catLabel = switch (txn.type) {
                            TransactionType.transfer =>
                              'Transfer -> ${snap.accountById(txn.toAccountId ?? '')?.name ?? '?'}',
                            _ when txn.isSplit =>
                              txn.splits
                                  .where((s) => !s.isDeleted)
                                  .map((s) => snap.categoryById(s.categoryId)?.name ?? '?')
                                  .join(' + '),
                            _ => snap.categoryById(txn.categoryId ?? '')?.name ?? '',
                          };

                          final canEdit = RoleGuard.isAllowed(
                            actor: snap.activeMember,
                            action: DomainAction.editTransaction,
                            entryCreatorMemberId: txn.createdByMemberId,
                          );
                          final canDelete = RoleGuard.isAllowed(
                            actor: snap.activeMember,
                            action: DomainAction.deleteTransaction,
                            entryCreatorMemberId: txn.createdByMemberId,
                          );

                          final sign = txn.type == TransactionType.expense
                              ? '-'
                              : txn.type == TransactionType.income
                                  ? '+'
                                  : '';

                          return ListTile(
                            dense: true,
                            title: Text(
                              '${txn.payee.isNotEmpty ? txn.payee : catLabel} · ${IndianMoneyFormatter.formatPaise(txn.amountPaise)}',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                decoration: txn.status == TransactionStatus.voided
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            subtitle: Text(
                              '${txn.dateIso} · $acc · $catLabel · ${txn.paymentMethod.label} · ${txn.status.label}',
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TabularText(
                                  '$sign${IndianMoneyFormatter.formatPaise(txn.amountPaise)}',
                                  style: const TextStyle(fontWeight: FontWeight.w700),
                                ),
                                PopupMenuButton<String>(
                                  itemBuilder: (_) => [
                                    if (canEdit)
                                      const PopupMenuItem(value: 'edit', child: Text('Edit')),
                                    if (canCreate)
                                      PopupMenuItem(value: 'dup', child: Text(l10n.duplicate)),
                                    if (canEdit && txn.status != TransactionStatus.cleared)
                                      const PopupMenuItem(value: 'clear', child: Text('Mark Cleared')),
                                    if (canEdit && txn.status != TransactionStatus.voided)
                                      const PopupMenuItem(value: 'void', child: Text('Void')),
                                    if (canDelete)
                                      PopupMenuItem(value: 'del', child: Text(l10n.delete)),
                                  ],
                                  onSelected: (action) async {
                                    final ctrl = ref.read(homeBookControllerProvider.notifier);
                                    switch (action) {
                                      case 'edit':
                                        await showTransactionFormDialog(
                                          context,
                                          ref,
                                          snap,
                                          existing: txn,
                                        );
                                      case 'dup':
                                        await ctrl.duplicateTransaction(txn, TodayHelper.todayIso());
                                      case 'clear':
                                        await ctrl.setTransactionStatus(
                                          txn.id,
                                          TransactionStatus.cleared,
                                        );
                                      case 'void':
                                        await ctrl.setTransactionStatus(
                                          txn.id,
                                          TransactionStatus.voided,
                                        );
                                      case 'del':
                                        await ctrl.softDeleteTransaction(txn.id);
                                    }
                                  },
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}
