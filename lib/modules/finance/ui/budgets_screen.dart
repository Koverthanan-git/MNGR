import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/auth/role.dart';
import '../../../core/money/money.dart';
import '../domain/phase4_engines.dart';
import 'ui_helpers.dart';

class BudgetsScreen extends ConsumerStatefulWidget {
  const BudgetsScreen({super.key});

  @override
  ConsumerState<BudgetsScreen> createState() => _BudgetsScreenState();
}

class _BudgetsScreenState extends ConsumerState<BudgetsScreen> {
  String _monthKey = TodayHelper.todayIso().substring(0, 7);

  @override
  Widget build(BuildContext context) {
    final asyncSnap = ref.watch(homeBookControllerProvider);

    return asyncSnap.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text('Error: $err')),
      data: (snap) {
        final canEdit = RoleGuard.isAllowed(
          actor: snap.activeMember,
          action: DomainAction.manageBudgets,
        );

        return FutureBuilder<MonthBudgetSummary>(
          future: ref.read(financePhase4RepositoryProvider).computeMonthBudget(_monthKey),
          builder: (context, snapshot) {
            final summary = snapshot.data;
            if (summary == null) {
              return const Center(child: CircularProgressIndicator());
            }

            return ListView(
              padding: const EdgeInsets.all(12),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Wrap(
                      spacing: 24,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        SizedBox(
                          width: 130,
                          child: TextFormField(
                            initialValue: _monthKey,
                            decoration: const InputDecoration(
                              labelText: 'Month (YYYY-MM)',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                            onChanged: (v) {
                              if (RegExp(r'^\d{4}-\d{2}$').hasMatch(v.trim())) {
                                setState(() => _monthKey = v.trim());
                              }
                            },
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Unassigned (Ready to Budget)',
                                style: Theme.of(context).textTheme.labelSmall),
                            TabularText(
                              IndianMoneyFormatter.formatPaise(summary.unassignedPaise),
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: summary.unassignedPaise < 0
                                        ? Theme.of(context).colorScheme.error
                                        : null,
                                  ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Assigned', style: Theme.of(context).textTheme.labelSmall),
                            TabularText(IndianMoneyFormatter.formatPaise(summary.totalAssignedPaise)),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Spent', style: Theme.of(context).textTheme.labelSmall),
                            TabularText(IndianMoneyFormatter.formatPaise(summary.totalSpentPaise)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  child: Column(
                    children: [
                      const ListTile(
                        dense: true,
                        title: Row(
                          children: [
                            Expanded(flex: 3, child: Text('Category', style: TextStyle(fontWeight: FontWeight.w700))),
                            Expanded(flex: 2, child: Text('Carried', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.w700))),
                            Expanded(flex: 2, child: Text('Assigned', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.w700))),
                            Expanded(flex: 2, child: Text('Spent', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.w700))),
                            Expanded(flex: 2, child: Text('Available', textAlign: TextAlign.right, style: TextStyle(fontWeight: FontWeight.w700))),
                          ],
                        ),
                      ),
                      const Divider(height: 1),
                      for (final line in summary.lines)
                        ListTile(
                          dense: true,
                          onTap: canEdit ? () => _editAllocation(context, snap.activeMember, line) : null,
                          title: Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: Text(
                                  '${line.category.name}${line.carryNegative ? ' (carry -)' : ''}',
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: TabularText(
                                  IndianMoneyFormatter.formatPaise(line.carriedPaise),
                                  textAlign: TextAlign.right,
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: TabularText(
                                  IndianMoneyFormatter.formatPaise(line.assignedPaise),
                                  textAlign: TextAlign.right,
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: TabularText(
                                  IndianMoneyFormatter.formatPaise(line.spentPaise),
                                  textAlign: TextAlign.right,
                                ),
                              ),
                              Expanded(
                                flex: 2,
                                child: TabularText(
                                  IndianMoneyFormatter.formatPaise(line.availablePaise),
                                  textAlign: TextAlign.right,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: line.availablePaise < 0
                                        ? Theme.of(context).colorScheme.error
                                        : null,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _editAllocation(
    BuildContext context,
    dynamic actor,
    CategoryBudgetLine line,
  ) async {
    final ctrl = TextEditingController(
      text: IndianMoneyFormatter.formatInputPaise(line.assignedPaise),
    );
    var carryNeg = line.carryNegative;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text('Budget: ${line.category.name} ($_monthKey)'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: ctrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Assigned Amount (₹)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              CheckboxListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                value: carryNeg,
                onChanged: (v) => setLocal(() => carryNeg = v ?? false),
                title: const Text('Carry overspending into next month (instead of unassigned)'),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                final parsed = Money.tryParse(ctrl.text);
                if (parsed == null || parsed.paise < 0) return;
                await ref.read(financePhase4RepositoryProvider).setBudgetAllocation(
                      actor: actor,
                      monthKey: _monthKey,
                      categoryId: line.category.id,
                      assignedPaise: parsed.paise,
                      carryNegative: carryNeg,
                    );
                if (ctx.mounted) Navigator.pop(ctx);
                if (mounted) setState(() {});
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
