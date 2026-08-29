import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'glass_card.dart';
import 'hover_3d.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 800;
    
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? screenWidth * 0.15 : 24,
        vertical: 80,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: Text(
                  'Casos de Estudio & Experiencia',
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    fontSize: isDesktop ? 32 : 24,
                    shadows: [
                      Shadow(
                        color: Theme.of(context).primaryColor.withOpacity(0.5),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Container(
                  height: 1,
                  color: Colors.white.withOpacity(0.1),
                ),
              ),
            ],
          ).animate().fade(duration: 600.ms).slideX(begin: -0.2, duration: 600.ms),
          const SizedBox(height: 48),
          
          // CoralUnity / Mobile App Demo (Turzi Screenshots)
          Hover3DWidget(
            child: _ProjectCard(
              company: 'CoralUnity (Uruguay)',
              title: 'Turzi - Aplicación Móvil IoT & Domótica',
              description: 'Turzi es una aplicación móvil IoT que utiliza protocolos MQTT y SIP VoIP para controlar dispositivos del hogar, edificios inteligentes y comunidades. Además, incluye un sistema completo para la gestión de usuarios, accesos y seguridad, todo respaldado por una infraestructura escalable en AWS.',
              architecture: 'Flutter -> MQTT / SIP VoIP -> AWS -> IA Agents',
              tags: ['Flutter', 'IoT / Domótica', 'AWS', 'MQTT', 'SIP VoIP'],
              isReverse: false,
              isMobileMockup: true,
              imageUrls: [
                'assets/turzi_01.jpeg',
                'assets/turzi_02.jpeg',
                'assets/turzi_03.jpeg',
                'assets/turzi_04.jpeg',
                'assets/turzi_05.jpeg',
                'assets/turzi_06.jpeg',
                'assets/turzi_07.jpeg',
                'assets/turzi_08.jpeg',
                'assets/turzi_09.jpeg',
                'assets/turzi_10.jpeg',
                'assets/turzi_11.jpeg',
                'assets/turzi_12.jpeg',
                'assets/turzi_13.jpeg',
                'assets/turzi_14.jpeg',
              ],
            ),
          ).animate().fade(duration: 600.ms, delay: 200.ms).slideY(begin: 0.2, duration: 600.ms),
          const SizedBox(height: 80),
          
          // Develoop / Turzi App Demo
          Hover3DWidget(
            child: _ProjectCard(
              company: 'Develoop & VMAD (España)',
              title: 'Turzi - Reservas y Alta Transaccionalidad',
              description: 'Creación de aplicaciones para gestión de reservas y plataformas de alta transaccionalidad con gran enfoque en UI/UX. Participé en la refactorización profunda para mejorar el rendimiento e implementé gestión de estado compleja.',
              architecture: 'Flutter (Clean Architecture, BLoC/Riverpod) -> REST APIs',
              tags: ['Flutter', 'UI/UX', 'Refactorización', 'Clean Arch'],
              isReverse: true,
              isMobileMockup: true,
              imageUrls: const [],
            ),
          ).animate().fade(duration: 600.ms, delay: 200.ms).slideY(begin: 0.2, duration: 600.ms),
          const SizedBox(height: 80),

          // Turzi Web Admin Demo
          Hover3DWidget(
            child: _ProjectCard(
              company: 'Turzi Admin Panel',
              title: 'Panel Web de Gestión y Comunidades',
              description: 'Panel de administración web responsivo para gestionar usuarios, reservas y el apartado de confort (HVAC/Luces) de los espacios.',
              architecture: 'Flutter Web -> Provider/Riverpod -> Firebase / Node.js',
              tags: ['Flutter Web', 'Dashboard', 'Admin', 'Responsive'],
              isReverse: false,
              isMobileMockup: false,
              imageUrls: const [],
            ),
          ).animate().fade(duration: 600.ms, delay: 200.ms).slideY(begin: 0.2, duration: 600.ms),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final String company;
  final String title;
  final String description;
  final String architecture;
  final List<String> tags;
  final bool isReverse;
  final bool isMobileMockup;
  final List<String> imageUrls;

  const _ProjectCard({
    required this.company,
    required this.title,
    required this.description,
    required this.architecture,
    required this.tags,
    this.isReverse = false,
    this.isMobileMockup = false,
    required this.imageUrls,
  });

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (widget.imageUrls.isNotEmpty) {
      _timer = Timer.periodic(const Duration(seconds: 4), (Timer timer) {
        if (_pageController.hasClients) {
          int nextPage = _currentPage + 1;
          if (nextPage >= widget.imageUrls.length) {
            nextPage = 0;
            _pageController.jumpToPage(0);
            _currentPage = 0;
          } else {
            _pageController.animateToPage(
              nextPage,
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeInOutCubic,
            );
          }
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 900;

    Widget contentColumn = Column(
      crossAxisAlignment: isDesktop 
          ? (widget.isReverse ? CrossAxisAlignment.end : CrossAxisAlignment.start)
          : CrossAxisAlignment.start,
      children: [
        Text(
          widget.company,
          style: Theme.of(context).textTheme.labelLarge,
        ).animate().fade(duration: 600.ms).slideX(begin: widget.isReverse ? 0.2 : -0.2),
        const SizedBox(height: 8),
        Text(
          widget.title,
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
            fontSize: 24,
            color: Colors.white,
          ),
          textAlign: isDesktop && widget.isReverse ? TextAlign.right : TextAlign.left,
        ).animate().fade(duration: 600.ms, delay: 100.ms).slideX(begin: widget.isReverse ? 0.2 : -0.2),
        const SizedBox(height: 24),
        GlassCard(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.description,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              Text(
                'Arquitectura / Stack:',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.architecture,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontStyle: FontStyle.italic,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ).animate().fade(duration: 600.ms, delay: 200.ms).scale(begin: const Offset(0.95, 0.95), curve: Curves.easeOutBack),
        const SizedBox(height: 24),
        Wrap(
          spacing: 16,
          runSpacing: 8,
          alignment: isDesktop && widget.isReverse ? WrapAlignment.end : WrapAlignment.start,
          children: widget.tags.asMap().entries.map((entry) {
            int idx = entry.key;
            String tag = entry.value;
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Theme.of(context).primaryColor.withOpacity(0.3)),
              ),
              child: Text(
                tag,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.white,
                  fontSize: 12,
                ),
              ),
            ).animate().fade(duration: 400.ms, delay: (300 + (idx * 100)).ms).slideY(begin: 0.5, curve: Curves.easeOutBack);
          }).toList(),
        ),
      ],
    );

    Widget carousel = widget.imageUrls.isEmpty
        ? Center(
            child: Icon(
              Icons.image_outlined,
              size: 64,
              color: Colors.white.withOpacity(0.2),
            ),
          )
        : Stack(
            children: [
              // Carrusel clásico con PageView
              Positioned.fill(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemCount: widget.imageUrls.length,
                  itemBuilder: (context, index) {
                    return Image.asset(
                      widget.imageUrls[index],
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    );
                  },
                ),
              ),
              // Indicators
              Positioned(
                bottom: widget.isMobileMockup ? 24 : 16,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    widget.imageUrls.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeOutCubic,
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      width: _currentPage == index ? 20 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: _currentPage == index
                            ? Theme.of(context).primaryColor
                            : Colors.white.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(4),
                        boxShadow: _currentPage == index 
                            ? [
                                BoxShadow(
                                  color: Theme.of(context).primaryColor.withOpacity(0.5),
                                  blurRadius: 8,
                                )
                              ] 
                            : null,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );

    Widget imageSection;

    if (widget.isMobileMockup) {
      // iPhone Mockup Frame
      imageSection = Center(
        child: Container(
          width: 260,
          height: 520,
          padding: const EdgeInsets.all(4), // Bezel interno
          decoration: BoxDecoration(
            color: Colors.black, // Color del marco/bezel
            borderRadius: BorderRadius.circular(40),
            border: Border.all(color: Colors.grey.shade900, width: 6),
            boxShadow: [
              BoxShadow(
                color: Theme.of(context).primaryColor.withOpacity(0.3),
                blurRadius: 50,
                spreadRadius: -10,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Stack(
            children: [
              // Pantalla
              ClipRRect(
                borderRadius: BorderRadius.circular(34), // Radio interno un poco menor
                child: carousel,
              ),
              // Dynamic Island
              Align(
                alignment: Alignment.topCenter,
                child: Container(
                  margin: const EdgeInsets.only(top: 6),
                  width: 70, // Un poco más pequeña
                  height: 20,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      // Standard Glass Card
      imageSection = GlassCard(
        padding: EdgeInsets.zero,
        child: Container(
          height: 350,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.black12,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: carousel,
          ),
        ),
      );
    }

    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (!widget.isReverse) Expanded(flex: 5, child: imageSection),
          if (!widget.isReverse) const SizedBox(width: 48),
          Expanded(flex: 7, child: contentColumn),
          if (widget.isReverse) const SizedBox(width: 48),
          if (widget.isReverse) Expanded(flex: 5, child: imageSection),
        ],
      );
    } else {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          imageSection,
          const SizedBox(height: 48),
          contentColumn,
        ],
      );
    }
  }
}
