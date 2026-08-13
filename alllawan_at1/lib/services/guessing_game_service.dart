// lib/services/guessing_game_service.dart
import 'dart:math';
import '../models/game_state.dart';

class GuessingGameService {
  late GameState _gameState;

  GuessingGameService() {
    _initializeGame();
  }

  // Initialize a new game
  void _initializeGame() {
    final secretNumber = Random().nextInt(100) + 1; // 1-100
    _gameState = GameState(secretNumber: secretNumber);
  }

  // Get current game state
  GameState get gameState => _gameState;

  // Business logic: Process a guess
  void makeGuess(int guess) {
    if (_gameState.gameOver) return;

    int newAttempts = _gameState.attempts + 1;
    String message = '';
    bool won = false;
    bool gameOver = false;

    if (guess == _gameState.secretNumber) {
      message = '🎉 Correct! You won in $newAttempts attempts!';
      won = true;
      gameOver = true;
    } else if (guess < _gameState.secretNumber) {
      message = '📈 Too low! Try a higher number. (Attempt: $newAttempts)';
    } else {
      message = '📉 Too high! Try a lower number. (Attempt: $newAttempts)';
    }

    _gameState = _gameState.copyWith(
      attempts: newAttempts,
      gameOver: gameOver,
      won: won,
      lastMessage: message,
    );
  }

  // Reset the game
  void resetGame() {
    _initializeGame();
  }
}