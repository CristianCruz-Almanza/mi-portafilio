import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';

class Hover3DWidget extends StatefulWidget {
  final Widget child;
  final double tiltIntensity;
  final bool showGlare;

  const Hover3DWidget({
    super.key,
    required this.child,
    this.tiltIntensity = 0.015, // Max rotation in radians approx
    this.showGlare = true,
  });

  @override
  State<Hover3DWidget> createState() => _Hover3DWidgetState();
}

class _Hover3DWidgetState extends State<Hover3DWidget> {
  double _xRotation = 0.0;
  double _yRotation = 0.0;
  
  // For glare effect
  double _xGlare = 0.0;
  double _yGlare = 0.0;
  bool _isHovered = false;

  void _onHover(PointerEvent details) {
    if (context.size == null) return;
    
    final width = context.size!.width;
    final height = context.size!.height;
    
    final dx = details.localPosition.dx;
    final dy = details.localPosition.dy;

    // Calculate rotation (-1.0 to 1.0 mapping from center)
    final xPercent = (dx / width) * 2 - 1;
    final yPercent = (dy / height) * 2 - 1;

    setState(() {
      _xRotation = -yPercent * widget.tiltIntensity; // Tilt up/down
      _yRotation = xPercent * widget.tiltIntensity;  // Tilt left/right
      
      // Calculate glare position
      _xGlare = dx / width;
      _yGlare = dy / height;
    });
  }

  void _onEnter(PointerEnterEvent details) {
    setState(() => _isHovered = true);
  }

  void _onExit(PointerEvent details) {
    setState(() {
      _isHovered = false;
      _xRotation = 0.0;
      _yRotation = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: _onEnter,
      onHover: _onHover,
      onExit: _onExit,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150), // Smooth recovery
        curve: Curves.easeOut,
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001) // Perspective
          ..rotateX(_xRotation)
          ..rotateY(_yRotation),
        transformAlignment: FractionalOffset.center,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            widget.child,
            if (widget.showGlare)
              Positioned.fill(
                child: IgnorePointer(
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: _isHovered ? 1.0 : 0.0,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20), // Matches general glass card radius
                        gradient: RadialGradient(
                          center: FractionalOffset(_xGlare, _yGlare),
                          radius: 1.2,
                          colors: [
                            Colors.white.withOpacity(0.15),
                            Colors.transparent,
                          ],
                          stops: const [0.0, 0.5],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
