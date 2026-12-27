import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_service.dart';

/// Sensor readings query endpoint.
class ReadingEndpoint extends Endpoint {
  Future<List<Reading>> list(
    Session session,
    String token, {
    String? deviceId,
    int limit = 100,
  }) async {
    await AuthService.requireUser(session, token);
    final safeLimit = max(1, min(limit, 500));
    final filterDevice = deviceId?.trim();
    return Reading.db.find(
      session,
      where: (filterDevice != null && filterDevice.isNotEmpty)
          ? (t) => t.deviceId.equals(filterDevice)
          : null,
      orderBy: (t) => t.recordedAt.desc(),
      limit: safeLimit,
    );
  }
}
