import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../auth/presentation/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoScale;
  late final Animation<double> _contentFade;
  late final Animation<double> _logoFade;

  static const Color navy = Color(0xFF080D1C);
  static const Color purple = Color(0xFF7957FF);
  static const Color cyan = Color(0xFF29D9ED);

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4500),
    );

    _logoScale = Tween<double>(
      begin: 0.45,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.55, curve: Curves.easeOutBack),
      ),
    );

    _logoFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.35, curve: Curves.easeIn),
    );

    _contentFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.30, 0.65, curve: Curves.easeIn),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 650),
            pageBuilder: (_, animation, secondaryAnimation) =>
                const LoginScreen(),
            transitionsBuilder: (_, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween<double>(
                    begin: 0.97,
                    end: 1.0,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOut,
                    ),
                  ),
                  child: child,
                ),
              );
            },
          ),
        );
      }
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: navy,
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final progress = _controller.value;

          return Stack(
            fit: StackFit.expand,
            children: [
              // Background gradient.
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment(0, -0.15),
                    radius: 1.15,
                    colors: [
                      Color(0xFF18234A),
                      Color(0xFF0C1229),
                      navy,
                    ],
                  ),
                ),
              ),

              // Lightweight animated particles.
              Positioned.fill(
                child: CustomPaint(
                  painter: _ParticlePainter(progress),
                ),
              ),

              // Ambient light.
              Center(
                child: Container(
                  width: 260,
                  height: 260,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: purple.withOpacity(
                          0.10 + (math.sin(progress * math.pi * 8).abs() * 0.08),
                        ),
                        blurRadius: 100,
                        spreadRadius: 25,
                      ),
                    ],
                  ),
                ),
              ),

              SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      physics: const NeverScrollableScrollPhysics(),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 25,
                              vertical: 24,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // Animated logo.
                                FadeTransition(
                                  opacity: _logoFade,
                                  child: Transform.scale(
                                    scale: _logoScale.value,
                                    child: SizedBox(
                                      width: 240,
                                      height: 240,
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          // Outer ring.
                                          Container(
                                            width: 220,
                                            height: 220,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: purple.withOpacity(0.35),
                                                width: 1,
                                              ),
                                            ),
                                          ),

                                          // Rotating ring.
                                          Transform.rotate(
                                            angle: progress * math.pi * 2,
                                            child: Container(
                                              width: 190,
                                              height: 190,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  color: cyan.withOpacity(0.8),
                                                  width: 2,
                                                ),
                                              ),
                                              child: Align(
                                                alignment: Alignment.topCenter,
                                                child: Container(
                                                  width: 9,
                                                  height: 9,
                                                  decoration: BoxDecoration(
                                                    color: cyan,
                                                    shape: BoxShape.circle,
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: cyan.withOpacity(0.8),
                                                        blurRadius: 12,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),

                                          // Inner rotating ring.
                                          Transform.rotate(
                                            angle: -progress * math.pi * 3,
                                            child: Container(
                                              width: 155,
                                              height: 155,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  color: purple.withOpacity(0.65),
                                                  width: 1.5,
                                                ),
                                              ),
                                            ),
                                          ),

                                          // Main logo.
                                          Container(
                                            width: 120,
                                            height: 120,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              gradient: const LinearGradient(
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                                colors: [
                                                  Color(0xFF8A65FF),
                                                  Color(0xFF315DEB),
                                                  Color(0xFF19CDE0),
                                                ],
                                              ),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: purple.withOpacity(0.5),
                                                  blurRadius: 35,
                                                  spreadRadius: 4,
                                                ),
                                                BoxShadow(
                                                  color: cyan.withOpacity(0.18),
                                                  blurRadius: 55,
                                                  spreadRadius: 8,
                                                ),
                                              ],
                                            ),
                                            child: const Icon(
                                              Icons.hub_rounded,
                                              size: 68,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 20),

                                // Brand identity.
                                FadeTransition(
                                  opacity: _contentFade,
                                  child: Column(
                                    children: [
                                      const Text(
                                        'NEXORA ONE',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 29,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 5,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      const Text(
                                        'EVERYTHING YOU NEED.',
                                        style: TextStyle(
                                          color: cyan,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: 3,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        'ONE INTELLIGENT PLATFORM.',
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.55),
                                          fontSize: 9,
                                          letterSpacing: 2,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(height: 55),

                                // Loading progress.
                                FadeTransition(
                                  opacity: _contentFade,
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text(
                                            'INITIALIZING NEXORA...',
                                            style: TextStyle(
                                              color: Colors.white70,
                                              fontSize: 9,
                                              letterSpacing: 1.5,
                                            ),
                                          ),
                                          Text(
                                            '${(progress * 100).round()}%',
                                            style: const TextStyle(
                                              color: cyan,
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(20),
                                        child: SizedBox(
                                          height: 4,
                                          child: LinearProgressIndicator(
                                            value: progress,
                                            backgroundColor: Colors.white12,
                                            valueColor:
                                                const AlwaysStoppedAnimation(
                                              cyan,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 17),
                                      Text(
                                        'POWERED BY INTELLIGENCE',
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.35),
                                          fontSize: 8,
                                          letterSpacing: 2,
                                        ),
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
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ParticlePainter extends CustomPainter {
  final double progress;

  _ParticlePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 24; i++) {
      final x = ((i * 73.0) % size.width);
      final baseY = ((i * 113.0) % size.height);
      final y = (baseY - progress * (size.height * 0.35) +
              size.height * 1.35) %
          size.height;

      final radius = 1.0 + (i % 3) * 0.45;

      paint.color = (i % 2 == 0
              ? const Color(0xFF29D9ED)
              : const Color(0xFF7957FF))
          .withOpacity(0.15 + (i % 4) * 0.07);

      canvas.drawCircle(
        Offset(x, y),
        radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
