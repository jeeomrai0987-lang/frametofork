import 'dart:async';

import 'package:farm2fork_client/farm2fork_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../client.dart';
import '../theme.dart';
import '../widgets/telemetry_chart.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.token,
    required this.user,
    required this.onLogout,
  });

  final String token;
  final UserDto user;
  final VoidCallback onLogout;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _tab = 0; // 0 = overview, 1 = devices, 2 = ledger
  bool _busy = false;
  String? _error;

  DashboardSummary? _summary;
  List<Reading> _readings = [];
  List<LedgerEntry> _ledger = [];
  LedgerVerification? _verification;
  Timer? _pollTimer;

  @override
  void initState() {
    super.initState();
    _load();
    _pollTimer = Timer.periodic(const Duration(seconds: 15), (_) => _load());
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    super.dispose();
  }

  Future<void> _load() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final results = await Future.wait([
        client.dashboard.summary(widget.token),
        client.reading.list(widget.token, limit: 40),
        client.ledger.list(widget.token, limit: 20),
        client.ledger.verify(widget.token),
      ]);
      if (!mounted) return;
      setState(() {
        _summary = results[0] as DashboardSummary;
        _readings = results[1] as List<Reading>;
        _ledger = results[2] as List<LedgerEntry>;
        _verification = results[3] as LedgerVerification;
        _error = null;
      });
    } on ApiException catch (e) {
      if (e.statusCode == 401) {
        widget.onLogout();
        return;
      }
      if (mounted) setState(() => _error = e.message);
    } catch (e) {
      if (mounted) {
        setState(
          () => _error = 'Unable to load dashboard. Is the Serverpod backend running?',
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _openRegisterDeviceDialog() async {
    final idCtrl = TextEditingController();
    final nameCtrl = TextEditingController();
    final locCtrl = TextEditingController();
    String? dialogError;
    bool saving = false;

    final created = await showDialog<DeviceCreateResult>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          backgroundColor: F2fColors.card,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: F2fColors.border),
          ),
          title: Text('Register IoT Device', style: headingStyle(18)),
          content: SizedBox(
            width: 380,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: idCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Device ID',
                    hintText: 'e.g. F2F-NODE-002',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Name',
                    hintText: 'e.g. Reefer Truck 02',
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: locCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Location',
                    hintText: 'e.g. Delhi Wholesale Hub',
                  ),
                ),
                if (dialogError != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    dialogError!,
                    style: const TextStyle(color: F2fColors.danger, fontSize: 12),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: saving ? null : () => Navigator.pop(ctx),
              child: const Text('Cancel', style: TextStyle(color: F2fColors.muted)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: F2fColors.mintBright,
                foregroundColor: F2fColors.mintDarkText,
              ),
              onPressed: saving
                  ? null
                  : () async {
                      setDialogState(() {
                        saving = true;
                        dialogError = null;
                      });
                      try {
                        final res = await client.device.create(
                          widget.token,
                          deviceId: idCtrl.text.trim(),
                          name: nameCtrl.text.trim(),
                          location: locCtrl.text.trim(),
                        );
                        if (ctx.mounted) Navigator.pop(ctx, res);
                      } on ApiException catch (e) {
                        setDialogState(() => dialogError = e.message);
                      } catch (e) {
                        setDialogState(() => dialogError = 'Failed to create device.');
                      } finally {
                        setDialogState(() => saving = false);
                      }
                    },
              child: Text(saving ? 'Saving...' : 'Create'),
            ),
          ],
        ),
      ),
    );

    if (created != null && mounted) {
      await _load();
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: F2fColors.card,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: F2fColors.borderStrong),
          ),
          title: Text('Device API Key Created', style: headingStyle(18)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Save this API key now for ${created.device.deviceId}. It will not be shown again.',
                style: const TextStyle(color: F2fColors.muted, fontSize: 13),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: F2fColors.hashBg,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: F2fColors.border),
                ),
                child: SelectableText(
                  created.apiKey,
                  style: monoStyle(12, color: F2fColors.mint, letterSpacing: 0.4),
                ),
              ),
            ],
          ),
          actions: [
            TextButton.icon(
              onPressed: () {
                Clipboard.setData(ClipboardData(text: created.apiKey));
                ScaffoldMessenger.of(ctx).showSnackBar(
                  const SnackBar(content: Text('API key copied to clipboard')),
                );
              },
              icon: const Icon(Icons.copy_rounded, size: 16, color: F2fColors.mint),
              label: const Text('Copy', style: TextStyle(color: F2fColors.mint)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: F2fColors.mintBright,
                foregroundColor: F2fColors.mintDarkText,
              ),
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Done'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 900;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0.55, -1.2),
            radius: 1.0,
            colors: [F2fColors.bgGlow, F2fColors.bg],
          ),
        ),
        child: wide
            ? Row(
                children: [
                  _Sidebar(
                    tab: _tab,
                    onSelect: (t) => setState(() => _tab = t),
                    onLogout: widget.onLogout,
                  ),
                  Expanded(child: _buildMainContent(wide: true)),
                ],
              )
            : Column(
                children: [
                  _MobileNav(
                    tab: _tab,
                    onSelect: (t) => setState(() => _tab = t),
                    onLogout: widget.onLogout,
                  ),
                  Expanded(child: _buildMainContent(wide: false)),
                ],
              ),
      ),
    );
  }

  Widget _buildMainContent({required bool wide}) {
    final title = _tab == 0
        ? 'Supply chain overview'
        : _tab == 1
            ? 'Connected IoT devices'
            : 'Immutable record ledger';

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: wide ? 36 : 16,
        vertical: wide ? 32 : 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(title, wide),
          if (_error != null) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: F2fColors.dangerBg,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: F2fColors.dangerBorder),
              ),
              child: Text(
                _error!,
                style: const TextStyle(color: F2fColors.danger, fontSize: 12),
              ),
            ),
          ],
          const SizedBox(height: 24),
          if (_tab == 0) _buildOverview(wide),
          if (_tab == 1) _buildDevices(),
          if (_tab == 2) _buildLedger(),
          const SizedBox(height: 24),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 12,
            runSpacing: 8,
            children: [
              Text('© 2026 FARM2FORK NETWORK · SERVERPOD CLOUD', style: monoStyle(9, color: const Color(0xFF55776A))),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.cloud_done_outlined, size: 14, color: Color(0xFF55776A)),
                  const SizedBox(width: 6),
                  Text('AES-256-GCM encrypted · PostgreSQL · SHA-256 verified', style: monoStyle(9, color: const Color(0xFF55776A))),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(String title, bool wide) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('FARM-TO-FORK / CONTROL CENTER', style: monoStyle(10)),
              const SizedBox(height: 6),
              Text(title, style: headingStyle(wide ? 28 : 22)),
              const SizedBox(height: 4),
              const Text(
                'Environmental intelligence for every mile of the journey.',
                style: TextStyle(color: F2fColors.muted, fontSize: 13),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        if (wide)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: const Color(0xFF143629),
              borderRadius: BorderRadius.circular(7),
              border: Border.all(color: const Color(0xFF2C6146)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const _PulseDot(),
                const SizedBox(width: 8),
                Text('SYSTEM OPERATIONAL', style: monoStyle(10, color: const Color(0xFF9CE4B7), letterSpacing: 0.7)),
              ],
            ),
          ),
        const SizedBox(width: 10),
        InkWell(
          onTap: _busy ? null : _load,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF102B23),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFF29483B)),
            ),
            child: _busy
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2, color: F2fColors.mint),
                  )
                : const Icon(Icons.refresh_rounded, size: 16, color: Color(0xFFB8D5C4)),
          ),
        ),
        const SizedBox(width: 10),
        CircleAvatar(
          radius: 17,
          backgroundColor: const Color(0xFFD4F1D8),
          child: Text(
            widget.user.name.isNotEmpty ? widget.user.name[0].toUpperCase() : 'F',
            style: const TextStyle(color: Color(0xFF173A2A), fontWeight: FontWeight.w800),
          ),
        ),
      ],
    );
  }

  Widget _buildOverview(bool wide) {
    final s = _summary;
    final latest = s?.latest;

    final metrics = [
      _MetricCard(
        icon: Icons.memory_rounded,
        label: 'Connected nodes',
        value: '${s?.onlineDevices ?? '--'} / ${s?.totalDevices ?? '--'}',
        sub: 'Active in last 2 minutes',
        iconColor: F2fColors.mint,
        iconBg: F2fColors.mintBg,
      ),
      _MetricCard(
        icon: Icons.inventory_2_outlined,
        label: 'Sensor records',
        value: '${s?.totalReadings ?? '--'}',
        sub: 'Captured data points',
        iconColor: F2fColors.blue,
        iconBg: F2fColors.blueBg,
      ),
      _MetricCard(
        icon: Icons.warning_amber_rounded,
        label: 'Threshold alerts',
        value: '${s?.alerts ?? '--'}',
        sub: 'Requires attention',
        iconColor: F2fColors.amber,
        iconBg: F2fColors.amberBg,
      ),
      _MetricCard(
        icon: Icons.lock_outline_rounded,
        label: 'Ledger entries',
        value: '${s?.ledgerCount ?? '--'}',
        sub: 'Hash-linked records',
        iconColor: F2fColors.violet,
        iconBg: F2fColors.violetBg,
      ),
    ];

    return Column(
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final cols = constraints.maxWidth >= 900
                ? 4
                : constraints.maxWidth >= 520
                    ? 2
                    : 1;
            const spacing = 14.0;
            final cardW = (constraints.maxWidth - spacing * (cols - 1)) / cols;
            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: metrics.map((m) => SizedBox(width: cardW, child: m)).toList(),
            );
          },
        ),
        const SizedBox(height: 18),
        if (wide)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 15, child: _buildChartPanel()),
              const SizedBox(width: 16),
              Expanded(flex: 10, child: _buildLatestPanel(latest, s)),
            ],
          )
        else ...[
          _buildChartPanel(),
          const SizedBox(height: 16),
          _buildLatestPanel(latest, s),
        ],
        const SizedBox(height: 18),
        _Panel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('RECENT ACTIVITY', style: monoStyle(10)),
                      const SizedBox(height: 4),
                      Text('Latest traceability events', style: headingStyle(17)),
                    ],
                  ),
                  TextButton.icon(
                    onPressed: () => setState(() => _tab = 2),
                    icon: const Text('Explore ledger', style: TextStyle(color: Color(0xFF9DE5B6), fontSize: 12)),
                    label: const Icon(Icons.north_east_rounded, size: 15, color: Color(0xFF9DE5B6)),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _ReadingsTable(readings: _readings.take(6).toList()),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildChartPanel() {
    return _Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('COLD-CHAIN CONDITIONS', style: monoStyle(10)),
                  const SizedBox(height: 4),
                  Text('Environmental telemetry', style: headingStyle(17)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF143629),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: const Color(0xFF2C6146)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const _PulseDot(size: 6),
                    const SizedBox(width: 6),
                    Text('LIVE', style: monoStyle(9, color: const Color(0xFF9CE4B7))),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _LegendDot(color: const Color(0xFF72D6A4), label: 'Temperature °C'),
              const SizedBox(width: 18),
              _LegendDot(color: F2fColors.blueLine, label: 'Humidity %'),
            ],
          ),
          const SizedBox(height: 10),
          TelemetryChart(readings: _readings),
        ],
      ),
    );
  }

  Widget _buildLatestPanel(Reading? latest, DashboardSummary? s) {
    final location = s != null && s.devices.isNotEmpty
        ? s.devices.first.location
        : 'Location unavailable';

    return _Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('LATEST SENSOR SNAPSHOT', style: monoStyle(10)),
                  const SizedBox(height: 4),
                  Text('Node telemetry', style: headingStyle(17)),
                ],
              ),
              _StatusBadge(
                label: (s?.onlineDevices ?? 0) > 0 ? '● ONLINE' : '● IDLE',
                positive: (s?.onlineDevices ?? 0) > 0,
              ),
            ],
          ),
          const SizedBox(height: 22),
          if (latest == null)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 48),
              child: Center(
                child: Text(
                  'Waiting for first sensor reading.',
                  style: TextStyle(color: F2fColors.muted, fontSize: 13),
                ),
              ),
            )
          else ...[
            Row(
              children: [
                Expanded(
                  child: _SensorTile(
                    icon: Icons.thermostat_rounded,
                    label: 'Temperature',
                    value: latest.temperature.toStringAsFixed(1),
                    unit: '°C',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _SensorTile(
                    icon: Icons.water_drop_outlined,
                    label: 'Humidity',
                    value: latest.humidity.toStringAsFixed(1),
                    unit: '%',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _SensorTile(
                    icon: Icons.air_rounded,
                    label: 'Ethylene',
                    value: latest.ethylene.toStringAsFixed(2),
                    unit: ' ppm',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                const Icon(Icons.location_on_outlined, size: 16, color: Color(0xFF85DBA4)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    location,
                    style: const TextStyle(color: Color(0xFF9BB3A6), fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: F2fColors.hashBg,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFF234236)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.lock_outline_rounded, size: 15, color: Color(0xFF83D9A2)),
                  const SizedBox(width: 8),
                  Text('RECORD HASH', style: monoStyle(9, color: const Color(0xFF83D9A2), letterSpacing: 0.6)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      latest.ledgerHash != null
                          ? '${latest.ledgerHash!.substring(0, latest.ledgerHash!.length.clamp(0, 26))}…'
                          : 'pending',
                      overflow: TextOverflow.ellipsis,
                      style: monoStyle(9, color: const Color(0xFFA6BCB0), letterSpacing: 0.2),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDevices() {
    final devices = _summary?.devices ?? [];
    return _Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('EDGE NETWORK', style: monoStyle(10)),
                    const SizedBox(height: 4),
                    Text('Registered sensor nodes', style: headingStyle(17)),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: _openRegisterDeviceDialog,
                style: ElevatedButton.styleFrom(
                  backgroundColor: F2fColors.mintBright,
                  foregroundColor: F2fColors.mintDarkText,
                ),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: const Text('Register device', style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (devices.isEmpty)
            const Padding(
              padding: EdgeInsets.all(40),
              child: Center(
                child: Text('No devices registered yet.', style: TextStyle(color: F2fColors.muted)),
              ),
            )
          else
            Wrap(
              spacing: 13,
              runSpacing: 13,
              children: devices.map((d) => _DeviceCard(device: d)).toList(),
            ),
        ],
      ),
    );
  }

  Widget _buildLedger() {
    final v = _verification;
    final valid = v?.valid ?? false;
    return _Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('CRYPTOGRAPHIC AUDIT TRAIL', style: monoStyle(10)),
                  const SizedBox(height: 4),
                  Text('Ledger explorer', style: headingStyle(17)),
                ],
              ),
              _StatusBadge(
                label: valid ? '✓ CHAIN VERIFIED' : '! VERIFICATION FAILED',
                positive: valid,
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: valid ? const Color(0xFF123326) : F2fColors.dangerBg,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: valid ? F2fColors.borderStrong : F2fColors.dangerBorder),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  color: valid ? const Color(0xFF91E5AD) : F2fColors.danger,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        valid
                            ? 'Ledger integrity confirmed'
                            : 'Ledger verification needs attention',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: Color(0xFFD9F1DF),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${v?.checked ?? 0} entries checked · ${v?.total ?? 0} total records · SHA-256',
                        style: const TextStyle(fontSize: 11, color: Color(0xFF8EAB9B)),
                      ),
                    ],
                  ),
                ),
                Text(
                  valid ? 'VALID' : 'INVALID',
                  style: monoStyle(11, color: valid ? const Color(0xFF91E5AD) : F2fColors.danger),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          for (final e in _ledger)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Color(0xFF203C31))),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
                    decoration: BoxDecoration(
                      color: const Color(0xFF173A2C),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text('#${e.sequence}', style: monoStyle(11, color: const Color(0xFF91DFAA), letterSpacing: 0.2)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(e.deviceId, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                        const SizedBox(height: 4),
                        Text(
                          _fmtDate(e.recordedAt),
                          style: const TextStyle(color: Color(0xFF7E9B8D), fontSize: 11),
                        ),
                        const SizedBox(height: 5),
                        SelectableText(
                          e.hash,
                          style: monoStyle(10, color: const Color(0xFF87CDA1), letterSpacing: 0.2),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Previous: ${e.previousHash}',
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Color(0xFF7E9B8D), fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.check_circle_outline_rounded, size: 18, color: Color(0xFF86DFA5)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _Sidebar extends StatelessWidget {
  const _Sidebar({
    required this.tab,
    required this.onSelect,
    required this.onLogout,
  });

  final int tab;
  final ValueChanged<int> onSelect;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 248,
      decoration: const BoxDecoration(
        color: F2fColors.sidebar,
        border: Border(right: BorderSide(color: Color(0xFF1B3930))),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: const Color(0xFFB8F1CB),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: const Icon(Icons.eco_rounded, color: Color(0xFF0C3022), size: 22),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Farm2Fork', style: headingStyle(18)),
                    Text('TRACEABILITY NETWORK', style: monoStyle(8.5, color: const Color(0xFF66877A), letterSpacing: 1.0)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF102D25),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFF244B3D)),
            ),
            child: Row(
              children: [
                const _PulseDot(),
                const SizedBox(width: 9),
                Text('LIVE MONITORING', style: monoStyle(10, color: const Color(0xFF80A596))),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _NavItem(
            icon: Icons.show_chart_rounded,
            label: 'Overview',
            active: tab == 0,
            onTap: () => onSelect(0),
          ),
          const SizedBox(height: 6),
          _NavItem(
            icon: Icons.memory_rounded,
            label: 'IoT Devices',
            active: tab == 1,
            onTap: () => onSelect(1),
          ),
          const SizedBox(height: 6),
          _NavItem(
            icon: Icons.storage_rounded,
            label: 'Ledger Explorer',
            active: tab == 2,
            onTap: () => onSelect(2),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFF254639)),
            ),
            child: const Row(
              children: [
                Icon(Icons.verified_user_outlined, size: 18, color: F2fColors.mint),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Integrity layer active', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFFD4E9DC))),
                      SizedBox(height: 3),
                      Text('SHA-256 chained records', style: TextStyle(fontSize: 10, color: Color(0xFF78978A))),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: Color(0xFF1C3930))),
            ),
            padding: const EdgeInsets.only(top: 10),
            child: _NavItem(
              icon: Icons.logout_rounded,
              label: 'Sign out',
              active: false,
              onTap: onLogout,
            ),
          ),
        ],
      ),
    );
  }
}

