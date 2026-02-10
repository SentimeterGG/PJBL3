import 'dart:async';

import 'package:flutter/material.dart';
import 'package:jawara/global.dart';
import 'package:jawara/home_page.dart';
import 'package:jawara/success_page.dart';
import 'package:jawara/wrong_page.dart';
import 'package:jawara/quiz_score.dart'; // Add this import
import 'package:jawara/global.dart';

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;

  QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}

class QuizPage extends StatefulWidget {
  final int level;
  final List<QuizQuestion> quizQuestions;

  const QuizPage({super.key, required this.level, required this.quizQuestions});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  late Timer _timer;
  static const int maxSeconds = 25;
  int remainingSeconds = maxSeconds;
  bool? isCorrect;
  int currentQuestion = 0;
  int? selectedIndex;
  int correctAnswers = 0;
  int wrongAnswers = 0;
  int totalPoints = 0;

Future<void> _loseHeart() async {
  heartCount.value--;

  if (heartCount.value <= 0) {
    _timer.cancel();

    await showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      transitionAnimationController: AnimationController(
        vsync: Navigator.of(context),
        duration: const Duration(milliseconds: 350),
      ),
      builder: (_) {
        final height = MediaQuery.of(context).size.height * 0.4;

        return TweenAnimationBuilder<double>(
          tween: Tween(begin: height, end: 0),
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
          builder: (_, value, child) {
            return Transform.translate(
              offset: Offset(0, value),
              child: child,
            );
          },
          child: Container(
            height: height,
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(24),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Game Over",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  "You ran out of hearts.\nRestart this level?",
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MainScreen(),
                        ),
                      );
                    },
                    child: const Text("Restart"),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (remainingSeconds == 0) {
        timer.cancel();
        await _onTimeUp();
      } else {
        setState(() {
          remainingSeconds--;
        });
      }
    });
  }

  void _resetTimer() {
    _timer.cancel();
    setState(() {
      remainingSeconds = maxSeconds;
    });
    _startTimer();
  }

  Future<void> _onTimeUp() async {
    if (!mounted || isCorrect != null) return;

    setState(() {
      isCorrect = false; // force wrong
      wrongAnswers++; // Increment wrong answers
    });

    await _loseHeart();

    final navigator = Navigator.of(context);

    await navigator.push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, __, ___) => const WrongPage(),
        transitionsBuilder: (_, animation, __, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );

    if (!mounted) return;

    // Check if this was the last question
    if (currentQuestion >= widget.quizQuestions.length - 1) {
      _navigateToCompletionScreen();
      return;
    }

    setState(() {
      selectedIndex = null;
      isCorrect = null;
      currentQuestion++;
    });

    _resetTimer();
  }

  void _navigateToCompletionScreen() {
    _timer.cancel();

    // 👇 unlock next level here
    LevelProgress.instance.unlockNext(widget.level);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => QuizCompletionScreen(
          totalQuestions: widget.quizQuestions.length,
          correctAnswers: correctAnswers,
          wrongAnswers: wrongAnswers,
          points: totalPoints,
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    resetHearts();
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    final navigator = Navigator.of(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              child: _TimerLine(remaining: remainingSeconds, max: maxSeconds),
            ),
            // Header
            SizedBox(height: 12),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: 32, right: 32, bottom: 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MainScreen(),
                              ),
                            );
                          },
                          child: Icon(Icons.arrow_back),
                        ),
                        Row(
                          spacing: 16,
                          children: [
                            Image.asset('assets/heart.png', width: 48),
                            ValueListenableBuilder<int>(
                              valueListenable: heartCount,
                              builder: (_, value, __) {
                                return Text(
                                  '$value',
                                  style: Theme.of(context).textTheme.bodyLarge,
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Progress
                    Text(
                      "Question",
                      style: Theme.of(context).textTheme.labelMedium,
                    ),
                    Text(
                      "${currentQuestion + 1} / ${widget.quizQuestions.length}",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),

                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      backgroundColor: Colors.grey,
                      borderRadius: BorderRadiusGeometry.circular(100),
                      value:
                          (currentQuestion + 1) / widget.quizQuestions.length,
                    ),

                    const SizedBox(height: 24),

                    // Question card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.black.withAlpha(130),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        widget.quizQuestions[currentQuestion].question,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),
                    // Answers
                    ...List.generate(
                      widget.quizQuestions[currentQuestion].options.length,
                      (index) {
                        final isSelected = selectedIndex == index;
                        final correctIndex =
                            widget.quizQuestions[currentQuestion].correctIndex;
                        Color borderColor() {
                          if (isCorrect == null) {
                            return isSelected
                                ? Theme.of(context).primaryColor
                                : Colors.grey;
                          }

                          if (index == correctIndex) {
                            return Colors.green; // correct answer
                          }

                          if (isSelected && index != correctIndex) {
                            return Colors.red; // wrong selected answer
                          }

                          return Colors.grey;
                        }

                        return GestureDetector(
                          onTap: isCorrect != null
                              ? null
                              : () {
                                  setState(() {
                                    selectedIndex = index;
                                  });
                                },
                          child: AnimatedScale(
                            scale: isCorrect == true && index == correctIndex
                                ? 1.05
                                : 1.0,
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeOutBack,
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: borderColor(),
                                  width: 2,
                                ),
                              ),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 14,
                                    backgroundColor: borderColor(),
                                    child: Text(
                                      String.fromCharCode(65 + index),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      widget
                                          .quizQuestions[currentQuestion]
                                          .options[index],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const Spacer(),

                    // Next button
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        style: ButtonStyle(
                          backgroundColor: selectedIndex == null
                              ? WidgetStatePropertyAll(Colors.grey)
                              : WidgetStatePropertyAll(
                                  Theme.of(context).primaryColor,
                                ),
                        ),
                        onPressed: selectedIndex == null
                            ? null
                            : () async {
                                final correctIndex = widget
                                    .quizQuestions[currentQuestion]
                                    .correctIndex;

                                final answerIsCorrect =
                                    selectedIndex == correctIndex;

                                setState(() {
                                  isCorrect = answerIsCorrect;

                                  // Update score tracking
                                  if (answerIsCorrect) {
                                    correctAnswers++;
                                    // Award points based on time remaining
                                    // Base points: 50, bonus: up to 50 based on speed
                                    int speedBonus = (remainingSeconds * 2)
                                        .toInt();
                                    totalPoints += 50 + speedBonus;
                                  } else {
                                    wrongAnswers++;
                                  }
                                });
                                if (!answerIsCorrect) {
                                  await _loseHeart();
                                  if (heartCount.value <= 0)
                                    return; // ⛔ stop flow
                                }
                                await Future.delayed(
                                  const Duration(seconds: 1),
                                );

                                if (!mounted) return;

                                await navigator.push(
                                  PageRouteBuilder(
                                    transitionDuration: const Duration(
                                      milliseconds: 300,
                                    ),
                                    pageBuilder: (_, _, _) => isCorrect!
                                        ? SuccessPage()
                                        : WrongPage(),
                                    transitionsBuilder:
                                        (_, animation, _, child) {
                                          return FadeTransition(
                                            opacity: animation,
                                            child: child,
                                          );
                                        },
                                  ),
                                );

                                if (!mounted) return;

                                // Check if this was the last question
                                if (currentQuestion >=
                                    widget.quizQuestions.length - 1) {
                                  _navigateToCompletionScreen();
                                  return;
                                }

                                setState(() {
                                  selectedIndex = null;
                                  isCorrect = null;
                                  currentQuestion++;
                                });

                                _resetTimer();
                              },
                        child: Text(
                          currentQuestion >= widget.quizQuestions.length - 1
                              ? "Finish"
                              : "Next",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
}

class _TimerLine extends StatelessWidget {
  final int remaining;
  final int max;

  const _TimerLine({required this.remaining, required this.max});

  @override
  Widget build(BuildContext context) {
    final progress = (max - remaining) / max;

    return SizedBox(
      width: double.infinity,
      height: 6,
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: progress),
        duration: const Duration(milliseconds: 900),
        curve: Curves.linear,
        builder: (context, value, _) {
          return LinearProgressIndicator(
            value: value,
            backgroundColor: Colors.grey.shade300,
            color: Theme.of(context).primaryColor,
            minHeight: 6,
          );
        },
      ),
    );
  }
}
