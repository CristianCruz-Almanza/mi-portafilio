import 'package:flutter/material.dart';
import '../widgets/animated_background.dart';
import '../widgets/hero_section.dart';
import '../widgets/about_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/contact_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void _scrollTo(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 800;

    return Scaffold(
      backgroundColor: Colors.transparent, // Background handled by AnimatedBackground
      extendBodyBehindAppBar: true, // Let the background flow behind the AppBar
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Theme.of(context).scaffoldBackgroundColor.withOpacity(0.8),
                Colors.transparent,
              ],
            ),
          ),
        ),
        title: Text(
          '<Cristian/>',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 20),
        ),
        actions: isDesktop
            ? [
                _NavBarItem(title: 'Inicio', onTap: () => _scrollTo(_heroKey)),
                _NavBarItem(title: 'Sobre Mí', onTap: () => _scrollTo(_aboutKey)),
                _NavBarItem(title: 'Habilidades', onTap: () => _scrollTo(_skillsKey)),
                _NavBarItem(title: 'Proyectos', onTap: () => _scrollTo(_projectsKey)),
                _NavBarItem(title: 'Contacto', onTap: () => _scrollTo(_contactKey)),
                const SizedBox(width: 32),
              ]
            : null,
      ),
      drawer: !isDesktop
          ? Drawer(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor.withOpacity(0.95),
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const SizedBox(height: 48),
                  _NavBarItem(
                    title: 'Inicio',
                    onTap: () {
                      Navigator.pop(context);
                      _scrollTo(_heroKey);
                    },
                  ),
                  _NavBarItem(
                    title: 'Sobre Mí',
                    onTap: () {
                      Navigator.pop(context);
                      _scrollTo(_aboutKey);
                    },
                  ),
                  _NavBarItem(
                    title: 'Habilidades',
                    onTap: () {
                      Navigator.pop(context);
                      _scrollTo(_skillsKey);
                    },
                  ),
                  _NavBarItem(
                    title: 'Proyectos',
                    onTap: () {
                      Navigator.pop(context);
                      _scrollTo(_projectsKey);
                    },
                  ),
                  _NavBarItem(
                    title: 'Contacto',
                    onTap: () {
                      Navigator.pop(context);
                      _scrollTo(_contactKey);
                    },
                  ),
                ],
              ),
            )
          : null,
      body: Stack(
        children: [
          Positioned.fill(
            child: AnimatedBackground(scrollController: _scrollController),
          ),
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                Container(
                  key: _heroKey, 
                  child: HeroSection(
                    onScrollDown: () => _scrollTo(_aboutKey),
                  ),
                ),
                Container(key: _aboutKey, child: const AboutSection()),
                Container(key: _skillsKey, child: const SkillsSection()),
                Container(key: _projectsKey, child: const ProjectsSection()),
                Container(key: _contactKey, child: const ContactSection()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _NavBarItem({required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Text(
          title,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
      ),
    );
  }
}
