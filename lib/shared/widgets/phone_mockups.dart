import 'package:flutter/material.dart';
import '../../data/models/project_model.dart';

/// High-craft Flutter-rendered smartphone mockups for each portfolio project.
/// Scales cleanly to any container size using FittedBox.
class PhoneMockup extends StatelessWidget {
  const PhoneMockup({
    super.key,
    required this.type,
    this.width = 210,
    this.height = 420,
    this.cardVariant = false,
  });

  final ProjectMockupType type;
  final double width;
  final double height;
  final bool cardVariant;

  @override
  Widget build(BuildContext context) {
    final isLightScreen = type == ProjectMockupType.apDigiVerify ||
        type == ProjectMockupType.iAmStillAlive;
    final statusColor =
        isLightScreen ? const Color(0xFF182650) : Colors.white;

    return SizedBox(
      width: width,
      height: height,
      child: FittedBox(
        fit: BoxFit.contain,
        child: Container(
          width: 268,
          height: 536,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF0A0D18),
            borderRadius: BorderRadius.circular(34),
            border: Border.all(
              color: const Color(0xFF3E456B),
              width: 2.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.65),
                blurRadius: 28,
                offset: const Offset(0, 14),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(27),
            child: Stack(
              children: [
                Positioned.fill(child: _buildScreen()),
                // Dynamic Island notch + status bar
                Positioned(
                  top: 6,
                  left: 14,
                  right: 14,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '9:41',
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Container(
                        width: 52,
                        height: 12,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.signal_cellular_alt,
                            color: statusColor,
                            size: 9,
                          ),
                          const SizedBox(width: 2),
                          Icon(
                            Icons.wifi,
                            color: statusColor,
                            size: 9,
                          ),
                          const SizedBox(width: 2),
                          Icon(
                            Icons.battery_full,
                            color: statusColor,
                            size: 9,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildScreen() {
    switch (type) {
      case ProjectMockupType.apDigiVerify:
        return _ApDigiVerifyScreen(compact: cardVariant);
      case ProjectMockupType.recap4ndc:
        return _Recap4ndcScreen(compact: cardVariant);
      case ProjectMockupType.iAmStillAlive:
        return _IAmStillAliveScreen(showChatView: cardVariant);
      case ProjectMockupType.dscToken:
        return const _DscTokenScreen();
      case ProjectMockupType.gisSurvey:
        return const _GisSurveyScreen();
    }
  }
}

class _ApDigiVerifyScreen extends StatelessWidget {
  const _ApDigiVerifyScreen({required this.compact});
  final bool compact;

  static const Color _saffron = Color(0xFFF5820D);
  static const Color _peachBg = Color(0xFFFFF4E8);
  static const Color _peachBorder = Color(0xFFFAD7B2);
  static const Color _verifiedGreen = Color(0xFF16A34A);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          // Brand Header: AP (orange) DigiVerify (dark)
          const Padding(
            padding: EdgeInsets.fromLTRB(14, 6, 14, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'AP ',
                      style: TextStyle(
                        color: _saffron,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'DigiVerify',
                      style: TextStyle(
                        color: Color(0xFF1F2937),
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                Text(
                  'Fast and Secure Certificate Validation',
                  style: TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 7.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 6),
              child: Column(
                children: [
                  // Main peach-tinted SCAN QR TO VERIFY card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                    decoration: BoxDecoration(
                      color: _peachBg,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: _peachBorder, width: 0.9),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'SCAN QR TO VERIFY',
                          style: TextStyle(
                            color: Color(0xFF1F2937),
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.4,
                          ),
                        ),
                        const SizedBox(height: 8),
                        // Green-bordered QR code + VERIFIED badge
                        Container(
                          width: 66,
                          height: 68,
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: _verifiedGreen, width: 1.6),
                          ),
                          child: Column(
                            children: [
                              Expanded(
                                child: SizedBox(
                                  width: double.infinity,
                                  child: CustomPaint(painter: _QrCodePainter()),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(vertical: 1),
                                decoration: BoxDecoration(
                                  color: _verifiedGreen,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                                child: const Text(
                                  'VERIFIED',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 5.5,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Scan the QR code on the certificate or\nenter the application number manually.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF6B7280),
                            fontSize: 7.5,
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 9),
                        // Primary Orange Pill Button
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFF5820D), Color(0xFFEA6A07)],
                            ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: _saffron.withValues(alpha: 0.35),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.qr_code_scanner,
                                  color: Colors.white, size: 12),
                              SizedBox(width: 5),
                              Text(
                                'Open QR Scanner',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'or',
                          style: TextStyle(
                            color: Color(0xFF9CA3AF),
                            fontSize: 7.5,
                          ),
                        ),
                        const SizedBox(height: 5),
                        // Outlined Orange Pill Button
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 7),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: _saffron, width: 1),
                          ),
                          child: const Center(
                            child: Text(
                              'Enter Application Number',
                              style: TextStyle(
                                color: _saffron,
                                fontSize: 8.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Trust tagline & badges
                  const Text(
                    'Trusted. Transparent. Tamper-Proof.',
                    style: TextStyle(
                      color: _saffron,
                      fontSize: 8,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _ApTrustBadge(
                        icon: Icons.link,
                        label: 'Blockchain',
                        tint: Color(0xFF6366F1),
                      ),
                      _ApTrustBadge(
                        icon: Icons.verified_user_outlined,
                        label: 'Tamper-Proof',
                        tint: _saffron,
                      ),
                      _ApTrustBadge(
                        icon: Icons.bolt,
                        label: 'Real-time',
                        tint: Color(0xFF0EA5E9),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Two quick-action cards: Scanned Certificates & Grievances
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3F0FF),
                              borderRadius: BorderRadius.circular(11),
                              border:
                                  Border.all(color: const Color(0xFFE0D9FE)),
                            ),
                            child: const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.description_outlined,
                                    color: Color(0xFF6D28D9), size: 15),
                                SizedBox(height: 4),
                                Text(
                                  'Scanned\nCertificates',
                                  style: TextStyle(
                                    color: Color(0xFF1F2937),
                                    fontSize: 8.5,
                                    fontWeight: FontWeight.w700,
                                    height: 1.15,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: _peachBg,
                              borderRadius: BorderRadius.circular(11),
                              border: Border.all(color: _peachBorder),
                            ),
                            child: const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.report_gmailerrorred_outlined,
                                    color: _saffron, size: 15),
                                SizedBox(height: 4),
                                Text(
                                  'Grievances\n& Support',
                                  style: TextStyle(
                                    color: Color(0xFF1F2937),
                                    fontSize: 8.5,
                                    fontWeight: FontWeight.w700,
                                    height: 1.15,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Bottom Navigation Bar with central floating Orange '+' FAB
          Container(
            padding: const EdgeInsets.fromLTRB(22, 6, 22, 8),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFF3F4F6))),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const _MiniNavItem(
                  icon: Icons.home,
                  label: 'Home',
                  active: true,
                  activeColor: _saffron,
                ),
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFF5820D), Color(0xFFEA6A07)],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: _saffron.withValues(alpha: 0.4),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 18),
                ),
                const _MiniNavItem(
                  icon: Icons.person_outline,
                  label: 'Profile',
                  active: false,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ApTrustBadge extends StatelessWidget {
  const _ApTrustBadge({
    required this.icon,
    required this.label,
    required this.tint,
  });

  final IconData icon;
  final String label;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 10, color: tint),
        const SizedBox(width: 2),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF4B5563),
            fontSize: 7,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _Recap4ndcScreen extends StatelessWidget {
  const _Recap4ndcScreen({required this.compact});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Full-bleed dark satellite forest map with GIS boundaries & GPS patrol route
        Positioned.fill(
          child: CustomPaint(painter: _ForestMapPainter()),
        ),
        // Top-left Compass Rose + Altitude telemetry (matching real FMPS app)
        Positioned(
          top: 30,
          left: 12,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.92),
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: const Color(0xFF1F2937), width: 1.4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.35),
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: const Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      top: 2,
                      child: Text(
                        'N',
                        style: TextStyle(
                          color: Color(0xFFDC2626),
                          fontSize: 6.5,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 2,
                      child: Text(
                        'S',
                        style: TextStyle(
                          color: Color(0xFF374151),
                          fontSize: 6,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 3,
                      child: Text(
                        'W',
                        style: TextStyle(
                          color: Color(0xFF374151),
                          fontSize: 6,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 3,
                      child: Text(
                        'E',
                        style: TextStyle(
                          color: Color(0xFF374151),
                          fontSize: 6,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Icon(Icons.explore, size: 13, color: Color(0xFF1F2937)),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'Altitude: 28m',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 6.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        // Top-right Coupe / Forest badge
        Positioned(
          top: 32,
          right: 10,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.62),
              borderRadius: BorderRadius.circular(7),
              border: Border.all(
                  color: const Color(0xFF4ADE80).withValues(alpha: 0.5)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'RECAP4NDC',
                  style: TextStyle(
                    color: Color(0xFF4ADE80),
                    fontSize: 7.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.4,
                  ),
                ),
                Text(
                  'Beat: Nana Baval',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 6.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
        // Right vertical stack of dark translucent GIS map buttons (screen 3)
        Positioned(
          right: 10,
          bottom: 104,
          child: Column(
            children: const [
              _DarkGisFab(icon: Icons.layers_outlined),
              SizedBox(height: 7),
              _DarkGisFab(icon: Icons.camera_alt_outlined),
              SizedBox(height: 7),
              _DarkGisFab(icon: Icons.polyline_outlined),
              SizedBox(height: 7),
              _DarkGisFab(icon: Icons.my_location),
              SizedBox(height: 7),
              _DarkGisFab(icon: Icons.add),
            ],
          ),
        ),
        // Floating "[ ▲ Start ]" patrol button (screen 3)
        Positioned(
          right: 10,
          bottom: 66,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF143523).withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                  color: const Color(0xFF4ADE80).withValues(alpha: 0.7),
                  width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.45),
                  blurRadius: 8,
                ),
              ],
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.navigation, color: Color(0xFF4ADE80), size: 11),
                SizedBox(width: 4),
                Text(
                  'Start',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
        // Bottom floating glassmorphic pill navigation bar (screens 2, 3, 5)
        Positioned(
          left: 8,
          right: 8,
          bottom: 10,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
            decoration: BoxDecoration(
              color: const Color(0xFF14211A).withValues(alpha: 0.86),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                  color: Colors.white.withValues(alpha: 0.22), width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.45),
                  blurRadius: 12,
                ),
              ],
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _FmpsBottomTab(
                  icon: Icons.park_outlined,
                  label: 'Forest Cover',
                  active: false,
                ),
                _FmpsBottomTab(
                  icon: Icons.directions_walk,
                  label: 'Patrolling',
                  active: true,
                ),
                _FmpsBottomTab(
                  icon: Icons.grid_view_outlined,
                  label: 'Coupes',
                  active: false,
                ),
                _FmpsBottomTab(
                  icon: Icons.menu,
                  label: 'Activities',
                  active: false,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _DarkGisFab extends StatelessWidget {
  const _DarkGisFab({required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        color: const Color(0xFF141E18).withValues(alpha: 0.82),
        shape: BoxShape.circle,
        border: Border.all(
            color: Colors.white.withValues(alpha: 0.35), width: 1),
      ),
      child: Icon(icon, size: 13, color: Colors.white),
    );
  }
}

class _FmpsBottomTab extends StatelessWidget {
  const _FmpsBottomTab({
    required this.icon,
    required this.label,
    required this.active,
  });

  final IconData icon;
  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final tint = active ? const Color(0xFF4ADE80) : Colors.white70;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: active
                ? const Color(0xFF22C55E).withValues(alpha: 0.25)
                : Colors.white.withValues(alpha: 0.1),
            shape: BoxShape.circle,
            border: Border.all(
              color: active
                  ? const Color(0xFF4ADE80)
                  : Colors.white.withValues(alpha: 0.2),
              width: 0.8,
            ),
          ),
          child: Icon(icon, size: 12, color: tint),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            color: tint,
            fontSize: 6.2,
            fontWeight: active ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _IAmStillAliveScreen extends StatelessWidget {
  const _IAmStillAliveScreen({required this.showChatView});
  final bool showChatView;

  static const Color _ivory = Color(0xFFFFFDF7);
  static const Color _sand = Color(0xFFFBF7ED);
  static const Color _navy = Color(0xFF183F69);
  static const Color _gold = Color(0xFF86642B);
  static const Color _champagneLine = Color(0xFFE4D5B8);
  static const Color _olive = Color(0xFF526B39);
  static const Color _oliveBorder = Color(0xFFB6A26A);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [_ivory, _sand, Color(0xFFF3F6EE)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 24),
          // Brand Masthead matching iamstillalive.com
          Container(
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 8),
            decoration: const BoxDecoration(
              color: _ivory,
              border: Border(bottom: BorderSide(color: _champagneLine)),
            ),
            child: Row(
              children: [
                // Soaring Stork sky-blue circular emblem
                Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF38BDF8), Color(0xFF0284C7)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    shape: BoxShape.circle,
                    border: Border.all(color: _gold, width: 1.2),
                  ),
                  child: const Icon(Icons.flutter_dash,
                      color: Colors.white, size: 14),
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'I AM STILL ALIVE®',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: _navy,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.7,
                        ),
                      ),
                      Text(
                        'Soaring Like a Stork®',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: _gold,
                          fontSize: 8,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(
                    color: _ivory,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: _gold.withValues(alpha: 0.7)),
                  ),
                  child: const Icon(Icons.person_outline,
                      size: 11, color: _navy),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(11, 9, 11, 6),
              child: showChatView
                  ? _buildCareChatView()
                  : _buildSanctuaryDashboard(),
            ),
          ),
          // Bottom ivory + champagne-gold navigation bar
          Container(
            padding: const EdgeInsets.symmetric(vertical: 7),
            decoration: const BoxDecoration(
              color: _ivory,
              border: Border(top: BorderSide(color: _champagneLine)),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _MiniNavItem(
                  icon: Icons.home_outlined,
                  label: 'Home',
                  active: true,
                  activeColor: _gold,
                ),
                _MiniNavItem(
                  icon: Icons.chat_bubble_outline,
                  label: 'Messages',
                  active: false,
                ),
                _MiniNavItem(
                  icon: Icons.favorite_outline,
                  label: 'Services',
                  active: false,
                ),
                _MiniNavItem(
                  icon: Icons.person_outline,
                  label: 'Community',
                  active: false,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSanctuaryDashboard() {
    return Column(
      children: [
        // Silver Dome of Hope and Healing™ Sanctuary Banner
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: _ivory,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: _champagneLine),
            boxShadow: [
              BoxShadow(
                color: _navy.withValues(alpha: 0.06),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: const Row(
            children: [
              Icon(Icons.wb_sunny_outlined, color: _gold, size: 18),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Silver Dome of Hope & Healing™',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: _navy,
                        fontSize: 8.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'A sanctuary of peace, compassion and hope.',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: _gold,
                        fontSize: 7,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 9),
        // Care & Community Pathway Tiles
        const _CareTile(
          icon: Icons.chat_bubble_outline,
          title: 'Chat with Care Team',
          subtitle: 'Secure RBAC provider messaging',
        ),
        const SizedBox(height: 7),
        const _CareTile(
          icon: Icons.groups_outlined,
          title: 'Soaring Together™',
          subtitle: 'Survivors, caregivers & support',
        ),
        const SizedBox(height: 7),
        const _CareTile(
          icon: Icons.medical_information_outlined,
          title: 'Your Health. Your Journey.',
          subtitle: 'Care plan, appointments & guides',
        ),
        const Spacer(),
        // Signature Botanical Olive CTA Pill with Gold Border
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: _olive,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _oliveBorder, width: 1),
          ),
          child: const Center(
            child: Text(
              'Explore My Community',
              style: TextStyle(
                color: _ivory,
                fontSize: 9,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCareChatView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          decoration: BoxDecoration(
            color: _ivory,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: _champagneLine),
          ),
          child: const Row(
            children: [
              Icon(Icons.verified_user_outlined, size: 11, color: _olive),
              SizedBox(width: 5),
              Expanded(
                child: Text(
                  'Oncology Care Team · RBAC Active',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: _navy,
                    fontSize: 7.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 9),
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            padding: const EdgeInsets.all(9),
            constraints: const BoxConstraints(maxWidth: 170),
            decoration: BoxDecoration(
              color: _ivory,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _champagneLine),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good morning! How are you feeling today?',
                  style: TextStyle(color: _navy, fontSize: 9),
                ),
                SizedBox(height: 3),
                Text('10:02 AM',
                    style: TextStyle(color: _gold, fontSize: 6.5)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: Container(
            padding: const EdgeInsets.all(9),
            constraints: const BoxConstraints(maxWidth: 170),
            decoration: BoxDecoration(
              color: _olive,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _oliveBorder, width: 0.8),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Feeling stronger today! Thank you for checking in.',
                  style: TextStyle(color: _ivory, fontSize: 9),
                ),
                SizedBox(height: 3),
                Text('10:15 AM ✓✓',
                    style: TextStyle(color: Color(0xFFE4D5B8), fontSize: 6.5)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _DscTokenScreen extends StatelessWidget {
  const _DscTokenScreen();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0F172A), Color(0xFF1E1B4B)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      padding: const EdgeInsets.fromLTRB(14, 30, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.usb, color: Color(0xFF38BDF8), size: 16),
              SizedBox(width: 6),
              Text(
                'DSC Token SDK',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF10B981).withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  color: const Color(0xFF10B981).withValues(alpha: 0.5)),
            ),
            child: const Row(
              children: [
                Icon(Icons.check_circle, color: Color(0xFF34D399), size: 15),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'USB-C Token Connected\nPKCS#11 Slot Active',
                    style: TextStyle(
                        color: Colors.white, fontSize: 9.5, height: 1.3),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('X.509 Certificate',
                    style: TextStyle(color: Color(0xFFA78BFA), fontSize: 8.5)),
                SizedBox(height: 4),
                Text('Class-3 Digital Signature',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700)),
                SizedBox(height: 4),
                Text('Hardware Private Key · PIN Verified',
                    style: TextStyle(color: Colors.white60, fontSize: 8.5)),
              ],
            ),
          ),
          const Spacer(),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF7C3AED), Color(0xFF2563EB)],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(
              child: Text(
                'Sign Document Hash',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GisSurveyScreen extends StatelessWidget {
  const _GisSurveyScreen();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0E1B2A),
      padding: const EdgeInsets.fromLTRB(14, 30, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.public, color: Color(0xFF38BDF8), size: 15),
              SizedBox(width: 6),
              Text(
                'GIS Field Survey',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFF38BDF8).withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'GPS Lock ±2.4m · Offline Queue (3)',
              style: TextStyle(color: Color(0xFF7DD3FC), fontSize: 8.5),
            ),
          ),
          const SizedBox(height: 12),
          ...['01 · Site Coordinates', '02 · Land Classification', '03 · Geotagged Photo']
              .map(
            (item) => Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.check_circle_outline,
                      color: Color(0xFF34D399), size: 13),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style:
                          const TextStyle(color: Colors.white, fontSize: 9.5),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Spacer(),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 9),
            decoration: BoxDecoration(
              color: const Color(0xFF0284C7),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Center(
              child: Text(
                'Save Offline Draft',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CareTile extends StatelessWidget {
  const _CareTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDF7),
        borderRadius: BorderRadius.circular(11),
        border: Border.all(color: const Color(0xFFE4D5B8)),
      ),
      child: Row(
        children: [
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: const Color(0xFFFBF7ED),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFE4D5B8)),
            ),
            child: Icon(icon, size: 14, color: const Color(0xFF86642B)),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF183F69),
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFF243E57),
                    fontSize: 7.2,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, size: 13, color: Color(0xFF86642B)),
        ],
      ),
    );
  }
}

class _MiniNavItem extends StatelessWidget {
  const _MiniNavItem({
    required this.icon,
    required this.label,
    required this.active,
    this.activeColor = const Color(0xFF6D28D9),
  });

  final IconData icon;
  final String label;
  final bool active;
  final Color activeColor;

  @override
  Widget build(BuildContext context) {
    final color = active ? activeColor : const Color(0xFF9CA3AF);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: color),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 7.5,
            fontWeight: active ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _QrCodePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF111827);
    const grid = 9;
    final cell = size.width / grid;
    const pattern = [
      [1, 1, 1, 0, 1, 0, 1, 1, 1],
      [1, 0, 1, 0, 0, 1, 1, 0, 1],
      [1, 1, 1, 0, 1, 0, 1, 1, 1],
      [0, 0, 0, 1, 0, 1, 0, 0, 0],
      [1, 0, 1, 1, 1, 0, 1, 0, 1],
      [0, 1, 0, 0, 1, 1, 0, 1, 0],
      [1, 1, 1, 0, 1, 0, 1, 0, 1],
      [1, 0, 1, 0, 0, 1, 0, 1, 0],
      [1, 1, 1, 0, 1, 1, 1, 0, 1],
    ];
    for (var r = 0; r < grid; r++) {
      for (var c = 0; c < grid; c++) {
        if (pattern[r][c] == 1) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(c * cell + 0.6, r * cell + 0.6, cell - 1.2, cell - 1.2),
              const Radius.circular(1.2),
            ),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ForestMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Deep satellite imagery base matching Gujarat forest canopy
    final bg = Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFF15271A),
          Color(0xFF1F3322),
          Color(0xFF2B281E),
          Color(0xFF122316),
        ],
        stops: [0.0, 0.35, 0.65, 1.0],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, bg);

    // Organic satellite forest & clearing terrain patches
    canvas.drawOval(
      Rect.fromLTWH(
          -size.width * 0.1, size.height * 0.08, size.width * 0.75, size.height * 0.36),
      Paint()..color = const Color(0xFF0E2615).withValues(alpha: 0.7),
    );
    canvas.drawOval(
      Rect.fromLTWH(
          size.width * 0.25, size.height * 0.45, size.width * 0.55, size.height * 0.32),
      Paint()..color = const Color(0xFF4A372B).withValues(alpha: 0.48),
    );
    canvas.drawOval(
      Rect.fromLTWH(
          size.width * 0.42, size.height * 0.15, size.width * 0.58, size.height * 0.35),
      Paint()..color = const Color(0xFF17361E).withValues(alpha: 0.65),
    );

    // Vibrant neon-green GIS forest boundary outlines (like screen 2)
    final boundaryStroke = Paint()
      ..color = const Color(0xFF22C55E).withValues(alpha: 0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeJoin = StrokeJoin.round;

    final forestPoly1 = Path()
      ..moveTo(size.width * 0.14, size.height * 0.32)
      ..lineTo(size.width * 0.36, size.height * 0.25)
      ..lineTo(size.width * 0.64, size.height * 0.28)
      ..lineTo(size.width * 0.76, size.height * 0.44)
      ..lineTo(size.width * 0.58, size.height * 0.56)
      ..lineTo(size.width * 0.42, size.height * 0.52)
      ..lineTo(size.width * 0.24, size.height * 0.62)
      ..lineTo(size.width * 0.10, size.height * 0.48)
      ..close();

    canvas.drawPath(
      forestPoly1,
      Paint()..color = const Color(0xFF22C55E).withValues(alpha: 0.12),
    );
    canvas.drawPath(forestPoly1, boundaryStroke);

    final forestPoly2 = Path()
      ..moveTo(size.width * 0.22, size.height * 0.65)
      ..lineTo(size.width * 0.54, size.height * 0.60)
      ..lineTo(size.width * 0.72, size.height * 0.72)
      ..lineTo(size.width * 0.48, size.height * 0.82)
      ..lineTo(size.width * 0.16, size.height * 0.78)
      ..close();
    canvas.drawPath(forestPoly2, boundaryStroke);

    // Crisp white GPS patrol track polyline (like screen 5)
    final patrolTrack = Path()
      ..moveTo(size.width * 0.46, size.height * 0.34)
      ..lineTo(size.width * 0.44, size.height * 0.43)
      ..lineTo(size.width * 0.50, size.height * 0.51)
      ..lineTo(size.width * 0.45, size.height * 0.60)
      ..lineTo(size.width * 0.40, size.height * 0.69);

    canvas.drawPath(
      patrolTrack,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.92)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    // Green patrol start point
    final startPoint = Offset(size.width * 0.46, size.height * 0.34);
    canvas.drawCircle(startPoint, 4.0, Paint()..color = const Color(0xFF22C55E));
    canvas.drawCircle(
      startPoint,
      4.0,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );

    // Glowing blue live GPS location marker (like screens 3 & 5)
    final gpsPoint = Offset(size.width * 0.40, size.height * 0.69);
    canvas.drawCircle(
      gpsPoint,
      10,
      Paint()..color = const Color(0xFF3B82F6).withValues(alpha: 0.35),
    );
    canvas.drawCircle(gpsPoint, 4.5, Paint()..color = Colors.white);
    canvas.drawCircle(gpsPoint, 2.8, Paint()..color = const Color(0xFF2563EB));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
