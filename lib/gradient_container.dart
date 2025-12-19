import 'dart:math'; // 1. Import this for Random()
import 'package:flutter/material.dart';
import 'package:firstapp/styled_text.dart';

// Create a global randomizer to save memory
final randomizer = Random();

class GradientContainer extends StatefulWidget {
  const GradientContainer({super.key});

  @override
  State<GradientContainer> createState() => _GradientContainerState();
}

class _GradientContainerState extends State<GradientContainer> {
  // Start with dice 1
  var currentDiceRoll = 1;

  void rollDice() {
    setState(() {
      // nextInt(6) gives 0-5, so we add 1 to get 1-6
      currentDiceRoll = randomizer.nextInt(6) + 1;
    });
  }

  @override
  Widget build(context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(166, 245, 189, 77),
            Color.fromARGB(255, 255, 255, 0),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      // Use SizedBox.expand to fill the whole screen width
      child: SizedBox.expand( 
        child: SafeArea( // Protects content from the notch/status bar
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center, // Centers horizontally
            children: [
              // 1. Title
              Padding(
                padding: const EdgeInsets.only(top: 20), 
                child: styledText("Random Dice Roller ", Colors.black),
              ),

              // 2. Dice and Button Group
              Column(
                children: [
                  Image.asset(
                    'asserts/images/dice-$currentDiceRoll.png',
                    width: 200,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: rollDice,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 236, 219, 39),
                      foregroundColor: const Color.fromARGB(255, 16, 0, 0),
                      textStyle: const TextStyle(fontSize: 28),
                    ),
                    child: const styledText(
                      " Roll Dice ",
                      Color.fromARGB(255, 16, 0, 0),
                    ),
                  ),
                ],
              ),

              // 3. Bottom Spacer
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
