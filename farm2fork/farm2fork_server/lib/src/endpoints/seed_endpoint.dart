import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/seed_service.dart';

/// Safe idempotent demo initializer endpoint.
class SeedEndpoint extends Endpoint {
  /// Initializes demo admin user, device, and 12 readings if DB is empty.
  Future<SeedResult> initializeDemo(Session session) async {
    return SeedService.seedIfEmpty(session);
  }
}
