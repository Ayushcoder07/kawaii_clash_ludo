import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/design_system.dart';
import '../state/ludo_state.dart';

class WinnerAnnouncementPage extends StatelessWidget {
  const WinnerAnnouncementPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<LudoGameState>(context);
    final winnerIndex = state.winnerIndex != -1 ? state.winnerIndex : 0;
    final winnerName = state.playersSetup[winnerIndex].name;
    final winnerColor = ShonenColors.getPlayerColor(winnerIndex);

    return Scaffold(
      body: Stack(
        children: [
          // Rising Sun Background (Red Base, White Sunburst)
          SunburstBackground(
            baseColor: ShonenColors.primary,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  // App Title Header
                  Text(
                    "KAWAII CLASH LUDO",
                    style: ShonenTextStyles.headlineMd(color: Colors.white).copyWith(
                      shadows: [
                        const Shadow(
                          color: ShonenColors.mangaBlack,
                          offset: Offset(2, 2),
                          blurRadius: 0,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Mascot Portrait Card
                  ShonenContainer(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.all(12),
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        color: winnerColor.withOpacity(0.2),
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
                  ),
                  const SizedBox(height: 20),

                  // VICTORY Text banner
                  Text(
                    "VICTORY",
                    style: ShonenTextStyles.headlineXl(color: ShonenColors.quaternary).copyWith(
                      fontSize: 48,
                      shadows: [
                        const Shadow(
                          color: ShonenColors.mangaBlack,
                          offset: Offset(4, 4),
                          blurRadius: 0,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    winnerName.toUpperCase(),
                    style: ShonenTextStyles.headlineLg(color: Colors.white).copyWith(
                      shadows: [
                        const Shadow(
                          color: ShonenColors.mangaBlack,
                          offset: Offset(3, 3),
                          blurRadius: 0,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Sub-badge: FLAWLESS EXECUTION!
                  const ShonenBadge(
                    text: "FLAWLESS EXECUTION!",
                    backgroundColor: ShonenColors.mangaBlack,
                  ),
                  const SizedBox(height: 24),

                  // Match Summary standings card
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      ShonenContainer(
                        backgroundColor: Colors.white,
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(16, 28, 16, 16),
                        child: Column(
                          children: List.generate(state.leaderboard.length, (idx) {
                            final pIdx = state.leaderboard[idx];
                            final player = state.playersSetup[pIdx];
                            final color = ShonenColors.getPlayerColor(pIdx);
                            final isWinner = idx == 0;

                            return Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              child: ShonenContainer(
                                backgroundColor: isWinner ? color : Colors.white,
                                shadowOffset: 0,
                                borderWidth: 2,
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                         Text(
                                           idx == 0 ? "🥇 Rank 1 – " :
                                           idx == 1 ? "🥈 Rank 2 – " :
                                           idx == 2 ? "🥉 Rank 3 – " :
                                           "4️⃣ Rank 4 – ",
                                           style: ShonenTextStyles.headlineMd(
                                             color: isWinner ? Colors.white : color,
                                           ),
                                         ),
                                         const SizedBox(width: 8),
                                         Text(
                                           player.name.toUpperCase(),
                                           style: ShonenTextStyles.labelBold(
                                             color: isWinner ? Colors.white : ShonenColors.mangaBlack,
                                           ),
                                         ),
                                      ],
                                    ),
                                    if (isWinner)
                                      const Icon(Icons.star, color: ShonenColors.quaternary)
                                    else
                                      Container(
                                        width: 16,
                                        height: 16,
                                        decoration: BoxDecoration(
                                          color: color,
                                          shape: BoxShape.circle,
                                          border: Border.all(color: ShonenColors.mangaBlack, width: 2),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                      // Card category ribbon
                      Positioned(
                        top: -12,
                        left: 16,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                          decoration: BoxDecoration(
                            color: ShonenColors.primary,
                            border: Border.all(color: ShonenColors.mangaBlack, width: 2),
                          ),
                          child: Text(
                            "MATCH SUMMARY",
                            style: ShonenTextStyles.labelBold(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Actions
                  ShonenButton(
                    text: "Play Again",
                    backgroundColor: ShonenColors.primary,
                    textColor: Colors.white,
                    icon: const Icon(Icons.refresh, color: Colors.white),
                    onPressed: () {
                      state.startGame();
                      Navigator.pushNamedAndRemoveUntil(context, '/game', ModalRoute.withName('/home'));
                    },
                  ),
                  const SizedBox(height: 16),
                  ShonenButton(
                    text: "Main Menu",
                    backgroundColor: Colors.white,
                    textColor: ShonenColors.mangaBlack,
                    icon: const Icon(Icons.home, color: ShonenColors.mangaBlack),
                    onPressed: () {
                      Navigator.popUntil(context, ModalRoute.withName('/home'));
                    },
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
