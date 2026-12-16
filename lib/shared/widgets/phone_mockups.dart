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
                      const Text(
                        '10:24',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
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
                      const Row(
                        children: [
                          Icon(Icons.signal_cellular_alt,
                              color: Colors.white, size: 9),
                          SizedBox(width: 2),
                          Icon(Icons.wifi, color: Colors.white, size: 9),
                          SizedBox(width: 2),
                          Icon(Icons.battery_full,
                              color: Colors.white, size: 9),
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

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF1F1D48),
      child: Column(
        children: [
          const SizedBox(height: 26),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            child: Row(
              children: [
                Icon(Icons.arrow_back, color: Colors.white70, size: 14),
                Expanded(
                  child: Center(
                    child: Text(
                      'AP DigiVerify',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 14),
              ],
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 4),
              padding: const EdgeInsets.fromLTRB(14, 16, 14, 10),
              decoration: const BoxDecoration(
                color: Color(0xFFF6F7FB),
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDE9FE),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.verified_outlined,
                      color: Color(0xFF6D28D9),
                      size: 22,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    compact
                        ? 'Verify & Authenticate\nCertificates'
                        : 'Verify Certificate',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Color(0xFF111827),
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Scan the QR code on the certificate\nto authenticate and verify.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF6B7280),
                      fontSize: 8.5,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: 96,
                    height: 96,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    child: CustomPaint(painter: _QrCodePainter()),
                  ),
                  const Spacer(),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 9),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6D28D9), Color(0xFF4F46E5)],
                      ),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.qr_code_scanner,
                            color: Colors.white, size: 13),
                        SizedBox(width: 6),
                        Text(
                          'Scan QR Code',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 7),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(9),
                      border: Border.all(color: const Color(0xFFD1D5DB)),
                    ),
                    child: const Center(
                      child: Text(
                        'Enter Verification ID',
                        style: TextStyle(
                          color: Color(0xFF374151),
                          fontSize: 9.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _MiniNavItem(
                          icon: Icons.verified_user,
                          label: 'Verify',
                          active: true,
                          activeColor: Color(0xFF6D28D9)),
                      _MiniNavItem(
                          icon: Icons.history,
                          label: 'History',
                          active: false),
                      _MiniNavItem(
                          icon: Icons.menu, label: 'More', active: false),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Recap4ndcScreen extends StatelessWidget {
  const _Recap4ndcScreen({required this.compact});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF103827),
      child: Column(
        children: [
          const SizedBox(height: 24),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            child: Row(
              children: [
                Icon(Icons.park, color: Color(0xFF4ADE80), size: 15),
                SizedBox(width: 6),
                Text(
                  'RECAP4NDC (FMPS)',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(painter: _ForestMapPainter()),
                ),
                // Right floating map controls
                Positioned(
                  right: 8,
                  top: 10,
                  child: Column(
                    children: [
                      _MapControlButton(icon: Icons.layers_outlined),
                      const SizedBox(height: 6),
                      _MapControlButton(icon: Icons.navigation_outlined),
                      const SizedBox(height: 6),
                      _MapControlButton(icon: Icons.my_location),
                    ],
                  ),
                ),
                // Bottom sheet
                Positioned(
                  left: 6,
                  right: 6,
                  bottom: 6,
                  child: compact
                      ? Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
      child: Row(
        children: [
          const Icon(Icons.forest, color: Color(0xFF16A34A), size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'NDVI Change Detected',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Color(0xFF111827),
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Area: 12.4 ha · Offline',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 8,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
                        )
                      : Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8FAFC),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.park,
                                      color: Color(0xFF15803D), size: 15),
                                  SizedBox(width: 6),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Field Patrol',
                                        style: TextStyle(
                                          color: Color(0xFF111827),
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        '● Offline Mode',
                                        style: TextStyle(
                                          color: Color(0xFF16A34A),
                                          fontSize: 8,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  _PatrolActionTile(
                                      icon: Icons.location_on_outlined,
                                      label: 'New\nSurvey',
                                      tint: Color(0xFF6366F1)),
                                  _PatrolActionTile(
                                      icon: Icons.route_outlined,
                                      label: 'Track\nRoute',
                                      tint: Color(0xFF0EA5E9)),
                                  _PatrolActionTile(
                                      icon: Icons.eco_outlined,
                                      label: 'NDVI\nChange',
                                      tint: Color(0xFF16A34A)),
                                  _PatrolActionTile(
                                      icon: Icons.cloud_sync_outlined,
                                      label: 'Sync\nData',
                                      tint: Color(0xFF2563EB)),
                                ],
                              ),
                            ],
                          ),
                        ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 7),
            color: const Color(0xFF0D2E20),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _MiniNavItem(
                    icon: Icons.home_outlined,
                    label: 'Home',
                    active: true,
                    activeColor: Color(0xFF4ADE80),
                    darkBg: true),
                _MiniNavItem(
                    icon: Icons.map_outlined,
                    label: 'Map',
                    active: false,
                    darkBg: true),
                _MiniNavItem(
                    icon: Icons.assignment_outlined,
                    label: 'Surveys',
                    active: false,
                    darkBg: true),
                _MiniNavItem(
                    icon: Icons.menu,
                    label: 'More',
                    active: false,
                    darkBg: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IAmStillAliveScreen extends StatelessWidget {
  const _IAmStillAliveScreen({required this.showChatView});
  final bool showChatView;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF251E4D),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 26),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Row(
              children: [
                Icon(
                  showChatView ? Icons.arrow_back : Icons.favorite_outline,
                  color: const Color(0xFFC4B5FD),
                  size: 14,
                ),
                const SizedBox(width: 6),
                const Expanded(
                  child: Text(
                    'I Am Still Alive',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const CircleAvatar(
                  radius: 9,
                  backgroundColor: Color(0xFF4C3B8B),
                  child: Icon(Icons.person, size: 11, color: Colors.white),
                ),
              ],
            ),
          ),
          if (!showChatView)
            const Padding(
              padding: EdgeInsets.fromLTRB(14, 6, 14, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hello, John',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'How are you feeling today?',
                    style: TextStyle(color: Colors.white70, fontSize: 9),
                  ),
                ],
              ),
            ),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(12, 14, 12, 8),
              decoration: const BoxDecoration(
                color: Color(0xFFF6F7FB),
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: showChatView
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            constraints: const BoxConstraints(maxWidth: 155),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border:
                                  Border.all(color: const Color(0xFFE5E7EB)),
                            ),
                            child: const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Good morning! How are you feeling today?',
                                  style: TextStyle(
                                      color: Color(0xFF1F2937), fontSize: 9.5),
                                ),
                                SizedBox(height: 4),
                                Text('10:02 AM',
                                    style: TextStyle(
                                        color: Color(0xFF9CA3AF), fontSize: 7)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            constraints: const BoxConstraints(maxWidth: 155),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF7C3AED), Color(0xFF5B21B6)],
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  'Feeling better, thank you! The medication is working well.',
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 9.5),
                                ),
                                SizedBox(height: 4),
                                Text('10:15 AM ✓✓',
                                    style: TextStyle(
                                        color: Colors.white70, fontSize: 7)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        const _CareTile(
                          icon: Icons.chat_bubble_outline,
                          title: 'Chat with Provider',
                          subtitle: 'Message your care team',
                        ),
                        const SizedBox(height: 8),
                        const _CareTile(
                          icon: Icons.calendar_month_outlined,
                          title: 'Appointments',
                          subtitle: 'View and manage visits',
                        ),
                        const SizedBox(height: 8),
                        const _CareTile(
                          icon: Icons.medical_information_outlined,
                          title: 'My Care Plan',
                          subtitle: 'Treatment & recommendations',
                        ),
                        const Spacer(),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _MiniNavItem(
                                icon: Icons.home,
                                label: 'Home',
                                active: true,
                                activeColor: Color(0xFF6D28D9)),
                            _MiniNavItem(
                                icon: Icons.chat_outlined,
                                label: 'Messages',
                                active: false),
                            _MiniNavItem(
                                icon: Icons.assignment_outlined,
                                label: 'Care Plan',
                                active: false),
                            _MiniNavItem(
                                icon: Icons.person_outline,
                                label: 'Profile',
                                active: false),
                          ],
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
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
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: const Color(0xFFEDE9FE),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 15, color: const Color(0xFF6D28D9)),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF111827),
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 7.5,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, size: 14, color: Color(0xFF9CA3AF)),
        ],
      ),
    );
  }
}

