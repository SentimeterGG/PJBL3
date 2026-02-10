import 'package:flutter/material.dart';
import 'package:jawara/auto_size_text.dart';
import 'package:jawara/home_page.dart';

class QuizCompletionScreen extends StatelessWidget {
  final int totalQuestions;
  final int correctAnswers;
  final int wrongAnswers;
  final int points;

  const QuizCompletionScreen({
    super.key,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.wrongAnswers,
    required this.points,
  });

  // Calculate the percentage of correct answers
  double get _correctPercentage => (correctAnswers / totalQuestions) * 100;

  // Get the appropriate image asset based on performance
  String get _imageAsset {
    if (_correctPercentage >= 90) {
      return 'assets/quiz_full_success.png'; // Full success image
    } else if (_correctPercentage >= 60) {
      return 'assets/quiz_half_success.png'; // Half success image
    } else {
      return 'assets/quiz_quarter_success.png'; // Quarter success image
    }
  }

  // Get motivational message based on performance
  List<String> get _motivationalMessage {
    if (_correctPercentage >= 90) {
      return [
        'OMG, are you a fast learner??',
        'Your performance is outstanding!',
      ];
    } else if (_correctPercentage >= 75) {
      return [
        'Great job! You\'re doing amazing!',
        'Keep up the excellent work!',
      ];
    } else if (_correctPercentage >= 60) {
      return [
        'Good effort! You\'re on the right track.',
        'A bit more practice will make you perfect!',
      ];
    } else if (_correctPercentage >= 40) {
      return [
        'Nice try! There\'s room for improvement.',
        'Keep learning and you\'ll get better!',
      ];
    } else {
      return [
        'Don\'t give up! Every expert was once a beginner.',
        'Practice makes perfect. Keep going!',
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor, // Teal background
            ),
            child: Stack(
              children: [
                // Sparkles decoration
                Positioned(top: 120, left: 130, child: _buildSparkle(12)),
                Positioned(top: 120, right: 100, child: _buildSparkle(8)),
                Positioned(bottom: 200, left: 80, child: _buildSparkle(10)),
                Positioned(bottom: 150, right: 80, child: _buildSparkle(12)),
                Positioned(top: 180, left: 50, child: _buildSparkle(8)),
                Positioned(bottom: 250, right: 120, child: _buildSparkle(10)),

                // Main content
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Close button
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.close, color: Colors.black),
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                        ),
                      ),
                    ),

                    // Image and text
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Image illustration
                          Container(
                            height: 250,
                            width: 250,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Image.asset(
                              _imageAsset,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                // Fallback if image not found
                                return Icon(
                                  Icons.emoji_events,
                                  size: 120,
                                  color: Colors.white.withAlpha(200),
                                );
                              },
                            ),
                          ),

                          // Title text
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Theme.of(context).textTheme.titleMediumText(
                              "Congrats!\nThe Quiz is done",
                              style: TextStyle(color: Colors.white),
                              maxLines: 2,
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Quiz statistics
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 24,
                            ),
                            margin: const EdgeInsets.symmetric(horizontal: 40),
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha(51),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              spacing: 4,
                              children: [
                                _buildStatRow(
                                  'Total Questions',
                                  '$totalQuestions',
                                  context,
                                ),
                                const SizedBox(height: 8),
                                _buildStatRow(
                                  'Correct Answers',
                                  '$correctAnswers',
                                  context,
                                  Colors.white,
                                ),
                                const SizedBox(height: 8),
                                _buildStatRow(
                                  'Wrong Answers',
                                  '$wrongAnswers',

                                  context,
                                  Colors.white,
                                ),
                                const SizedBox(height: 8),
                                _buildStatRow(
                                  'Points Earned',
                                  '$points',
                                  context,
                                  Colors.white,
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Dynamic motivational message
                          Padding(
                            padding: EdgeInsetsGeometry.symmetric(
                              horizontal: 30,
                            ),
                            child: Theme.of(context).textTheme.bodyMediumText(
                              '${_motivationalMessage[0]}\n${_motivationalMessage[1]}',
                              style: TextStyle(color: Colors.white),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Bottom buttons
                    Padding(
                      padding: const EdgeInsets.only(bottom: 64.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildBottomButton(
                            context: context,
                            icon: Icons.home_rounded,
                            label: 'Home',
                            color: Colors.white,
                            onPressed: () {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (_) => const MainScreen(),
                                ),
                              );
                            },
                          ),
                          _buildBottomButton(
                            context: context,
                            icon: Icons.star_rounded,
                            label: 'Rating',
                            color: const Color(0xFFE891D5),
                            onPressed: () {
                              // Add rating functionality
                            },
                          ),
                          _buildBottomButton(
                            icon: Icons.send_rounded,
                            label: 'Share',
                            color: const Color(0xFFFFC107),
                            context: context,
                            onPressed: () {
                              // Add share functionality
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSparkle(double size) {
    return Icon(Icons.add, color: Colors.white.withAlpha(200), size: size);
  }

  Widget _buildStatRow(
    String label,
    String value,
    BuildContext context, [
    Color? valueColor,
  ]) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Theme.of(context).textTheme.bodyMediumText(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w400,
          ),
          maxLines: 1,
        ),
        Theme.of(context).textTheme.bodyMediumText(
          value,
          style: TextStyle(
            color: valueColor ?? Colors.white,
            fontWeight: FontWeight.bold,
          ),
          maxLines: 1,
        ),
      ],
    );
  }

  Widget _buildBottomButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
    required BuildContext context,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(20),
          ),
          child: IconButton(
            icon: Icon(icon, color: Colors.black),
            iconSize: 32,
            onPressed: onPressed,
            padding: const EdgeInsets.all(16),
          ),
        ),
        const SizedBox(height: 16),
        Theme.of(context).textTheme.bodyMediumText(
          label,
          style: const TextStyle(color: Colors.white),
        ),
      ],
    );
  }
}
