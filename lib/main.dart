import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const RockPaperScissorsEmojiApp());
}

/// The main app widget
class RockPaperScissorsEmojiApp extends StatelessWidget {
  const RockPaperScissorsEmojiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rock Paper Scissors',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212), // Dark background
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1F1F1F),
          elevation: 0,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E2E2E),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            textStyle: const TextStyle(fontSize: 24),
          ),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white70),
        ),
      ),
      home: const GameScreen(),
    );
  }
}

/// Main game screen widget
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  // Map of choices and their emojis
  final Map<String, String> emojiChoices = {
    'Rock': '🪨',
    'Paper': '📄',
    'Scissors': '✂️',
  };

  String userChoice = '';
  String computerChoice = '';
  String result = '';

  /// Called when the user selects a move
  void playGame(String choice) {
    userChoice = choice;
    computerChoice = emojiChoices.keys.elementAt(Random().nextInt(3));

    // Determine result
    if (userChoice == computerChoice) {
      result = "🤝 It's a Draw!";
    } else if ((userChoice == 'Rock' && computerChoice == 'Scissors') ||
        (userChoice == 'Paper' && computerChoice == 'Rock') ||
        (userChoice == 'Scissors' && computerChoice == 'Paper')) {
      result = "🎉 You Win!";
    } else {
      result = "😢 You Lose!";
    }

    // Update UI
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rock Paper Scissors ✊📄✂️'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // User move
              Text(
                'You: ${emojiChoices[userChoice] ?? ''}',
                style: const TextStyle(fontSize: 40),
              ),
              const SizedBox(height: 10),
              // Computer move
              Text(
                'Computer: ${emojiChoices[computerChoice] ?? ''}',
                style: const TextStyle(fontSize: 40),
              ),
              const SizedBox(height: 30),
              // Result
              Text(
                result,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.amber,
                ),
              ),
              const SizedBox(height: 40),
              // Choice buttons
              Wrap(
                spacing: 20,
                runSpacing: 10,
                children: emojiChoices.entries.map((entry) {
                  return ElevatedButton(
                    onPressed: () => playGame(entry.key),
                    child: Text(entry.value),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
