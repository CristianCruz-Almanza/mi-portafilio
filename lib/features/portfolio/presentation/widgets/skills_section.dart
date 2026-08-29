import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'glass_card.dart';
import 'hover_3d.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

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
                  'Habilidades Técnicas',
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
          LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount = isDesktop ? 3 : (constraints.maxWidth > 600 ? 2 : 1);
              return GridView.count(
                crossAxisCount: crossAxisCount,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 24,
                crossAxisSpacing: 24,
                childAspectRatio: 1.2,
                children: const [
                  Hover3DWidget(
                    child: _SkillCategoryCard(
                      title: 'Desarrollo Mobile',
                      skills: [
                        'Flutter (Avanzado)',
                        'BLoC & Riverpod',
                        'Clean Architecture',
                        'MVVM',
                      ],
                      icon: Icons.phone_android,
                    ),
                  ),
                  Hover3DWidget(
                    child: _SkillCategoryCard(
                      title: 'Backend & Cloud',
                      skills: [
                        'AWS (Cognito, SNS, SQS, S3)',
                        'NestJS & Node.js',
                        'PostgreSQL',
                        'Firebase (Functions, Auth)',
                      ],
                      icon: Icons.cloud,
                    ),
                  ),
                  Hover3DWidget(
                    child: _SkillCategoryCard(
                      title: 'IA & DevOps',
                      skills: [
                        'IA Agents (Claude, Antigravity)',
                        'Automatización CI/CD',
                        'Unit Testing',
                        'Golden Testing',
                      ],
                      icon: Icons.smart_toy,
                    ),
                  ),
                ].animate(interval: 200.ms).fade(duration: 600.ms).scale(begin: const Offset(0.9, 0.9), duration: 600.ms),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SkillCategoryCard extends StatelessWidget {
  final String title;
  final List<String> skills;
  final IconData icon;

  const _SkillCategoryCard({
    required this.title,
    required this.skills,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Theme.of(context).primaryColor, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: skills.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        color: Theme.of(context).colorScheme.secondary,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          skills[index],
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            height: 1.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
