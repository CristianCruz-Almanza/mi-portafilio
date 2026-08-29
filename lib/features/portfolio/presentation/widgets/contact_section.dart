import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 24),
      child: Column(
        children: [
          Text(
            '¿Qué sigue?',
            style: Theme.of(context).textTheme.labelLarge,
          ).animate().fade(duration: 600.ms).slideY(begin: 0.2, duration: 600.ms),
          const SizedBox(height: 16),
          Text(
            'Ponte en Contacto',
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
              fontSize: 48,
            ),
            textAlign: TextAlign.center,
          ).animate().fade(duration: 600.ms, delay: 200.ms).slideY(begin: 0.2, duration: 600.ms, delay: 200.ms),
          const SizedBox(height: 24),
          SizedBox(
            width: 600,
            child: Text(
              'Actualmente estoy abierto a nuevas oportunidades a tiempo completo y colaboraciones desafiantes. '
              'Ya sea que tengas una propuesta, una duda técnica o simplemente quieras saludar, ¡mi bandeja de entrada siempre está abierta!',
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ).animate().fade(duration: 600.ms, delay: 400.ms).slideY(begin: 0.2, duration: 600.ms, delay: 400.ms),
          const SizedBox(height: 48),
          
          // Contact Info Row
          Wrap(
            spacing: 32,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: [
              _ContactInfoItem(
                icon: Icons.email_outlined,
                text: 'cristianjosecruzalmanza1998@gmail.com',
                onTap: () => _launchUrl('mailto:cristianjosecruzalmanza1998@gmail.com'),
              ),
              _ContactInfoItem(
                icon: Icons.phone_android_outlined,
                text: '+591 79719490',
                onTap: () => _launchUrl('tel:+59179719490'),
              ),
              const _ContactInfoItem(
                icon: Icons.location_on_outlined,
                text: 'Cochabamba, Bolivia',
              ),
            ],
          ).animate().fade(duration: 600.ms, delay: 600.ms),
          
          const SizedBox(height: 64),
          OutlinedButton(
            onPressed: () => _launchUrl('mailto:cristianjosecruzalmanza1998@gmail.com'),
            child: const Text('Di Hola'),
          ).animate().fade(duration: 600.ms, delay: 800.ms).scale(duration: 600.ms, delay: 800.ms),
          
          const SizedBox(height: 100),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.code), // Replace with GitHub Icon from font_awesome
                tooltip: 'GitHub',
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
              const SizedBox(width: 16),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.work), // Replace with LinkedIn Icon from font_awesome
                tooltip: 'LinkedIn',
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ],
          ).animate().fade(duration: 600.ms, delay: 1000.ms),
          const SizedBox(height: 24),
          Text(
            'Diseñado & Construido por Cristian Cruz Almanza\ncon Flutter Web',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontSize: 12,
              color: Theme.of(context).textTheme.bodyMedium?.color,
            ),
            textAlign: TextAlign.center,
          ).animate().fade(duration: 600.ms, delay: 1200.ms),
        ],
      ),
    );
  }
}

class _ContactInfoItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback? onTap;

  const _ContactInfoItem({
    required this.icon,
    required this.text,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Theme.of(context).primaryColor, size: 20),
            const SizedBox(width: 12),
            Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: onTap != null ? Colors.white : Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
