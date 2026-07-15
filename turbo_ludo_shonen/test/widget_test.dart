import 'package:flutter_test/flutter_test.dart';
import 'package:turbo_ludo_shonen/state/ludo_state.dart';

void main() {
  test('Stacked same-color tokens on a safe square do NOT block opponents', () async {
    final state = LudoGameState();
    state.startGame();

    // Player 0 (Red) has two tokens on safe square 0 (index 0 is safe)
    state.playerTokens[0][0].state = TokenState.onTrack;
    state.playerTokens[0][0].position = 0;
    state.playerTokens[0][1].state = TokenState.onTrack;
    state.playerTokens[0][1].position = 0;

    // Player 1 (Blue) starts at index 26, is moving past or landing on index 0
    state.activePlayerIndex = 1;
    final blueToken = state.playerTokens[1][0];
    blueToken.state = TokenState.onTrack;
    // Blue start position is 26. Position 51 is stepsMoved = 26.
    blueToken.stepsMoved = 26; 
    blueToken.position = 51; // one cell before safe square 0

    // Roll 1 to land exactly on safe square 0
    state.hasRolled = true;
    state.diceValue = 1;

    final validTokens = state.getValidMoveTokens();
    expect(validTokens.contains(blueToken), isTrue); // Should be allowed to move (no block!)

    await state.moveToken(blueToken);
    expect(blueToken.position, equals(0)); // successfully landed
    expect(state.playerTokens[0][0].state, equals(TokenState.onTrack)); // Red piece 1 NOT captured
    expect(state.playerTokens[0][1].state, equals(TokenState.onTrack)); // Red piece 2 NOT captured
  });

  test('Stacked same-color tokens on a non-safe square DO block opponents', () async {
    final state = LudoGameState();
    state.startGame();

    // Player 0 (Red) has two tokens on non-safe square 1
    state.playerTokens[0][0].state = TokenState.onTrack;
    state.playerTokens[0][0].position = 1;
    state.playerTokens[0][1].state = TokenState.onTrack;
    state.playerTokens[0][1].position = 1;

    // Player 1 (Blue) starts at index 26. Position 0 is stepsMoved = 27.
    state.activePlayerIndex = 1;
    final blueToken = state.playerTokens[1][0];
    blueToken.state = TokenState.onTrack;
    blueToken.stepsMoved = 27;
    blueToken.position = 0;

    // Roll 1 to land on index 1
    state.hasRolled = true;
    state.diceValue = 1;

    final validTokens = state.getValidMoveTokens();
    expect(validTokens.contains(blueToken), isFalse); // Should be blocked!
  });
}