class _MapControlButton extends StatelessWidget {
  const _MapControlButton({required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(7),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 4,
          ),
        ],
      ),
      child: Icon(icon, size: 13, color: const Color(0xFF1F2937)),
    );
  }
}

class _PatrolActionTile extends StatelessWidget {
  const _PatrolActionTile({
    required this.icon,
    required this.label,
    required this.tint,
  });

  final IconData icon;
  final String label;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: tint.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 14, color: tint),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Color(0xFF374151),
            fontSize: 7.5,
            fontWeight: FontWeight.w600,
            height: 1.15,
          ),
        ),
      ],
    );
  }
}

class _MiniNavItem extends StatelessWidget {
  const _MiniNavItem({
    required this.icon,
    required this.label,
    required this.active,
    this.activeColor = const Color(0xFF6D28D9),
    this.darkBg = false,
  });

  final IconData icon;
  final String label;
  final bool active;
  final Color activeColor;
  final bool darkBg;

  @override
  Widget build(BuildContext context) {
    final color = active
        ? activeColor
        : (darkBg ? Colors.white60 : const Color(0xFF9CA3AF));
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
    // Rich satellite terrain base
    final bg = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF1B3A1E), Color(0xFF2F4E22), Color(0xFF132D19)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, bg);

    // Subtle terrain contour patches
    final patchPaint = Paint()..color = const Color(0xFF3E6327).withValues(alpha: 0.45);
    canvas.drawOval(
      Rect.fromLTWH(size.width * 0.05, size.height * 0.08, size.width * 0.6, size.height * 0.3),
      patchPaint,
    );
    canvas.drawOval(
      Rect.fromLTWH(size.width * 0.45, size.height * 0.35, size.width * 0.5, size.height * 0.35),
      Paint()..color = const Color(0xFF14351C).withValues(alpha: 0.6),
    );

    // Highlighted NDVI forest boundary polygon
    final polygon = Path()
      ..moveTo(size.width * 0.42, size.height * 0.18)
      ..lineTo(size.width * 0.68, size.height * 0.24)
      ..lineTo(size.width * 0.74, size.height * 0.48)
      ..lineTo(size.width * 0.52, size.height * 0.58)
      ..lineTo(size.width * 0.32, size.height * 0.46)
      ..close();

    canvas.drawPath(
      polygon,
      Paint()..color = const Color(0xFF22C55E).withValues(alpha: 0.35),
    );
    canvas.drawPath(
      polygon,
      Paint()
        ..color = const Color(0xFF4ADE80)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );

    // GPS pin marker in polygon center
    final pinCenter = Offset(size.width * 0.54, size.height * 0.36);
    canvas.drawCircle(
      pinCenter,
      9,
      Paint()..color = const Color(0xFF4ADE80).withValues(alpha: 0.35),
    );
    canvas.drawCircle(pinCenter, 4.5, Paint()..color = Colors.white);
    canvas.drawCircle(pinCenter, 2.2, Paint()..color = const Color(0xFF15803D));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
