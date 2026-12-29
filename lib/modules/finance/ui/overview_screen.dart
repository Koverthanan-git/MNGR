import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/auth/role.dart';
import '../../../core/money/money.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/models.dart';
import 'transaction_form_dialog.dart';
import 'ui_helpers.dart';

class OverviewScreen extends ConsumerStatefulWidget {
  const OverviewScreen({super.key});

  @override
  ConsumerState<OverviewScreen> createState() => _OverviewScreenState();
}

class _OverviewScreenState extends ConsumerState<OverviewScreen> {
  String? _quickAccountId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final asyncSnap = ref.watch(homeBookControllerProvider);

    return asyncSnap.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text('Error: $err')),
      data: (snap) {
        final canWrite = RoleGuard.isAllowed(
          actor: snap.activeMember,
          action: DomainAction.createTransaction,
        );
        final accounts = snap.accounts;
        final selectedQuickAccount = accounts.any((a) => a.id == _quickAccountId)
            ? _quickAccountId
            : (snap.defaultsByType[TransactionType.expense]?.accountId ??
                (accounts.isNotEmpty ? accounts.first.id : null));

        final assets = accounts.where((a) => !a.type.isLiability).toList();
        final liabilities = accounts.where((a) => a.type.isLiability).toList();

        return ListView(
          padding: const EdgeInsets.all(12),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Wrap(
                  spacing: 24,
                  runSpacing: 8,
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    _MetricColumn(
                      label: l10n.netWorth,
                      paise: snap.netWorth.netWorthPaise,
                      emphasize: true,
                    ),
                    _MetricColumn(
                      label: l10n.totalAssets,
                      paise: snap.netWorth.totalAssetsPaise,
                    ),
                    _MetricColumn(
                      label: l10n.totalLiabilities,
                      paise: snap.netWorth.totalLiabilitiesPaise,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.activeUser, style: Theme.of(context).textTheme.labelSmall),
                        Text(
                          '${snap.activeMember.name} (${snap.activeMember.role.storageValue})',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(l10n.quickPresets, style: Theme.of(context).textTheme.titleSmall),
                        const Spacer(),
                        if (accounts.isNotEmpty)
                          SizedBox(
                            width: 190,
                            child: DropdownButtonFormField<String>(
                              initialValue: selectedQuickAccount,
                              isDense: true,
                              decoration: const InputDecoration(
                                isDense: true,
                                contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                                border: OutlineInputBorder(),
                              ),
                              items: accounts
                                  .map(
                                    (a) => DropdownMenuItem(
                                      value: a.id,
                                      child: Text(a.name, overflow: TextOverflow.ellipsis),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (v) => setState(() => _quickAccountId = v),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (accounts.isEmpty)
                      Text('Create an account in the Accounts tab to log fast entries.')
                    else
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          for (final preset in snap.presets)
                            ActionChip(
                              label: Text(
                                '${preset.label} ${IndianMoneyFormatter.formatPaise(preset.totalPaise)}',
                              ),
                              onPressed: (!canWrite || selectedQuickAccount == null)
                                  ? null
                                  : () async {
                                      await ref
                                          .read(homeBookControllerProvider.notifier)
                                          .executePreset(
                                            preset,
                                            selectedQuickAccount,
                                            TodayHelper.todayIso(),
                                          );
                                      if (context.mounted) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text('Saved ${preset.label}'),
                                            duration: const Duration(seconds: 2),
                                          ),
                                        );
                                      }
                                    },
                            ),
                          if (canWrite)
                            FilledButton.tonalIcon(
                              icon: const Icon(Icons.add, size: 16),
                              label: Text(l10n.newTransaction),
                              onPressed: () => showTransactionFormDialog(context, ref, snap),
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.accountsTitle, style: Theme.of(context).textTheme.titleSmall),
                    const Divider(height: 12),
                    if (accounts.isEmpty)
                      const Text('No accounts yet.')
                    else ...[
                      for (final acc in [...assets, ...liabilities])
                        _AccountSummaryRow(
                          account: acc,
                          balancePaise: snap.netWorth.accountBalancesPaise[acc.id] ?? 0,
                        ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Recent Entries', style: Theme.of(context).textTheme.titleSmall),
                    const Divider(height: 12),
                    if (snap.transactions.isEmpty)
                      const Text('No transactions recorded yet.')
                    else
                      for (final txn in snap.transactions.take(10))
                        _RecentTxnRow(snap: snap, txn: txn),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MetricColumn extends StatelessWidget {
  const _MetricColumn({
    required this.label,
    required this.paise,
    this.emphasize = false,
  });

  final String label;
  final int paise;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.labelSmall),
        TabularText(
          IndianMoneyFormatter.formatPaise(paise),
          style: emphasize
              ? theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)
              : theme.textTheme.titleMedium,
        ),
      ],
    );
  }
}

class _AccountSummaryRow extends StatelessWidget {
  const _AccountSummaryRow({required this.account, required this.balancePaise});

  final AccountRecord account;
  final int balancePaise;

  @override
  Widget build(BuildContext context) {
    final displayPaise = account.type.isLiability ? -balancePaise : balancePaise;
    final suffix = account.type.isLiability ? ' owed' : '';
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '${account.name} · ${account.type.label}${account.isOffBudget ? ' (off-budget)' : ''}',
              overflow: TextOverflow.ellipsis,
            ),
          ),
          TabularText(
            '${IndianMoneyFormatter.formatPaise(displayPaise)}$suffix',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _RecentTxnRow extends StatelessWidget {
  const _RecentTxnRow({required this.snap, required this.txn});

  final HomeBookSnapshot snap;
  final TransactionRecord txn;

  @override
  Widget build(BuildContext context) {
    final accName = snap.accountById(txn.accountId)?.name ?? '?';
    final catOrTarget = switch (txn.type) {
      TransactionType.transfer => '-> ${snap.accountById(txn.toAccountId ?? '')?.name ?? '?'}',
      _ when txn.isSplit => 'Split (${txn.splits.where((s) => !s.isDeleted).length})',
      _ => snap.categoryById(txn.categoryId ?? '')?.name ?? '',
    };
    final sign = txn.type == TransactionType.expense
        ? '-'
        : txn.type == TransactionType.income
            ? '+'
            : '';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(width: 84, child: Text(txn.dateIso, style: Theme.of(context).textTheme.bodySmall)),
          Expanded(
            child: Text(
              '${txn.payee.isNotEmpty ? txn.payee : catOrTarget} · $accName ($catOrTarget)',
              overflow: TextOverflow.ellipsis,
            ),
          ),
          TabularText(
            '$sign${IndianMoneyFormatter.formatPaise(txn.amountPaise)}',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              decoration: txn.status == TransactionStatus.voided
                  ? TextDecoration.lineThrough
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}
