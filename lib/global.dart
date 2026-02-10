import 'package:flutter/foundation.dart';

class LevelProgress {
  static final LevelProgress instance = LevelProgress._internal();
  LevelProgress._internal();

  // Level 1 unlocked by default
  final ValueNotifier<int> unlockedLevel = ValueNotifier(1);

  void unlockNext(int completedLevel) {
    if (completedLevel >= unlockedLevel.value) {
      unlockedLevel.value = completedLevel + 1;
    }
  }
}

ValueNotifier<int> heartCount = ValueNotifier<int>(3);

void resetHearts() {
  heartCount.value = 3;
}

int points = 0;
