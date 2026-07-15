import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/design_system.dart';
import '../state/ludo_state.dart';

class GameBoardPage extends StatelessWidget {
  const GameBoardPage({Key? key}) : super(key: key);

  // Map 15x15 cell coordinates to track position index or base/home stretch indicators
  static const List<Offset> trackCoordinates = [
    Offset(1, 6), Offset(2, 6), Offset(3, 6), Offset(4, 6), Offset(5, 6), // 0-4
    Offset(6, 5), Offset(6, 4), Offset(6, 3), Offset(6, 2), Offset(6, 1), Offset(6, 0), // 5-10
    Offset(7, 0), // 11
    Offset(8, 0), Offset(8, 1), Offset(8, 2), Offset(8, 3), Offset(8, 4), Offset(8, 5), // 12-17
    Offset(9, 6), Offset(10, 6), Offset(11, 6), Offset(12, 6), Offset(13, 6), Offset(14, 6), // 18-23
    Offset(14, 7), // 24
    Offset(14, 8), Offset(13, 8), Offset(12, 8), Offset(11, 8), Offset(10, 8), Offset(9, 8), // 25-30
    Offset(8, 9), Offset(8, 10), Offset(8, 11), Offset(8, 12), Offset(8, 13), Offset(8, 14), // 31-36
    Offset(7, 14), // 37
    Offset(6, 14), Offset(6, 13), Offset(6, 12), Offset(6, 11), Offset(6, 10), Offset(6, 9), // 38-43
    Offset(5, 8), Offset(4, 8), Offset(3, 8), Offset(2, 8), Offset(1, 8), Offset(0, 8), // 44-49
    Offset(0, 7), // 50
    Offset(0, 6), // 51
  ];

  static const Map<int, List<Offset>> homeStretchCoordinates = {
    0: [Offset(7, 13), Offset(7, 12), Offset(7, 11), Offset(7, 10), Offset(7, 9), Offset(7, 8)], // Red (Player 0)
    1: [Offset(13, 7), Offset(12, 7), Offset(11, 7), Offset(10, 7), Offset(9, 7), Offset(8, 7)], // Blue (Player 1)
    2: [Offset(1, 7), Offset(2, 7), Offset(3, 7), Offset(4, 7), Offset(5, 7), Offset(6, 7)], // Green (Player 2)
    3: [Offset(7, 1), Offset(7, 2), Offset(7, 3), Offset(7, 4), Offset(7, 5), Offset(7, 6)], // Yellow (Player 3)
  };

  static const Map<int, List<Offset>> baseCoordinates = {
    0: [Offset(2, 11), Offset(3, 11), Offset(2, 12), Offset(3, 12)], // Red (Player 0)
    1: [Offset(11, 11), Offset(12, 11), Offset(11, 12), Offset(12, 12)], // Blue (Player 1)
    2: [Offset(2, 2), Offset(3, 2), Offset(2, 3), Offset(3, 3)], // Green (Player 2)
    3: [Offset(11, 2), Offset(12, 2), Offset(11, 3), Offset(12, 3)], // Yellow (Player 3)
  };

