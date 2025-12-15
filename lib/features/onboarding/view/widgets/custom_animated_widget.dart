import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

class CustomAnimatedWidget extends StatelessWidget {
  const CustomAnimatedWidget({
    super.key,
    required this.index,
    required this.delay,
    required this.child,
  });
  final int index;
  final int delay;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (index == 0) {
      return FadeInLeft(
        duration: Duration(milliseconds: delay),
        child: child,
      );
    } else if (index == 1) {
      return FadeInDown(
        delay: Duration(milliseconds: delay),
        child: child,
      );
    }
    else {
      return FadeInRight(
        delay: Duration(milliseconds: delay),
        child: child,
      );
    }
  }
}