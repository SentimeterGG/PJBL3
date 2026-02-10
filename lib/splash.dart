import 'package:flutter/material.dart';
import 'package:jawara/onboarding.dart';
import 'sprite_animation/sprite_animation.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 400,
          height: 400,
          child: SpriteAnimation(
            spritePath: 'assets/LogoSpriteSheet.png',
            fps: 24,
            startFrame: 0,
            endFrame: 93,
            gridColumns: 10,
            direction: SpriteDirection.backward,
            spriteSize: const Size(500, 500),
            playOnce: true,
            onFinished: () {
              Navigator.pushReplacement(
                context,
                PageRouteBuilder(
                  pageBuilder: (context, animation, _) => OnBoarding(),
                  transitionsBuilder: (context, animation, _, child) {
                    return FadeTransition(opacity: animation, child: child);
                  },

                  transitionDuration: Duration(milliseconds: 500),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
