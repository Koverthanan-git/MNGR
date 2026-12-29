import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/auth/role.dart';
import '../../../core/money/money.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/balance_engine.dart';
import '../domain/models.dart';
import 'ui_helpers.dart';

class AccountsScreen extends ConsumerWidget {
  const AccountsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final asyncSnap = ref.watch(homeBookControllerProvider);

    return asyncSnap.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text('Error: $err')),
      data: (snap) {
        final canManage = RoleGuard.isAllowed(
          actor: snap.activeMember,
          action: DomainAction.manageAccount,
        );
        final canReconcile = RoleGuard.isAllowed(
          actor: snap.activeMember,
          action: DomainAction.reconcileAccount,
        );

        return Scaffold(
          body: ListView(
            padding: const EdgeInsets.all(12),
            children: [
              Row(
                children: [
                  Text(l10n.accountsTitle, style: Theme.of(context).textTheme.titleMedium),
                  const Spacer(),
                  if (canManage)
                    FilledButton.icon(
                      icon: const Icon(Icons.add, size: 16),
                      label: Text(l10n.addAccount),
                      onPressed: () => _showAccountDialog(context, ref),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              if (snap.accounts.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text('No accounts yet. Add your bank, cash, UPI wallet, credit card, or loan.'),
                  ),
                )
              else
                Card(
                  child: Column(
                    children: [
                      for (final acc in snap.accounts)
                        _AccountListTile(
                          account: acc,
                          balancePaise: snap.netWorth.accountBalancesPaise[acc.id] ?? 0,
                          clearedPaise: BalanceEngine.computeAccountBalancePaise(
                            acc,
                            snap.transactions,
                            clearedOnly: true,
                          ),
                          canManage: canManage,
                          canReconcile: canReconcile,
                          onEdit: () => _showAccountDialog(context, ref, existing: acc),
                          onReconcile: () => _showReconcileDialog(
                            context,
                            ref,
                            account: acc,
                            clearedPaise: BalanceEngine.computeAccountBalancePaise(
                              acc,
                              snap.transactions,
                              clearedOnly: true,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _showAccountDialog(
    BuildContext context,
    WidgetRef ref, {
    AccountRecord? existing,
  }) async {
    final l10n = AppLocalizations.of(context);
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    var type = existing?.type ?? AccountType.bank;
    final initialDisplay = existing == null
        ? '0'
        : IndianMoneyFormatter.formatInputPaise(
            existing.type.isLiability ? -existing.openingBalancePaise : existing.openingBalancePaise,
          );
    final balCtrl = TextEditingController(text: initialDisplay);
    var isOffBudget = existing?.isOffBudget ?? false;
    String? error;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(existing == null ? l10n.addAccount : 'Edit ${existing.name}'),
          content: SizedBox(
            width: 360,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.accountName,
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<AccountType>(
                  initialValue: type,
                  decoration: InputDecoration(
                    labelText: l10n.accountType,
                    border: const OutlineInputBorder(),
                  ),
                  items: AccountType.values
                      .map((t) => DropdownMenuItem(value: t, child: Text(t.label)))
                      .toList(),
                  onChanged: (v) => setState(() => type = v ?? AccountType.bank),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: balCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                  decoration: InputDecoration(
                    labelText: type.isLiability ? 'Opening Amount Owed (₹)' : l10n.openingBalance,
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 6),
                CheckboxListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  value: isOffBudget,
                  onChanged: (v) => setState(() => isOffBudget = v ?? false),
                  title: Text(l10n.offBudget),
                ),
                if (error != null) ...[
                  const SizedBox(height: 6),
                  Text(error!, style: TextStyle(color: Theme.of(ctx).colorScheme.error)),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                final parsed = Money.tryParse(balCtrl.text);
                if (parsed == null) {
                  setState(() => error = 'Enter a valid rupee amount.');
                  return;
                }
                final signedOpening = type.isLiability ? -parsed.paise : parsed.paise;
                try {
                  await ref.read(homeBookControllerProvider.notifier).saveAccount(
                        id: existing?.id,
                        name: nameCtrl.text,
                        type: type,
                        openingBalancePaise: signedOpening,
                        isOffBudget: isOffBudget,
                      );
                  if (ctx.mounted) Navigator.pop(ctx);
                } on Object catch (e) {
                  setState(() => error = e.toString());
                }
              },
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showReconcileDialog(
    BuildContext context,
    WidgetRef ref, {
    required AccountRecord account,
    required int clearedPaise,
  }) async {
    final l10n = AppLocalizations.of(context);
    final displayCleared = account.type.isLiability ? -clearedPaise : clearedPaise;
    final stmtCtrl = TextEditingController(
      text: IndianMoneyFormatter.formatInputPaise(displayCleared),
    );
    var postAdj = true;
    String? error;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) {
          final parsed = Money.tryParse(stmtCtrl.text);
          final signedStmt = parsed == null
              ? null
              : (account.type.isLiability ? -parsed.paise : parsed.paise);
          final diff = signedStmt == null ? null : (signedStmt - clearedPaise);

          return AlertDialog(
            title: Text('${l10n.reconcile}: ${account.name}'),
            content: SizedBox(
              width: 360,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${l10n.clearedBalance}: ${IndianMoneyFormatter.formatPaise(displayCleared)}',
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: stmtCtrl,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: l10n.statementBalance,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (diff != null)
                    Text(
                      '${l10n.difference}: ${IndianMoneyFormatter.formatPaise(account.type.isLiability ? -diff : diff)}',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: diff == 0
                            ? Theme.of(ctx).colorScheme.primary
                            : Theme.of(ctx).colorScheme.error,
                      ),
                    ),
                  if (diff != null && diff != 0)
                    CheckboxListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      value: postAdj,
                      onChanged: (v) => setState(() => postAdj = v ?? true),
                      title: Text(l10n.postAdjustment),
                    ),
                  if (error != null) Text(error!, style: TextStyle(color: Theme.of(ctx).colorScheme.error)),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
              FilledButton(
                onPressed: signedStmt == null
                    ? null
                    : () async {
                        try {
                          await ref.read(homeBookControllerProvider.notifier).reconcileAccount(
                                accountId: account.id,
                                statementBalancePaise: signedStmt,
                                dateIso: TodayHelper.todayIso(),
                                createAdjustment: postAdj,
                              );
                          if (ctx.mounted) Navigator.pop(ctx);
                        } on Object catch (e) {
                          setState(() => error = e.toString());
                        }
                      },
                child: Text(l10n.markReconciled),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _AccountListTile extends StatelessWidget {
  const _AccountListTile({
    required this.account,
    required this.balancePaise,
    required this.clearedPaise,
    required this.canManage,
    required this.canReconcile,
    required this.onEdit,
    required this.onReconcile,
  });

  final AccountRecord account;
  final int balancePaise;
  final int clearedPaise;
  final bool canManage;
  final bool canReconcile;
  final VoidCallback onEdit;
  final VoidCallback onReconcile;

  @override
  Widget build(BuildContext context) {
    final displayBal = account.type.isLiability ? -balancePaise : balancePaise;
    final displayCleared = account.type.isLiability ? -clearedPaise : clearedPaise;
    return ListTile(
      dense: true,
      title: Text('${account.name} (${account.type.label})'),
      subtitle: Text(
        'Cleared: ${IndianMoneyFormatter.formatPaise(displayCleared)}${account.isOffBudget ? ' · Off-budget' : ''}',
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          TabularText(
            '${IndianMoneyFormatter.formatPaise(displayBal)}${account.type.isLiability ? ' owed' : ''}',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          if (canReconcile) ...[
            const SizedBox(width: 8),
            TextButton(onPressed: onReconcile, child: const Text('Reconcile')),
          ],
          if (canManage)
            IconButton(
              icon: const Icon(Icons.edit, size: 18),
              onPressed: onEdit,
            ),
        ],
      ),
    );
  }
}
