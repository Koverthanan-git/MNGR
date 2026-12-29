import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/providers.dart';
import '../../../core/auth/role.dart';
import '../../../core/money/money.dart';
import '../../finance/ui/ui_helpers.dart';
import '../domain/rental_engine.dart';
import '../domain/rental_models.dart';
import '../domain/rental_pdf_receipt.dart';

class RentalScreen extends ConsumerStatefulWidget {
  const RentalScreen({super.key});

  @override
  ConsumerState<RentalScreen> createState() => _RentalScreenState();
}

class _RentalScreenState extends ConsumerState<RentalScreen> {
  String _monthKey = TodayHelper.todayIso().substring(0, 7);

  @override
  Widget build(BuildContext context) {
    final asyncSnap = ref.watch(homeBookControllerProvider);

    return asyncSnap.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text('Error: $err')),
      data: (snap) {
        final canConfig = RoleGuard.isAllowed(
          actor: snap.activeMember,
          action: DomainAction.manageRentalConfig,
        );
        final canRecordPayment = RoleGuard.isAllowed(
          actor: snap.activeMember,
          action: DomainAction.recordRentPayment,
        );

        return FutureBuilder<List<LeaseSummaryView>>(
          future: ref.read(rentalRepositoryProvider).getLeaseSummaries(
                todayIso: TodayHelper.todayIso(),
              ),
          builder: (context, snapshot) {
            final summaries = snapshot.data ?? const <LeaseSummaryView>[];
            return ListView(
              padding: const EdgeInsets.all(12),
              children: [
                Wrap(
                  spacing: 8,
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
                    FilledButton.tonal(
                      onPressed: () async {
                        final n = await ref
                            .read(rentalRepositoryProvider)
                            .generateChargesForMonth(
                              monthKey: _monthKey,
                              todayIso: TodayHelper.todayIso(),
                            );
                        if (context.mounted) {
                          setState(() {});
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Generated $n rent charge(s) for $_monthKey.')),
                          );
                        }
                      },
                      child: const Text('Generate Month Charges'),
                    ),
                    if (canConfig) ...[
                      OutlinedButton.icon(
                        icon: const Icon(Icons.home_work_outlined, size: 16),
                        label: const Text('+ Property / Unit'),
                        onPressed: () => _showPropertyUnitDialog(context, snap.activeMember),
                      ),
                      OutlinedButton.icon(
                        icon: const Icon(Icons.person_add_outlined, size: 16),
                        label: const Text('+ Tenant'),
                        onPressed: () => _showTenantDialog(context, snap.activeMember),
                      ),
                      FilledButton.icon(
                        icon: const Icon(Icons.assignment_add, size: 16),
                        label: const Text('+ Lease'),
                        onPressed: () => _showLeaseDialog(context, snap.activeMember),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 10),
                if (summaries.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Text('No leases yet. Add a Property/Unit, Tenant, and Lease to start.'),
                    ),
                  )
                else
                  for (final s in summaries)
                    Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    '${s.property?.name ?? 'Property'} · ${s.unit?.label ?? 'Unit'} — ${s.tenant?.name ?? 'Tenant'}',
                                    style: Theme.of(context).textTheme.titleSmall,
                                  ),
                                ),
                                TabularText(
                                  'Rent: ${IndianMoneyFormatter.formatPaise(s.lease.rentPaise)}/mo',
                                  style: const TextStyle(fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Wrap(
                              spacing: 12,
                              children: [
                                Text('Due day: ${s.lease.dueDay}'),
                                Text('Pending: ${IndianMoneyFormatter.formatPaise(s.totalPendingPaise)}'),
                                if (s.advancePaise > 0)
                                  Text(
                                    'Advance: ${IndianMoneyFormatter.formatPaise(s.advancePaise)}',
                                    style: TextStyle(color: Theme.of(context).colorScheme.primary),
                                  ),
                                Text('Deposit Held: ${IndianMoneyFormatter.formatPaise(s.depositHeldPaise)}'),
                              ],
                            ),
                            if (s.charges.isNotEmpty) ...[
                              const Divider(height: 12),
                              for (final c in s.charges)
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 2),
                                  child: Row(
                                    children: [
                                      SizedBox(width: 76, child: Text(c.monthKey)),
                                      Expanded(
                                        child: Text(
                                          'Due ${c.dueDateIso} · ${c.status.label}',
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      ),
                                      TabularText(
                                        'Paid ${IndianMoneyFormatter.formatPaise(s.paidByChargeId[c.id] ?? 0)} / ${IndianMoneyFormatter.formatPaise(c.amountPaise)}',
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                if (canRecordPayment)
                                  FilledButton.tonal(
                                    onPressed: () => _showPaymentDialog(context, snap.activeMember, s),
                                    child: const Text('Record Payment'),
                                  ),
                                if (canConfig)
                                  OutlinedButton(
                                    onPressed: () => _showDepositDialog(context, snap.activeMember, s),
                                    child: const Text('Deposit Entry'),
                                  ),
                                if (s.tenant != null && s.tenant!.phone.isNotEmpty && s.totalPendingPaise > 0)
                                  OutlinedButton.icon(
                                    icon: const Icon(Icons.chat_outlined, size: 16),
                                    label: const Text('WhatsApp'),
                                    onPressed: () async {
                                      final uri = RentalEngine.buildWhatsAppReminderUri(
                                        tenant: s.tenant!,
                                        unitLabel: s.unit?.label ?? 'Unit',
                                        monthKey: _monthKey,
                                        pendingPaise: s.totalPendingPaise,
                                      );
                                      await launchUrl(uri, mode: LaunchMode.externalApplication);
                                    },
                                  ),
                                OutlinedButton.icon(
                                  icon: const Icon(Icons.picture_as_pdf_outlined, size: 16),
                                  label: const Text('Latest Receipt PDF'),
                                  onPressed: () => _exportLatestReceipt(context, s),
                                ),
                              ],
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

  Future<void> _exportLatestReceipt(BuildContext context, LeaseSummaryView s) async {
    final payments = await ref.read(rentalRepositoryProvider).getPayments(leaseId: s.lease.id);
    final valid = payments.where((p) => !p.isVoid).toList();
    if (valid.isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No rent payments recorded for this lease yet.')),
        );
      }
      return;
    }
    final latest = valid.first;
    final bytes = RentalPdfReceipt.generate(
      payment: latest,
      propertyName: s.property?.name ?? 'Property',
      unitLabel: s.unit?.label ?? 'Unit',
      tenantName: s.tenant?.name ?? 'Tenant',
      allocations: [
        for (final c in s.charges)
          if ((s.paidByChargeId[c.id] ?? 0) > 0)
            (monthKey: c.monthKey, allocatedPaise: s.paidByChargeId[c.id]!),
      ],
      advanceRemainingPaise: s.advancePaise,
    );
    await FilePicker.saveFile(
      dialogTitle: 'Save Rent Receipt PDF',
      fileName: 'rent-receipt-${latest.dateIso}.pdf',
      bytes: bytes,
    );
  }

  Future<void> _showPropertyUnitDialog(BuildContext context, FamilyMember actor) async {
    final propCtrl = TextEditingController();
    final unitCtrl = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Property & Unit'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: propCtrl,
              decoration: const InputDecoration(labelText: 'Property Name', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: unitCtrl,
              decoration: const InputDecoration(labelText: 'Unit / Shop / Flat', border: OutlineInputBorder()),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              if (propCtrl.text.trim().isEmpty || unitCtrl.text.trim().isEmpty) return;
              final repo = ref.read(rentalRepositoryProvider);
              final prop = await repo.saveProperty(actor: actor, name: propCtrl.text);
              await repo.saveUnit(actor: actor, propertyId: prop.id, label: unitCtrl.text);
              if (ctx.mounted) Navigator.pop(ctx);
              if (mounted) setState(() {});
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _showTenantDialog(BuildContext context, FamilyMember actor) async {
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Tenant'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Tenant Name', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Phone (for WhatsApp)', border: OutlineInputBorder()),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              if (nameCtrl.text.trim().isEmpty) return;
              await ref.read(rentalRepositoryProvider).saveTenant(
                    actor: actor,
                    name: nameCtrl.text,
                    phone: phoneCtrl.text,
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

  Future<void> _showLeaseDialog(BuildContext context, FamilyMember actor) async {
    final repo = ref.read(rentalRepositoryProvider);
    final units = await repo.getUnits();
    final tenants = await repo.getTenants();
    if (!context.mounted) return;
    if (units.isEmpty || tenants.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add at least one Property/Unit and one Tenant first.')),
      );
      return;
    }

    var unitId = units.first.id;
    var tenantId = tenants.first.id;
    final rentCtrl = TextEditingController(text: '10000');
    final dueCtrl = TextEditingController(text: '5');
    final startCtrl = TextEditingController(text: TodayHelper.todayIso());

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Create Lease'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: unitId,
                decoration: const InputDecoration(labelText: 'Unit', border: OutlineInputBorder()),
                items: units.map((u) => DropdownMenuItem(value: u.id, child: Text(u.label))).toList(),
                onChanged: (v) => setLocal(() => unitId = v ?? unitId),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: tenantId,
                decoration: const InputDecoration(labelText: 'Tenant', border: OutlineInputBorder()),
                items: tenants.map((t) => DropdownMenuItem(value: t.id, child: Text(t.name))).toList(),
                onChanged: (v) => setLocal(() => tenantId = v ?? tenantId),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: rentCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Monthly Rent (₹)', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: dueCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Due Day', border: OutlineInputBorder()),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: startCtrl,
                      decoration: const InputDecoration(labelText: 'Start Date', border: OutlineInputBorder()),
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                final rent = Money.tryParse(rentCtrl.text);
                if (rent == null || rent.paise <= 0) return;
                await repo.saveLease(
                  actor: actor,
                  unitId: unitId,
                  tenantId: tenantId,
                  rentPaise: rent.paise,
                  dueDay: int.tryParse(dueCtrl.text) ?? 5,
                  startDateIso: startCtrl.text.trim(),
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

  Future<void> _showPaymentDialog(
    BuildContext context,
    FamilyMember actor,
    LeaseSummaryView s,
  ) async {
    final accounts = await ref.read(rentalFinanceGatewayProvider).listReceivingAccounts();
    if (!context.mounted) return;
    if (accounts.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Create a Bank/Cash/UPI account in Accounts first.')),
      );
      return;
    }

    var accountId = accounts.first.id;
    final amtCtrl = TextEditingController(
      text: IndianMoneyFormatter.formatInputPaise(
        s.totalPendingPaise > 0 ? s.totalPendingPaise : s.lease.rentPaise,
      ),
    );
    final dateCtrl = TextEditingController(text: TodayHelper.todayIso());
    final noteCtrl = TextEditingController();

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: Text('Record Rent: ${s.tenant?.name ?? ''}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: accountId,
                decoration: const InputDecoration(labelText: 'Received Into', border: OutlineInputBorder()),
                items: accounts.map((a) => DropdownMenuItem(value: a.id, child: Text(a.name))).toList(),
                onChanged: (v) => setLocal(() => accountId = v ?? accountId),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: amtCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Amount (₹)', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: dateCtrl,
                decoration: const InputDecoration(labelText: 'Date (YYYY-MM-DD)', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: noteCtrl,
                decoration: const InputDecoration(labelText: 'Note', border: OutlineInputBorder()),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                final amt = Money.tryParse(amtCtrl.text);
                if (amt == null || amt.paise <= 0) return;
                await ref.read(rentalRepositoryProvider).recordRentPayment(
                      actor: actor,
                      leaseId: s.lease.id,
                      amountPaise: amt.paise,
                      dateIso: dateCtrl.text.trim(),
                      accountId: accountId,
                      note: noteCtrl.text.trim(),
                      todayIso: TodayHelper.todayIso(),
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

  Future<void> _showDepositDialog(
    BuildContext context,
    FamilyMember actor,
    LeaseSummaryView s,
  ) async {
    final accounts = await ref.read(rentalFinanceGatewayProvider).listReceivingAccounts();
    if (!context.mounted) return;
    var type = DepositEntryType.collected;
    String? accountId = accounts.isNotEmpty ? accounts.first.id : null;
    final amtCtrl = TextEditingController();
    final noteCtrl = TextEditingController();

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Security Deposit Entry'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<DepositEntryType>(
                initialValue: type,
                decoration: const InputDecoration(labelText: 'Entry Type', border: OutlineInputBorder()),
                items: DepositEntryType.values
                    .map((t) => DropdownMenuItem(value: t, child: Text(t.label)))
                    .toList(),
                onChanged: (v) => setLocal(() => type = v ?? DepositEntryType.collected),
              ),
              const SizedBox(height: 8),
              if (type == DepositEntryType.deduction && accounts.isNotEmpty) ...[
                DropdownButtonFormField<String>(
                  initialValue: accountId,
                  decoration: const InputDecoration(
                    labelText: 'Recovery Income Account',
                    border: OutlineInputBorder(),
                  ),
                  items: accounts.map((a) => DropdownMenuItem(value: a.id, child: Text(a.name))).toList(),
                  onChanged: (v) => setLocal(() => accountId = v),
                ),
                const SizedBox(height: 8),
              ],
              TextField(
                controller: amtCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Amount (₹)', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: noteCtrl,
                decoration: const InputDecoration(labelText: 'Note', border: OutlineInputBorder()),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                final amt = Money.tryParse(amtCtrl.text);
                if (amt == null || amt.paise <= 0) return;
                await ref.read(rentalRepositoryProvider).recordDepositEntry(
                      actor: actor,
                      leaseId: s.lease.id,
                      entryType: type,
                      amountPaise: amt.paise,
                      dateIso: TodayHelper.todayIso(),
                      accountId: accountId,
                      note: noteCtrl.text.trim(),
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
}
