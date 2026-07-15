import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/design_system.dart';
import '../state/ludo_state.dart';

class PlayerSetupPage extends StatelessWidget {
  const PlayerSetupPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<LudoGameState>(context);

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
          "PLAYER SETUP",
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
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16.0),
                itemCount: 4,
                itemBuilder: (context, index) {
                  final player = state.playersSetup[index];
                  final playerColor = ShonenColors.getPlayerColor(index);
                  final defaultCharacter = ShonenColors.getPlayerName(index);

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16.0),
                    child: ShonenContainer(
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      color: playerColor,
                                      shape: BoxShape.circle,
                                      border: Border.all(color: ShonenColors.mangaBlack, width: 2),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    defaultCharacter,
                                    style: ShonenTextStyles.headlineMd(color: playerColor),
                                  ),
                                ],
                              ),
                              // Active / Inactive Switch
                              Row(
                                children: [
                                  Text(
                                    player.isActive ? "ACTIVE" : "INACTIVE",
                                    style: ShonenTextStyles.labelBold(
                                      color: player.isActive ? ShonenColors.tertiary : ShonenColors.onSurfaceVariant,
                                    ),
                                  ),
                                  Switch(
                                    value: player.isActive,
                                    activeThumbColor: ShonenColors.tertiary,
                                    onChanged: index < 2 // Ensure at least 2 players are active
                                        ? null
                                        : (val) {
                                            state.updatePlayerSetup(index, player.name, false, val);
                                          },
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          if (player.isActive) ...[
                            // Name Input
                            ShonenContainer(
                              backgroundColor: ShonenColors.surfaceContainerLow,
                              borderWidth: 2.0,
                              shadowOffset: 0.0,
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              child: TextFormField(
                                initialValue: player.name,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  hintText: "Enter custom name",
                                ),
                                style: ShonenTextStyles.labelBold(),
                                onChanged: (val) {
                                  state.updatePlayerSetup(index, val, false, player.isActive);
                                },
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            // Start Button
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: ShonenButton(
                text: "START BATTLE!",
                backgroundColor: ShonenColors.primary,
                textColor: Colors.white,
                icon: const Icon(Icons.play_arrow, color: Colors.white),
                onPressed: () {
                  state.startGame();
                  Navigator.pushNamed(context, '/game');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