  Offset _getTokenCoordinates(LudoToken token) {
    if (token.state == TokenState.inBase) {
      return baseCoordinates[token.playerIndex]![token.id];
    } else if (token.state == TokenState.onTrack) {
      return trackCoordinates[token.position];
    } else if (token.state == TokenState.inHomeStretch) {
      return homeStretchCoordinates[token.playerIndex]![token.position];
    } else {
      // Finished tokens cluster in the center
      final centerOffsets = {
        0: Offset(7, 8.2), // Red
        1: Offset(8.2, 7), // Blue
        2: Offset(6.2, 7), // Green
        3: Offset(7, 6.2), // Yellow
      };
      return centerOffsets[token.playerIndex]!;
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<LudoGameState>(context);

    // Watch for game over state to navigate
    if (state.isGameOver) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(context, '/winner');
      });
    }

    final activeColor = ShonenColors.getPlayerColor(state.activePlayerIndex);
    final activeName = state.playersSetup[state.activePlayerIndex].name;

    return Scaffold(
      backgroundColor: ShonenColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: ShonenColors.mangaBlack),
          onPressed: () {
            // Confirm quit
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                title: Text("SURRENDER?", style: ShonenTextStyles.headlineMd()),
                content: Text("Do you want to forfeit this battle and return to menu?", style: ShonenTextStyles.bodyMd()),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(ctx),
                    child: Text("CANCEL", style: ShonenTextStyles.labelBold()),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(ctx);
                      Navigator.pop(context);
                    },
                    child: Text("FORFEIT", style: ShonenTextStyles.labelBold(color: ShonenColors.primary)),
                  ),
                ],
              ),
            );
          },
        ),
        title: Text(
          "KAWAII CLASH LUDO",
          style: ShonenTextStyles.headlineMd(),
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
            const SizedBox(height: 16),
            // Active Turn Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: ShonenContainer(
                backgroundColor: activeColor,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    // Avatar outline
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: ShonenColors.mangaBlack, width: 3),
                      ),
                      child: ClipOval(
                        child: Icon(
                          Icons.person,
                          size: 32,
                          color: activeColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "ACTIVE TURN",
                            style: ShonenTextStyles.labelBold(color: Colors.white.withOpacity(0.8)),
                          ),
                          Text(
                            activeName.toUpperCase(),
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
                        ],
                      ),
                    ),
                    // Class icon
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: ShonenColors.mangaBlack,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        state.activePlayerIndex == 0
                            ? Icons.local_fire_department
                            : state.activePlayerIndex == 1
                                ? Icons.water_drop
                                : state.activePlayerIndex == 2
                                    ? Icons.landscape
                                    : Icons.air,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Ludo Board Panel
            Expanded(
              child: Center(
                child: AspectRatio(
                  aspectRatio: 1.0,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: ShonenContainer(
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.all(4),
                      borderRadius: 12.0,
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final boardSize = constraints.maxWidth;
                          final cellSize = boardSize / 15;
                          return Stack(
                            children: [
                              // Base cells / colors grid
                              GridView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: 15 * 15,
                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 15,
                                ),
                                itemBuilder: (context, index) {
                                  final x = index % 15;
                                  final y = index ~/ 15;
                                  return _buildBoardCell(x, y);
                                },
                              ),
                              // Render tokens overlay
                              ..._buildTokens(context, state, cellSize),
                              // Render finished rank overlays on home bases
                              ..._buildRankBases(state, cellSize),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Bottom Panel controls
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
              child: Row(
                children: [
                  // Roll Button
                  Expanded(
                    child: ShonenButton(
                      text: state.isRolling ? "ROLLING..." : "ROLL DICE",
                      backgroundColor: activeColor,
                      textColor: Colors.white,
                      icon: const Icon(Icons.casino, color: Colors.white),
                      onPressed: state.hasRolled
                          ? () {} // Disabled if already rolled
                          : () => state.rollDice(),
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Dice display face
                  GestureDetector(
                    onTap: state.hasRolled
                        ? null
                        : () => state.rollDice(),
                    child: Transform.rotate(
                      angle: state.isRolling ? 0.2 : 0.0,
                      child: ShonenContainer(
                        backgroundColor: Colors.white,
                        width: 64,
                        height: 64,
                        borderRadius: 12.0,
                        borderWidth: 3.0,
                        child: Center(
                          child: _buildDiceFace(state.diceValue),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Console/Log area
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: ShonenColors.surfaceContainer,
                  border: Border.all(color: ShonenColors.mangaBlack, width: 2),
                  borderRadius: BorderRadius.circular(4),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: Center(
                  child: Text(
                    state.gameLog.isNotEmpty ? state.gameLog.first : "READY TO CLASH!",
                    style: ShonenTextStyles.labelBold(color: ShonenColors.onSurfaceVariant),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  // Build die face using simple circles
  Widget _buildDiceFace(int value) {
    switch (value) {
      case 1:
        return _buildDots([const Offset(0, 0)]);
      case 2:
        return _buildDots([const Offset(-0.4, -0.4), const Offset(0.4, 0.4)]);
      case 3:
        return _buildDots([const Offset(-0.4, -0.4), const Offset(0, 0), const Offset(0.4, 0.4)]);
      case 4:
        return _buildDots([
          const Offset(-0.4, -0.4), const Offset(0.4, -0.4),
          const Offset(-0.4, 0.4), const Offset(0.4, 0.4)
        ]);
      case 5:
        return _buildDots([
          const Offset(-0.4, -0.4), const Offset(0.4, -0.4),
          const Offset(0, 0),
          const Offset(-0.4, 0.4), const Offset(0.4, 0.4)
        ]);
      case 6:
        return _buildDots([
          const Offset(-0.4, -0.5), const Offset(0.4, -0.5),
          const Offset(-0.4, 0), const Offset(0.4, 0),
          const Offset(-0.4, 0.5), const Offset(0.4, 0.5)
        ]);
      default:
        return Container();
    }
  }

  Widget _buildDots(List<Offset> offsets) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.maxWidth;
        return Stack(
          children: offsets.map((offset) {
            return Align(
              alignment: Alignment(offset.dx, offset.dy),
              child: Container(
                width: size * 0.18,
                height: size * 0.18,
                decoration: const BoxDecoration(
                  color: ShonenColors.mangaBlack,
                  shape: BoxShape.circle,
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  // Draw board squares
  Widget _buildBoardCell(int x, int y) {
    // Check if it's a base pocket
    bool isBasePocket = false;
    for (int pIdx = 0; pIdx < 4; pIdx++) {
      if (baseCoordinates[pIdx]!.any((offset) => offset.dx.toInt() == x && offset.dy.toInt() == y)) {
        isBasePocket = true;
        break;
      }
    }
    Widget? baseChild;
    if (isBasePocket) {
      baseChild = Center(
        child: Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: ShonenColors.mangaBlack, width: 2),
          ),
        ),
      );
    }

    // 1. Home bases (Top-Left: Green, Top-Right: Yellow, Bottom-Left: Red, Bottom-Right: Blue)
    if (x < 6 && y < 6) return Container(color: ShonenColors.tertiary.withOpacity(0.85), child: baseChild); // Green Base
    if (x >= 9 && y < 6) return Container(color: ShonenColors.quaternary.withOpacity(0.85), child: baseChild); // Yellow Base
    if (x < 6 && y >= 9) return Container(color: ShonenColors.primary.withOpacity(0.85), child: baseChild); // Red Base
    if (x >= 9 && y >= 9) return Container(color: ShonenColors.secondary.withOpacity(0.85), child: baseChild); // Blue Base

    // 2. Center triangles
    if (x >= 6 && x <= 8 && y >= 6 && y <= 8) {
      return _buildCenterCell(x, y);
    }

    // 3. Track squares
    Color cellColor = Colors.white;
    Widget? icon;


    // Color starting paths and home stretches
    // Green path middle row (y=7) is home stretch
    if (y == 7 && x >= 1 && x <= 5) {
      cellColor = ShonenColors.tertiary;
    }
    // Yellow path middle col (x=7) is home stretch
    if (x == 7 && y >= 1 && y <= 5) {
      cellColor = ShonenColors.quaternary;
    }
    // Blue path middle row (y=7) is home stretch
    if (y == 7 && x >= 9 && x <= 13) {
      cellColor = ShonenColors.secondary;
    }
    // Red path middle col (x=7) is home stretch
    if (x == 7 && y >= 9 && y <= 13) {
      cellColor = ShonenColors.primary;
    }

    // Highlight starting cells and star cells
    if (x == 1 && y == 6) {
      cellColor = ShonenColors.tertiary;
      icon = const Icon(Icons.star, size: 14, color: Colors.white);
    }
    if (x == 8 && y == 1) {
      cellColor = ShonenColors.quaternary;
      icon = const Icon(Icons.star, size: 14, color: ShonenColors.mangaBlack);
    }
    if (x == 13 && y == 8) {
      cellColor = ShonenColors.secondary;
      icon = const Icon(Icons.star, size: 14, color: Colors.white);
    }
    if (x == 6 && y == 13) {
      cellColor = ShonenColors.primary;
      icon = const Icon(Icons.star, size: 14, color: Colors.white);
    }

    // Other safe star squares
    if ((x == 6 && y == 2) || (x == 12 && y == 6) || (x == 8 && y == 12) || (x == 2 && y == 8)) {
      icon = const Icon(Icons.star, size: 14, color: ShonenColors.mangaBlack);
    }

    return Container(
      decoration: BoxDecoration(
        color: cellColor,
        border: Border.all(color: ShonenColors.mangaBlack.withOpacity(0.5), width: 1),
      ),
      child: icon != null ? Center(child: icon) : null,
    );
  }

  Widget _buildCenterCell(int x, int y) {
    // Custom painting for triangles
    return CustomPaint(
      painter: CenterTrianglePainter(x: x, y: y),
    );
  }

  // Draw tokens on the grid overlay
  List<Widget> _buildTokens(BuildContext context, LudoGameState state, double cellSize) {
    final List<Widget> widgets = [];

    // Group tokens by cell coordinates to draw stacked/offset circles
    final Map<String, List<LudoToken>> cellGrouping = {};

    for (int pIdx = 0; pIdx < 4; pIdx++) {
      if (!state.playersSetup[pIdx].isActive) continue;

      for (var token in state.playerTokens[pIdx]) {
        final pos = _getTokenCoordinates(token);
        final key = "${pos.dx.toInt()}_${pos.dy.toInt()}";
        if (cellGrouping[key] == null) {
          cellGrouping[key] = [];
        }
        cellGrouping[key]!.add(token);
      }
    }

    // Now render each stack
    cellGrouping.forEach((coordsKey, tokensList) {
      final parts = coordsKey.split('_');
      final gridX = int.parse(parts[0]);
      final gridY = int.parse(parts[1]);

      for (int i = 0; i < tokensList.length; i++) {
        final token = tokensList[i];
        final playerColor = ShonenColors.getPlayerColor(token.playerIndex);
        final isValidMove = state.getValidMoveTokens().contains(token);

        // Apply visual offsets for multiple tokens on same cell
        double dxOffset = 0.0;
        double dyOffset = 0.0;
        if (tokensList.length > 1) {
          double angle = (i * 2 * math.pi) / tokensList.length;
          dxOffset = math.cos(angle) * 8.0;
          dyOffset = math.sin(angle) * 8.0;
        }

        final posX = gridX * cellSize + dxOffset;
        final posY = gridY * cellSize + dyOffset;

        widgets.add(
          Positioned(
            left: posX,
            top: posY,
            width: cellSize,
            height: cellSize,
            child: GestureDetector(
              onTap: isValidMove
                  ? () => state.moveToken(token)
                  : null,
              child: Center(
                child: Container(
                  width: cellSize * 0.8,
                  height: cellSize * 0.8,
                  decoration: BoxDecoration(
                    color: playerColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isValidMove ? Colors.white : ShonenColors.mangaBlack,
                      width: isValidMove ? 3.0 : 2.0,
                    ),
                    boxShadow: [
                      if (isValidMove)
                        BoxShadow(
                          color: playerColor.withOpacity(0.8),
                          blurRadius: 8.0,
                          spreadRadius: 2.0,
                        )
                      else
                        const BoxShadow(
                          color: ShonenColors.mangaBlack,
                          offset: Offset(1.5, 1.5),
                        ),
                    ],
                  ),
                  child: Center(
                    child: Container(
                      width: cellSize * 0.35,
                      height: cellSize * 0.35,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Container(
                          width: cellSize * 0.15,
                          height: cellSize * 0.15,
                          decoration: const BoxDecoration(
                            color: ShonenColors.mangaBlack,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      }
    });

    return widgets;
  }

  // Render rank overlays on finished player bases
  List<Widget> _buildRankBases(LudoGameState state, double cellSize) {
    final List<Widget> widgets = [];
    final rankEmojis = ['🥇', '🥈', '🥉', '4️⃣'];
    final rankTexts = ['1st', '2nd', '3rd', '4th'];

    // Map playerIndex to base bounding box offsets
    final baseBoxes = {
      0: Rect.fromLTWH(0, 9 * cellSize, 6 * cellSize, 6 * cellSize), // Red (Player 0)
      1: Rect.fromLTWH(9 * cellSize, 9 * cellSize, 6 * cellSize, 6 * cellSize), // Blue (Player 1)
      2: Rect.fromLTWH(0, 0, 6 * cellSize, 6 * cellSize), // Green (Player 2)
      3: Rect.fromLTWH(9 * cellSize, 0, 6 * cellSize, 6 * cellSize), // Yellow (Player 3)
    };

    for (int pIdx = 0; pIdx < 4; pIdx++) {
      if (!state.playersSetup[pIdx].isActive) continue;
      
      // Check if this player has finished (is in leaderboard)
      final rankIdx = state.leaderboard.indexOf(pIdx);
      if (rankIdx != -1) {
        final box = baseBoxes[pIdx]!;
        final emoji = rankIdx < rankEmojis.length ? rankEmojis[rankIdx] : '🏆';
        final text = rankIdx < rankTexts.length ? rankTexts[rankIdx] : 'Rank ${rankIdx + 1}';

        widgets.add(
          Positioned(
            left: box.left,
            top: box.top,
            width: box.width,
            height: box.height,
            child: Center(
              child: AnimatedScale(
                scale: 1.0,
                duration: const Duration(milliseconds: 500),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: ShonenColors.mangaBlack, width: 3),
                    boxShadow: const [
                      BoxShadow(
                        color: ShonenColors.mangaBlack,
                        offset: Offset(4, 4),
                        blurRadius: 0,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        emoji,
                        style: const TextStyle(fontSize: 32),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        text.toUpperCase(),
                        style: ShonenTextStyles.headlineMd(color: ShonenColors.mangaBlack).copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }
    }
    return widgets;
  }
}

class CenterTrianglePainter extends CustomPainter {
  final int x;
  final int y;

  CenterTrianglePainter({required this.x, required this.y});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final borderPaint = Paint()
      ..color = ShonenColors.mangaBlack
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();

    // Map 3x3 cells (x: 6-8, y: 6-8) to the center triangles pointing inwards
    // Index (6,6) is top-left, (8,8) is bottom-right
    if (x == 6 && y == 6) {
      // Top left corner cell
      paint.color = ShonenColors.tertiary; // Green
      path.moveTo(0, 0);
      path.lineTo(size.width, size.height);
      path.lineTo(0, size.height);
      path.close();
    } else if (x == 8 && y == 6) {
      // Top right cell
      paint.color = ShonenColors.quaternary; // Yellow
      path.moveTo(size.width, 0);
      path.lineTo(0, size.height);
      path.lineTo(size.width, size.height);
      path.close();
    } else if (x == 6 && y == 8) {
      // Bottom left cell
      paint.color = ShonenColors.primary; // Red
      path.moveTo(0, size.height);
      path.lineTo(size.width, 0);
      path.lineTo(0, 0);
      path.close();
    } else if (x == 8 && y == 8) {
      // Bottom right cell
      paint.color = ShonenColors.secondary; // Blue
      path.moveTo(size.width, size.height);
      path.lineTo(0, 0);
      path.lineTo(size.width, 0);
      path.close();
    } else if (x == 7 && y == 6) {
      // Top middle cell -> Yellow triangle
      paint.color = ShonenColors.quaternary;
      path.moveTo(0, 0);
      path.lineTo(size.width, 0);
      path.lineTo(size.width / 2, size.height);
      path.close();
    } else if (x == 7 && y == 8) {
      // Bottom middle cell -> Red triangle
      paint.color = ShonenColors.primary;
      path.moveTo(0, size.height);
      path.lineTo(size.width, size.height);
      path.lineTo(size.width / 2, 0);
      path.close();
    } else if (x == 6 && y == 7) {
      // Left middle cell -> Green triangle
      paint.color = ShonenColors.tertiary;
      path.moveTo(0, 0);
      path.lineTo(0, size.height);
      path.lineTo(size.width, size.height / 2);
      path.close();
    } else if (x == 8 && y == 7) {
      // Right middle cell -> Blue triangle
      paint.color = ShonenColors.secondary;
      path.moveTo(size.width, 0);
      path.lineTo(size.width, size.height);
      path.lineTo(0, size.height / 2);
      path.close();
    } else {
      // Absolute center (7,7)
      // Clear split or render standard layout. Let's make it a nice multi-color cross
      paint.color = Colors.white;
      canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
      
      // Draw split lines
      canvas.drawLine(Offset.zero, Offset(size.width, size.height), borderPaint);
      canvas.drawLine(Offset(0, size.height), Offset(size.width, 0), borderPaint);
      return;
    }

    canvas.drawPath(path, paint);
    canvas.drawPath(path, borderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
