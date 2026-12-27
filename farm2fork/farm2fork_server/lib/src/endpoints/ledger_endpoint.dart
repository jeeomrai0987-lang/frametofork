import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_service.dart';
import '../services/ledger_service.dart';

/// Immutable SHA-256 hash-chain ledger endpoint.
class LedgerEndpoint extends Endpoint {
  Future<List<LedgerEntry>> list(
    Session session,
    String token, {
    int limit = 100,
  }) async {
    await AuthService.requireUser(session, token);
    final safeLimit = max(1, min(limit, 500));
    return LedgerEntry.db.find(
      session,
      orderBy: (t) => t.sequence.desc(),
      limit: safeLimit,
    );
  }

  Future<LedgerVerification> verify(Session session, String token) async {
    await AuthService.requireUser(session, token);
    return LedgerService.verifyLedger(session);
  }
}