class _MobileNav extends StatelessWidget {
  const _MobileNav({
    required this.tab,
    required this.onSelect,
    required this.onLogout,
  });

  final int tab;
  final ValueChanged<int> onSelect;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: const BoxDecoration(
        color: F2fColors.sidebar,
        border: Border(bottom: BorderSide(color: Color(0xFF1B3930))),
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            const Icon(Icons.eco_rounded, color: F2fColors.mint, size: 22),
            const SizedBox(width: 8),
            Text('Farm2Fork', style: headingStyle(15)),
            const Spacer(),
            TextButton(
              onPressed: () => onSelect(0),
              child: Text('Overview', style: TextStyle(color: tab == 0 ? F2fColors.mint : F2fColors.muted, fontSize: 12)),
            ),
            TextButton(
              onPressed: () => onSelect(1),
              child: Text('Devices', style: TextStyle(color: tab == 1 ? F2fColors.mint : F2fColors.muted, fontSize: 12)),
            ),
            TextButton(
              onPressed: () => onSelect(2),
              child: Text('Ledger', style: TextStyle(color: tab == 2 ? F2fColors.mint : F2fColors.muted, fontSize: 12)),
            ),
            IconButton(
              onPressed: onLogout,
              icon: const Icon(Icons.logout_rounded, size: 18, color: F2fColors.muted),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF173A2D) : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
          border: active
              ? const Border(left: BorderSide(color: F2fColors.mint, width: 3))
              : null,
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: active ? const Color(0xFFB8F1CB) : const Color(0xFF8BA79B)),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: active ? const Color(0xFFB8F1CB) : const Color(0xFF8BA79B),
                fontWeight: active ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [F2fColors.card, F2fColors.cardDeep],
        ),
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: F2fColors.border),
      ),
      child: child,
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.sub,
    required this.iconColor,
    required this.iconBg,
  });

  final IconData icon;
  final String label;
  final String value;
  final String sub;
  final Color iconColor;
  final Color iconBg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [F2fColors.card, F2fColors.cardDeep],
        ),
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: F2fColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, size: 19, color: iconColor),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF91AA9E))),
                const SizedBox(height: 3),
                Text(value, style: headingStyle(22, weight: FontWeight.w700)),
                Text(sub, style: const TextStyle(fontSize: 10, color: Color(0xFF6F8B7F))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SensorTile extends StatelessWidget {
  const _SensorTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.unit,
  });

  final IconData icon;
  final String label;
  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      decoration: BoxDecoration(
        color: F2fColors.inset,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF244639)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: F2fColors.mint),
          const SizedBox(height: 10),
          Text(label, style: const TextStyle(fontSize: 10, color: Color(0xFF8AA69A))),
          const SizedBox(height: 4),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(text: value, style: headingStyle(19, weight: FontWeight.w700)),
                TextSpan(text: unit, style: const TextStyle(fontSize: 11, color: Color(0xFF89A397))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DeviceCard extends StatelessWidget {
  const _DeviceCard({required this.device});
  final Device device;

  @override
  Widget build(BuildContext context) {
    final online = device.status == 'online';
    return Container(
      width: 260,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: F2fColors.cardDeep,
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: const Color(0xFF234438)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFF173A2C),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: const Icon(Icons.memory_rounded, size: 18, color: Color(0xFF91E5B0)),
              ),
              _StatusBadge(label: '● ${device.status}', positive: online),
            ],
          ),
          const SizedBox(height: 16),
          Text(device.name, style: headingStyle(15, weight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(device.deviceId, style: monoStyle(10, color: const Color(0xFF87CDA1), letterSpacing: 0.3)),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 14, color: Color(0xFF9BB1A5)),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  device.location,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Color(0xFF9BB1A5), fontSize: 11),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Last seen: ${device.lastSeen != null ? _fmtDate(device.lastSeen!) : 'Never'}',
            style: const TextStyle(color: Color(0xFF718E81), fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class _ReadingsTable extends StatelessWidget {
  const _ReadingsTable({required this.readings});
  final List<Reading> readings;

  @override
  Widget build(BuildContext context) {
    if (readings.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(36),
        child: Center(
          child: Text('No sensor records available.', style: TextStyle(color: F2fColors.muted)),
        ),
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowHeight: 38,
        dataRowMinHeight: 46,
        dataRowMaxHeight: 48,
        dividerThickness: 0.7,
        columns: [
          DataColumn(label: Text('DEVICE', style: monoStyle(9, color: const Color(0xFF6F9282)))),
          DataColumn(label: Text('TEMPERATURE', style: monoStyle(9, color: const Color(0xFF6F9282)))),
          DataColumn(label: Text('HUMIDITY', style: monoStyle(9, color: const Color(0xFF6F9282)))),
          DataColumn(label: Text('ETHYLENE', style: monoStyle(9, color: const Color(0xFF6F9282)))),
          DataColumn(label: Text('RECORDED AT', style: monoStyle(9, color: const Color(0xFF6F9282)))),
          DataColumn(label: Text('STATUS', style: monoStyle(9, color: const Color(0xFF6F9282)))),
        ],
        rows: readings
            .map(
              (r) => DataRow(
                cells: [
                  DataCell(Text(r.deviceId, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12))),
                  DataCell(Text('${r.temperature.toStringAsFixed(1)} °C', style: const TextStyle(color: F2fColors.textSub, fontSize: 12))),
                  DataCell(Text('${r.humidity.toStringAsFixed(1)}%', style: const TextStyle(color: F2fColors.textSub, fontSize: 12))),
                  DataCell(Text('${r.ethylene.toStringAsFixed(2)} ppm', style: const TextStyle(color: F2fColors.textSub, fontSize: 12))),
                  DataCell(Text(_fmtDate(r.recordedAt), style: const TextStyle(color: F2fColors.textSub, fontSize: 12))),
                  DataCell(_StatusBadge(label: r.alert ? 'ALERT' : 'NORMAL', positive: !r.alert)),
                ],
              ),
            )
            .toList(),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.label, required this.positive});
  final String label;
  final bool positive;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: positive ? const Color(0xFF173B2B) : const Color(0xFF46331E),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        label,
        style: monoStyle(
          9,
          color: positive ? F2fColors.mint : const Color(0xFFF2BD73),
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(color: Color(0xFF8FA99C), fontSize: 11)),
      ],
    );
  }
}

class _PulseDot extends StatelessWidget {
  const _PulseDot({this.size = 7});
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFF71DFA0),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF71DFA0).withValues(alpha: 0.25),
            spreadRadius: 3.5,
          ),
        ],
      ),
    );
  }
}

String _fmtDate(DateTime dt) {
  final l = dt.toLocal();
  final y = l.year.toString().padLeft(4, '0');
  final m = l.month.toString().padLeft(2, '0');
  final d = l.day.toString().padLeft(2, '0');
  final hh = l.hour.toString().padLeft(2, '0');
  final mm = l.minute.toString().padLeft(2, '0');
  final ss = l.second.toString().padLeft(2, '0');
  return '$y-$m-$d $hh:$mm:$ss';
}
