import 'package:flutter/material.dart';

import '../../core/utils/responsive_helper.dart';

class ResponsiveContent extends StatelessWidget {
  const ResponsiveContent({
    super.key,
    required this.child,
    this.maxWidth = 800,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: ResponsiveHelper.responsivePadding(
            context,
            mobile: 16,
            tablet: 24,
            desktop: 32,
          ),
          child: child,
        ),
      ),
    );
  }
}
