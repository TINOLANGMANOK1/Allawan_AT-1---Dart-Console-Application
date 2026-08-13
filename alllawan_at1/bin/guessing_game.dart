// bin/guessing_game.dart
import 'dart:io';
import 'package:riverpod/riverpod.dart';
import 'package:alllawan_at1/providers/task_provider.dart';

void main() {
  // Create a ProviderContainer to manage Riverpod state
  final container = ProviderContainer();

  print('\n╔════════════════════════════════════════╗');
  print('║   🎮 NUMBER GUESSING GAME 🎮           ║');
  print('╚════════════════════════════════════════╝\n');
  print('I\'ve chosen a secret number between 1 and 100.');
  print('Can you guess it?\n');

  bool playingGame = true;

  while (playingGame) {
    // Read the current game state
    final gameState = container.read(gameProvider);

    if (gameState.gameOver) {
      print('\n${gameState.lastMessage}');
      
      stdout.write('\nPlay again? (yes/no): ');
      String? response = stdin.readLineSync()?.toLowerCase();
      
      if (response == 'yes' || response == 'y') {
        container.read(gameProvider.notifier).resetGame();
        print('\n--- New Game Started ---');
        print('Guess a number between 1 and 100!\n');
      } else {
        print('\nThanks for playing! 👋');
        playingGame = false;
      }
    } else {
      // Game is still running
      stdout.write('Enter your guess: ');
      String? input = stdin.readLineSync();

      // Validate input
      if (input == null || input.isEmpty) {
        print('Please enter a valid number!');
        continue;
      }

      int? guess = int.tryParse(input);

      if (guess == null || guess < 1 || guess > 100) {
        print('❌ Please enter a number between 1 and 100!');
        continue;
      }

      // Make the guess
      container.read(gameProvider.notifier).makeGuess(guess);
      
      // Get updated state
      final updatedState = container.read(gameProvider);
      print(updatedState.lastMessage);
    }
  }

  // Dispose container when app ends
  container.dispose();
}
