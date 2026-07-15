import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/design_system.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;
    final imageSize = math.min(screenWidth * 0.55, screenHeight * 0.3);

    return Scaffold(
      body: SunburstBackground(
        child: Column(
          children: [
            const Spacer(flex: 2),
            // Game Logo / Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                "KAWAII CLASH LUDO",
                textAlign: TextAlign.center,
                style: ShonenTextStyles.headlineXl(color: ShonenColors.primary).copyWith(
                  fontSize: 40,
                  shadows: [
                    const Shadow(
                      color: ShonenColors.mangaBlack,
                      offset: Offset(4, 4),
                      blurRadius: 0,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            const ShonenBadge(
              text: "LEGENDARY EDITION",
              backgroundColor: ShonenColors.tertiary,
            ),
            const Spacer(),
            // Mascot
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: imageSize * 0.9,
                    height: imageSize * 0.9,
                    decoration: BoxDecoration(
                      color: ShonenColors.primary.withOpacity(0.3),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: ShonenColors.primary.withOpacity(0.3),
                          blurRadius: 30,
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                  ),
                  Hero(
                    tag: 'mascot',
                    child: Image.asset(
                      'assets/mascot.png',
                      width: imageSize,
                      height: imageSize,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const SizedBox(),
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            // Menu Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Column(
                children: [
                  ShonenButton(
                    text: "Start Battle!",
                    backgroundColor: ShonenColors.primary,
                    textColor: Colors.white,
                    icon: const Icon(Icons.flash_on, color: Colors.white),
                    onPressed: () {
                      Navigator.pushNamed(context, '/setup');
                    },
                  ),
                  const SizedBox(height: 16),
                  ShonenButton(
                    text: "How to Play",
                    backgroundColor: ShonenColors.secondary,
                    textColor: Colors.white,
                    icon: const Icon(Icons.menu_book, color: Colors.white),
                    onPressed: () {
                      Navigator.pushNamed(context, '/how-to-play');
                    },
                  ),
                  const SizedBox(height: 16),
                  ShonenButton(
                    text: "Settings",
                    backgroundColor: ShonenColors.surfaceContainerHighest,
                    textColor: ShonenColors.mangaBlack,
                    icon: const Icon(Icons.settings, color: ShonenColors.mangaBlack),
                    onPressed: () {
                      Navigator.pushNamed(context, '/settings');
                    },
                  ),
                ],
              ),
            ),
            const Spacer(flex: 2),
            // Shonen Build footer tag
            Padding(
              padding: const EdgeInsets.only(bottom: 24.0),
              child: ShonenContainer(
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Text(
                  "V1.0.4 SHONEN_BUILD",
                  style: ShonenTextStyles.labelBold(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
