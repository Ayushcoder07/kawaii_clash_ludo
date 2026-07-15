import 'package:flutter/material.dart';
import '../theme/design_system.dart';

class HowToPlayPage extends StatelessWidget {
  const HowToPlayPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ShonenColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: ShonenColors.mangaBlack),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "HOW TO PLAY",
          style: ShonenTextStyles.headlineLg(),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: Container(
            color: ShonenColors.mangaBlack,
            height: 4,
          ),
        ),
      ),
      body: CustomPaint(
        painter: HalftonePainter(),
        child: ListView(
          padding: const EdgeInsets.all(20.0),
          children: [
            // Top Manga card with a nice image or graphic placeholder
            ShonenContainer(
              backgroundColor: Colors.white,
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Container(
                    height: 150,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: ShonenColors.primaryContainer,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: ShonenColors.mangaBlack, width: 2),
                      image: const DecorationImage(
                        image: AssetImage(
                          'assets/mascot.png',
                        ),
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        color: ShonenColors.primary,
                        child: Text(
                          "LEGENDARY BATTLE",
                          style: ShonenTextStyles.labelBold(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "MASTER THE BOARD!",
                    style: ShonenTextStyles.headlineMd(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Card 1: Starting
            _buildRuleCard(
              category: "STARTING",
              categoryColor: ShonenColors.primary,
              title: "SUMMON YOUR TOKENS",
              description: "Players take turns rolling the die. You must roll a 6 to move a token from your base to the starting square.",
              icon: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: ShonenColors.secondary,
                  shape: BoxShape.circle,
                  border: Border.all(color: ShonenColors.mangaBlack, width: 2),
                ),
                child: const Center(
                  child: Icon(Icons.casino, color: Colors.white, size: 28),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Card 2: Movement
            _buildRuleCard(
              category: "MOVEMENT",
              categoryColor: ShonenColors.secondary,
              title: "BLAZE A TRAIL",
              description: "Move tokens clockwise based on your roll. PRO TIP: Rolling a 6 grants an immediate EXTRA TURN!",
              icon: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: ShonenColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: ShonenColors.mangaBlack, width: 2),
                ),
                child: const Center(
                  child: Icon(Icons.directions_run, color: Colors.white, size: 28),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Card 3: Capturing
            _buildRuleCard(
              category: "CAPTURING",
              categoryColor: ShonenColors.mangaBlack,
              title: "KO THE OPPOSITION",
              description: "Land exactly on an opponent's token to SHATTER their progress! They go straight back to their base.",
              icon: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: ShonenColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: ShonenColors.mangaBlack, width: 2),
                ),
                child: const Center(
                  child: Icon(Icons.flash_on, color: Colors.white, size: 28),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Card 4: Safe Squares
            _buildRuleCard(
              category: "SAFE SQUARES",
              categoryColor: ShonenColors.tertiary,
              title: "UNTOUCHABLE DEFENSE",
              description: "Squares marked with the STAR symbol are sanctuary zones. Tokens here cannot be captured by anyone!",
              icon: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: ShonenColors.tertiary,
                  shape: BoxShape.circle,
                  border: Border.all(color: ShonenColors.mangaBlack, width: 2),
                ),
                child: const Center(
                  child: Icon(Icons.star, color: Colors.white, size: 28),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Card 5: Winning
            _buildRuleCard(
              category: "WINNING",
              categoryColor: ShonenColors.primary,
              title: "THE CHAMPION'S THRONE",
              description: "Maneuver ALL FOUR of your tokens into the home center. Be the first to do it to claim ultimate victory!",
              icon: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFE91E63), // Pink
                  shape: BoxShape.circle,
                  border: Border.all(color: ShonenColors.mangaBlack, width: 2),
                ),
                child: const Center(
                  child: Icon(Icons.emoji_events, color: Colors.white, size: 28),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildRuleCard({
    required String category,
    required Color categoryColor,
    required String title,
    required String description,
    required Widget icon,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        ShonenContainer(
          backgroundColor: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              icon,
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: ShonenTextStyles.headlineMd(),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      style: ShonenTextStyles.bodyMd(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Overlapping label ribbon
        Positioned(
          top: -12,
          left: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: categoryColor,
              border: Border.all(color: ShonenColors.mangaBlack, width: 2),
            ),
            child: Text(
              category,
              style: ShonenTextStyles.labelBold(color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
