import 'dart:ui';
import 'package:flutter/material.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final double blur;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;

  const GlassCard({
    super.key,
    required this.child,
    this.blur = 15.0,
    this.padding,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final defaultRadius = BorderRadius.circular(16);
    
    return ClipRRect(
      borderRadius: borderRadius ?? defaultRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur * 1.5, sigmaY: blur * 1.5), // Aumentamos el blur un 50%
        child: Container(
          padding: padding ?? const EdgeInsets.all(24),
          decoration: BoxDecoration(
            // El fondo ahora es un sutil gradiente esmerilado que deja pasar el color de fondo
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(0.15),
                Colors.white.withOpacity(0.05),
              ],
            ),
            borderRadius: borderRadius ?? defaultRadius,
            border: Border.all(
              color: Colors.white.withOpacity(0.2), // Borde más brillante (simula el borde del cristal)
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}
