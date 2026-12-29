import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/providers.dart';
import '../../../core/auth/role.dart';
import '../../../core/money/money.dart';
import '../../../l10n/app_localizations.dart';

class TrashScreen extends ConsumerWidget {
  const TrashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final asyncSnap = ref.watch(homeBookControllerProvider);

    return asyncSnap.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text('Error: $err')),
      data: (snap) {
        if (snap.trashTransactions.isEmpty) {
          return Center(child: Text(l10n.emptyTrash));
        }

        return ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: snap.trashTransactions.length,
          separatorBuilder: (_, _) => const Divider(height: 1),
          itemBuilder: (ctx, idx) {
            final txn = snap.trashTransactions[idx];
            final canRestore = RoleGuard.isAllowed(
              actor: snap.activeMember,
              action: DomainAction.restoreTransaction,
              entryCreatorMemberId: txn.createdByMemberId,
            );
            return ListTile(
              dense: true,
              title: Text(
                '${txn.payee.isNotEmpty ? txn.payee : txn.type.label} · ${IndianMoneyFormatter.formatPaise(txn.amountPaise)}',
              ),
              subtitle: Text('${txn.dateIso} · ${txn.note}'),
              trailing: canRestore
                  ? OutlinedButton(
                      onPressed: () => ref
                          .read(homeBookControllerProvider.notifier)
                          .restoreTransaction(txn.id),
                      child: Text(l10n.restore),
                    )
                  : null,
            );
          },
        );
      },
    );
  }
}
