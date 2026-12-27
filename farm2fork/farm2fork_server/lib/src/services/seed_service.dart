import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'crypto_service.dart';
import 'ledger_service.dart';

/// Idempotent demo data seeder matching the original MERN `seed.js`.
class SeedService {
  static const String demoEmail = 'admin@farm2fork.demo';
  static const String demoPassword = r'Farm2Fork@123';
  static const String demoDeviceId = 'F2F-NODE-001';

  /// Seeds the demo admin, device, and 12 sample readings if no users exist yet.
  static Future<SeedResult> seedIfEmpty(Session session) async {
    final existingUsers = await F2fUser.db.count(session);
    if (existingUsers > 0) {
      return SeedResult(
        seeded: false,
        message: 'Database already initialized.',
        adminEmail: demoEmail,
        readingsCreated: 0,
      );
    }

    final now = DateTime.now().toUtc();
    final passwordHash = await CryptoService.hashPassword(demoPassword);
    await F2fUser.db.insertRow(
      session,
      F2fUser(
        name: 'Farm2Fork Admin',
        email: demoEmail,
        passwordHash: passwordHash,
        role: 'admin',
        createdAt: now,
      ),
    );

    final apiKey = CryptoService.randomHex(24);
    await Device.db.insertRow(
      session,
      Device(
        deviceId: demoDeviceId,
        name: 'Cold-chain Node 01',
        location: 'Ghaziabad Distribution Hub',
        apiKeyHash: CryptoService.sha256Hex(apiKey),
        status: 'online',
        lastSeen: now,
        battery: 100,
        createdAt: now,
      ),
    );

    final random = Random(42);
    var created = 0;
    for (var i = 11; i >= 0; i--) {
      final recordedAt = now.subtract(Duration(minutes: i * 10));
      final temperature =
          double.parse((3.5 + random.nextDouble() * 2.5).toStringAsFixed(2));
      final humidity =
          double.parse((70 + random.nextDouble() * 12).toStringAsFixed(2));
      final ethylene =
          double.parse((0.3 + random.nextDouble() * 1.2).toStringAsFixed(2));
      const latitude = 28.6692;
      const longitude = 77.4538;

      final payload = <String, dynamic>{
        'deviceId': demoDeviceId,
        'temperature': temperature,
        'humidity': humidity,
        'ethylene': ethylene,
        'latitude': latitude,
        'longitude': longitude,
        'recordedAt': recordedAt.toIso8601String(),
      };
      final reading = await Reading.db.insertRow(
        session,
        Reading(
          deviceId: demoDeviceId,
          temperature: temperature,
          humidity: humidity,
          ethylene: ethylene,
          latitude: latitude,
          longitude: longitude,
          recordedAt: recordedAt,
          receivedAt: recordedAt,
          alert: false,
          encryptedPayload: await CryptoService.encryptJson(session, payload),
        ),
      );
      final entry = await LedgerService.appendLedger(session, reading);
      reading.ledgerHash = entry.hash;
      await Reading.db.updateRow(session, reading);
      created++;
    }

    session.log(
      'Seeded demo account ($demoEmail), device ($demoDeviceId), and $created readings.',
    );

    return SeedResult(
      seeded: true,
      message: 'Seeded demo account, device, and sample readings.',
      adminEmail: demoEmail,
      deviceId: demoDeviceId,
      apiKey: apiKey,
      readingsCreated: created,
    );
  }
}
