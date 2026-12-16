import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/project_model.dart';
import '../../../shared/widgets/phone_mockups.dart';

/// Three fanned, angled flagship device mockups matching the Hero artwork
/// (AP DigiVerify left, RECAP4NDC center foreground, I Am Still Alive right).
class HeroPhoneShowcase extends StatelessWidget {
  const HeroPhoneShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 455,
      child: FittedBox(
        fit: BoxFit.contain,
        child: SizedBox(
          width: 560,
          height: 455,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Subtle concentric radar / HUD orbit rings behind the devices
              Positioned(
                child: Container(
                  width: 460,
                  height: 460,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.secondary.withValues(alpha: 0.08),
                      width: 1,
                    ),
                  ),
                ),
              ),
              Positioned(
                child: Container(
                  width: 340,
                  height: 340,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primaryLight.withValues(alpha: 0.14),
                      width: 1,
                    ),
                  ),
                ),
              ),
              // Ambient violet + cyan glow beneath the devices
              Positioned(
                bottom: 24,
                child: Container(
                  width: 440,
                  height: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(200),
                    gradient: RadialGradient(
                      colors: [
                        AppColors.primary.withValues(alpha: 0.45),
                        AppColors.secondary.withValues(alpha: 0.14),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              // Left angled phone — AP DigiVerify
              Positioned(
                left: 14,
                top: 46,
                child: _InteractiveHeroPhone(
                  angle: -0.055,
                  tooltip: 'View AP DigiVerify Case Study',
                  onTap: () => context.go('/projects/ap-digiverify'),
                  child: const PhoneMockup(
                    type: ProjectMockupType.apDigiVerify,
                    width: 184,
                    height: 368,
                  ),
                ),
              ),
              // Right angled phone — I Am Still Alive
              Positioned(
                right: 14,
                top: 46,
                child: _InteractiveHeroPhone(
                  angle: 0.055,
                  tooltip: 'View I Am Still Alive Case Study',
                  onTap: () => context.go('/projects/iam-still-alive'),
                  child: const PhoneMockup(
                    type: ProjectMockupType.iAmStillAlive,
                    width: 184,
                    height: 368,
                  ),
                ),
              ),
              // Center foreground phone — RECAP4NDC (FMPS)
              Positioned(
                top: 12,
                child: _InteractiveHeroPhone(
                  angle: 0,
                  tooltip: 'View RECAP4NDC (FMPS) Case Study',
                  onTap: () => context.go('/projects/recap4ndc'),
                  child: const PhoneMockup(
                    type: ProjectMockupType.recap4ndc,
                    width: 212,
                    height: 424,
                  ),
                ),
              ),
              // Floating HUD telemetry chips
              const Positioned(
                top: 4,
                left: 26,
                child: _HudTag(
                  label: 'QR · BLOCKCHAIN',
                  color: AppColors.primaryLight,
                ),
              ),
              const Positioned(
                top: 4,
                right: 22,
                child: _HudTag(
                  label: 'RBAC · REAL-TIME',
                  color: AppColors.secondary,
                ),
              ),
              const Positioned(
                bottom: 2,
                child: _HudTag(
                  label: 'OFFLINE-FIRST · GIS / NDVI',
                  color: AppColors.emerald,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InteractiveHeroPhone extends StatefulWidget {
  const _InteractiveHeroPhone({
    required this.angle,
    required this.tooltip,
    required this.onTap,
    required this.child,
  });

  final double angle;
  final String tooltip;
  final VoidCallback onTap;
  final Widget child;

  @override
  State<_InteractiveHeroPhone> createState() => _InteractiveHeroPhoneState();
}

class _InteractiveHeroPhoneState extends State<_InteractiveHeroPhone> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: widget.tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            transformAlignment: Alignment.center,
            transform: Matrix4.identity()
              ..translateByDouble(0.0, _hovered ? -10.0 : 0.0, 0.0, 1.0)
              ..rotateZ(widget.angle * (math.pi / 3.1415926)),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

class _HudTag extends StatelessWidget {
  const _HudTag({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.backgroundDeep.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.45)),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.18),
            blurRadius: 12,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontSize: 9.5,
                  color: color,
                  letterSpacing: 0.8,
                ),
          ),
        ],
      ),
    );
  }
}
