import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/auth/role.dart';
import '../core/money/money.dart';
import '../l10n/app_localizations.dart';
import '../modules/finance/domain/models.dart';
import 'providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final asyncSnap = ref.watch(homeBookControllerProvider);

    return asyncSnap.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, _) => Center(child: Text('Error: $err')),
      data: (snap) {
        final isOwner = snap.activeMember.role == FamilyRole.owner;
        final canManagePresets = RoleGuard.isAllowed(
          actor: snap.activeMember,
          action: DomainAction.managePresets,
        );
        final canBackup = RoleGuard.isAllowed(
          actor: snap.activeMember,
          action: DomainAction.manageBackups,
        );

        return ListView(
          padding: const EdgeInsets.all(12),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.activeUser, style: Theme.of(context).textTheme.titleSmall),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      initialValue: snap.activeMember.id,
                      isDense: true,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      items: snap.members
                          .map(
                            (m) => DropdownMenuItem(
                              value: m.id,
                              child: Text('${m.name} (${m.role.storageValue})'),
                            ),
                          )
                          .toList(),
                      onChanged: (v) {
                        if (v != null) {
                          ref.read(homeBookControllerProvider.notifier).setActiveMember(v);
                        }
                      },
                    ),
                    if (isOwner) ...[
                      const SizedBox(height: 8),
                      for (final m in snap.members)
                        ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: Text(m.name),
                          trailing: DropdownButton<FamilyRole>(
                            value: m.role,
                            onChanged: (newRole) async {
                              if (newRole == null || newRole == m.role) return;
                              final activeOwners = snap.members
                                  .where((x) => x.role == FamilyRole.owner && x.isActive)
                                  .length;
                              if (m.role == FamilyRole.owner &&
                                  newRole != FamilyRole.owner &&
                                  activeOwners <= 1) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Cannot demote the last active Owner.'),
                                  ),
                                );
                                return;
                              }
                              await ref.read(homeBookControllerProvider.notifier).saveFamilyMember(
                                    id: m.id,
                                    name: m.name,
                                    role: newRole,
                                  );
                            },
                            items: FamilyRole.values
                                .map((r) => DropdownMenuItem(value: r, child: Text(r.storageValue)))
                                .toList(),
                          ),
                        ),
                      const SizedBox(height: 4),
                      OutlinedButton.icon(
                        icon: const Icon(Icons.person_add, size: 16),
                        label: const Text('Add Family Member'),
                        onPressed: () => _showAddMemberDialog(context, ref),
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
                    Row(
                      children: [
                        Text(l10n.quickPresets, style: Theme.of(context).textTheme.titleSmall),
                        const Spacer(),
                        if (canManagePresets)
                          TextButton.icon(
                            icon: const Icon(Icons.add, size: 16),
                            label: Text(l10n.addPreset),
                            onPressed: () => _showPresetDialog(context, ref, snap),
                          ),
                      ],
                    ),
                    for (final preset in snap.presets)
                      ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          '${preset.label} · ${IndianMoneyFormatter.formatPaise(preset.totalPaise)}',
                        ),
                        subtitle: Text(
                          preset.lines
                              .map(
                                (l) =>
                                    '${snap.categoryById(l.categoryId)?.name ?? l.categoryId} (${IndianMoneyFormatter.formatPaise(l.amountPaise)})',
                              )
                              .join(' + '),
                        ),
                        trailing: canManagePresets
                            ? Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.edit, size: 18),
                                    onPressed: () => _showPresetDialog(
                                      context,
                                      ref,
                                      snap,
                                      existing: preset,
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline, size: 18),
                                    onPressed: () => ref
                                        .read(homeBookControllerProvider.notifier)
                                        .deletePreset(preset.id),
                                  ),
                                ],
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
                    Text('App Lock', style: Theme.of(context).textTheme.titleSmall),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        OutlinedButton(
                          onPressed: () => _showSetPinDialog(context, ref),
                          child: Text(l10n.setPin),
                        ),
                        if (snap.pinEnabled) ...[
                          OutlinedButton(
                            onPressed: () async {
                              await ref.read(appLockServiceProvider).disablePin();
                              await ref.read(homeBookControllerProvider.notifier).refresh();
                            },
                            child: Text(l10n.removePin),
                          ),
                          OutlinedButton(
                            onPressed: () => ref.read(appUnlockedProvider.notifier).lock(),
                            child: const Text('Lock Now'),
                          ),
                        ],
                      ],
                    ),
                    if (snap.pinEnabled) ...[
                      SwitchListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(l10n.useBiometrics),
                        value: snap.biometricEnabled,
                        onChanged: (v) async {
                          await ref.read(appLockServiceProvider).setBiometricEnabled(v);
                          await ref.read(homeBookControllerProvider.notifier).refresh();
                        },
                      ),
                      SwitchListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Lock automatically when app goes to background'),
                        value: snap.lockOnBackground,
                        onChanged: (v) async {
                          await ref.read(appLockServiceProvider).setLockOnBackgroundEnabled(v);
                          await ref.read(homeBookControllerProvider.notifier).refresh();
                        },
                      ),
                      const SizedBox(height: 6),
                      DropdownButtonFormField<int>(
                        initialValue: const [0, 1, 5, 15, 30].contains(snap.autoLockMinutes)
                            ? snap.autoLockMinutes
                            : 5,
                        isDense: true,
                        decoration: const InputDecoration(
                          labelText: 'Inactivity auto-lock',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                        items: const [
                          DropdownMenuItem(value: 0, child: Text('Off')),
                          DropdownMenuItem(value: 1, child: Text('1 minute')),
                          DropdownMenuItem(value: 5, child: Text('5 minutes')),
                          DropdownMenuItem(value: 15, child: Text('15 minutes')),
                          DropdownMenuItem(value: 30, child: Text('30 minutes')),
                        ],
                        onChanged: (v) async {
                          if (v == null) return;
                          await ref.read(appLockServiceProvider).setAutoLockMinutes(v);
                          await ref.read(homeBookControllerProvider.notifier).refresh();
                        },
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
                    Text(l10n.backupTitle, style: Theme.of(context).textTheme.titleSmall),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        FilledButton.tonal(
                          onPressed: canBackup ? () => _createBackup(context, ref, snap) : null,
                          child: Text(l10n.createBackup),
                        ),
                        OutlinedButton(
                          onPressed: canBackup ? () => _restoreBackup(context, ref, snap) : null,
                          child: Text(l10n.restoreBackup),
                        ),
                        OutlinedButton(
                          onPressed: () => _verifyBackup(context, ref),
                          child: const Text('Verify Backup Integrity'),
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
                    Text('Language', style: Theme.of(context).textTheme.titleSmall),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      initialValue: snap.localeCode,
                      isDense: true,
                      decoration: const InputDecoration(border: OutlineInputBorder(), isDense: true),
                      items: const [
                        DropdownMenuItem(value: 'en', child: Text('English')),
                        DropdownMenuItem(value: 'ta', child: Text('தமிழ் (Tamil)')),
                      ],
                      onChanged: (v) async {
                        if (v == null) return;
                        await ref.read(financeRepositoryProvider).setSetting('app_locale', v);
                        await ref.read(homeBookControllerProvider.notifier).refresh();
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: SwitchListTile(
                dense: true,
                title: const Text('Enable Rental Module'),
                value: snap.rentalEnabled,
                onChanged: isOwner
                    ? (v) async {
                        await ref
                            .read(financeRepositoryProvider)
                            .setSetting('rental_enabled', v ? 'true' : 'false');
                        await ref.read(homeBookControllerProvider.notifier).refresh();
                      }
                    : null,
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showAddMemberDialog(BuildContext context, WidgetRef ref) async {
    final nameCtrl = TextEditingController();
    var role = FamilyRole.member;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Add Family Member'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Name', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<FamilyRole>(
                initialValue: role,
                decoration: const InputDecoration(labelText: 'Role', border: OutlineInputBorder()),
                items: FamilyRole.values
                    .map((r) => DropdownMenuItem(value: r, child: Text(r.storageValue)))
                    .toList(),
                onChanged: (v) => setState(() => role = v ?? FamilyRole.member),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                if (nameCtrl.text.trim().isEmpty) return;
                await ref.read(homeBookControllerProvider.notifier).saveFamilyMember(
                      name: nameCtrl.text,
                      role: role,
                    );
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showSetPinDialog(BuildContext context, WidgetRef ref) async {
    final ctrl = TextEditingController();
    String? error;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Set App PIN'),
          content: TextField(
            controller: ctrl,
            obscureText: true,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'PIN (4+ digits)',
              errorText: error,
              border: const OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                try {
                  await ref.read(appLockServiceProvider).setPin(ctrl.text);
                  await ref.read(homeBookControllerProvider.notifier).refresh();
                  if (ctx.mounted) Navigator.pop(ctx);
                } on Object catch (e) {
                  setState(() => error = e.toString());
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showPresetDialog(
    BuildContext context,
    WidgetRef ref,
    HomeBookSnapshot snap, {
    QuickPresetRecord? existing,
  }) async {
    final expenseCats = snap.categories
        .where((c) => !c.isSystem && c.kind == CategoryKind.expense)
        .toList();
    final labelCtrl = TextEditingController(text: existing?.label ?? '');
    final lines = (existing?.lines ??
            [
              PresetSplitLine(
                categoryId: expenseCats.isNotEmpty ? expenseCats.first.id : 'cat_other_expense',
                amountPaise: 1500,
              ),
            ])
        .map((l) => (categoryId: l.categoryId, ctrl: TextEditingController(text: IndianMoneyFormatter.formatInputPaise(l.amountPaise))))
        .toList();
    String? error;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(existing == null ? 'Add Preset' : 'Edit Preset'),
          content: SizedBox(
            width: 380,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: labelCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Preset Name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 10),
                  for (var i = 0; i < lines.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: DropdownButtonFormField<String>(
                              initialValue: lines[i].categoryId,
                              isDense: true,
                              decoration: const InputDecoration(border: OutlineInputBorder()),
                              items: expenseCats
                                  .map((c) => DropdownMenuItem(value: c.id, child: Text(c.name)))
                                  .toList(),
                              onChanged: (v) => setState(
                                () => lines[i] = (categoryId: v!, ctrl: lines[i].ctrl),
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: TextField(
                              controller: lines[i].ctrl,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: const InputDecoration(
                                labelText: '₹',
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ),
                          if (lines.length > 1)
                            IconButton(
                              icon: const Icon(Icons.close, size: 18),
                              onPressed: () => setState(() => lines.removeAt(i)),
                            ),
                        ],
                      ),
                    ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      icon: const Icon(Icons.add, size: 16),
                      label: const Text('Add Split Line'),
                      onPressed: () => setState(
                        () => lines.add((
                          categoryId: expenseCats.first.id,
                          ctrl: TextEditingController(text: '10'),
                        )),
                      ),
                    ),
                  ),
                  if (error != null) Text(error!, style: TextStyle(color: Theme.of(ctx).colorScheme.error)),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
            FilledButton(
              onPressed: () async {
                final parsedLines = <PresetSplitLine>[];
                for (final l in lines) {
                  final amt = Money.tryParse(l.ctrl.text);
                  if (amt == null || amt.paise <= 0) {
                    setState(() => error = 'Enter valid positive amounts for every line.');
                    return;
                  }
                  parsedLines.add(
                    PresetSplitLine(
                      categoryId: l.categoryId,
                      amountPaise: amt.paise,
                      note: labelCtrl.text.trim(),
                    ),
                  );
                }
                await ref.read(homeBookControllerProvider.notifier).savePreset(
                      id: existing?.id,
                      label: labelCtrl.text,
                      lines: parsedLines,
                    );
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  Future<String?> _promptPassphrase(
    BuildContext context,
    String title, {
    bool requireConfirm = false,
  }) async {
    final ctrl = TextEditingController();
    final confirmCtrl = TextEditingController();
    String? error;
    return showDialog<String>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(title),
          content: SizedBox(
            width: 340,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: ctrl,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Backup Passphrase',
                    helperText: requireConfirm ? 'Use 8+ characters for strong encryption.' : null,
                    border: const OutlineInputBorder(),
                  ),
                ),
                if (requireConfirm) ...[
                  const SizedBox(height: 8),
                  TextField(
                    controller: confirmCtrl,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Confirm Passphrase',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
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
              onPressed: () {
                if (ctrl.text.isEmpty) {
                  setState(() => error = 'Passphrase cannot be empty.');
                  return;
                }
                if (requireConfirm && ctrl.text != confirmCtrl.text) {
                  setState(() => error = 'Passphrases do not match.');
                  return;
                }
                if (requireConfirm && ctrl.text.length < 8) {
                  setState(() => error = 'Use at least 8 characters for backup security.');
                  return;
                }
                Navigator.pop(ctx, ctrl.text);
              },
              child: const Text('Continue'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _createBackup(
    BuildContext context,
    WidgetRef ref,
    HomeBookSnapshot snap,
  ) async {
    final pass = await _promptPassphrase(
      context,
      'Create Encrypted Backup',
      requireConfirm: true,
    );
    if (pass == null || pass.isEmpty) return;

    try {
      final encrypted = await ref.read(backupServiceProvider).createEncryptedBackup(
            actor: snap.activeMember,
            passphrase: pass,
          );
      final bytes = Uint8List.fromList(utf8.encode(encrypted));
      final saved = await FilePicker.saveFile(
        dialogTitle: 'Save Home Book Backup',
        fileName: 'home-book-backup.hbbackup',
        bytes: bytes,
      );
      if (context.mounted && saved != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Encrypted backup saved.')),
        );
      }
    } on Object catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Backup failed: $e')));
      }
    }
  }

  Future<void> _restoreBackup(
    BuildContext context,
    WidgetRef ref,
    HomeBookSnapshot snap,
  ) async {
    final picked = await FilePicker.pickFile(
      dialogTitle: 'Select .hbbackup File',
      type: FileType.any,
    );
    if (picked == null || !context.mounted) return;
    final pass = await _promptPassphrase(context, 'Decrypt Backup');
    if (pass == null || pass.isEmpty) return;

    try {
      final content = utf8.decode(await picked.readAsBytes());
      await ref.read(backupServiceProvider).restoreEncryptedBackup(
            actor: snap.activeMember,
            encryptedEnvelope: content,
            passphrase: pass,
          );
      await ref.read(homeBookControllerProvider.notifier).refresh();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Backup restored.')),
        );
      }
    } on Object catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Restore failed: $e')));
      }
    }
  }

  Future<void> _verifyBackup(BuildContext context, WidgetRef ref) async {
    final picked = await FilePicker.pickFile(
      dialogTitle: 'Select .hbbackup File to Verify',
      type: FileType.any,
    );
    if (picked == null || !context.mounted) return;
    final pass = await _promptPassphrase(context, 'Verify Backup Passphrase');
    if (pass == null || pass.isEmpty) return;

    try {
      final content = utf8.decode(await picked.readAsBytes());
      final info = await ref.read(backupServiceProvider).verifyBackup(
            encryptedEnvelope: content,
            passphrase: pass,
          );
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Backup valid: ${info.accounts} accounts, ${info.transactions} txns, ${info.splits} splits.',
            ),
            duration: const Duration(seconds: 5),
          ),
        );
      }
    } on Object catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Backup verification failed: $e')),
        );
      }
    }
  }
}
