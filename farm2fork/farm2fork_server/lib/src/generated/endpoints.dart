/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _is;
import '../endpoints/auth_endpoint.dart' as _iyggisn2;
import '../endpoints/dashboard_endpoint.dart' as _ibmx856o;
import '../endpoints/device_endpoint.dart' as _ipl99gaq;
import '../endpoints/ingest_endpoint.dart' as _ib1uhnl4;
import '../endpoints/ledger_endpoint.dart' as _icwojbcf;
import '../endpoints/reading_endpoint.dart' as _ir7v12s7;
import '../endpoints/seed_endpoint.dart' as _i8h1zywb;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'auth': _iyggisn2.AuthEndpoint()
        ..initialize(
          server,
          'auth',
          null,
        ),
      'dashboard': _ibmx856o.DashboardEndpoint()
        ..initialize(
          server,
          'dashboard',
          null,
        ),
      'device': _ipl99gaq.DeviceEndpoint()
        ..initialize(
          server,
          'device',
          null,
        ),
      'ingest': _ib1uhnl4.IngestEndpoint()
        ..initialize(
          server,
          'ingest',
          null,
        ),
      'ledger': _icwojbcf.LedgerEndpoint()
        ..initialize(
          server,
          'ledger',
          null,
        ),
      'reading': _ir7v12s7.ReadingEndpoint()
        ..initialize(
          server,
          'reading',
          null,
        ),
      'seed': _i8h1zywb.SeedEndpoint()
        ..initialize(
          server,
          'seed',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['auth'] = _is.EndpointConnector(
      name: 'auth',
      endpoint: endpoints['auth']!,
      methodConnectors: {
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iyggisn2.AuthEndpoint).login(
                session,
                params['email'],
                params['password'],
              ),
        ),
        'me': _is.MethodConnector(
          name: 'me',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iyggisn2.AuthEndpoint).me(
                session,
                params['token'],
              ),
        ),
      },
    );
    connectors['dashboard'] = _is.EndpointConnector(
      name: 'dashboard',
      endpoint: endpoints['dashboard']!,
      methodConnectors: {
        'summary': _is.MethodConnector(
          name: 'summary',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dashboard'] as _ibmx856o.DashboardEndpoint)
                  .summary(
                    session,
                    params['token'],
                  ),
        ),
      },
    );
    connectors['device'] = _is.EndpointConnector(
      name: 'device',
      endpoint: endpoints['device']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['device'] as _ipl99gaq.DeviceEndpoint).list(
                session,
                params['token'],
              ),
        ),
        'create': _is.MethodConnector(
          name: 'create',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'deviceId': _is.ParameterDescription(
              name: 'deviceId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'location': _is.ParameterDescription(
              name: 'location',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['device'] as _ipl99gaq.DeviceEndpoint).create(
                    session,
                    params['token'],
                    deviceId: params['deviceId'],
                    name: params['name'],
                    location: params['location'],
                  ),
        ),
      },
    );
    connectors['ingest'] = _is.EndpointConnector(
      name: 'ingest',
      endpoint: endpoints['ingest']!,
      methodConnectors: {
        'submitReading': _is.MethodConnector(
          name: 'submitReading',
          params: {
            'deviceId': _is.ParameterDescription(
              name: 'deviceId',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'apiKey': _is.ParameterDescription(
              name: 'apiKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'temperature': _is.ParameterDescription(
              name: 'temperature',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'humidity': _is.ParameterDescription(
              name: 'humidity',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'ethylene': _is.ParameterDescription(
              name: 'ethylene',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'recordedAt': _is.ParameterDescription(
              name: 'recordedAt',
              type: _is.getType<DateTime?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ingest'] as _ib1uhnl4.IngestEndpoint)
                  .submitReading(
                    session,
                    deviceId: params['deviceId'],
                    apiKey: params['apiKey'],
                    temperature: params['temperature'],
                    humidity: params['humidity'],
                    ethylene: params['ethylene'],
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                    recordedAt: params['recordedAt'],
                  ),
        ),
      },
    );
    connectors['ledger'] = _is.EndpointConnector(
      name: 'ledger',
      endpoint: endpoints['ledger']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ledger'] as _icwojbcf.LedgerEndpoint).list(
                session,
                params['token'],
                limit: params['limit'],
              ),
        ),
        'verify': _is.MethodConnector(
          name: 'verify',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ledger'] as _icwojbcf.LedgerEndpoint).verify(
                    session,
                    params['token'],
                  ),
        ),
      },
    );
    connectors['reading'] = _is.EndpointConnector(
      name: 'reading',
      endpoint: endpoints['reading']!,
      methodConnectors: {
        'list': _is.MethodConnector(
          name: 'list',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'deviceId': _is.ParameterDescription(
              name: 'deviceId',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['reading'] as _ir7v12s7.ReadingEndpoint).list(
                    session,
                    params['token'],
                    deviceId: params['deviceId'],
                    limit: params['limit'],
                  ),
        ),
      },
    );
    connectors['seed'] = _is.EndpointConnector(
      name: 'seed',
      endpoint: endpoints['seed']!,
      methodConnectors: {
        'initializeDemo': _is.MethodConnector(
          name: 'initializeDemo',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['seed'] as _i8h1zywb.SeedEndpoint)
                  .initializeDemo(session),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
