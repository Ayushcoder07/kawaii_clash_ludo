import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../utils/sound_manager.dart' as sounds;

enum TokenState { inBase, onTrack, inHomeStretch, finished }

class LudoToken {
  final int id;
  final int playerIndex;
  TokenState state;
  int position; // Index on main track (0-51) OR home stretch (0-5)
  int stepsMoved; // Total steps moved (0 to 57, 57 is finished)

  LudoToken({
    required this.id,
    required this.playerIndex,
    this.state = TokenState.inBase,
    this.position = 0,
    this.stepsMoved = 0,
  });

  void reset() {
    state = TokenState.inBase;
    position = 0;
    stepsMoved = 0;
  }
}

class PlayerSetup {
  String name;
  bool isAi;
  bool isActive;

  PlayerSetup({
    required this.name,
    this.isAi = false,
    this.isActive = true,
  });
}

class LudoGameState extends ChangeNotifier {
  // Game Setup
  final List<PlayerSetup> playersSetup = [
    PlayerSetup(name: "PYRO SAMURAI", isAi: false, isActive: true),
    PlayerSetup(name: "AQUA SHINOBI", isAi: false, isActive: true),
    PlayerSetup(name: "EARTH MONK", isAi: false, isActive: true),
    PlayerSetup(name: "WIND NINJA", isAi: false, isActive: true),
  ];

  // Game Runtime State
  late List<List<LudoToken>> playerTokens;
  int activePlayerIndex = 0;
  int diceValue = 1;
  bool hasRolled = false;
  bool isRolling = false;
  bool isMoving = false;
  bool isGameOver = false;
  int winnerIndex = -1;
  List<int> leaderboard = [];
  
  // Settings
  bool isSoundEnabled = true;
  bool isNotificationsEnabled = true;

  final List<String> gameLog = [];
  int consecutiveSixesCount = 0;

  // Star safe squares on the 52-cell track
  static const Set<int> safeSquares = {0, 8, 13, 21, 26, 34, 39, 47};

  // Starting cell for each player on the 52-cell track
  static const List<int> startPositions = [39, 26, 0, 13];

  LudoGameState() {
    _initTokens();
  }

  void _initTokens() {
    playerTokens = List.generate(4, (pIdx) {
      return List.generate(4, (tIdx) {
        return LudoToken(id: tIdx, playerIndex: pIdx);
      });
    });
  }

  void toggleSound(bool value) {
    isSoundEnabled = value;
    _playSound('click');
    notifyListeners();
  }

  void toggleNotifications(bool value) {
    isNotificationsEnabled = value;
    _playSound('click');
    notifyListeners();
  }

  void _playSound(String type) {
    if (isSoundEnabled) {
      sounds.playSound(type);
    }
  }

  void updatePlayerSetup(int index, String name, bool isAi, bool isActive) {
    playersSetup[index].name = name;
    playersSetup[index].isAi = isAi;
    playersSetup[index].isActive = isActive;
    _playSound('click');
    notifyListeners();
  }

  void startGame() {
    _initTokens();
    activePlayerIndex = 0;
    diceValue = 1;
    hasRolled = false;
    isRolling = false;
    isMoving = false;
    isGameOver = false;
    winnerIndex = -1;
    consecutiveSixesCount = 0;
    leaderboard.clear();
    gameLog.clear();
    logEvent("Battle Started! Ready, Set, Roll!");
    _playSound('click');
  }

  void logEvent(String message) {
    gameLog.insert(0, message);
    if (gameLog.length > 50) gameLog.removeLast();
    notifyListeners();
  }

