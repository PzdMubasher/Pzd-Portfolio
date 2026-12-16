import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/tech_background.dart';

/// Interactive Engineering Workbench Bento Grid — differentiates this portfolio
/// from standard static developer sites by letting visitors live-test Peerzada's
/// Offline-First GIS sync engine and Hardware Security (PKCS#11 / Blockchain) flows.
class EngineeringWorkbenchSection extends StatefulWidget {
  const EngineeringWorkbenchSection({super.key});

  @override
  State<EngineeringWorkbenchSection> createState() =>
      _EngineeringWorkbenchSectionState();
}

class _EngineeringWorkbenchSectionState
    extends State<EngineeringWorkbenchSection> {
  // Interactive Offline-First GIS Sync Simulator state
  bool _isOnline = false;
  int _queuedRecords = 2;
  int _syncedTotal = 148;
  final List<String> _syncLogs = [
    '[SQLITE] Cached GeoServer WMS layer: Gir_Forest_Beat_04',
    '[OFFLINE] Queued NDVI patrol record #149 (lat: 21.124, lng: 70.824)',
    '[OFFLINE] Queued geotagged survey #150 (pending sync)',
  ];

  // Interactive Security Pipeline Inspector state
  // 0 = USB-C PKCS#11, 1 = Blockchain QR, 2 = VAPT & Vulnerability Hardening
  int _securityMode = 0;
  int _activeStage = 0;

  void _toggleConnectivity() {
    setState(() {
      _isOnline = !_isOnline;
      if (_isOnline && _queuedRecords > 0) {
        final count = _queuedRecords;
        _syncedTotal += count;
        _queuedRecords = 0;
        _syncLogs.insert(
          0,
          '[SYNC OK] Flushed $count queued SQLite records -> GeoServer (142ms)',
        );
      } else if (!_isOnline) {
        _syncLogs.insert(
          0,
          '[NET] Connection lost — switched to Offline-First SQLite mode',
        );
      }
      if (_syncLogs.length > 5) _syncLogs.removeLast();
    });
  }

  void _captureFieldRecord() {
    setState(() {
      final id = _syncedTotal + _queuedRecords + 1;
      if (_isOnline) {
        _syncedTotal++;
        _syncLogs.insert(
          0,
          '[CLOUD] Streamed patrol record #$id directly to backend (94ms)',
        );
      } else {
        _queuedRecords++;
        _syncLogs.insert(
          0,
          '[SQLITE] Saved offline draft #$id (queue: $_queuedRecords pending)',
        );
      }
      if (_syncLogs.length > 5) _syncLogs.removeLast();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaxWidthContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            eyebrow: 'Interactive Systems Lab',
            title: 'Engineering Workbench',
            subtitle:
                'Instead of listing buzzwords, interact directly with the offline-first GIS sync and hardware security architectures I build in production.',
          ),
          const SizedBox(height: 28),
          LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 900;
              if (isWide) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 11, child: _buildOfflineSyncCard(context)),
                    const SizedBox(width: 20),
                    Expanded(flex: 10, child: _buildSecurityInspectorCard(context)),
                  ],
                );
              }
              return Column(
                children: [
                  _buildOfflineSyncCard(context),
                  const SizedBox(height: 20),
                  _buildSecurityInspectorCard(context),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildOfflineSyncCard(BuildContext context) {
    final statusColor = _isOnline ? AppColors.emerald : const Color(0xFFF59E0B);

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: statusColor.withValues(alpha: 0.35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              const Icon(Icons.satellite_alt,
                  color: AppColors.secondary, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'SIMULATOR // OFFLINE-FIRST GIS SYNC',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontSize: 11,
                        color: AppColors.secondary,
                      ),
                ),
              ),
              InkWell(
                onTap: () => context.go('/projects/recap4ndc'),
                borderRadius: BorderRadius.circular(6),
                child: Text(
                  'RECAP4NDC ↗',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontSize: 10.5,
                        color: AppColors.primaryLight,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Live controls
          Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              InkWell(
                onTap: _toggleConnectivity,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: statusColor.withValues(alpha: 0.5)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      PulsingStatusDot(color: statusColor, size: 7),
                      const SizedBox(width: 8),
                      Text(
                        _isOnline
                            ? 'NETWORK: ONLINE (Click to drop)'
                            : 'NETWORK: OFFLINE (Click to reconnect)',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontSize: 10.5,
                              color: statusColor,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: _captureFieldRecord,
                icon: const Icon(Icons.add_location_alt_outlined, size: 16),
                label: const Text('Capture Field Record'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.textPrimary,
                  side: const BorderSide(color: AppColors.borderHighlight),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Telemetry counters
          Row(
            children: [
              Expanded(
                child: _MiniTelemetryBox(
                  label: 'SQLITE QUEUE',
                  value: '$_queuedRecords pending',
                  accent: _queuedRecords > 0
                      ? const Color(0xFFF59E0B)
                      : AppColors.emerald,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _MiniTelemetryBox(
                  label: 'SYNCED RECORDS',
                  value: '$_syncedTotal total',
                  accent: AppColors.secondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Monospace live console output
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.backgroundDeep,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _syncLogs
                  .take(4)
                  .map(
                    (log) => Padding(
                      padding: const EdgeInsets.only(bottom: 5),
                      child: Text(
                        log,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontSize: 10.5,
                              letterSpacing: 0.2,
                              color: log.startsWith('[SYNC OK]') ||
                                      log.startsWith('[CLOUD]')
                                  ? AppColors.emerald
                                  : log.startsWith('[OFFLINE]') ||
                                          log.startsWith('[SQLITE]')
                                      ? AppColors.secondary
                                      : AppColors.textSecondary,
                            ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSecurityInspectorCard(BuildContext context) {
    final stages = switch (_securityMode) {
      0 => const [
          (
            '01 · USB-C Attach',
            'Hardware token detected via Android/iOS native USB layer & permission handshake.'
          ),
          (
            '02 · PKCS#11 Bridge',
            'Flutter Platform Channels invoke C/native PKCS#11 slots without exposing private keys.'
          ),
          (
            '03 · PIN & X.509',
            'Hardware PIN validation unlocks Class-3 Digital Signature Certificate on-chip.'
          ),
          (
            '04 · Signed Hash',
            'Document digest is signed inside the hardware token and returned for legal verification.'
          ),
        ],
      1 => const [
          (
            '01 · QR Capture',
            'High-speed camera scan decodes signed government certificate payload or Verification ID.'
          ),
          (
            '02 · RTGS Gateway',
            'Hardened TLS REST call validates token claims against Government of Andhra Pradesh APIs.'
          ),
          (
            '03 · Ledger Proof',
            'Cryptographic hash matched against immutable blockchain record to eliminate forgery.'
          ),
          (
            '04 · Verified View',
            'Tamper-proof certificate rendered instantly with local audit history.'
          ),
        ],
      _ => const [
          (
            '01 · Root / Tamper',
            'Runtime root/jailbreak, emulator, and Frida/debugger detection to block tampered environments.'
          ),
          (
            '02 · SSL Pinning',
            'Certificate pinning and hardened TLS interceptors preventing MITM proxy interception.'
          ),
          (
            '03 · Secure Storage',
            'Hardware-backed Keystore/Keychain encryption for tokens with zero sensitive plaintext logs.'
          ),
          (
            '04 · VAPT Sign-off',
            'Dart obfuscation (--obfuscate), R8/ProGuard hardening, and OWASP MASVS audit remediation.'
          ),
        ],
    };

    final (linkLabel, linkRoute) = switch (_securityMode) {
      0 => ('DSC TOKEN ↗', '/projects/dsc-token'),
      1 => ('DIGIVERIFY ↗', '/projects/ap-digiverify'),
      _ => ('EXPERIENCE ↗', '/experience'),
    };

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.borderHighlight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.shield_outlined,
                  color: AppColors.primaryLight, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'INSPECTOR // CRYPTO & VULNERABILITY HARDENING',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontSize: 11,
                        color: AppColors.primaryLight,
                      ),
                ),
              ),
              InkWell(
                onTap: () => context.go(linkRoute),
                borderRadius: BorderRadius.circular(6),
                child: Text(
                  linkLabel,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontSize: 10.5,
                        color: AppColors.secondary,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Mode switcher pills
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ChoiceChip(
                label: const Text('USB-C PKCS#11'),
                selected: _securityMode == 0,
                onSelected: (_) => setState(() {
                  _securityMode = 0;
                  _activeStage = 0;
                }),
                selectedColor: AppColors.primary,
                backgroundColor: AppColors.surfaceElevated,
                labelStyle: TextStyle(
                  color: _securityMode == 0
                      ? Colors.white
                      : AppColors.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              ChoiceChip(
                label: const Text('Blockchain QR'),
                selected: _securityMode == 1,
                onSelected: (_) => setState(() {
                  _securityMode = 1;
                  _activeStage = 0;
                }),
                selectedColor: AppColors.primary,
                backgroundColor: AppColors.surfaceElevated,
                labelStyle: TextStyle(
                  color: _securityMode == 1
                      ? Colors.white
                      : AppColors.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              ChoiceChip(
                label: const Text('VAPT & Hardening'),
                selected: _securityMode == 2,
                onSelected: (_) => setState(() {
                  _securityMode = 2;
                  _activeStage = 0;
                }),
                selectedColor: AppColors.primary,
                backgroundColor: AppColors.surfaceElevated,
                labelStyle: TextStyle(
                  color: _securityMode == 2
                      ? Colors.white
                      : AppColors.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Clickable pipeline nodes
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 0; i < stages.length; i++)
                InkWell(
                  onTap: () => setState(() => _activeStage = i),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    decoration: BoxDecoration(
                      color: _activeStage == i
                          ? AppColors.primary.withValues(alpha: 0.22)
                          : AppColors.surfaceElevated,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: _activeStage == i
                            ? AppColors.primaryLight
                            : AppColors.border,
                      ),
                    ),
                    child: Text(
                      stages[i].$1,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            fontSize: 10.5,
                            color: _activeStage == i
                                ? AppColors.textPrimary
                                : AppColors.textSecondary,
                          ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          // Active stage technical breakdown
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.backgroundDeep,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.primaryLight.withValues(alpha: 0.3),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'STAGE DETAIL // ${stages[_activeStage].$1.toUpperCase()}',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontSize: 10,
                        color: AppColors.secondary,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  stages[_activeStage].$2,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textPrimary.withValues(alpha: 0.9),
                        fontSize: 13,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniTelemetryBox extends StatelessWidget {
  const _MiniTelemetryBox({
    required this.label,
    required this.value,
    required this.accent,
  });

  final String label;
  final String value;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surfaceElevated,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontSize: 9.5,
                  color: AppColors.textMuted,
                ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: 14,
                  color: accent,
                ),
          ),
        ],
      ),
    );
  }
}
