import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'crypto_service.dart';

/// Append-only SHA-256 hash-chain ledger service.
class LedgerService {
  static const String genesisHash = 'GENESIS';
  static const String defaultAlgorithm = 'SHA-256 hash chain';

  /// Appends a new hash-linked entry to `ledger_entries` for [reading].
  static Future<LedgerEntry> appendLedger(
    Session session,
    Reading reading,
  ) async {
    final last = await LedgerEntry.db.findFirstRow(
      session,
      orderBy: (t) => t.sequence.desc(),
    );
    final sequence = last != null ? last.sequence + 1 : 1;
    final previousHash = last?.hash ?? genesisHash;
    final canonical = jsonEncode({
      'deviceId': reading.deviceId,
      'temperature': reading.temperature,
      'humidity': reading.humidity,
      'ethylene': reading.ethylene,
      'latitude': reading.latitude,
      'longitude': reading.longitude,
      'recordedAt': reading.recordedAt.toUtc().toIso8601String(),
    });
    final payloadHash = CryptoService.sha256Hex(canonical);
    final hash = CryptoService.sha256Hex('$sequence|$previousHash|$payloadHash');

    return LedgerEntry.db.insertRow(
      session,
      LedgerEntry(
        sequence: sequence,
        recordId: reading.id!,
        deviceId: reading.deviceId,
        recordedAt: reading.recordedAt.toUtc(),
        payloadHash: payloadHash,
        previousHash: previousHash,
        hash: hash,
        algorithm: defaultAlgorithm,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Recomputes and verifies every entry in the hash chain in sequence order.
  static Future<LedgerVerification> verifyLedger(Session session) async {
    final entries = await LedgerEntry.db.find(
      session,
      orderBy: (t) => t.sequence,
    );
    var previousHash = genesisHash;
    for (var i = 0; i < entries.length; i++) {
      final entry = entries[i];
      final expected = CryptoService.sha256Hex(
        '${entry.sequence}|$previousHash|${entry.payloadHash}',
      );
      if (entry.sequence != i + 1 ||
          entry.previousHash != previousHash ||
          entry.hash != expected) {
        return LedgerVerification(
          valid: false,
          checked: i + 1,
          total: entries.length,
          brokenAt: entry.sequence,
          latestHash: entry.hash,
        );
      }
      previousHash = entry.hash;
    }
    return LedgerVerification(
      valid: true,
      checked: entries.length,
      total: entries.length,
      latestHash: previousHash,
    );
  }
}