  // Roll the dice
  Future<void> rollDice() async {
    if (hasRolled || isRolling || isGameOver || isMoving) return;

    isRolling = true;
    _playSound('roll');
    notifyListeners();

    // Roll animation delay
    int rollTicks = 6;
    for (int i = 0; i < rollTicks; i++) {
      diceValue = math.Random().nextInt(6) + 1;
      notifyListeners();
      await Future.delayed(const Duration(milliseconds: 100));
    }

    isRolling = false;
    hasRolled = true;
    logEvent("${playersSetup[activePlayerIndex].name} rolled a $diceValue!");

    // Consecutive Sixes Rule
    if (diceValue == 6) {
      consecutiveSixesCount++;
      if (consecutiveSixesCount == 3) {
        logEvent("3 Consecutive Sixes! Turn passed for ${playersSetup[activePlayerIndex].name}!");
        consecutiveSixesCount = 0;
        hasRolled = false;
        await Future.delayed(const Duration(milliseconds: 1500));
        nextTurn();
        return;
      }
    } else {
      consecutiveSixesCount = 0;
    }

    // Check if the active player has any valid moves
    final validTokens = getValidMoveTokens();
    if (validTokens.isEmpty) {
      logEvent("No valid moves for ${playersSetup[activePlayerIndex].name}. Turn skipped!");
      await Future.delayed(const Duration(milliseconds: 1200));
      nextTurn();
    } else {
      notifyListeners();

      // Automatic move for the last remaining active piece
      final activeTokens = playerTokens[activePlayerIndex].where((t) => t.state != TokenState.finished);
      if (activeTokens.length == 1 && validTokens.length == 1) {
        logEvent("Auto-moving the last active token for ${playersSetup[activePlayerIndex].name}!");
        await Future.delayed(const Duration(milliseconds: 600)); // Short delay so player can see the roll before move
        await moveToken(validTokens.first);
      }
    }
  }

  // Path blocked logic
  bool _isPathBlocked(LudoToken token, int steps) {
    int currentSteps = token.stepsMoved;
    for (int i = 1; i <= steps; i++) {
      int targetSteps = currentSteps + i;
      if (targetSteps <= 51) {
        int trackIndex = (startPositions[token.playerIndex] + (targetSteps - 1)) % 52;
        if (_hasOpponentBlock(trackIndex, token.playerIndex)) {
          return true;
        }
      }
    }
    return false;
  }

  // Opponent block checker
  bool _hasOpponentBlock(int trackPosition, int playerIndex) {
    if (safeSquares.contains(trackPosition)) return false;

    for (int pIdx = 0; pIdx < 4; pIdx++) {
      if (pIdx == playerIndex) continue;
      if (!playersSetup[pIdx].isActive) continue;

      int count = 0;
      for (var token in playerTokens[pIdx]) {
        if (token.state == TokenState.onTrack && token.position == trackPosition) {
          count++;
        }
      }
      if (count >= 2) {
        return true;
      }
    }
    return false;
  }

  // Get list of tokens that can move
  List<LudoToken> getValidMoveTokens() {
    if (!hasRolled || isMoving) return [];
    
    final List<LudoToken> valid = [];
    final tokens = playerTokens[activePlayerIndex];

    for (var token in tokens) {
      if (token.state == TokenState.inBase) {
        // Can only exit base if rolled a 6 and start positions not blocked
        if (diceValue == 6) {
          int startPos = startPositions[token.playerIndex];
          if (!_hasOpponentBlock(startPos, token.playerIndex)) {
            valid.add(token);
          }
        }
      } else if (token.state == TokenState.onTrack || token.state == TokenState.inHomeStretch) {
        // Can move if total steps moved + diceValue <= 57 (57 is finished)
        if (token.stepsMoved + diceValue <= 57) {
          // Check if path is blocked by opponent block
          if (!_isPathBlocked(token, diceValue)) {
            valid.add(token);
          }
        }
      }
    }
    return valid;
  }

