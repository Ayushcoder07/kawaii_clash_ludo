import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/design_system.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({Key? key}) : super(key: key);

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  double _progress = 0.0;
  Timer? _timer;
  String _hintText = "Summoning Dice Masters...";

  final List<String> _hints = [
    "Summoning Dice Masters...",
    "Channelling Spirit Crimson Aura...",
    "Polishing Azure Bolt Shards...",
    "Shuffling Kawaii Mascots...",
    "Charging Thunder Gold Dice...",
    "Preparing the Battleground..."
  ];
  int _hintIndex = 0;

  @override
  void initState() {
    super.initState();
    _startLoading();
  }

  void _startLoading() {
    // Progress counter
    _timer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        if (_progress >= 1.0) {
          _timer?.cancel();
          _navigateHome();
        } else {
          // Increment progress randomly
          _progress += (math.Random().nextInt(6) + 2) / 100;
          if (_progress > 1.0) _progress = 1.0;
          
          // Switch hints at progress milestones
          int index = (_progress * _hints.length).floor().clamp(0, _hints.length - 1);
          if (index != _hintIndex) {
            _hintIndex = index;
            _hintText = _hints[_hintIndex];
          }
        }
      });
    });
  }

  void _navigateHome() {
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;
    final imageSize = math.min(screenWidth * 0.6, screenHeight * 0.35);

    return Scaffold(
      body: SunburstBackground(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            // Hero Character Mascot
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Aura glow
                  Container(
                    width: imageSize * 0.9,
                    height: imageSize * 0.9,
                    decoration: BoxDecoration(
                      color: ShonenColors.primary.withOpacity(0.35),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: ShonenColors.primary.withOpacity(0.35),
                          blurRadius: 40,
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                  ),
                  // Mascot image
                  Hero(
                    tag: 'mascot',
                    child: Image.asset(
                      'assets/mascot.png',
                      width: imageSize,
                      height: imageSize,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const ShonenContainer(
                          width: 200,
                          height: 200,
                          backgroundColor: Colors.white,
                          child: Center(
                            child: Icon(Icons.videogame_asset, size: 64, color: ShonenColors.primary),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Title Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "KAWAII CLASH LUDO",
                textAlign: TextAlign.center,
                style: ShonenTextStyles.headlineXl(color: ShonenColors.primary).copyWith(
                  fontSize: 34,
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
            const SizedBox(height: 12),
            const ShonenBadge(
              text: "LEGENDARY EDITION",
              backgroundColor: ShonenColors.tertiary,
            ),
            const Spacer(),
            // Loading Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: ShonenContainer(
                backgroundColor: Colors.white,
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "LOADING...",
                          style: ShonenTextStyles.labelBold(color: ShonenColors.mangaBlack).copyWith(
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        Text(
                          "${(_progress * 100).toInt()}%",
                          style: ShonenTextStyles.labelBold(color: ShonenColors.primary).copyWith(
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    // Progress bar track
                    Container(
                      height: 20,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: ShonenColors.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(9999),
                        border: Border.all(color: ShonenColors.mangaBlack, width: 2),
                      ),
                      child: Stack(
                        children: [
                          FractionallySizedBox(
                            widthFactor: _progress,
                            child: Container(
                              decoration: BoxDecoration(
                                color: ShonenColors.primary,
                                borderRadius: BorderRadius.circular(9999),
                                border: const Border(
                                  right: BorderSide(color: ShonenColors.mangaBlack, width: 2),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Hint
            Text(
              _hintText.toUpperCase(),
              style: ShonenTextStyles.labelBold(color: ShonenColors.onSurfaceVariant).copyWith(
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 32),
            // Version Info
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: ShonenContainer(
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Text(
                  "V1.0.4 SHONEN_BUILD",
                  style: ShonenTextStyles.labelBold(),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
