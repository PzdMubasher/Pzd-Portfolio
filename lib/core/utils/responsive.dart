import 'package:flutter/widgets.dart';
import '../constants/app_constants.dart';

/// Responsive layout helpers for mobile, tablet, and desktop breakpoints.
class Responsive {
  Responsive._();

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < AppConstants.mobileBreakpoint;

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= AppConstants.mobileBreakpoint &&
        width < AppConstants.tabletBreakpoint;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= AppConstants.tabletBreakpoint;

  static double horizontalPadding(BuildContext context) =>
      isMobile(context)
          ? AppConstants.horizontalPaddingMobile
          : AppConstants.horizontalPaddingDesktop;

  static double sectionSpacing(BuildContext context) =>
      isMobile(context)
          ? AppConstants.sectionVerticalMobile
          : AppConstants.sectionVerticalDesktop;
}

/// Centers content with a maximum width and responsive horizontal padding.
class MaxWidthContainer extends StatelessWidget {
  const MaxWidthContainer({
    super.key,
    required this.child,
    this.maxWidth = AppConstants.maxContentWidth,
    this.padding,
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final horizontal = Responsive.horizontalPadding(context);
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: padding ?? EdgeInsets.symmetric(horizontal: horizontal),
          child: child,
        ),
      ),
    );
  }
}
