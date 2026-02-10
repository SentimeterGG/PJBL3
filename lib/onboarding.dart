import 'package:flutter/material.dart';
import 'package:jawara/auto_size_text.dart';
import 'package:jawara/l10n/app_localizations.dart';
import 'package:jawara/signin.dart';
import 'package:jawara/signup.dart';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Expanded(
              flex: 5,
              child: SizedBox(
                width: double.infinity,
                child: Image.asset(
                  'assets/onBoarding.png',
                  fit: BoxFit.fitWidth,
                  alignment: Alignment(0, 1),
                ),
              ),
            ),
            Expanded(
              flex: 5,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 32, horizontal: 32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  spacing: 32,
                  children: [
                    Column(
                      spacing: 8,
                      children: [
                        Theme.of(context).textTheme.titleMediumText(
                          AppLocalizations.of(context)!.onBoardingTitle,
                          maxLines: 2,
                        ),
                        Theme.of(context).textTheme.bodyMediumText(
                          AppLocalizations.of(context)!.onBoardingSubtitle,
                          maxLines: 3,
                        ),
                      ],
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            PageRouteBuilder(
                              pageBuilder: (context, animation, _) =>
                                  const SignUpScreen(),
                              transitionsBuilder:
                                  (context, animation, _, child) {
                                    final tween = Tween(
                                      begin: const Offset(1, 0),
                                      end: Offset.zero,
                                    ).chain(CurveTween(curve: Curves.easeOut));

                                    return SlideTransition(
                                      position: animation.drive(tween),
                                      child: child,
                                    );
                                  },
                              transitionDuration: Duration(milliseconds: 500),
                            ),
                          );
                        },
                        child: Theme.of(context).textTheme.bodyMediumText(
                          AppLocalizations.of(context)!.onBoardingButtonText,
                          maxLines: 1,
                          style: TextStyle(color: Colors.white),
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
}
