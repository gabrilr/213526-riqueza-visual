import 'package:flutter/material.dart';

/// Widget que muestra un fondo animado con gradiente
class AnimatedBackground extends StatefulWidget {
  const AnimatedBackground({super.key});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(
                  const Color(0xFFE3F2FD),
                  const Color(0xFFBBDEFB),
                  _animation.value,
                )!,
                Color.lerp(
                  const Color(0xFFFFFFFF),
                  const Color(0xFFE1F5FE),
                  _animation.value,
                )!,
                Color.lerp(
                  const Color(0xFFE0F7FA),
                  const Color(0xFFB2EBF2),
                  _animation.value,
                )!,
              ],
            ),
          ),
        );
      },
    );
  }
}