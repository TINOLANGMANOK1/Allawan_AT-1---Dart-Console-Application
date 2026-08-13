// lib/providers/game_provider.dart
import 'package:riverpod/riverpod.dart';
import '../models/game_state.dart';
import '../services/guessing_game_service.dart';

// 1. Dependency Injection: Provide the GuessingGameService instance
final gameServiceProvider = Provider<GuessingGameService>((ref) {
  return GuessingGameService();
});

// 2. StateNotifier to manage the game state
class GameNotifier extends StateNotifier<GameState> {
  final GuessingGameService _gameService;

  GameNotifier(this._gameService) : super(_gameService.gameState);

  void makeGuess(int guess) {
    _gameService.makeGuess(guess);
    state = _gameService.gameState;
  }

  void resetGame() {
    _gameService.resetGame();
    state = _gameService.gameState;
  }
}

// 3. Provide the GameNotifier with StateNotifierProvider
final gameProvider = StateNotifierProvider<GameNotifier, GameState>((ref) {
  final service = ref.watch(gameServiceProvider);
  return GameNotifier(service);
});
