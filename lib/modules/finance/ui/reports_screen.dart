import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/money/money.dart';
import '../../rental/domain/rental_models.dart';
import '../domain/report_engine.dart';
import 'ui_helpers.dart';

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  String _monthKey = TodayHelper.todayIso().substring(0, 7);

  @override
  Widget build(BuildContext context) {
    final asyncSnap = ref.watch(homeBookControllerProvider);

    return asyncSnap.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text('Error: $err')),
      data: (snap) {
        final cashFlow = ReportEngine.cashFlowByMonth(snap.transactions);
        final catSpend = ReportEngine.categorySpending(
          snap.transactions,
          snap.categories,
          monthKey: _monthKey,
        );
        final netWorth = ReportEngine.netWorthTrend(snap.accounts, snap.transactions);

        return ListView(
          padding: const EdgeInsets.all(12),
          children: [
            Row(
              children: [
                Text('Reports', style: Theme.of(context).textTheme.titleMedium),
                const Spacer(),
                SizedBox(
                  width: 130,
                  child: TextFormField(
                    initialValue: _monthKey,
                    decoration: const InputDecoration(
                      labelText: 'Month',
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
              ],
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('1. Cash Flow (Excludes Transfers)', style: Theme.of(context).textTheme.titleSmall),
                    const Divider(height: 12),
                    if (cashFlow.isEmpty)
                      const Text('No cash flow data yet.')
                    else
                      for (final p in cashFlow.reversed.take(6))
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Row(
                            children: [
                              SizedBox(width: 72, child: Text(p.monthKey)),
                              Expanded(
                                child: TabularText(
                                  'In: ${IndianMoneyFormatter.formatPaise(p.incomePaise)}  Out: ${IndianMoneyFormatter.formatPaise(p.expensePaise)}',
                                ),
                              ),
                              TabularText(
                                'Net: ${IndianMoneyFormatter.formatPaise(p.netPaise)}',
                                style: const TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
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
                    Text('2. Category Spending ($_monthKey)', style: Theme.of(context).textTheme.titleSmall),
                    const Divider(height: 12),
                    if (catSpend.isEmpty)
                      const Text('No expenses for this month.')
                    else
                      for (final c in catSpend)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Row(
                            children: [
                              Expanded(child: Text(c.categoryName)),
                              TabularText(
                                IndianMoneyFormatter.formatPaise(c.amountPaise),
                                style: const TextStyle(fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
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
                    Text('3. Net Worth Trend', style: Theme.of(context).textTheme.titleSmall),
                    const Divider(height: 12),
                    if (netWorth.isEmpty)
                      const Text('No net worth history yet.')
                    else
                      for (final n in netWorth.reversed.take(6))
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Row(
                            children: [
                              SizedBox(width: 72, child: Text(n.monthKey)),
                              Expanded(
                                child: TabularText(
                                  'A: ${IndianMoneyFormatter.formatPaise(n.assetsPaise)}  L: ${IndianMoneyFormatter.formatPaise(n.liabilitiesPaise)}',
                                ),
                              ),
                              TabularText(
                                IndianMoneyFormatter.formatPaise(n.netWorthPaise),
                                style: const TextStyle(fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                        ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            FutureBuilder(
              future: ref.read(financePhase4RepositoryProvider).computeMonthBudget(_monthKey),
              builder: (context, budgetSnap) {
                final bRows = budgetSnap.hasData
                    ? ReportEngine.budgetVsActual(budgetSnap.data!)
                    : const <BudgetVsActualRow>[];
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('4. Budget vs Actual ($_monthKey)', style: Theme.of(context).textTheme.titleSmall),
                        const Divider(height: 12),
                        if (bRows.isEmpty)
                          const Text('No budget assignments or spending for this month.')
                        else
                          for (final r in bRows)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 3),
                              child: Row(
                                children: [
                                  Expanded(child: Text(r.categoryName)),
                                  TabularText(
                                    'Plan ${IndianMoneyFormatter.formatPaise(r.assignedPaise)} · '
                                    'Act ${IndianMoneyFormatter.formatPaise(r.spentPaise)} · '
                                    'Var ${IndianMoneyFormatter.formatPaise(r.variancePaise)}',
                                  ),
                                ],
                              ),
                            ),
                      ],
                    ),
                  ),
                );
              },
            ),
            if (snap.rentalEnabled) ...[
              const SizedBox(height: 8),
              FutureBuilder<List<LeaseSummaryView>>(
                future: ref.read(rentalRepositoryProvider).getLeaseSummaries(
                      todayIso: TodayHelper.todayIso(),
                    ),
                builder: (context, rentalSnap) {
                  final leases = rentalSnap.data ?? const <LeaseSummaryView>[];
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('5. Rent Collection & Arrears', style: Theme.of(context).textTheme.titleSmall),
                          const Divider(height: 12),
                          if (leases.isEmpty)
                            const Text('No rental leases.')
                          else
                            for (final l in leases)
                              Padding(
                                padding: const EdgeInsets.symmetric(vertical: 3),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text('${l.unit?.label ?? 'Unit'} · ${l.tenant?.name ?? ''}'),
                                    ),
                                    TabularText(
                                      'Pending ${IndianMoneyFormatter.formatPaise(l.totalPendingPaise)} · Adv ${IndianMoneyFormatter.formatPaise(l.advancePaise)}',
                                    ),
                                  ],
                                ),
                              ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ],
        );
      },
    );
  }
}
