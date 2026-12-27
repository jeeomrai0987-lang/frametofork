import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_service.dart';

/// Dashboard aggregation endpoint.
class DashboardEndpoint extends Endpoint {
  /// Returns counts, device list, and latest sensor reading for the overview screen.
  Future<DashboardSummary> summary(Session session, String token) async {
    await AuthService.requireUser(session, token);

    final devices = await Device.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
    );
    final totalReadings = await Reading.db.count(session);
    final alerts = await Reading.db.count(
      session,
      where: (t) => t.alert.equals(true),
    );
    final latest = await Reading.db.findFirstRow(
      session,
      orderBy: (t) => t.recordedAt.desc(),
    );
    final ledgerCount = await LedgerEntry.db.count(session);

    final now = DateTime.now().toUtc();
    final onlineDevices = devices.where((d) {
      if (d.status != 'online' || d.lastSeen == null) return false;
      return now.difference(d.lastSeen!.toUtc()).inMilliseconds < 120000;
    }).length;

    return DashboardSummary(
      totalDevices: devices.length,
      onlineDevices: onlineDevices,
      totalReadings: totalReadings,
      alerts: alerts,
      ledgerCount: ledgerCount,
      latest: latest,
      devices: devices,
    );
  }
}
