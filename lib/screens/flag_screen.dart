import 'dart:math';
import 'package:flutter/material.dart';
import '../data/flags_data.dart';
import '../widgets/gradient_background.dart';
import '../widgets/flag_card.dart';

class FlagScreen extends StatefulWidget {
  const FlagScreen({super.key});

  @override
  State<FlagScreen> createState() => _FlagScreenState();
}

class _FlagScreenState extends State<FlagScreen> {
  final Random _random = Random();
  int _currentIndex = 0;
  int _viewedCount = 1;

  @override
  void initState() {
    super.initState();
    _currentIndex = _random.nextInt(flags.length);
  }

  void _nextFlag() {
    setState(() {
      int newIndex = _random.nextInt(flags.length);
      while (newIndex == _currentIndex && flags.length > 1) {
        newIndex = _random.nextInt(flags.length);
      }
      _currentIndex = newIndex;
      _viewedCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Угадай флаг',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Просмотрено флагов: $_viewedCount',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white.withOpacity(0.75),
                  ),
                ),
                const SizedBox(height: 32),
                FlagCard(flag: flags[_currentIndex]),
                const SizedBox(height: 36),
                ElevatedButton.icon(
                  onPressed: _nextFlag,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Следующий флаг'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF0F2027),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}