// lib/models/game_state.dart

class GameState {
  final int secretNumber;     // The random number to guess
  final int attempts;         // Number of attempts made
  final bool gameOver;        // Whether the game has ended
  final bool won;             // Whether the player won
  final String lastMessage;   // Last feedback message

  GameState({
    required this.secretNumber,
    this.attempts = 0,
    this.gameOver = false,
    this.won = false,
    this.lastMessage = 'Guess a number between 1 and 100!',
  });

  // Immutable update pattern
  GameState copyWith({
    int? secretNumber,
    int? attempts,
    bool? gameOver,
    bool? won,
    String? lastMessage,
  }) {
    return GameState(
      secretNumber: secretNumber ?? this.secretNumber,
      attempts: attempts ?? this.attempts,
      gameOver: gameOver ?? this.gameOver,
      won: won ?? this.won,
      lastMessage: lastMessage ?? this.lastMessage,
    );
  }
}
