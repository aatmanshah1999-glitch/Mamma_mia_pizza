import 'package:flutter/material.dart';

class AnimatedClipRect extends StatelessWidget {
  final bool isVisible;
  final Widget child;

  const AnimatedClipRect({
    super.key,
    required this.isVisible,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(
        begin: 0,
        end: isVisible ? 1 : 0,
      ),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      builder: (context, value, child) {
        return ClipRect(
          child: Align(
            alignment: Alignment.topCenter,
            heightFactor: value,
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
