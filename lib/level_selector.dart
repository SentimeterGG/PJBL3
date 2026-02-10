import 'package:flutter/material.dart';
import 'package:jawara/global.dart';
import 'package:jawara/l10n/app_localizations.dart';
import 'package:jawara/quiz.dart';
import 'package:jawara/global.dart';

List<Offset> levelPoints(Size size) {
  final centerX = size.width / 2;

  return List.generate(10, (i) {
    final y = 120.0 + i * 220;
    final x = centerX + (i.isEven ? -90 : 90);
    return Offset(x, y);
  });
}

final Map<int, List<QuizQuestion>> levelQuestions = {
  1: [
    QuizQuestion(
      question: "What is the capital city of East Java?",
      options: ["Surabaya", "Malang", "Kediri", "Madiun"],
      correctIndex: 0,
    ),
    QuizQuestion(
      question: "East Java is part of which country?",
      options: ["Malaysia", "Indonesia", "Thailand", "Philippines"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "Which island is East Java located on?",
      options: ["Sumatra", "Java", "Bali", "Sulawesi"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "What color is commonly used in the East Java province logo?",
      options: ["Red", "Blue", "Green", "Purple"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "Which city is the largest in East Java?",
      options: ["Malang", "Surabaya", "Blitar", "Jember"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "East Java is located in which part of Java Island?",
      options: ["West", "Central", "East", "South"],
      correctIndex: 2,
    ),
    QuizQuestion(
      question: "Which animal is part of East Java’s symbol?",
      options: ["Elephant", "Shark and Crocodile", "Tiger", "Eagle"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "What language is commonly spoken in East Java?",
      options: ["Sundanese", "Javanese", "Balinese", "Batak"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "Surabaya is also known as the city of?",
      options: ["Flowers", "Heroes", "Education", "Culture"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "East Java borders which province to the west?",
      options: ["West Java", "Central Java", "Bali", "Jakarta"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "What sea is located north of East Java?",
      options: ["Java Sea", "Bali Sea", "Arafura Sea", "Banda Sea"],
      correctIndex: 0,
    ),
    QuizQuestion(
      question: "East Java is known for which famous volcano?",
      options: [
        "Mount Merapi",
        "Mount Bromo",
        "Mount Kerinci",
        "Mount Rinjani",
      ],
      correctIndex: 1,
    ),
  ],
  2: [
    QuizQuestion(
      question: "Which city in East Java is famous for apples?",
      options: ["Malang", "Surabaya", "Tuban", "Lamongan"],
      correctIndex: 0,
    ),
    QuizQuestion(
      question: "Mount Bromo is a popular place for?",
      options: ["Shopping", "Hiking", "Swimming", "Fishing"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "Which city is known as Kota Santri?",
      options: ["Jombang", "Blitar", "Kediri", "Probolinggo"],
      correctIndex: 0,
    ),
    QuizQuestion(
      question: "Which East Java city is close to Bali?",
      options: ["Banyuwangi", "Tuban", "Ngawi", "Madiun"],
      correctIndex: 0,
    ),
    QuizQuestion(
      question: "What traditional food is East Java famous for?",
      options: ["Gudeg", "Rawon", "Pempek", "Rendang"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "Which city is known for Reog?",
      options: ["Ponorogo", "Malang", "Pasuruan", "Gresik"],
      correctIndex: 0,
    ),
    QuizQuestion(
      question: "Which city is known as Kota Pahlawan?",
      options: ["Malang", "Surabaya", "Blitar", "Jember"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "Which beach is famous in East Java?",
      options: ["Kuta", "Parangtritis", "Papuma", "Sanur"],
      correctIndex: 2,
    ),
    QuizQuestion(
      question: "Which city has Tugu Pahlawan?",
      options: ["Surabaya", "Malang", "Kediri", "Probolinggo"],
      correctIndex: 0,
    ),
    QuizQuestion(
      question: "What transportation is commonly used in cities?",
      options: ["Boat", "Becak", "Cable car", "Horse"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "Which city is known for kampung warna-warni?",
      options: ["Malang", "Blitar", "Batu", "Kediri"],
      correctIndex: 0,
    ),
    QuizQuestion(
      question: "Which region produces a lot of salt?",
      options: ["Madura", "Malang", "Jember", "Banyuwangi"],
      correctIndex: 0,
    ),
  ],
  3: [
    QuizQuestion(
      question: "Reog Ponorogo is a type of?",
      options: ["Song", "Dance", "Food", "Game"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "What is Rawon?",
      options: ["Dance", "Soup", "Dessert", "Drink"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "Which color is common in Reog costumes?",
      options: ["Pink", "Black", "White", "Orange"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "What rice dish uses black keluak soup?",
      options: ["Soto", "Rawon", "Pecel", "Bakso"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "Which traditional music is used in East Java?",
      options: ["Angklung", "Gamelan", "Sasando", "Kolintang"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "What greeting is common in East Java?",
      options: ["Horas", "Sugeng Enjing", "Om Swastiastu", "Aloha"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "What is Pecel?",
      options: ["Soup", "Rice with vegetables", "Dessert", "Snack"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "Which city is known for leather crafts?",
      options: ["Magetan", "Batu", "Ngawi", "Blitar"],
      correctIndex: 0,
    ),
    QuizQuestion(
      question: "Which activity is common during Independence Day?",
      options: ["Surfing", "Lomba-lomba", "Fishing", "Camping"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "What is the main religion in East Java?",
      options: ["Hinduism", "Islam", "Buddhism", "Shinto"],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: "Which traditional hat is common?",
      options: ["Blangkon", "Songkok", "Topi koboi", "Caping"],
      correctIndex: 0,
    ),
    QuizQuestion(
      question: "East Java culture is influenced by?",
      options: [
        "European only",
        "Javanese traditions",
        "Japanese culture",
        "Arab only",
      ],
      correctIndex: 1,
    ),
  ],
};

class LevelPath extends StatelessWidget {
  const LevelPath({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final screenWidth = MediaQuery.of(context).size.width;
    final TextTheme textTheme = TextTheme.of(context);
    return ValueListenableBuilder<int>(
      valueListenable: LevelProgress.instance.unlockedLevel,
      builder: (context, unlockedLevel, _) {
        return Scaffold(
          body: Column(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  color: colors.primary,
                  child: Column(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            spacing: 24,
                            children: [
                              Row(
                                spacing: 8,
                                children: [
                                  Image.asset('assets/streak.png', width: 48),
                                  Text(
                                    "0",
                                    style: TextTheme.of(context).bodyLarge
                                        ?.copyWith(color: colors.onPrimary),
                                  ),
                                ],
                              ),
                              Row(
                                spacing: 8,
                                children: [
                                  Image.asset('assets/points.png', width: 48),
                                  Text(
                                    '$points',
                                    style: TextTheme.of(context).bodyLarge
                                        ?.copyWith(color: colors.onPrimary),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: colors.primary,
                            border: Border(
                              top: BorderSide(
                                color: colors.onPrimary.withAlpha(150),
                                width: 1,
                              ),
                              bottom: BorderSide(
                                color: colors.onPrimary.withAlpha(150),
                                width: 2,
                              ),
                            ),
                          ),
                          child: Center(
                            child: Text(
                              AppLocalizations.of(context)!.eastJava,
                              style: TextTheme.of(
                                context,
                              ).bodyLarge?.copyWith(color: colors.onPrimary),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.75,
                child: SingleChildScrollView(
                  child: SizedBox(
                    width: screenWidth,
                    height: 2300,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final points = levelPoints(constraints.biggest);

                        return Stack(
                          children: [
                            CustomPaint(
                              size: constraints.biggest,
                              painter: LevelPathPainter(
                                colorScheme: colors,
                                textTheme: textTheme,
                              ),
                            ),

                            // 👇 TAP AREA FOR LEVEL 1
                            for (int i = 0; i < points.length; i++)
                              Positioned(
                                left: points[i].dx - 50,
                                top: points[i].dy - 50,
                                child: GestureDetector(
                                  onTap: i + 1 <= unlockedLevel
                                      ? () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) => QuizPage(
                                                level: i + 1,
                                                quizQuestions:
                                                    levelQuestions[i + 1]!,
                                              ),
                                            ),
                                          );
                                        }
                                      : null, // 👈 locked
                                  child: Container(
                                    width: 100,
                                    height: 100,
                                    color: Colors.transparent,
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class LevelPathPainter extends CustomPainter {
  final ColorScheme colorScheme;
  final TextTheme textTheme;
  LevelPathPainter({required this.colorScheme, required this.textTheme});

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;

    final linePaint = Paint()
      ..color = Colors.grey
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final unlockedCirclePaint = Paint()
      ..color = colorScheme.primary
      ..style = PaintingStyle.fill;

    final lockedCirclePaint = Paint()
      ..color = Colors.grey.shade300
      ..style = PaintingStyle.fill
      ..strokeWidth = 1;

    final points = List.generate(10, (i) {
      final y = 120.0 + i * 220;
      final x = centerX + (i.isEven ? -90 : 90);
      return Offset(x, y);
    });

    // Lines
    for (int i = 0; i < points.length - 1; i++) {
      canvas.drawLine(points[i], points[i + 1], linePaint);
    }

    // Circles + numbers
    for (int i = 0; i < points.length; i++) {
      final isUnlocked = (i + 1) <= LevelProgress.instance.unlockedLevel.value;

      final radius = 50.0;

      canvas.drawCircle(
        points[i],
        radius,
        isUnlocked ? unlockedCirclePaint : lockedCirclePaint,
      );

      // ---- NUMBER ----
      final textPainter = TextPainter(
        text: TextSpan(
          text: '${i + 1}',
          style: textTheme.titleMedium?.copyWith(
            color: isUnlocked
                ? colorScheme
                      .onPrimary // 👈 white for primary circle
                : colorScheme.onSurface,
            fontWeight: FontWeight.bold,
          ),
        ),
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr,
      );

      textPainter.layout();

      final offset = Offset(
        points[i].dx - textPainter.width / 2,
        points[i].dy - textPainter.height / 2,
      );

      textPainter.paint(canvas, offset);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
