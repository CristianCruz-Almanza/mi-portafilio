import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 800;
    
    return Container(
      constraints: const BoxConstraints(minHeight: 400),
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? screenWidth * 0.15 : 24,
        vertical: 80,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Sobre Mí',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontSize: isDesktop ? 32 : 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Container(
                  height: 1,
                  color: Theme.of(context).textTheme.bodyLarge?.color?.withOpacity(0.2),
                ),
              ),
            ],
          ).animate().fade(duration: 600.ms).slideX(begin: -0.2, duration: 600.ms),
          const SizedBox(height: 48),
          Text(
            'Fiel impulsor en la adopción de Vibe Coding y Agentes de IA (Claude, Antigravity) para automatizar el ciclo de desarrollo, acelerando despliegues CI/CD a tiendas y garantizando arquitecturas sólidas.\n\n'
            'Destaco por mi capacidad para resolver problemas técnicos complejos bajo principios de Clean Architecture. Valoro profundamente el trabajo en equipo y la colaboración, disfruto optimizando procesos junto a mis compañeros.\n\n'
            'Mi objetivo es demostrar que, con las herramientas adecuadas, un equipo puede multiplicar su velocidad de entrega sin comprometer la calidad del software.',
            style: Theme.of(context).textTheme.bodyLarge,
          ).animate().fade(duration: 600.ms, delay: 300.ms).slideY(begin: 0.2, duration: 600.ms, delay: 300.ms),
        ],
      ),
    );
  }
}
