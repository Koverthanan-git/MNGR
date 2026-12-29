import 'dart:convert';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:home_book/core/database/app_database.dart';
import 'package:home_book/core/sync/hlc.dart';
import 'package:home_book/modules/finance/data/finance_repository.dart';
import 'package:home_book/modules/finance/data/rental_finance_gateway_impl.dart';
import 'package:home_book/modules/finance/domain/models.dart';
import 'package:home_book/modules/rental/data/rental_repository.dart';
import 'package:home_book/modules/rental/domain/rental_engine.dart';
import 'package:home_book/modules/rental/domain/rental_models.dart';
import 'package:home_book/modules/rental/domain/rental_pdf_receipt.dart';
import 'package:test/test.dart';

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase db;
  late FinanceRepository financeRepo;
  late RentalRepository rentalRepo;

  setUp(() async {
    db = AppDatabase.inMemory();
    final clock = HlcClock(deviceId: 'rental_test');
    financeRepo = FinanceRepository(db: db, clock: clock);
    rentalRepo = RentalRepository(
      db: db,
      clock: clock,
      financeGateway: RentalFinanceGatewayImpl(financeRepo),
    );
    financeRepo.setLinkedTxnChangedCallback((txn) async {
      await rentalRepo.syncFromLinkedFinanceTransaction(
        financeTxnId: txn.id,
        amountPaise: txn.amountPaise,
        dateIso: txn.dateIso,
        accountId: txn.accountId,
        paymentMethod: txn.paymentMethod.storageValue,
        note: txn.note,
        isVoid: txn.status == TransactionStatus.voided,
        isDeleted: txn.isDeleted,
        todayIso: '2026-12-29',
      );
    });
  });

  tearDown(() async => db.close());

  test('charge key is unique, rent changes never rewrite past charges, and FIFO handles partial + advance',
      () async {
    final owner = await financeRepo.getActiveMember();
    final bank = await financeRepo.saveAccount(
      actor: owner,
      name: 'SBI',
      type: AccountType.bank,
      openingBalancePaise: 0,
    );
    final prop = await rentalRepo.saveProperty(actor: owner, name: 'Lakshmi Nilayam');
    final unit = await rentalRepo.saveUnit(actor: owner, propertyId: prop.id, label: '1F');
    final tenant = await rentalRepo.saveTenant(actor: owner, name: 'Suresh', phone: '9876543210');
    final lease = await rentalRepo.saveLease(
      actor: owner,
      unitId: unit.id,
      tenantId: tenant.id,
      rentPaise: 1000000, // ₹10,000
      dueDay: 5,
      startDateIso: '2026-10-01',
    );

    // Generate Oct and Nov charges
    expect(await rentalRepo.generateChargesForMonth(monthKey: '2026-10', todayIso: '2026-12-29'), 1);
    expect(await rentalRepo.generateChargesForMonth(monthKey: '2026-10', todayIso: '2026-12-29'), 0);
    expect(await rentalRepo.generateChargesForMonth(monthKey: '2026-11', todayIso: '2026-12-29'), 1);

    // Change lease rent to ₹12,000 -> past Oct & Nov charges must remain ₹10,000!
    await rentalRepo.saveLease(
      actor: owner,
      id: lease.id,
      unitId: unit.id,
      tenantId: tenant.id,
      rentPaise: 1200000,
      dueDay: 5,
      startDateIso: '2026-10-01',
    );
    final chargesBeforePay = await rentalRepo.getCharges(leaseId: lease.id);
    expect(chargesBeforePay[0].amountPaise, 1000000);
    expect(chargesBeforePay[1].amountPaise, 1000000);

    // Partial payment ₹6,000 -> Oct becomes partial, Nov stays overdue
    await rentalRepo.recordRentPayment(
      actor: owner,
      leaseId: lease.id,
      amountPaise: 600000,
      dateIso: '2026-10-10',
      accountId: bank.id,
      todayIso: '2026-12-29',
    );
    var summary = (await rentalRepo.getLeaseSummaries(todayIso: '2026-12-29')).single;
    expect(summary.charges[0].status, RentChargeStatus.partial);
    expect(summary.charges[1].status, RentChargeStatus.overdue);
    expect(summary.totalPendingPaise, 1400000);

    // Pay ₹20,000 -> clears Oct (₹4k) + Nov (₹10k) and keeps ₹6,000 as advance!
    final p2 = await rentalRepo.recordRentPayment(
      actor: owner,
      leaseId: lease.id,
      amountPaise: 2000000,
      dateIso: '2026-11-05',
      accountId: bank.id,
      todayIso: '2026-12-29',
    );
    summary = (await rentalRepo.getLeaseSummaries(todayIso: '2026-12-29')).single;
    expect(summary.charges[0].status, RentChargeStatus.paid);
    expect(summary.charges[1].status, RentChargeStatus.paid);
    expect(summary.totalPendingPaise, 0);
    expect(summary.advancePaise, 600000);

    // Generate Dec charge at new ₹12,000 rent -> ₹6,000 advance automatically applies!
    await rentalRepo.generateChargesForMonth(monthKey: '2026-12', todayIso: '2026-12-29');
    summary = (await rentalRepo.getLeaseSummaries(todayIso: '2026-12-29')).single;
    expect(summary.charges[2].amountPaise, 1200000);
    expect(summary.charges[2].status, RentChargeStatus.partial);
    expect(summary.paidByChargeId[summary.charges[2].id], 600000);
    expect(summary.advancePaise, 0);

    // Linked Finance transactions exist (exact 2 income txns = ₹26,000)
    expect((await financeRepo.computeNetWorth()).accountBalancesPaise[bank.id], 2600000);

    // Voiding the Finance transaction updates Rental payment & restores pending!
    await financeRepo.setTransactionStatus(
      actor: owner,
      transactionId: p2.linkedFinanceTxnId!,
      status: TransactionStatus.voided,
    );
    summary = (await rentalRepo.getLeaseSummaries(todayIso: '2026-12-29')).single;
    expect((await rentalRepo.getPayments(leaseId: lease.id)).first.isVoid, isTrue);
    expect((await financeRepo.computeNetWorth()).accountBalancesPaise[bank.id], 600000);

    // PDF receipt & WhatsApp URI sanity
    final pdf = RentalPdfReceipt.generate(
      payment: p2,
      propertyName: prop.name,
      unitLabel: unit.label,
      tenantName: tenant.name,
      allocations: const [(monthKey: '2026-11', allocatedPaise: 1000000)],
      advanceRemainingPaise: 600000,
    );
    expect(utf8.decode(pdf.sublist(0, 8)), '%PDF-1.4');
    final wa = RentalEngine.buildWhatsAppReminderUri(
      tenant: tenant,
      unitLabel: unit.label,
      monthKey: '2026-12',
      pendingPaise: 600000,
    );
    expect(wa.toString(), contains('wa.me/919876543210'));
  });

  test('security deposit is liability, deduction creates Deposit Recovery income, and Finance works with Rental off',
      () async {
    final owner = await financeRepo.getActiveMember();
    final bank = await financeRepo.saveAccount(
      actor: owner,
      name: 'Bank',
      type: AccountType.bank,
      openingBalancePaise: 1000000,
    );
    final prop = await rentalRepo.saveProperty(actor: owner, name: 'Shop');
    final unit = await rentalRepo.saveUnit(actor: owner, propertyId: prop.id, label: 'G1');
    final tenant = await rentalRepo.saveTenant(actor: owner, name: 'Arun');
    final lease = await rentalRepo.saveLease(
      actor: owner,
      unitId: unit.id,
      tenantId: tenant.id,
      rentPaise: 500000,
      startDateIso: '2026-12-01',
    );

    // Collect ₹20,000 deposit -> liability increases, Finance income unchanged
    await rentalRepo.recordDepositEntry(
      actor: owner,
      leaseId: lease.id,
      entryType: DepositEntryType.collected,
      amountPaise: 2000000,
      dateIso: '2026-12-01',
    );
    expect((await financeRepo.getTransactions()).length, 0);

    // Deduct ₹3,000 -> Deposit Recovery Finance income created, deposit held drops to ₹17,000
    await rentalRepo.recordDepositEntry(
      actor: owner,
      leaseId: lease.id,
      entryType: DepositEntryType.deduction,
      amountPaise: 300000,
      dateIso: '2026-12-29',
      accountId: bank.id,
      note: 'Painting deduction',
    );
    final summary = (await rentalRepo.getLeaseSummaries(todayIso: '2026-12-29')).single;
    expect(summary.depositHeldPaise, 1700000);
    final txns = await financeRepo.getTransactions();
    expect(txns.single.categoryId, 'cat_deposit_recovery');
    expect(txns.single.amountPaise, 300000);

    // Finance works independently when rental_enabled = false
    await financeRepo.setSetting('rental_enabled', 'false');
    await financeRepo.saveTransaction(
      actor: owner,
      type: TransactionType.expense,
      accountId: bank.id,
      categoryId: 'cat_grocery',
      amountPaise: 50000,
      dateIso: '2026-12-29',
    );
    expect((await financeRepo.computeNetWorth()).accountBalancesPaise[bank.id], 1250000);
  });
}
