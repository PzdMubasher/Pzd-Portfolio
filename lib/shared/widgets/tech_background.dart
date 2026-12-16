import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Subtle engineering blueprint grid + dot matrix backdrop for a high-tech aesthetic.
class TechGridBackground extends StatelessWidget {
  const TechGridBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        painter: _TechGridPainter(),
        size: Size.infinite,
      ),
    );
  }
}

class _TechGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const step = 44.0;

    final linePaint = Paint()
      ..color = AppColors.primaryLight.withValues(alpha: 0.045)
      ..strokeWidth = 1.0;

    final dotPaint = Paint()
      ..color = AppColors.secondary.withValues(alpha: 0.10);

    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), linePaint);
    }
    for (double y = 0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), linePaint);
    }

    // Subtle glowing intersection nodes every 2 grid cells
    for (double x = 0; x <= size.width; x += step * 2) {
      for (double y = 0; y <= size.height; y += step * 2) {
        canvas.drawCircle(Offset(x, y), 1.4, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Animated pulsing live-status dot used for system status & online indicators.
class PulsingStatusDot extends StatefulWidget {
  const PulsingStatusDot({
    super.key,
    this.color = AppColors.emerald,
    this.size = 8,
  });

  final Color color;
  final double size;

  @override
  State<PulsingStatusDot> createState() => _PulsingStatusDotState();
}

class _PulsingStatusDotState extends State<PulsingStatusDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final glow = 0.25 + (_controller.value * 0.45);
        return Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            color: widget.color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: widget.color.withValues(alpha: glow),
                blurRadius: 6 + (_controller.value * 5),
                spreadRadius: 1 + (_controller.value * 1.5),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Compact developer terminal snippet bar showing core engineering stack.
class TechTerminalBar extends StatefulWidget {
  const TechTerminalBar({super.key});

  @override
  State<TechTerminalBar> createState() => _TechTerminalBarState();
}

class _TechTerminalBarState extends State<TechTerminalBar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _cursorController;

  @override
  void initState() {
    super.initState();
    _cursorController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _cursorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final monoStyle = Theme.of(context).textTheme.labelSmall?.copyWith(
          fontSize: 11.5,
          letterSpacing: 0.3,
          color: AppColors.textSecondary,
        );

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 540),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: AppColors.backgroundDeep.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.borderHighlight.withValues(alpha: 0.7),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _dot(const Color(0xFFFF5F56)),
              const SizedBox(width: 6),
              _dot(const Color(0xFFFFBD2E)),
              const SizedBox(width: 6),
              _dot(const Color(0xFF27C93F)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'peerzada@mobile-arch:~',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: monoStyle?.copyWith(
                    fontSize: 10.5,
                    color: AppColors.textMuted,
                  ),
                ),
              ),
              Text(
                'FLUTTER 3.x',
                style: monoStyle?.copyWith(
                  fontSize: 10,
                  color: AppColors.secondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 4,
            runSpacing: 4,
            children: [
              Text(
                r'$',
                style: monoStyle?.copyWith(
                  color: AppColors.emerald,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'build --arch=mvvm --offline-first --targets=android,ios,web',
                style: monoStyle?.copyWith(
                  color: AppColors.textPrimary.withValues(alpha: 0.9),
                ),
              ),
              FadeTransition(
                opacity: _cursorController,
                child: Container(
                  width: 7,
                  height: 13,
                  color: AppColors.secondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _dot(Color color) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
