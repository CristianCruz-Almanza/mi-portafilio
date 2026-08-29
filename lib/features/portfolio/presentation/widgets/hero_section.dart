
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback? onScrollDown;
  
  const HeroSection({super.key, this.onScrollDown});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isDesktop = screenWidth > 800;
    
    return Container(
      height: screenHeight, // Forzar la altura exacta de la pantalla
      constraints: BoxConstraints(minHeight: 800),
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? screenWidth * 0.15 : 24,
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Background floating 3D Icons
          if (isDesktop) ...[
            _buildFloatingIcon(
              icon: FontAwesomeIcons.flutter,
              color: const Color(0xFF00F0FF),
              left: -50,
              top: screenHeight * 0.2,
              size: 80,
              delay: 0,
            ),
            _buildFloatingIcon(
              icon: FontAwesomeIcons.aws,
              color: const Color(0xFFFF9500),
              left: screenWidth * 0.5,
              top: screenHeight * 0.15,
              size: 60,
              delay: 300,
            ),
            _buildFloatingIcon(
              icon: FontAwesomeIcons.bolt,
              color: const Color(0xFFF91880),
              left: screenWidth * 0.45,
              top: screenHeight * 0.65,
              size: 50,
              delay: 600,
            ),
          ],
          
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // Centrado vertical
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40), // Espacio extra arriba para balancear
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.5)),
                  ),
                  child: Text(
                    'HOLA, MI NOMBRE ES',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).primaryColor,
                      letterSpacing: 2,
                    ),
                  ),
                ).animate().fade(duration: 800.ms).slideY(begin: 0.5, duration: 800.ms),
                const SizedBox(height: 32), // Mayor espaciado
                
                Text(
                  'Cristian Cruz Almanza.',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: isDesktop ? 80 : 48,
                    fontWeight: FontWeight.w900,
                    height: 1.1,
                    shadows: [
                      Shadow(
                        color: const Color(0xFF00F0FF).withOpacity(0.5),
                        blurRadius: 40,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                ).animate().fade(duration: 800.ms, delay: 200.ms).slideY(begin: 0.5, duration: 800.ms, delay: 200.ms),
                const SizedBox(height: 24), // Mayor espaciado
                
                // Animated Typewriter Text
                SizedBox(
                  height: isDesktop ? 80 : 100, 
                  child: DefaultTextStyle(
                    style: Theme.of(context).textTheme.displayMedium!.copyWith(
                      fontSize: isDesktop ? 50 : 32,
                      color: Colors.white70,
                      fontWeight: FontWeight.bold,
                    ),
                    child: AnimatedTextKit(
                      repeatForever: true,
                      pause: const Duration(milliseconds: 1500),
                      animatedTexts: [
                        TypewriterAnimatedText('Desarrollador Flutter.', speed: const Duration(milliseconds: 100)),
                        TypewriterAnimatedText('Full Stack Engineer.', speed: const Duration(milliseconds: 100)),
                        TypewriterAnimatedText('Amante de las animaciones.', speed: const Duration(milliseconds: 100)),
                        TypewriterAnimatedText('Experto en Clean Architecture.', speed: const Duration(milliseconds: 100)),
                      ],
                    ),
                  ),
                ).animate().fade(duration: 800.ms, delay: 400.ms),
                
                const SizedBox(height: 48), // Mayor espaciado
                SizedBox(
                  width: isDesktop ? 600 : double.infinity,
                  child: Text(
                    'Especializado en arquitecturas escalables Cloud, integración IoT y automatización con Agentes de IA. Construyendo soluciones complejas con interfaces que dejan con la boca abierta.',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: isDesktop ? 18 : 16,
                      color: Colors.white60,
                      height: 1.6,
                    ),
                  ),
                ).animate().fade(duration: 800.ms, delay: 600.ms).slideY(begin: 0.5, duration: 800.ms, delay: 600.ms),
                const SizedBox(height: 64), // Gran espaciado antes del botón
                
                // Neon Glowing Button
                _NeonButton(
                  text: 'Descargar CV',
                  onPressed: () {},
                ).animate().fade(duration: 800.ms, delay: 800.ms).scale(duration: 800.ms, delay: 800.ms, curve: Curves.easeOutBack),
              ],
            ),
          ),
          
          // Scroll Down Indicator en la parte inferior
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: GestureDetector(
              onTap: onScrollDown,
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: Column(
                  children: [
                    const Text(
                      'Descubre más',
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 14,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Icon(
                      Icons.keyboard_double_arrow_down_rounded,
                      color: Colors.white54,
                      size: 32,
                    )
                    .animate(onPlay: (controller) => controller.repeat(reverse: true))
                    .moveY(begin: -10, end: 10, duration: 1000.ms, curve: Curves.easeInOut),
                  ],
                ),
              ),
            ).animate().fade(delay: 1500.ms, duration: 1000.ms),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingIcon({
    required IconData icon,
    required Color color,
    required double left,
    required double top,
    required double size,
    required int delay,
  }) {
    return Positioned(
      left: left,
      top: top,
      child: Icon(
        icon,
        size: size,
        color: color.withOpacity(0.3),
      )
      .animate(onPlay: (controller) => controller.repeat())
      .shimmer(duration: 3000.ms, color: Colors.white24)
      .animate(onPlay: (controller) => controller.repeat(reverse: true))
      .moveY(begin: -20, end: 20, duration: 2000.ms, curve: Curves.easeInOutSine, delay: delay.ms)
      .rotate(begin: -0.05, end: 0.05, duration: 3000.ms, curve: Curves.easeInOutSine),
    );
  }
}

class _NeonButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;

  const _NeonButton({required this.text, required this.onPressed});

  @override
  State<_NeonButton> createState() => _NeonButtonState();
}

class _NeonButtonState extends State<_NeonButton> with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedBuilder(
        animation: _pulseController,
        builder: (context, child) {
          final glowOpacity = _isHovered ? 0.8 : 0.3 + (_pulseController.value * 0.3);
          
          return GestureDetector(
            onTap: widget.onPressed,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              decoration: BoxDecoration(
                color: const Color(0xFF00F0FF).withOpacity(_isHovered ? 0.2 : 0.1),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: const Color(0xFF00F0FF).withOpacity(_isHovered ? 1.0 : 0.5),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00F0FF).withOpacity(glowOpacity),
                    blurRadius: _isHovered ? 40 : 20,
                    spreadRadius: _isHovered ? 5 : 0,
                  ),
                ],
              ),
              child: Text(
                widget.text,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