  // Move the selected token step-by-step
  Future<void> moveToken(LudoToken token) async {
    if (!hasRolled || isGameOver || isMoving) return;
    if (token.playerIndex != activePlayerIndex) return;

    isMoving = true;
    hasRolled = false;
    notifyListeners();

    int steps = diceValue;
    bool extraRoll = false;

    if (token.state == TokenState.inBase) {
      if (steps == 6) {
        token.state = TokenState.onTrack;
        token.position = startPositions[token.playerIndex];
        token.stepsMoved = 1;
        logEvent("${playersSetup[activePlayerIndex].name} summoned a token to the field!");
        _playSound('move');
        notifyListeners();
        extraRoll = true;
        await Future.delayed(const Duration(milliseconds: 250));
      }
    } else {
      // Step-by-step movement animation
      for (int i = 0; i < steps; i++) {
        token.stepsMoved++;
        
        if (token.stepsMoved >= 57) {
          token.state = TokenState.finished;
          token.position = 0;
          _playSound('home');
          logEvent("${playersSetup[activePlayerIndex].name} reached the CHAMPION'S THRONE!");
          extraRoll = true;
          notifyListeners();
          await Future.delayed(const Duration(milliseconds: 250));
          break;
        } else if (token.stepsMoved > 51) {
          token.state = TokenState.inHomeStretch;
          token.position = token.stepsMoved - 52;
          _playSound('move');
          notifyListeners();
          await Future.delayed(const Duration(milliseconds: 250));
        } else {
          token.position = (token.position + 1) % 52;
          _playSound('move');
          notifyListeners();
          await Future.delayed(const Duration(milliseconds: 250));
        }
      }

      // Check for capture at final landing spot
      if (token.state != TokenState.finished) {
        final captured = _checkCapture(token.position);
        if (captured) {
          _playSound('capture');
          extraRoll = true;
        }
      }
    }

    isMoving = false;

    // Check if game over
    _checkWinner();

    if (isGameOver) {
      _playSound('victory');
      notifyListeners();
      return;
    }

    // If active player just finished (added to leaderboard), immediately move to next turn without giving them extra rolls
    if (leaderboard.contains(activePlayerIndex)) {
      nextTurn();
      return;
    }

    // Rolling a 6 grants an extra turn
    if (steps == 6) {
      extraRoll = true;
    }

    if (extraRoll && !isGameOver) {
      logEvent("${playersSetup[activePlayerIndex].name} gets an EXTRA TURN!");
      notifyListeners();
    } else {
      nextTurn();
    }
  }

  // Check if landing on this track square captures an opponent's piece
  bool _checkCapture(int trackPosition) {
    // Cannot capture on safe squares
    if (safeSquares.contains(trackPosition)) return false;

    bool didCapture = false;
    for (int pIdx = 0; pIdx < 4; pIdx++) {
      if (pIdx == activePlayerIndex) continue;
      if (!playersSetup[pIdx].isActive) continue;

      for (var token in playerTokens[pIdx]) {
        if (token.state == TokenState.onTrack && token.position == trackPosition) {
          token.reset();
          logEvent("${playersSetup[activePlayerIndex].name} SHATTERED ${playersSetup[pIdx].name}'s token!");
          didCapture = true;
        }
      }
    }
    return didCapture;
  }

  void _checkWinner() {
    final tokens = playerTokens[activePlayerIndex];
    bool allFinished = tokens.every((t) => t.state == TokenState.finished);

    if (allFinished && !leaderboard.contains(activePlayerIndex)) {
      leaderboard.add(activePlayerIndex);
      logEvent("${playersSetup[activePlayerIndex].name} FINISHED IN POSITION #${leaderboard.length}!");
      
      int activePlayersCount = playersSetup.where((p) => p.isActive).length;
      if (leaderboard.length >= activePlayersCount - 1) {
        // Automatically add the remaining active players to the leaderboard
        for (int i = 0; i < 4; i++) {
          if (playersSetup[i].isActive && !leaderboard.contains(i)) {
            leaderboard.add(i);
            logEvent("${playersSetup[i].name} automatically assigned Rank ${leaderboard.length}!");
          }
        }
        isGameOver = true;
        winnerIndex = leaderboard.first;
      }
    }
  }

  // Move to next player's turn
  void nextTurn() {
    if (isGameOver) return;

    hasRolled = false;
    consecutiveSixesCount = 0;
    
    // Find next active player who hasn't finished
    int startIndex = activePlayerIndex;
    do {
      activePlayerIndex = (activePlayerIndex + 1) % 4;
      if (activePlayerIndex == startIndex) {
        break; // Guard against infinite loop
      }
    } while (!playersSetup[activePlayerIndex].isActive || leaderboard.contains(activePlayerIndex));

    notifyListeners();
  }
}
