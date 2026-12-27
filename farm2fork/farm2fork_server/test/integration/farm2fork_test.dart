import 'package:farm2fork_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Farm2Fork endpoints', (sessionBuilder, endpoints) {
    test('seed, login, register device, ingest reading, and verify ledger',
        () async {
      // 1. Seed demo data
      final seed = await endpoints.seed.initializeDemo(sessionBuilder);
      expect(seed.seeded, isTrue);
      expect(seed.readingsCreated, 12);

      // Idempotent second seed call should be a no-op
      final secondSeed = await endpoints.seed.initializeDemo(sessionBuilder);
      expect(secondSeed.seeded, isFalse);

      // 2. Wrong password is rejected
      await expectLater(
        () => endpoints.auth.login(
          sessionBuilder,
          'admin@farm2fork.demo',
          'wrong-password',
        ),
        throwsA(isA<ApiException>()),
      );

      // 3. Valid login returns JWT & user profile
      final auth = await endpoints.auth.login(
        sessionBuilder,
        'admin@farm2fork.demo',
        r'Farm2Fork@123',
      );
      expect(auth.token, isNotEmpty);
      expect(auth.user.email, 'admin@farm2fork.demo');

      final me = await endpoints.auth.me(sessionBuilder, auth.token);
      expect(me.name, 'Farm2Fork Admin');

      // 4. Register a new IoT device
      final created = await endpoints.device.create(
        sessionBuilder,
        auth.token,
        deviceId: 'F2F-TEST-002',
        name: 'Test Reefer Node',
        location: 'Noida Cold Hub',
      );
      expect(created.device.deviceId, 'F2F-TEST-002');
      expect(created.apiKey.length, 48);

      // Duplicate deviceId rejected
      await expectLater(
        () => endpoints.device.create(
          sessionBuilder,
          auth.token,
          deviceId: 'F2F-TEST-002',
          name: 'Duplicate',
        ),
        throwsA(isA<ApiException>()),
      );

      // 5. Reject ingest with invalid API key
      await expectLater(
        () => endpoints.ingest.submitReading(
          sessionBuilder,
          deviceId: 'F2F-TEST-002',
          apiKey: 'bad-key',
          temperature: 4.5,
          humidity: 72.0,
          ethylene: 0.9,
        ),
        throwsA(isA<ApiException>()),
      );

      // 6. Reject out-of-range humidity
      await expectLater(
        () => endpoints.ingest.submitReading(
          sessionBuilder,
          deviceId: 'F2F-TEST-002',
          apiKey: created.apiKey,
          temperature: 4.5,
          humidity: 140.0,
          ethylene: 0.9,
        ),
        throwsA(isA<ApiException>()),
      );

      // 7. Ingest an alert-triggering reading (> 8°C)
      final ingestRes = await endpoints.ingest.submitReading(
        sessionBuilder,
        deviceId: 'F2F-TEST-002',
        apiKey: created.apiKey,
        temperature: 11.4,
        humidity: 76.0,
        ethylene: 1.2,
        latitude: 28.5355,
        longitude: 77.3910,
      );
      expect(ingestRes.ledgerHash.length, 64);

      // 8. Dashboard summary reflects all data
      final summary =
          await endpoints.dashboard.summary(sessionBuilder, auth.token);
      expect(summary.totalDevices, 2);
      expect(summary.onlineDevices, 2);
      expect(summary.totalReadings, 13);
      expect(summary.alerts, 1);
      expect(summary.ledgerCount, 13);

      // 9. Reading filter works
      final filtered = await endpoints.reading.list(
        sessionBuilder,
        auth.token,
        deviceId: 'F2F-TEST-002',
        limit: 100,
      );
      expect(filtered.length, 1);
      expect(filtered.first.alert, isTrue);

      // 10. Ledger chain verifies cleanly
      final verification =
          await endpoints.ledger.verify(sessionBuilder, auth.token);
      expect(verification.valid, isTrue);
      expect(verification.checked, 13);
      expect(verification.total, 13);
      expect(verification.latestHash, ingestRes.ledgerHash);
    });
  });
}
