import 'dart:convert';

class SyncTables {
  const SyncTables._();

  static const familyMembers = 'family_members';
  static const accounts = 'accounts';
  static const categories = 'categories';
  static const transactions = 'transactions';
  static const transactionSplits = 'transaction_splits';
  static const quickPresets = 'quick_presets';

  static const all = <String>{
    familyMembers,
    accounts,
    categories,
    transactions,
    transactionSplits,
    quickPresets,
  };
}

/// One field-level change message logged for local-network sync.
class SyncOp {
  const SyncOp({
    required this.originDeviceId,
    required this.originSeq,
    required this.hlc,
    required this.senderMemberId,
    required this.changeGroupId,
    required this.tableName,
    required this.rowId,
    required this.fieldName,
    required this.valueJson,
  });

  final String originDeviceId;
  final int originSeq;
  final String hlc;
  final String senderMemberId;
  final String changeGroupId;
  final String tableName;
  final String rowId;
  final String fieldName;
  final String valueJson;

  String get id => '$originDeviceId::$originSeq';

  Map<String, dynamic> toJson() => {
        'originDeviceId': originDeviceId,
        'originSeq': originSeq,
        'hlc': hlc,
        'senderMemberId': senderMemberId,
        'changeGroupId': changeGroupId,
        'tableName': tableName,
        'rowId': rowId,
        'fieldName': fieldName,
        'valueJson': valueJson,
      };

  static SyncOp fromJson(Map<String, dynamic> json) => SyncOp(
        originDeviceId: json['originDeviceId'] as String,
        originSeq: json['originSeq'] as int,
        hlc: json['hlc'] as String,
        senderMemberId: json['senderMemberId'] as String,
        changeGroupId: json['changeGroupId'] as String,
        tableName: json['tableName'] as String,
        rowId: json['rowId'] as String,
        fieldName: json['fieldName'] as String,
        valueJson: json['valueJson'] as String,
      );
}

class SyncConflictRecord {
  const SyncConflictRecord({
    required this.id,
    required this.changeGroupId,
    required this.ruleCode,
    required this.description,
    required this.payloadJson,
    required this.createdAtIso,
    required this.resolved,
  });

  final String id;
  final String changeGroupId;
  final String ruleCode;
  final String description;
  final String payloadJson;
  final String createdAtIso;
  final bool resolved;
}

class PairedDeviceRecord {
  const PairedDeviceRecord({
    required this.deviceId,
    required this.deviceName,
    required this.memberId,
    required this.publicKeyB64,
    required this.sharedSecretB64,
    this.lastIp,
    this.lastPort,
    this.lastSyncedAtIso,
    this.lastKnownPeerVectorJson = '{}',
  });

  final String deviceId;
  final String deviceName;
  final String memberId;
  final String publicKeyB64;
  final String sharedSecretB64;
  final String? lastIp;
  final int? lastPort;
  final String? lastSyncedAtIso;
  final String lastKnownPeerVectorJson;
}

class PairingPayload {
  const PairingPayload({
    required this.deviceId,
    required this.deviceName,
    required this.memberId,
    required this.memberName,
    required this.memberRole,
    required this.publicKeyB64,
    required this.sharedSecretB64,
    required this.ip,
    required this.port,
  });

  static const int currentVersion = 1;

  final String deviceId;
  final String deviceName;
  final String memberId;
  final String memberName;
  final String memberRole;
  final String publicKeyB64;
  final String sharedSecretB64;
  final String ip;
  final int port;

  String encode() => base64UrlEncode(
        utf8.encode(
          jsonEncode({
            'v': currentVersion,
            'deviceId': deviceId,
            'deviceName': deviceName,
            'memberId': memberId,
            'memberName': memberName,
            'memberRole': memberRole,
            'publicKeyB64': publicKeyB64,
            'sharedSecretB64': sharedSecretB64,
            'ip': ip,
            'port': port,
          }),
        ),
      );

  static PairingPayload decode(String raw) {
    final trimmed = raw.trim();
    final String jsonStr;
    if (trimmed.startsWith('{')) {
      jsonStr = trimmed;
    } else {
      jsonStr = utf8.decode(base64Url.decode(trimmed));
    }
    final map = jsonDecode(jsonStr) as Map<String, dynamic>;
    if (map['v'] != currentVersion) {
      throw const FormatException('Unsupported pairing code version.');
    }
    return PairingPayload(
      deviceId: map['deviceId'] as String,
      deviceName: map['deviceName'] as String,
      memberId: map['memberId'] as String,
      memberName: map['memberName'] as String,
      memberRole: map['memberRole'] as String,
      publicKeyB64: map['publicKeyB64'] as String,
      sharedSecretB64: map['sharedSecretB64'] as String,
      ip: (map['ip'] as String?) ?? '',
      port: (map['port'] as int?) ?? 48721,
    );
  }
}

class SyncApplyResult {
  const SyncApplyResult({
    required this.appliedOps,
    required this.skippedDuplicates,
    required this.rejectedOps,
    required this.conflictsAdded,
  });

  final int appliedOps;
  final int skippedDuplicates;
  final int rejectedOps;
  final int conflictsAdded;
}

class DiscoveredPeer {
  const DiscoveredPeer({
    required this.deviceId,
    required this.deviceName,
    required this.host,
    required this.port,
  });

  final String deviceId;
  final String deviceName;
  final String host;
  final int port;
}
