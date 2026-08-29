import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';

class AnimatedBackground extends StatefulWidget {
  final ScrollController scrollController;

  const AnimatedBackground({super.key, required this.scrollController});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground> with TickerProviderStateMixin {
  late AnimationController _controller;
  late AnimationController _particleController;
  double _scrollOffset = 0;

  final Random _random = Random();
  late List<_Orb> _orbs;
  late List<_Particle> _particles;

  @override
  void initState() {
    super.initState();
    // Animación de los orbes
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 40),
    )..repeat();

    // Animación de las partículas
    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20), // Ciclo más corto para el movimiento continuo
    )..repeat();

    // Colores más elegantes y sutiles (Deep Ocean / Cosmic)
    final colors = [
      const Color(0xFF1E3A8A), // Deep Blue
      const Color(0xFF4C1D95), // Deep Purple
      const Color(0xFF0D9488), // Teal
      const Color(0xFF312E81), // Indigo oscuro
    ];

    // Generate random orbs
    _orbs = List.generate(4, (index) { // Reducido a 4 orbes para menos saturación visual
      return _Orb(
        color: colors[index % colors.length],
        size: 500.0 + _random.nextDouble() * 300.0, // Orbes más grandes para que se difuminen más
        xOffset: _random.nextDouble() * 2 * pi,
        yOffset: _random.nextDouble() * 2 * pi,
        speedX: 0.1 + _random.nextDouble() * 0.3, // Movimiento más lento
        speedY: 0.1 + _random.nextDouble() * 0.3,
      );
    });

    // Initial dummy particles
    _particles = List.generate(40, (index) {
      return _Particle(
        x: _random.nextDouble(),
        y: _random.nextDouble(),
        speed: 0.05 + _random.nextDouble() * 0.1,
        size: 1.0 + _random.nextDouble() * 2.0,
        opacity: 0.1 + _random.nextDouble() * 0.4, // Partículas mucho más tenues
        sinOffset: _random.nextDouble() * 2 * pi,
      );
    });

    widget.scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    setState(() {
      _scrollOffset = widget.scrollController.offset;
    });
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    _controller.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final parallaxFactor = 0.5;

    return Stack(
      children: [
        // Solid base background (Tono muy oscuro y elegante)
        Container(color: const Color(0xFF020617)), // Slate muy oscuro
        
        // Animated Orbs with ImageFiltered
        Positioned.fill(
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 120, sigmaY: 120), // Desenfoque mucho mayor para que no se vean las esferas
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Stack(
                  children: _orbs.map((orb) {
                    final dx = (size.width / 2) + sin(_controller.value * 2 * pi * orb.speedX + orb.xOffset) * (size.width * 0.6);
                    final baseDy = (size.height / 2) + cos(_controller.value * 2 * pi * orb.speedY + orb.yOffset) * (size.height * 0.6);
                    
                    final dy = baseDy - (_scrollOffset * parallaxFactor);

                    return Positioned(
                      left: dx - (orb.size / 2),
                      top: dy - (orb.size / 2),
                      child: Container(
                        width: orb.size,
                        height: orb.size,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: orb.color.withOpacity(0.4), // Opacidad baja para que sea sutil
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ),
        ),

        // Partículas (Polvo Estelar Estilo Cyberpunk)
        Positioned.fill(
          child: AnimatedBuilder(
            animation: _particleController,
            builder: (context, child) {
              return CustomPaint(
                painter: _ParticlePainter(
                  particles: _particles,
                  progress: _particleController.value,
                  scrollOffset: _scrollOffset,
                ),
              );
            },
          ),
        ),

        // Noise overlay sutil
        Positioned.fill(
          child: Opacity(
            opacity: 0.03, 
            child: Container(
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}

class _Orb {
  final Color color;
  final double size;
  final double xOffset;
  final double yOffset;
  final double speedX;
  final double speedY;

  _Orb({
    required this.color,
    required this.size,
    required this.xOffset,
    required this.yOffset,
    required this.speedX,
    required this.speedY,
  });
}

class _Particle {
  final double x;
  final double y;
  final double speed;
  final double size;
  final double opacity;
  final double sinOffset;

  _Particle({
    required this.x,
    required this.y,
    required this.speed,
    required this.size,
    required this.opacity,
    required this.sinOffset,
  });
}

class _ParticlePainter extends CustomPainter {
  final List<_Particle> particles;
  final double progress;
  final double scrollOffset;

  _ParticlePainter({
    required this.particles,
    required this.progress,
    required this.scrollOffset,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    for (var particle in particles) {
      // Calculate continuous upward motion
      // Progress goes 0 -> 1 over 20 seconds. We multiply by speed to get distance.
      // Particle wraps around when it goes off screen.
      double yPos = (particle.y - (progress * particle.speed * 10)) % 1.0;
      if (yPos < 0) yPos += 1.0;
      
      // Add parallax scroll effect to particles
      double finalY = (yPos * size.height) - (scrollOffset * 0.2);
      
      // Calculate subtle horizontal wobble
      double wobble = sin(progress * 2 * pi + particle.sinOffset) * 20.0;
      double finalX = (particle.x * size.width) + wobble;

      paint.color = Colors.white.withOpacity(particle.opacity);
      
      canvas.drawCircle(Offset(finalX, finalY), particle.size, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ParticlePainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.scrollOffset != scrollOffset;
  }
}
