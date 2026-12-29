enum FamilyRole {
  owner('owner'),
  member('member'),
  viewer('viewer');

  const FamilyRole(this.storageValue);
  final String storageValue;

  static FamilyRole fromStorage(String value) {
    return FamilyRole.values.firstWhere(
      (r) => r.storageValue == value,
      orElse: () => FamilyRole.viewer,
    );
  }
}

class FamilyMember {
  const FamilyMember({
    required this.id,
    required this.name,
    required this.role,
    this.isActive = true,
    this.isDeleted = false,
    required this.updatedAtHlc,
  });

  final String id;
  final String name;
  final FamilyRole role;
  final bool isActive;
  final bool isDeleted;
  final String updatedAtHlc;

  FamilyMember copyWith({
    String? name,
    FamilyRole? role,
    bool? isActive,
    bool? isDeleted,
    String? updatedAtHlc,
  }) {
    return FamilyMember(
      id: id,
      name: name ?? this.name,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      isDeleted: isDeleted ?? this.isDeleted,
      updatedAtHlc: updatedAtHlc ?? this.updatedAtHlc,
    );
  }
}

enum DomainAction {
  manageMembers,
  manageAccount,
  reconcileAccount,
  createTransaction,
  editTransaction,
  deleteTransaction,
  restoreTransaction,
  managePresets,
  manageBudgets,
  manageRentalConfig,
  recordRentPayment,
  manageBackups,
}

class AuthorizationException implements Exception {
  const AuthorizationException(this.message);
  final String message;

  @override
  String toString() => 'AuthorizationException: $message';
}

/// Pure Dart role enforcement used both locally and when validating synced changes.
class RoleGuard {
  const RoleGuard._();

  static bool isAllowed({
    required FamilyMember actor,
    required DomainAction action,
    String? entryCreatorMemberId,
  }) {
    if (!actor.isActive || actor.isDeleted) {
      return false;
    }

    switch (actor.role) {
      case FamilyRole.owner:
        return true;
      case FamilyRole.viewer:
        return false;
      case FamilyRole.member:
        switch (action) {
          case DomainAction.createTransaction:
          case DomainAction.recordRentPayment:
            return true;
          case DomainAction.editTransaction:
          case DomainAction.deleteTransaction:
          case DomainAction.restoreTransaction:
            // Member can only modify/delete/restore their own entries.
            return entryCreatorMemberId != null && entryCreatorMemberId == actor.id;
          case DomainAction.manageMembers:
          case DomainAction.manageAccount:
          case DomainAction.reconcileAccount:
          case DomainAction.managePresets:
          case DomainAction.manageBudgets:
          case DomainAction.manageRentalConfig:
          case DomainAction.manageBackups:
            return false;
        }
    }
  }

  static void requireAllowed({
    required FamilyMember actor,
    required DomainAction action,
    String? entryCreatorMemberId,
  }) {
    if (!isAllowed(
      actor: actor,
      action: action,
      entryCreatorMemberId: entryCreatorMemberId,
    )) {
      throw AuthorizationException(
        'Role "${actor.role.storageValue}" (${actor.name}) cannot perform ${action.name}.',
      );
    }
  }
}
