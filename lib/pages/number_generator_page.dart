import 'dart:math';

import 'package:flutter/material.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  final Random random = Random();

  int leftNumber = 0;
  int rightNumber = 0;
  int correct = 0;
  int incorrect = 0;
  int rounds = 0;
  bool gameOver = false;
  String result = "Choose the Bigger Number";

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  void generateNumbers() {
    leftNumber = random.nextInt(100) + 1;
    rightNumber = random.nextInt(100) + 1;

    while (leftNumber == rightNumber) {
      rightNumber = random.nextInt(100) + 1;
    }
  }

  void checkAnswer(bool choseLeft) {
    if (gameOver) return;

    setState(() {
      rounds++;

      final bool leftIsBigger = leftNumber > rightNumber;
      final bool playerIsRight =
          (choseLeft && leftIsBigger) || (!choseLeft && !leftIsBigger);

      if (playerIsRight) {
        correct++;
        result = "Correct!";
      } else {
        incorrect++;
        result = "Incorrect!";
      }

      if (rounds == 10) {
        gameOver = true;
        if (correct > incorrect) {
          result = "You Won!";
        } else if (incorrect > correct) {
          result = "You Lost!";
        } else {
          result = "Draw!";
        }
      } else {
        generateNumbers();
      }
    });
  }

  void resetGame() {
    setState(() {
      correct = 0;
      incorrect = 0;
      rounds = 0;
      gameOver = false;
      result = "Choose the Bigger Number";
      generateNumbers();
    });
  }

  Widget numberButton(int number, bool isLeft) {
    return Expanded(
      child: SizedBox(
        height: 95,
        child: ElevatedButton(
          onPressed: gameOver ? null : () => checkAnswer(isLeft),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black87,
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: const BorderSide(color: Colors.black26),
            ),
          ),
          child: Text(
            "$number",
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      appBar: AppBar(
        title: const Text("Bigger Number Game"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 1,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Round: $rounds / 10",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 28),
              Row(
                children: [
                  numberButton(leftNumber, true),
                  const SizedBox(width: 16),
                  numberButton(rightNumber, false),
                ],
              ),
              const SizedBox(height: 32),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.black12),
                ),
                child: Column(
                  children: [
                    Text(
                      result,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          "Correct: $correct",
                          style: const TextStyle(fontSize: 17),
                        ),
                        Text(
                          "Incorrect: $incorrect",
                          style: const TextStyle(fontSize: 17),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              TextButton(
                onPressed: resetGame,
                child: const Text("Reset Game", style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
