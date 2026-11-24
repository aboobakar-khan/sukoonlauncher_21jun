import 'package:flutter/material.dart';

import '../utils/motion.dart';

/// Inward swipe from the trailing edge returns to the Islamic dashboard.
/// The hit region and gesture direction mirror together for Arabic.
class EdgeSwipeWrapper extends StatelessWidget {
  final Widget child;
  final VoidCallback? onSwipeRight;

  const EdgeSwipeWrapper({super.key, required this.child, this.onSwipeRight});

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return Stack(
      children: [
        // Main content
        child,

        // Trailing edge swipe detector
        PositionedDirectional(
          end: 0,
          top: 0,
          bottom: 0,
          width: 50, // Wider edge for easier swipe
          child: GestureDetector(
            onHorizontalDragEnd: (details) {
              final velocity = details.primaryVelocity ?? 0;
              final triggered = isRtl
                  ? velocity > SwipeTuning.quickVelocity
                  : velocity < -SwipeTuning.quickVelocity;
              if (triggered) {
                // Fast inward swipe from trailing edge
                if (onSwipeRight != null) {
                  GestureHaptics.swipeCommit();
                  onSwipeRight!();
                }
              }
            },
            behavior: HitTestBehavior.translucent,
            child: Container(color: Colors.transparent),
          ),
        ),
      ],
    );
  }
}
