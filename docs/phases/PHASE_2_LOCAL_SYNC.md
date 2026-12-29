# Phase 2 SDLC Sheet — Local-Network Sync

- **Status:** Completed & Verified
- **Delivered In:** `Update 105`
- **Database Schema Version:** `v2` (migrated safely from `v1` via `onUpgrade`)

---

## 1. Planning & Requirements
- Local-first: all features continue working offline.
- Discover paired devices via **mDNS** (`_homebook._tcp`), with **manual IP:port** fallback.
- Pair devices via **QR code** (with copy/paste code fallback for desktops without cameras).
- Encrypt and authenticate all network traffic using a **vetted FOSS library** (`package:cryptography`, Apache-2.0) — zero custom cryptography.
- Log every change as a field-level message (`originDeviceId`, `originSeq`, `hlc`, `senderMemberId`, `changeGroupId`, `tableName`, `rowId`, `fieldName`, `valueJson`).
- Per-field **Last-Write-Wins** merge using HLC ordering; applying messages twice or out of order yields identical state. Deletes are soft flags (`isDeleted`).
- Each device stores the highest `originSeq` received per `originDeviceId` (`sync_watermarks`) and requests only missing deltas.
- Reject clocks differing by more than 5 minutes (`ClockSkewException`) with a clear user message.
- Enforce sender **role permissions** on the receiving device.
- Validate linked records and split totals post-merge; surface rule-breaking conflicts in a **Needs Review** list.
- Any two paired devices can sync directly (peer-to-peer, no rented server).
- Display **last sync time** and **pending changes count**.

## 2. Architecture & Design
- **Pure-Dart Sync Modules (`lib/core/sync/` — zero UI imports):**
  - `sync_models.dart` — `SyncTables`, `SyncOp`, `SyncConflictRecord`, `PairedDeviceRecord`, `PairingPayload`, `SyncApplyResult`, `DiscoveredPeer`
  - `sync_tables.dart` — Drift tables: `DeviceIdentities`, `PairedDevices`, `SyncOplog`, `SyncFieldClocks`, `SyncWatermarks`, `SyncConflicts`
  - `sync_crypto_channel.dart` — Vetted session crypto:
    1. **Ed25519** device identity keypairs & transcript signatures
    2. **X25519** ephemeral ECDH key exchange per connection
    3. **HKDF-SHA256** deriving directional 256-bit keys bound to QR pairing PSK + full transcript
    4. **ChaCha20-Poly1305 AEAD** with monotonic counter nonces & AAD per frame
  - `sync_engine.dart` — `ensureIdentity`, `createPairingPayload`, `recordRowChange`, `bootstrapExistingLocalRows`, `getHaveVector`, `getMissingOps`, `applyIncomingOps`, `listConflicts`, `resolveConflict`
  - `sync_transport.dart` — Length-prefixed TCP `_FramedSocket` P2P server & client (bidirectional 1-connection sync)
- **Platform Adapters & UI:**
  - `lib/core/sync/mdns_discovery.dart` — `bonsoir` 7.1.6 (`_homebook._tcp`)
  - `lib/app/sync_screen.dart` — Sync status card, QR display (`qr_flutter`), camera scanner (`mobile_scanner`) + paste fallback, paired peers, manual IP fallback, mDNS nearby list, **Needs Review** conflict list
  - Platform permissions added to `AndroidManifest.xml`, `macos/Runner/Info.plist`, `DebugProfile.entitlements`, and `Release.entitlements`.

## 3. Implementation Summary
- Bumped `AppDatabase.schemaVersion` from `1` to `2` with safe `onUpgrade` creating only the 6 new sync tables.
- Hooked `SyncEngine.recordRowChange(...)` into every mutation in `FinanceRepository` (`saveFamilyMember`, `saveAccount`, `saveTransaction` + splits, `softDeleteTransaction`, `restoreTransaction`, `setTransactionStatus`, `reconcileAccount` + adjustment + promoted rows, `savePreset`, `deletePreset`, `importTransactions` + opening balance shifts).
- Added stable persisted `local_device_id` and one-time `bootstrapExistingLocalRows(...)` in `lib/main.dart`.
- Wired `Sync` tab into `lib/app/navigation.dart` and sync state into `HomeBookSnapshot` (`lib/app/providers.dart`).

## 4. Verification & Testing
| Test Case (`test/core/sync_phase2_test.dart`) | Verification | Result |
|---|---|---|
| 3 devices editing offline | Reverse-order + duplicate replay convergence to identical canonical ledger snapshot across A, B, C; LWW winner verification; delta watermark only sends new ops | Passed |
| Clock skew & role rejection | Rejects >5 min skew with `ClockSkewException`; rejects `Viewer` writes and `Member` edits on Owner's entry, logging `role_denied` conflicts and leaving ledger untouched | Passed |
| Split mismatch post-merge | Flags `split_sum_mismatch` into `sync_conflicts` ("Needs Review") | Passed |
| Live encrypted P2P TCP sync | Two loopback `SyncTransport` instances run full X25519 + Ed25519 + HKDF-SHA256 + ChaCha20-Poly1305 handshake, exchange ops bidirectionally, converge identically, and record `lastSyncedAtIso` | Passed |
| Full suite (`flutter test`) | All Phase 1 + Phase 2 tests combined | **25 / 25 Passed** |
| Pure-Dart isolation | `grep` for `package:flutter` / `package:material_ui` in `hlc.dart`, `sync_models.dart`, `sync_engine.dart`, `sync_crypto_channel.dart`, `sync_transport.dart` | 0 UI imports |
| Static analysis & build | `flutter analyze --no-fatal-infos` + `flutter build macos --debug` | 0 errors, 0 warnings; build succeeded |

## 5. Deployment / Run Guide
1. Open **Sync** on both devices on the same Wi-Fi network.
2. Device A taps **Show Pairing QR**; Device B taps **Pair Device** and scans (or pastes the code). Repeat once in reverse so both trust each other.
3. Tap **Sync Now** (or use **Manual IP fallback** if the router isolates mDNS multicast).
4. Review any rule violations under **Needs Review**.

## 6. Issues Resolved & Known Notes
- **`bonsoir` 7.x API:** Switched `service.host` → `service.hostAddresses` (preferring IPv4).
- **`_FramedSocket.readFrame` buffered race:** Saved `Completer` in a local variable before calling `_tryComplete()` so synchronously completed frames never hit a null assertion.
- **Note for Windows desktop:** Camera scanning is skipped on Windows/Linux; pairing uses the copy/paste pairing code directly below the QR.
- **Future enhancement (optional):** Mutual one-scan pairing handshake where scanning once automatically exchanges the peer's public key back in the same session.
