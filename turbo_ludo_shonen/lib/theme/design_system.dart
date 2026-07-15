import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ShonenColors {
  static const Color primary = Color(0xFFBB0018); // Spirit Crimson
  static const Color secondary = Color(0xFF0059B9); // Azure Bolt
  static const Color tertiary = Color(0xFF006A35); // Jade Burst
  static const Color quaternary = Color(0xFFFFD600); // Thunder Gold
  static const Color primaryContainer = Color(0xFFE1262C);
  
  static const Color background = Color(0xFFFCF8F9);
  static const Color surface = Color(0xFFFCF8F9);
  static const Color surfaceDim = Color(0xFFDCD9DA);
  static const Color surfaceContainerHighest = Color(0xFFE5E2E3);
  static const Color surfaceContainer = Color(0xFFF0EDEE);
  static const Color surfaceContainerLow = Color(0xFFF6F3F4);
  
  static const Color mangaBlack = Color(0xFF1A1A1B);
  static const Color onSurfaceVariant = Color(0xFF5D3F3D);
  static const Color onPrimary = Colors.white;
  static const Color onSecondary = Colors.white;
  static const Color onTertiary = Colors.white;
  
  // Base player colors
  static Color getPlayerColor(int playerIndex) {
    switch (playerIndex) {
      case 0: return primary;
      case 1: return secondary;
      case 2: return tertiary;
      case 3: return quaternary;
      default: return mangaBlack;
    }
  }

  static String getPlayerName(int playerIndex) {
    switch (playerIndex) {
      case 0: return "PYRO SAMURAI";
      case 1: return "AQUA SHINOBI";
      case 2: return "EARTH MONK";
      case 3: return "WIND NINJA";
      default: return "DICE MASTER";
    }
  }
}

class ShonenTextStyles {
  static TextStyle headlineXl({Color color = ShonenColors.primary}) {
    return GoogleFonts.anybody(
      fontSize: 38,
      fontWeight: FontWeight.w900,
      fontStyle: FontStyle.italic,
      color: color,
    );
  }

  static TextStyle headlineLg({Color color = ShonenColors.mangaBlack}) {
    return GoogleFonts.anybody(
      fontSize: 28,
      fontWeight: FontWeight.w800,
      fontStyle: FontStyle.italic,
      color: color,
    );
  }

  static TextStyle headlineMd({Color color = ShonenColors.mangaBlack}) {
    return GoogleFonts.anybody(
      fontSize: 20,
      fontWeight: FontWeight.w800,
      fontStyle: FontStyle.italic,
      color: color,
    );
  }

  static TextStyle bodyMd({Color color = ShonenColors.mangaBlack}) {
    return GoogleFonts.plusJakartaSans(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  static TextStyle labelBold({Color color = ShonenColors.mangaBlack}) {
    return GoogleFonts.spaceGrotesk(
      fontSize: 13,
      fontWeight: FontWeight.w700,
      color: color,
    );
  }
}

class ShonenContainer extends StatelessWidget {
  final Widget child;
  final Color backgroundColor;
  final double borderWidth;
  final double shadowOffset;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? height;

  const ShonenContainer({
    Key? key,
    required this.child,
    this.backgroundColor = ShonenColors.surface,
    this.borderWidth = 3.0,
    this.shadowOffset = 4.0,
    this.borderRadius = 8.0,
    this.padding,
    this.margin,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: ShonenColors.mangaBlack, width: borderWidth),
        boxShadow: [
          BoxShadow(
            color: ShonenColors.mangaBlack,
            offset: Offset(shadowOffset, shadowOffset),
            blurRadius: 0,
          ),
        ],
      ),
      child: child,
    );
  }
}

class ShonenButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color textColor;
  final double height;
  final Widget? icon;

  const ShonenButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.backgroundColor = ShonenColors.primary,
    this.textColor = Colors.white,
    this.height = 54.0,
    this.icon,
  }) : super(key: key);

  @override
  State<ShonenButton> createState() => _ShonenButtonState();
}

class _ShonenButtonState extends State<ShonenButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onPressed();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: Transform.translate(
        offset: Offset(0, _isPressed ? 2.0 : 0.0),
        child: ShonenContainer(
          backgroundColor: widget.backgroundColor,
          shadowOffset: _isPressed ? 2.0 : 4.0,
          borderRadius: 8.0,
          height: widget.height,
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (widget.icon != null) ...[
                  widget.icon!,
                  const SizedBox(width: 8),
                ],
                Text(
                  widget.text.toUpperCase(),
                  style: ShonenTextStyles.headlineMd(color: widget.textColor).copyWith(
                    shadows: [
                      const Shadow(
                        color: ShonenColors.mangaBlack,
                        offset: Offset(1, 1),
                        blurRadius: 0,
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
  }
}

class ShonenBadge extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;

  const ShonenBadge({
    Key? key,
    required this.text,
    this.backgroundColor = ShonenColors.tertiary,
    this.textColor = Colors.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(9999),
        border: Border.all(color: ShonenColors.mangaBlack, width: 2),
        boxShadow: const [
          BoxShadow(
            color: ShonenColors.mangaBlack,
            offset: Offset(2, 2),
            blurRadius: 0,
          ),
        ],
      ),
      child: Text(
        text.toUpperCase(),
        style: ShonenTextStyles.labelBold(color: textColor),
      ),
    );
  }
}

class SunburstBackground extends StatefulWidget {
  final Widget child;
  final Color baseColor;

  const SunburstBackground({
    Key? key,
    required this.child,
    this.baseColor = ShonenColors.primaryContainer,
  }) : super(key: key);

  @override
  State<SunburstBackground> createState() => _SunburstBackgroundState();
}

class _SunburstBackgroundState extends State<SunburstBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Base color
        Container(color: widget.baseColor),
        // Rotating Sunburst
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.rotate(
              angle: _controller.value * 2 * math.pi,
              child: CustomPaint(
                painter: SunburstPainter(),
                size: Size.infinite,
              ),
            );
          },
        ),
        // Halftone dots overlay
        CustomPaint(
          painter: HalftonePainter(),
          size: Size.infinite,
        ),
        // Speed lines overlay
        CustomPaint(
          painter: SpeedLinesPainter(),
          size: Size.infinite,
        ),
        // Content
        SafeArea(child: widget.child),
      ],
    );
  }
}

class SunburstPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.max(size.width, size.height) * 1.5;
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.35)
      ..style = PaintingStyle.fill;

    const numStripes = 18;
    const stripeAngle = (2 * math.pi) / numStripes;

    for (int i = 0; i < numStripes; i += 2) {
      final startAngle = i * stripeAngle;
      final sweepAngle = stripeAngle;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        true,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class HalftonePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = ShonenColors.mangaBlack.withOpacity(0.08)
      ..style = PaintingStyle.fill;

    const dotSpacing = 8.0;
    const dotRadius = 1.0;

    for (double x = 0; x < size.width; x += dotSpacing) {
      for (double y = 0; y < size.height; y += dotSpacing) {
        canvas.drawCircle(Offset(x, y), dotRadius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SpeedLinesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = ShonenColors.primary.withOpacity(0.05)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    const lineSpacing = 40.0;
    for (double x = 0; x < size.width; x += lineSpacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
