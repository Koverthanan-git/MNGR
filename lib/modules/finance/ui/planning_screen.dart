import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/auth/role.dart';
import '../../../core/money/money.dart';
import '../domain/models.dart';
import '../domain/phase4_engines.dart';
import 'ui_helpers.dart';

class PlanningScreen extends ConsumerStatefulWidget {
  const PlanningScreen({super.key});

  @override
  ConsumerState<PlanningScreen> createState() => _PlanningScreenState();
}

class _PlanningScreenState extends ConsumerState<PlanningScreen> {
  @override
  Widget build(BuildContext context) {
    final asyncSnap = ref.watch(homeBookControllerProvider);

    return asyncSnap.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text('Error: $err')),
      data: (snap) {
        final p4 = ref.read(financePhase4RepositoryProvider);
        final canWrite = RoleGuard.isAllowed(
          actor: snap.activeMember,
          action: DomainAction.createTransaction,
        );
        final canBudget = RoleGuard.isAllowed(
          actor: snap.activeMember,
          action: DomainAction.manageBudgets,
        );

        return FutureBuilder(
          future: Future.wait([
            p4.getSchedules(),
            p4.getOccurrences(),
            p4.getLoanSummaries(),
            p4.getGoals(),
          ]),
          builder: (context, snapshot) {
            final data = snapshot.data;
            if (data == null) return const Center(child: CircularProgressIndicator());

            final schedules = data[0] as List<RecurringScheduleRecord>;
            final occurrences = data[1] as List<RecurringOccurrenceRecord>;
            final loans = data[2] as List<LoanSummary>;
            final goals = data[3] as List<SavingsGoalRecord>;
            final schedMap = {for (final s in schedules) s.id: s};

            return ListView(
              padding: const EdgeInsets.all(12),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text('Recurring Schedules & Upcoming Bills',
                                style: Theme.of(context).textTheme.titleSmall),
                            const Spacer(),
                            TextButton(
                              onPressed: () async {
                                await p4.generateDueOccurrences(horizonDateIso: TodayHelper.todayIso());
                                if (mounted) setState(() {});
                              },
                              child: const Text('Refresh Due'),
                            ),
                            if (canWrite && snap.accounts.isNotEmpty)
                              FilledButton.tonal(
                                onPressed: () => _showScheduleDialog(context, snap),
                                child: const Text('+ Schedule'),
                              ),
                          ],
                        ),
                        const Divider(height: 12),
                        if (occurrences.isEmpty)
                          const Text('No upcoming recurring items yet.')
                        else
                          for (final occ in occurrences.take(15))
                            ListTile(
                              dense: true,
                              contentPadding: EdgeInsets.zero,
                              title: Text(
                                '${schedMap[occ.scheduleId]?.title ?? 'Schedule'} · ${IndianMoneyFormatter.formatPaise(schedMap[occ.scheduleId]?.amountPaise ?? 0)}',
                              ),
                              subtitle: Text('Due ${occ.dueDateIso} · ${occ.status.label}'),
                              trailing: (canWrite && occ.status == OccurrenceStatus.pending)
                                  ? OutlinedButton(
                                      onPressed: () async {
                                        await p4.markOccurrencePaid(
                                          actor: snap.activeMember,
                                          occurrenceId: occ.id,
                                          paidDateIso: TodayHelper.todayIso(),
                                        );
                                        await ref.read(homeBookControllerProvider.notifier).refresh();
                                        if (mounted) setState(() {});
                                      },
                                      child: const Text('Mark Paid'),
                                    )
                                  : null,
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
                            Text('Loans (Money Lent & Borrowed)',
                                style: Theme.of(context).textTheme.titleSmall),
                            const Spacer(),
                            if (canWrite)
                              FilledButton.tonal(
                                onPressed: () => _showLoanDialog(context, snap),
                                child: const Text('+ Loan'),
                              ),
                          ],
                        ),
                        const Divider(height: 12),
                        if (loans.isEmpty)
                          const Text('No loans recorded.')
                        else
                          for (final loan in loans)
                            ListTile(
                              dense: true,
                              contentPadding: EdgeInsets.zero,
                              title: Text('${loan.counterparty} (${loan.direction.label})'),
                              subtitle: Text(
                                'Principal: ${IndianMoneyFormatter.formatPaise(loan.principalPaise)} · '
                                'Repaid: ${IndianMoneyFormatter.formatPaise(loan.repaidPrincipalPaise)} · '
                                'Interest: ${IndianMoneyFormatter.formatPaise(loan.interestPaidPaise)}',
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  TabularText(
                                    'Due: ${IndianMoneyFormatter.formatPaise(loan.outstandingPaise)}',
                                    style: const TextStyle(fontWeight: FontWeight.w700),
                                  ),
                                  if (canWrite && snap.accounts.isNotEmpty && loan.outstandingPaise > 0) ...[
                                    const SizedBox(width: 8),
                                    OutlinedButton(
                                      onPressed: () => _showRepaymentDialog(context, snap, loan),
                                      child: const Text('Repay'),
                                    ),
                                  ],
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
                        Row(
                          children: [
                            Text('Savings Goals', style: Theme.of(context).textTheme.titleSmall),
                            const Spacer(),
                            if (canBudget)
                              FilledButton.tonal(
                                onPressed: () => _showGoalDialog(context, snap),
                                child: const Text('+ Goal'),
                              ),
                          ],
                        ),
                        const Divider(height: 12),
                        if (goals.isEmpty)
                          const Text('No savings goals yet.')
                        else
                          for (final g in goals)
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(child: Text(g.name, style: const TextStyle(fontWeight: FontWeight.w600))),
                                      TabularText(
                                        '${IndianMoneyFormatter.formatPaise(g.savedPaise)} / ${IndianMoneyFormatter.formatPaise(g.targetPaise)}',
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  LinearProgressIndicator(
                                    value: g.targetPaise <= 0
                                        ? 0
                                        : (g.savedPaise / g.targetPaise).clamp(0.0, 1.0),
                                  ),
                                ],
                              ),
                            ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _showScheduleDialog(BuildContext context, HomeBookSnapshot snap) async {
    final titleCtrl = TextEditingController();
    final amtCtrl = TextEditingController();
    final intervalCtrl = TextEditingController(text: '1');
    final startCtrl = TextEditingController(text: TodayHelper.todayIso());
    var accountId = snap.accounts.first.id;
    final cats = snap.categories.where((c) => !c.isSystem && c.kind == CategoryKind.expense).toList();
    var categoryId = cats.first.id;
    var freq = RecurrenceFrequency.monthly;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Add Recurring Schedule'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'Title', border: OutlineInputBorder())),
              const SizedBox(height: 8),
              TextField(controller: amtCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Amount (₹)', border: OutlineInputBorder())),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: accountId,
                decoration: const InputDecoration(labelText: 'Account', border: OutlineInputBorder()),
                items: snap.accounts.map((a) => DropdownMenuItem(value: a.id, child: Text(a.name))).toList(),
                onChanged: (v) => setLocal(() => accountId = v ?? accountId),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: categoryId,
                decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
                items: cats.map((c) => DropdownMenuItem(value: c.id, child: Text(c.name))).toList(),
                onChanged: (v) => setLocal(() => categoryId = v ?? categoryId),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<RecurrenceFrequency>(
                initialValue: freq,
                decoration: const InputDecoration(labelText: 'Frequency', border: OutlineInputBorder()),
                items: RecurrenceFrequency.values
                    .map((f) => DropdownMenuItem(value: f, child: Text(f.label)))
                    .toList(),
                onChanged: (v) => setLocal(() => freq = v ?? freq),
              ),
              if (freq == RecurrenceFrequency.everyN) ...[
                const SizedBox(height: 8),
                TextField(controller: intervalCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Every N days', border: OutlineInputBorder())),
              ],
              const SizedBox(height: 8),
              TextField(controller: startCtrl, decoration: const InputDecoration(labelText: 'Start Date (YYYY-MM-DD)', border: OutlineInputBorder())),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                final amt = Money.tryParse(amtCtrl.text);
                if (amt == null || amt.paise <= 0 || titleCtrl.text.trim().isEmpty) return;
                final dt = DateTime.tryParse(startCtrl.text.trim()) ?? DateTime.now();
                final p4 = ref.read(financePhase4RepositoryProvider);
                await p4.saveSchedule(
                  actor: snap.activeMember,
                  title: titleCtrl.text,
                  type: TransactionType.expense,
                  accountId: accountId,
                  categoryId: categoryId,
                  amountPaise: amt.paise,
                  frequency: freq,
                  intervalN: int.tryParse(intervalCtrl.text) ?? 1,
                  anchorDay: dt.day,
                  startDateIso: startCtrl.text.trim(),
                );
                await p4.generateDueOccurrences(horizonDateIso: TodayHelper.todayIso());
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

  Future<void> _showLoanDialog(BuildContext context, HomeBookSnapshot snap) async {
    var dir = LoanDirection.borrowed;
    final partyCtrl = TextEditingController();
    final amtCtrl = TextEditingController();
    String? linkedAccId;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Add Loan'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<LoanDirection>(
                initialValue: dir,
                decoration: const InputDecoration(labelText: 'Direction', border: OutlineInputBorder()),
                items: LoanDirection.values
                    .map((d) => DropdownMenuItem(value: d, child: Text(d.label)))
                    .toList(),
                onChanged: (v) => setLocal(() => dir = v ?? dir),
              ),
              const SizedBox(height: 8),
              TextField(controller: partyCtrl, decoration: const InputDecoration(labelText: 'Person / Bank', border: OutlineInputBorder())),
              const SizedBox(height: 8),
              TextField(controller: amtCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Principal (₹)', border: OutlineInputBorder())),
              const SizedBox(height: 8),
              DropdownButtonFormField<String?>(
                initialValue: linkedAccId,
                decoration: const InputDecoration(labelText: 'Linked Loan Account (optional)', border: OutlineInputBorder()),
                items: [
                  const DropdownMenuItem<String?>(value: null, child: Text('None')),
                  ...snap.accounts.map((a) => DropdownMenuItem<String?>(value: a.id, child: Text(a.name))),
                ],
                onChanged: (v) => setLocal(() => linkedAccId = v),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                final amt = Money.tryParse(amtCtrl.text);
                if (amt == null || amt.paise <= 0 || partyCtrl.text.trim().isEmpty) return;
                await ref.read(financePhase4RepositoryProvider).saveLoan(
                      actor: snap.activeMember,
                      direction: dir,
                      counterparty: partyCtrl.text,
                      principalPaise: amt.paise,
                      linkedAccountId: linkedAccId,
                      startDateIso: TodayHelper.todayIso(),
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

  Future<void> _showRepaymentDialog(
    BuildContext context,
    HomeBookSnapshot snap,
    LoanSummary loan,
  ) async {
    var accountId = snap.accounts.first.id;
    final prinCtrl = TextEditingController();
    final intCtrl = TextEditingController(text: '0');

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text('Repayment: ${loan.counterparty}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: accountId,
                decoration: const InputDecoration(labelText: 'Account', border: OutlineInputBorder()),
                items: snap.accounts.map((a) => DropdownMenuItem(value: a.id, child: Text(a.name))).toList(),
                onChanged: (v) => setLocal(() => accountId = v ?? accountId),
              ),
              const SizedBox(height: 8),
              TextField(controller: prinCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Principal Repaid (₹)', border: OutlineInputBorder())),
              const SizedBox(height: 8),
              TextField(controller: intCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Interest Portion (₹)', border: OutlineInputBorder())),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                final p = Money.tryParse(prinCtrl.text)?.paise ?? 0;
                final i = Money.tryParse(intCtrl.text)?.paise ?? 0;
                if (p <= 0 && i <= 0) return;
                await ref.read(financePhase4RepositoryProvider).recordLoanRepayment(
                      actor: snap.activeMember,
                      loanId: loan.id,
                      dateIso: TodayHelper.todayIso(),
                      principalPaise: p,
                      interestPaise: i,
                      accountId: accountId,
                    );
                await ref.read(homeBookControllerProvider.notifier).refresh();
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

  Future<void> _showGoalDialog(BuildContext context, HomeBookSnapshot snap) async {
    final nameCtrl = TextEditingController();
    final targetCtrl = TextEditingController();
    final savedCtrl = TextEditingController(text: '0');

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Savings Goal'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Goal Name', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: targetCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Target Amount (₹)', border: OutlineInputBorder())),
            const SizedBox(height: 8),
            TextField(controller: savedCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Saved So Far (₹)', border: OutlineInputBorder())),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              final t = Money.tryParse(targetCtrl.text);
              final s = Money.tryParse(savedCtrl.text);
              if (t == null || t.paise <= 0 || s == null || nameCtrl.text.trim().isEmpty) return;
              await ref.read(financePhase4RepositoryProvider).saveGoal(
                    actor: snap.activeMember,
                    name: nameCtrl.text,
                    targetPaise: t.paise,
                    savedPaise: s.paise,
                  );
              if (ctx.mounted) Navigator.pop(ctx);
              if (mounted) setState(() {});
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
