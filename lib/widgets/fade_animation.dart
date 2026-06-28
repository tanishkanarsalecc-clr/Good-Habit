import 'package:flutter/material.dart';

class FadeAnimation extends StatefulWidget {

  final Widget child;

  const FadeAnimation({

    super.key,

    required this.child,

  });

  @override
  State<FadeAnimation> createState() =>
      _FadeAnimationState();
}

class _FadeAnimationState
    extends State<FadeAnimation>

    with SingleTickerProviderStateMixin {

  late AnimationController controller;

  late Animation<double> opacity;

  late Animation<Offset> slide;

  @override
  void initState() {

    super.initState();

    controller =
        AnimationController(

          vsync: this,

          duration:
          const Duration(
            milliseconds: 900,
          ),

        );

    opacity =

        Tween<double>(

          begin: 0,

          end: 1,

        ).animate(

          CurvedAnimation(

            parent:
            controller,

            curve:
            Curves.easeOut,

          ),

        );

    slide =

        Tween<Offset>(

          begin:
          const Offset(
            0,
            .06,
          ),

          end:
          Offset.zero,

        ).animate(

          CurvedAnimation(

            parent:
            controller,

            curve:
            Curves.easeOutCubic,

          ),

        );

    controller.forward();
  }

  @override
  void dispose() {

    controller.dispose();

    super.dispose();
  }

  @override
  Widget build(
      BuildContext context) {

    return FadeTransition(

      opacity:
      opacity,

      child:

      SlideTransition(

        position:
        slide,

        child:
        widget.child,

      ),

    );
  }
}